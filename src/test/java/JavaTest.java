import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.util.List;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.annotation.Rollback;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit.jupiter.SpringExtension;
import org.springframework.transaction.annotation.Transactional;

import kr.exam.springs.account.service.AccountService;
import kr.exam.springs.account.vo.Account;
import kr.exam.springs.common.page.PageVO;

@ExtendWith(SpringExtension.class)
@ContextConfiguration(locations = {
    "file:src/main/webapp/WEB-INF/spring/root-context.xml",
    "file:src/main/webapp/WEB-INF/spring/servlet-context.xml"
})
@Transactional
@Rollback
public class JavaTest {

    @Autowired
    private AccountService service;

    @Test
    @DisplayName("계좌 리스트 페이징 조회")
    public void testGetAccountList() {
        // given
        int pageSize = 10;
        int totalCount = service.getAccountCount();
        PageVO page = new PageVO();
        page.setPageNo(1);
        page.setPageSize(pageSize);
        page.setTotalCount(totalCount);

        // when
        List<Account> firstPageList = service.getAccountList(page);

        // then
        assertNotNull(firstPageList, "1페이지 계좌 목록은 null이 아니어야 합니다");
        assertEquals(Math.min(pageSize, totalCount), firstPageList.size(), "1페이지 계좌 수 확인");

        // --- 2페이지 검증 ---
        page.setPageNo(2);
        List<Account> secondPageList = service.getAccountList(page);

        int remaining = totalCount - firstPageList.size();
        assertEquals(Math.min(pageSize, remaining), secondPageList.size(), "2페이지 계좌 수 확인");

        // 1,2 페이지 중복 데이터 확인
        for (Account acc1 : firstPageList) {
            for (Account acc2 : secondPageList) {
                assertNotEquals(acc1.getAccId(), acc2.getAccId(), "1페이지와 2페이지 계좌는 달라야 합니다");
            }
        }
    }

    @Test
    @DisplayName("계좌 상세 조회")
    public void testGetAccountDetail() {
        // given
        int accId = 1;

        // when
        Account acc = service.getAccount(accId);

        // then
        assertNotNull(acc, "계좌 상세는 null이 아니어야 합니다");
        assertEquals(accId, acc.getAccId(), "조회한 계좌 ID 확인");
    }

    @Test
    @DisplayName("계좌 잔액 수정")
    public void testUpdateAccount() {
        // given
        int accId = 1;
        Account acc = service.getAccount(accId);
        long beforeBalance = acc.getBalance();
        acc.setBalance(beforeBalance + 1000);

        // when
        service.updateAccount(acc);
        Account updated = service.getAccount(accId);

        // then
        assertEquals(beforeBalance + 1000, updated.getBalance(), "잔액이 정상적으로 업데이트 되어야 합니다");
    }
}