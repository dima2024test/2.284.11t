public class QaErrorParsers {
public class BillingSyncParser implements pharos.IErrorParser {
 private String body; private String subject;
 public void init(String body, String subject, String fromAddress) { this.body = body; this.subject = subject; }
 public Boolean canProcess() { return body != null && body.contains('[ACME-BILLING]'); }
 public void process() {}
 public String getError() { return body; }
 public String getErrorSummary() { return 'BillingSyncParser: ' + subject; }
 public String getErrorDetails() { return body; }
 public String getVisualforcePage() { return null; }
 public String getRelatedId() { return null; }
 public String getRelatedObjectType() { return null; }
 public String getAsyncJobName() { return null; }
 public String getAsyncJobId() { return null; }
 public String getErrorType() { return 'Acme Integration Error'; }
 public String getArea() { return 'Billing'; }
 public String getUserId() { return null; }
 public String getOrganizationId() { return UserInfo.getOrganizationId().left(15); }
 public String getStackTrace() { return null; }
 public String parseStackTrace() { return null; }
 public String getMethodName() { return 'BillingSyncParser'; }
 public String getHash1() { return 'qa-BillingSyncParser'; }
 public String getHash2() { return 'qa-BillingSyncParser'; }
 public String getHash3() { return 'qa-BillingSyncParser'; }
 public String getPendingJobsInfo() { return null; }
 public String getAuditTrail() { return null; }
 public String getInstalledPackagesInfo() { return null; }
 public String getNamespace() { return null; }
 public String getDeploymentsInfo() { return null; }
 public String getFlowVersion() { return null; }
 public String getSalesforceErrorId() { return null; }
 public Decimal getTotalActiveSessions() { return null; }
 public List<pharos.ICustomErrorInfo> getCustomInfo() { return new List<pharos.ICustomErrorInfo>(); }
 public List<Queueable> getAsyncMethods(Id logId) { return new List<Queueable>(); }
}
public class WarehouseParser implements pharos.IErrorParser {
 private String body; private String subject;
 public void init(String body, String subject, String fromAddress) { this.body = body; this.subject = subject; }
 public Boolean canProcess() { return body != null && body.contains('[ACME-WAREHOUSE]'); }
 public void process() {}
 public String getError() { return body; }
 public String getErrorSummary() { return 'WarehouseParser: ' + subject; }
 public String getErrorDetails() { return body; }
 public String getVisualforcePage() { return null; }
 public String getRelatedId() { return null; }
 public String getRelatedObjectType() { return null; }
 public String getAsyncJobName() { return null; }
 public String getAsyncJobId() { return null; }
 public String getErrorType() { return 'Acme Integration Error'; }
 public String getArea() { return 'Billing'; }
 public String getUserId() { return null; }
 public String getOrganizationId() { return UserInfo.getOrganizationId().left(15); }
 public String getStackTrace() { return null; }
 public String parseStackTrace() { return null; }
 public String getMethodName() { return 'WarehouseParser'; }
 public String getHash1() { return 'qa-WarehouseParser'; }
 public String getHash2() { return 'qa-WarehouseParser'; }
 public String getHash3() { return 'qa-WarehouseParser'; }
 public String getPendingJobsInfo() { return null; }
 public String getAuditTrail() { return null; }
 public String getInstalledPackagesInfo() { return null; }
 public String getNamespace() { return null; }
 public String getDeploymentsInfo() { return null; }
 public String getFlowVersion() { return null; }
 public String getSalesforceErrorId() { return null; }
 public Decimal getTotalActiveSessions() { return null; }
 public List<pharos.ICustomErrorInfo> getCustomInfo() { return new List<pharos.ICustomErrorInfo>(); }
 public List<Queueable> getAsyncMethods(Id logId) { return new List<Queueable>(); }
}
public class NotAParser { public String x; }
}