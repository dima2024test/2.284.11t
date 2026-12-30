public class QaFailingPEBatch implements Database.Batchable<Integer>, Database.RaisesPlatformEvents {
    public Iterable<Integer> start(Database.BatchableContext bc) { return new List<Integer>{ 1 }; }
    public void execute(Database.BatchableContext bc, List<Integer> scope) { throw new QaException('LOG-3308 QA PE failure'); }
    public void finish(Database.BatchableContext bc) {}
    public class QaException extends Exception {}
}