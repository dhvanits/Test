trigger OpportunityTrigger on Opportunity ( before insert,before update) {  
       List<Task> tasksToInsert = new List<Task>();

    for (Opportunity opp : Trigger.new) {
        if (opp.Amount != null && opp.Amount > 100000) {
            Task t = new Task(     
                WhatId = opp.Id,                        
                OwnerId = opp.OwnerId,              
                Subject = 'High Value Deal - Follow Up',
                Status = 'Not Started',
                Priority = 'High'
            );
            tasksToInsert.add(t);
        }
    }

    if (!tasksToInsert.isEmpty()) {
        insert tasksToInsert;
    }
}


