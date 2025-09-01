package kr.exam.springs.account.controller;

import java.util.Collections;
import java.util.List;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import kr.exam.springs.account.service.AccountService;
import kr.exam.springs.account.vo.Account;
import kr.exam.springs.common.page.PageVO;
import kr.exam.springs.user.vo.User;

@Controller
public class AccountController {

    @Autowired
    @Qualifier("accountServiceImpl") 
    private AccountService service;
    
    // 계좌 홈
    @GetMapping("/acc/home.do")
    public String home(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser != null) {
            model.addAttribute("msg", loginUser.getUserId() + "님 환영합니다!");
        } else {
            model.addAttribute("msg", "로그인이 필요합니다.");
        }
        return "home/home";
    }

    // 계좌 목록 (로그인 체크 + 페이지네이션 추가)
    @GetMapping("/acc/list.do")
    public String list(HttpSession session, Model model, @ModelAttribute PageVO pageVO) {
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser != null) {
            int totalCount = service.getAccountCount(); // 총 계좌 수 가져오기
            pageVO.setTotalCount(totalCount);
            List<Account> list = service.getAccountList(pageVO);
            model.addAttribute("list", list);
        } else {
            model.addAttribute("list", Collections.emptyList());
            model.addAttribute("msg", "로그인 후 이용하세요");
        }
        model.addAttribute("pageVO", pageVO);
        return "account/list";
    }

    // 계좌 상세 + 수정 form 포함
    @GetMapping("/acc/detail.do")
    public String detail(@RequestParam("accId") int accId, Model model) {
        Account account = service.getAccountDetail(accId);
        model.addAttribute("account", account);
        return "account/detail";
    }

    // 계좌 수정 처리
    @PostMapping("/acc/update.do")
    public String update(@ModelAttribute Account account) {
        service.updateAccount(account);
        return "redirect:/acc/list.do";
    }
}
