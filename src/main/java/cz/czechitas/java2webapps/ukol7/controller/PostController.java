package cz.czechitas.java2webapps.ukol7.controller;

import cz.czechitas.java2webapps.ukol7.entity.Post;
import cz.czechitas.java2webapps.ukol7.service.PostService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import java.util.Optional;

@Controller
public class PostController {

    private final PostService postService;

    @Autowired
    public PostController(PostService postService) {
        this.postService = postService;
    }

    @GetMapping("/")
    public ModelAndView seznamClanku() {
        return new ModelAndView("clanky")
                .addObject("clanky", postService.listAll().getContent());
    }


    @GetMapping("/{slug}")
    public ModelAndView clanek(@PathVariable("slug") String slug) {
        Optional<Post> clanek = postService.singlePost(slug);
        if (clanek.isEmpty()) {
            return new ModelAndView("redirect:/");
        }
        return new ModelAndView("clanek")
                .addObject("post", clanek.get());
    }

}
