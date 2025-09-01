package kr.exam.springs.account.mapper;

import java.util.List;

import kr.exam.springs.account.vo.Account;
import kr.exam.springs.common.page.PageVO;

public interface AccountMapper {
    List<Account> getAccountList(PageVO pageVO);
    Account getAccount(int accId);
    
    // 계좌 상세 (개설일 포함)
    Account getAccountDetail(int accId);

    // VO 기준 update 메서드
    void updateAccount(Account account);
    
    // 페이지네이션
    int getAccountCount(); 
}
