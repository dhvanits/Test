public with sharing class ContactTriggerDisptacher {
    public static void dispatch(System.TriggerOperation operationType){
        switch on operationType{
            when BEFORE_INSERT{
                ContactTriggerHandler.beforeInsert(Trigger.new);
                
            }
            }
    }
}