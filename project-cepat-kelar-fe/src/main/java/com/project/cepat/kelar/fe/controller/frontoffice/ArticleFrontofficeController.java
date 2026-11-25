package com.project.cepat.kelar.fe.controller.frontoffice;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/articles")
public class ArticleFrontofficeController {

    @GetMapping("")
    public String articles(@RequestParam(required = false) Long openId) {
        if (openId != null) {
            return "redirect:/home?openId=" + openId;
        }
        return "redirect:/home";
    }
}