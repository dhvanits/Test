public with sharing class ContactTriggerHandler {
     public static void beforeInsert(List<Schema.Contact> newContacts) {
        for (Schema.Contact con : newContacts) {
           if (con.FirstName != null) {
                con.FirstName = con.FirstName.toUpperCase();
            } else {
                con.FirstName = 'Dhvanit';
            }

            if (con.LastName != null) {
                con.LastName = con.LastName.toUpperCase();
            } else {
                con.LastName = 'DefaultLast';
            }
        }
        
}
     }
    