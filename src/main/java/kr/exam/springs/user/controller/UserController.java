package kr.exam.springs.user.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import kr.exam.springs.user.service.UserService;
import kr.exam.springs.user.vo.User;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    @Qualifier("userServiceImpl")
    private UserService service;

    // 로그인 폼
    @GetMapping("/login.do")
    public String loginForm() {
        return "user/login";  // /WEB-INF/views/user/login.jsp
    }

    // 로그인 처리
    @PostMapping("/login.do")
    public String login(User user, HttpSession session, Model model) {
        User loginUser = service.login(user);
        if (loginUser != null) {
            session.setAttribute("loginUser", loginUser);
            return "redirect:/acc/home.do";  // 로그인 > 홈으로 이동
        } else {
        	model.addAttribute("msg", "아이디 또는 비밀번호가 올바르지 않습니다.");
            return "user/login";
        }
    }

    // 로그아웃
    @GetMapping("/logout.do")
    public String logout(HttpSession session) {
        session.invalidate(); // 세션 삭제
        return "redirect:/acc/home.do"; // 로그아웃 > 홈으로 이동
    }
}
