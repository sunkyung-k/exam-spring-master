package kr.exam.springs.account.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.exam.springs.account.mapper.AccountMapper;
import kr.exam.springs.account.vo.Account;
import kr.exam.springs.common.page.PageVO;

@Service("accountServiceImpl")
public class AccountServiceImpl implements AccountService {

    @Autowired
    private AccountMapper mapper;

    @Override
    public List<Account> getAccountList(PageVO pageVO) {
        return mapper.getAccountList(pageVO);
    }

    @Override
    public Account getAccount(int accId) {
        return mapper.getAccount(accId);
    }
    
    @Override
    public Account getAccountDetail(int accId) {
        return mapper.getAccountDetail(accId);
    }

    @Override
    public void updateAccount(Account account) {
        mapper.updateAccount(account);
    }
    
    @Override
    public int getAccountCount() {
        return mapper.getAccountCount();
    }
}
