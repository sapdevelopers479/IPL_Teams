using ipl from '../db/schema';

service IPLService{
    entity Teams as projection on ipl.Teams;
}

// Comment to test PR