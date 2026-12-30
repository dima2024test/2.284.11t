public class QaFailingBatch implements Database.Batchable<Integer> {
    private String message;
    public QaFailingBatch(String message) { this.message = message; }
    public Iterable<Integer> start(Database.BatchableContext bc) { return new List<Integer>{ 1 }; }
    public void execute(Database.BatchableContext bc, List<Integer> scope) { throw new QaException(message); }
    public void finish(Database.BatchableContext bc) {}
    public class QaException extends Exception {}
}