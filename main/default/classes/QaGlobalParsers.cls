global class QaGlobalParsers {
global class BillingSyncParser implements pharos.IErrorParser {
 private String body; private String subject;
 global void init(String body, String subject, String fromAddress) { this.body = body; this.subject = subject; }
 global Boolean canProcess() { return body != null && body.contains('[ACME-BILLING]'); }
 global void process() {}
 global String getError() { return body; }
 global String getErrorSummary() { return 'GlobalBillingParser: ' + subject; }
 global String getErrorDetails() { return body; }
 global String getVisualforcePage() { return null; }
 global String getRelatedId() { return null; }
 global String getRelatedObjectType() { return null; }
 global String getAsyncJobName() { return null; }
 global String getAsyncJobId() { return null; }
 global String getUserId() { return null; }
 global String getStackTrace() { return null; }
 global String parseStackTrace() { return null; }
 global String getPendingJobsInfo() { return null; }
 global String getAuditTrail() { return null; }
 global String getInstalledPackagesInfo() { return null; }
 global String getNamespace() { return null; }
 global String getDeploymentsInfo() { return null; }
 global String getFlowVersion() { return null; }
 global String getSalesforceErrorId() { return null; }
 global String getErrorType() { return 'Acme Integration Error'; }
 global String getArea() { return 'Billing'; }
 global String getOrganizationId() { return UserInfo.getOrganizationId().left(15); }
 global String getMethodName() { return 'GlobalBillingParser'; }
 global String getHash1() { return 'qa-GlobalBillingParser'; }
 global String getHash2() { return 'qa-GlobalBillingParser'; }
 global String getHash3() { return 'qa-GlobalBillingParser'; }
 global Decimal getTotalActiveSessions() { return null; }
 global List<pharos.ICustomErrorInfo> getCustomInfo() { return new List<pharos.ICustomErrorInfo>(); }
 global List<Queueable> getAsyncMethods(Id logId) { return new List<Queueable>(); }
}
global class WarehouseParser implements pharos.IErrorParser {
 private String body; private String subject;
 global void init(String body, String subject, String fromAddress) { this.body = body; this.subject = subject; }
 global Boolean canProcess() { return body != null && body.contains('[ACME-WAREHOUSE]'); }
 global void process() {}
 global String getError() { return body; }
 global String getErrorSummary() { return 'GlobalWarehouseParser: ' + subject; }
 global String getErrorDetails() { return body; }
 global String getVisualforcePage() { return null; }
 global String getRelatedId() { return null; }
 global String getRelatedObjectType() { return null; }
 global String getAsyncJobName() { return null; }
 global String getAsyncJobId() { return null; }
 global String getUserId() { return null; }
 global String getStackTrace() { return null; }
 global String parseStackTrace() { return null; }
 global String getPendingJobsInfo() { return null; }
 global String getAuditTrail() { return null; }
 global String getInstalledPackagesInfo() { return null; }
 global String getNamespace() { return null; }
 global String getDeploymentsInfo() { return null; }
 global String getFlowVersion() { return null; }
 global String getSalesforceErrorId() { return null; }
 global String getErrorType() { return 'Acme Integration Error'; }
 global String getArea() { return 'Billing'; }
 global String getOrganizationId() { return UserInfo.getOrganizationId().left(15); }
 global String getMethodName() { return 'GlobalWarehouseParser'; }
 global String getHash1() { return 'qa-GlobalWarehouseParser'; }
 global String getHash2() { return 'qa-GlobalWarehouseParser'; }
 global String getHash3() { return 'qa-GlobalWarehouseParser'; }
 global Decimal getTotalActiveSessions() { return null; }
 global List<pharos.ICustomErrorInfo> getCustomInfo() { return new List<pharos.ICustomErrorInfo>(); }
 global List<Queueable> getAsyncMethods(Id logId) { return new List<Queueable>(); }
}
global class NotAParser { global String x; }
}