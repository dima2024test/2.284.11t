// QA test data only: inserts records of one object in parallel jobs. Safe to delete.
public with sharing class QaVolumeSeeder implements Queueable {
    private final String objectName;
    private final Integer offset;
    private final Integer amount;
    public QaVolumeSeeder(String objectName, Integer offset, Integer amount) {
        this.objectName = objectName;
        this.offset = offset;
        this.amount = amount;
    }
    public void execute(QueueableContext context) {
        Schema.SObjectType objectType = Schema.getGlobalDescribe().get(objectName);
        List<SObject> records = new List<SObject>();
        for (Integer i = 0; i < amount; i++) {
            SObject record = objectType.newSObject();
            record.put('Name', 'Vol ' + (offset + i));
            records.add(record);
        }
        insert records;
    }
}