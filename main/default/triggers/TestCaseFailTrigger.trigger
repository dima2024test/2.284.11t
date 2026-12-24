// QA test trigger: always fails with an unhandled NullPointerException.
// Blocks every Case insert and update. Deactivate or delete after testing.
trigger TestCaseFailTrigger on Case (before insert, before update) {
    String nullValue = null;
    Integer valueLength = nullValue.length();
}