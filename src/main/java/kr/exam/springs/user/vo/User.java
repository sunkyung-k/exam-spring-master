package kr.exam.springs.user.vo;

/**
 * users 테이블과 매핑되는 VO
 */
public class User {
    private String userId;   // 아이디 (PK)
    private String userName; // 이름
    private String passwd;   // 비밀번호
    private String birth;    // 생년월일
    private String phone;    // 전화번호
    private String email;    // 이메일

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public String getPasswd() { return passwd; }
    public void setPasswd(String passwd) { this.passwd = passwd; }

    public String getBirth() { return birth; }
    public void setBirth(String birth) { this.birth = birth; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    @Override
    public String toString() {
        return "User [userId=" + userId + ", userName=" + userName +
               ", passwd=" + passwd + ", birth=" + birth +
               ", phone=" + phone + ", email=" + email + "]";
    }
}
