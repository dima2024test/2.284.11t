global class QaFlowParsers {
    // Both parsers inherit pharos.FlowExceptionParser and differ only by visibility and marks
    global class QaGlobalFlowParser extends pharos.FlowExceptionParser {
        global override String getErrorSummary() { return '[QA GLOBAL] ' + super.getErrorSummary(); }
        global override String getArea() { return 'QA Global Flow Parser'; }
    }
    public class QaPublicFlowParser extends pharos.FlowExceptionParser {
        public override String getErrorSummary() { return '[QA PUBLIC] ' + super.getErrorSummary(); }
        public override String getArea() { return 'QA Public Flow Parser'; }
    }
}