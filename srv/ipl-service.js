const cds = require('@sap/cds')

module.exports = cds.service.impl(async function () {

  const { Teams, Matches, PlayerScores, Players } = this.entities


   // ─── BEFORE CREATE ───────────────────
  this.before('CREATE', Teams, async (req) => {
    console.log('Before creating a match:', req.data)
  })

     // ─── ON CREATE ───────────────────
  // this.on('CREATE', Teams, async (req) => {
  //   console.log('ON creating a match:', req.data)
  // })
  
// ─── After CREATE ───────────────────
this.after('CREATE', Teams, async (result, req) => {
  console.log('After creating a match:', result)
  console.log('Original incoming payload:', req.data) 
})


  // ─── BEFORE CREATE: validate match has 2 different teams ───────────────────
  this.before('CREATE', Matches, async (req) => {
    const { team1_ID, team2_ID } = req.data
    if (team1_ID === team2_ID) {
      req.error(400, 'A team cannot play against itself. Even in IPL.')
    }
  })

  // ─── ACTION: finishMatch ────────────────────────────────────────────────────
  this.on('finishMatch', async (req) => {
    const { matchId } = req.data

    // 1. Get all scores for this match
    const scores = await SELECT.from(PlayerScores)
      .where({ match_ID: matchId })
      .columns('player_ID', 'runsScored')

    if (scores.length === 0) {
      req.error(400, 'No scores found. Add player scores before finishing.')
      return
    }

    // 2. Find Man of the Match — highest runs scorer
    const motm = scores.reduce((top, s) =>
      s.runsScored > top.runsScored ? s : top
    )

    // 3. Get match to find team1/team2
    const match = await SELECT.one.from(Matches)
      .where({ ID: matchId })
      .columns('team1_ID', 'team2_ID')

    // 4. Calculate team totals
    const allPlayers = await SELECT.from(Players)
      .columns('ID', 'team_ID')

    const playerTeamMap = {}
    allPlayers.forEach(p => { playerTeamMap[p.ID] = p.team_ID })

    let team1Total = 0, team2Total = 0
    scores.forEach(s => {
      const teamId = playerTeamMap[s.player_ID]
      if (teamId === match.team1_ID) team1Total += s.runsScored
      else team2Total += s.runsScored
    })

    const winnerId = team1Total >= team2Total ? match.team1_ID : match.team2_ID

    // 5. Update match
    await UPDATE(Matches)
      .set({
        status: 'FINISHED',
        manOfTheMatch_ID: motm.player_ID,
        winner_ID: winnerId
      })
      .where({ ID: matchId })

    return `Match finished! Team1: ${team1Total} vs Team2: ${team2Total}. MOTM player set.`
  })

  // ─── FUNCTION: getMatchSummary ──────────────────────────────────────────────
  this.on('getMatchSummary', async (req) => {
    const { matchId } = req.data

    const match = await SELECT.one.from(Matches)
      .where({ ID: matchId })

    if (!match) {
      req.error(404, 'Match not found')
      return
    }

    const scores = await SELECT.from(PlayerScores)
      .where({ match_ID: matchId })
      .columns('player_ID', 'runsScored')

    return {
      matchId: match.ID,
      status: match.status,
      winner: match.winner_ID,
      manOfTheMatch: match.manOfTheMatch_ID,
      scores: scores
    }
  })

})