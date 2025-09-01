package kr.exam.springs.account.service;

import java.util.List;
import kr.exam.springs.account.vo.Account;
import kr.exam.springs.common.page.PageVO;

public interface AccountService {

    // 계좌 목록 조회 (페이징)
    List<Account> getAccountList(PageVO pageVO);

    // 계좌 상세 조회
    Account getAccount(int accId);
    
    // 계좌 상세 조회 (상세 페이지용, 개설일 포함)
    Account getAccountDetail(int accId);

    // 계좌 수정
    void updateAccount(Account account);
    
    // 페이지네이션
    int getAccountCount();
}
