// Use .apex files to store anonymous Apex.
// You can execute anonymous Apex in VS Code by selecting the
//     apex text and running the command:
//     SFDX: Execute Anonymous Apex with Currently Selected Text
// You can also execute the entire file by running the command:
//     SFDX: Execute Anonymous Apex with Editor Contents
// Replace the username with your Scratch Org username
// First insert should w
Opportunity opp = new Opportunity(
    Name = 'Big Enterprise Deal',
    StageName = 'Prospecting',
    CloseDate = Date.today().addDays(30),
    Amount = 150000   // Greater than 100000
);
insert opp;
system.debug('Opportunity inserted: ' + opp.Id); 


