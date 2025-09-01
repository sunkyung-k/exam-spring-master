package kr.exam.springs.account.vo;

public class Account {
    private int accId;          // 계좌 ID
    private String accNumber;   // 계좌번호
    private String ownerId;     // 소유자 (users.user_id)
    private long balance;       // 잔액
    private String createDate;  // 생성일
    private String updateDate;  // 마지막 수정일
    private String useYn;       // 사용여부

    // Getter / Setter
    public int getAccId() { return accId; }
    public void setAccId(int accId) { this.accId = accId; }

    public String getAccNumber() { return accNumber; }
    public void setAccNumber(String accNumber) { this.accNumber = accNumber; }

    public String getOwnerId() { return ownerId; }
    public void setOwnerId(String ownerId) { this.ownerId = ownerId; }

    public long getBalance() { return balance; }
    public void setBalance(long balance) { this.balance = balance; }

    public String getCreateDate() { return createDate; }
    public void setCreateDate(String createDate) { this.createDate = createDate; }

    public String getUpdateDate() { return updateDate; }
    public void setUpdateDate(String updateDate) { this.updateDate = updateDate; }

    public String getUseYn() { return useYn; }
    public void setUseYn(String useYn) { this.useYn = useYn; }

    @Override
    public String toString() {
        return "Account [accId=" + accId + ", accNumber=" + accNumber +
               ", ownerId=" + ownerId + ", balance=" + balance +
               ", createDate=" + createDate + ", updateDate=" + updateDate +
               ", useYn=" + useYn + "]";
    }
}
