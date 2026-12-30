global class QaOwnParsers {
    // Standalone parsers: own parsing code, no built-in Pharos parser is extended or called.
    // The two classes differ only by visibility and marks.
    global class QaOwnGlobalFlowParser implements pharos.IErrorParser {
        private String text = '';
        private String subject;
        global void init(String body, String subject, String fromAddress) {
            this.subject = subject;
            if (body != null) {
                text = body.replaceAll('(?i)<br[^>]*>', '\n').replaceAll('<[^>]+>', '').unescapeHtml4();
            }
        }
        private String find(String regex) {
            Matcher m = Pattern.compile(regex).matcher(text);
            return m.find() ? m.group(1).trim() : null;
        }
        private String hash() {
            return EncodingUtil.convertToHex(Crypto.generateDigest('MD5', Blob.valueOf('QaOwnGlobalFlowParser' + getMethodName() + find('(This error occurred.+)'))));
        }
        global Boolean canProcess() { return text.contains('Flow API Name:') && text.contains('Error element'); }
        global void process() {}
        global String getError() { return text; }
        global String getErrorSummary() { return '[QA OWN GLOBAL] ' + find('(This error occurred.+)'); }
        global String getErrorDetails() { return text; }
        global String getErrorType() { return find('Type:\\s*(.+)'); }
        global String getArea() { return 'QA Own Global Parser'; }
        global String getMethodName() { return find('Flow API Name:\\s*(\\S+)') + '.' + find('Error element (\\S+)'); }
        global String getFlowVersion() { return find('Version:\\s*(\\d+)'); }
        global String getUserId() { return find('Current User:[^(]*\\((005\\w+)\\)'); }
        global String getOrganizationId() { return find('Org:[^(]*\\((00D\\w+)\\)'); }
        global String getHash1() { return hash(); }
        global String getHash2() { return hash(); }
        global String getHash3() { return hash(); }
        global String getVisualforcePage() { return null; }
        global String getRelatedId() { return null; }
        global String getRelatedObjectType() { return null; }
        global String getAsyncJobName() { return null; }
        global String getAsyncJobId() { return null; }
        global String getStackTrace() { return null; }
        global String parseStackTrace() { return null; }
        global String getPendingJobsInfo() { return null; }
        global String getAuditTrail() { return null; }
        global String getInstalledPackagesInfo() { return null; }
        global String getNamespace() { return null; }
        global String getDeploymentsInfo() { return null; }
        global String getSalesforceErrorId() { return null; }
        global Decimal getTotalActiveSessions() { return null; }
        global List<pharos.ICustomErrorInfo> getCustomInfo() { return new List<pharos.ICustomErrorInfo>(); }
        global List<Queueable> getAsyncMethods(Id logId) { return new List<Queueable>(); }
    }

    public class QaOwnPublicFlowParser implements pharos.IErrorParser {
        private String text = '';
        private String subject;
        public void init(String body, String subject, String fromAddress) {
            this.subject = subject;
            if (body != null) {
                text = body.replaceAll('(?i)<br[^>]*>', '\n').replaceAll('<[^>]+>', '').unescapeHtml4();
            }
        }
        private String find(String regex) {
            Matcher m = Pattern.compile(regex).matcher(text);
            return m.find() ? m.group(1).trim() : null;
        }
        private String hash() {
            return EncodingUtil.convertToHex(Crypto.generateDigest('MD5', Blob.valueOf('QaOwnPublicFlowParser' + getMethodName() + find('(This error occurred.+)'))));
        }
        public Boolean canProcess() { return text.contains('Flow API Name:') && text.contains('Error element'); }
        public void process() {}
        public String getError() { return text; }
        public String getErrorSummary() { return '[QA OWN PUBLIC] ' + find('(This error occurred.+)'); }
        public String getErrorDetails() { return text; }
        public String getErrorType() { return find('Type:\\s*(.+)'); }
        public String getArea() { return 'QA Own Public Parser'; }
        public String getMethodName() { return find('Flow API Name:\\s*(\\S+)') + '.' + find('Error element (\\S+)'); }
        public String getFlowVersion() { return find('Version:\\s*(\\d+)'); }
        public String getUserId() { return find('Current User:[^(]*\\((005\\w+)\\)'); }
        public String getOrganizationId() { return find('Org:[^(]*\\((00D\\w+)\\)'); }
        public String getHash1() { return hash(); }
        public String getHash2() { return hash(); }
        public String getHash3() { return hash(); }
        public String getVisualforcePage() { return null; }
        public String getRelatedId() { return null; }
        public String getRelatedObjectType() { return null; }
        public String getAsyncJobName() { return null; }
        public String getAsyncJobId() { return null; }
        public String getStackTrace() { return null; }
        public String parseStackTrace() { return null; }
        public String getPendingJobsInfo() { return null; }
        public String getAuditTrail() { return null; }
        public String getInstalledPackagesInfo() { return null; }
        public String getNamespace() { return null; }
        public String getDeploymentsInfo() { return null; }
        public String getSalesforceErrorId() { return null; }
        public Decimal getTotalActiveSessions() { return null; }
        public List<pharos.ICustomErrorInfo> getCustomInfo() { return new List<pharos.ICustomErrorInfo>(); }
        public List<Queueable> getAsyncMethods(Id logId) { return new List<Queueable>(); }
    }
}