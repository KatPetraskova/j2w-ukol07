package cz.czechitas.java2webapps.ukol7.service;

import cz.czechitas.java2webapps.ukol7.entity.Post;
import cz.czechitas.java2webapps.ukol7.repository.PostRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PostService {
    private final PostRepository postRepository;

    @Autowired
    public PostService(PostRepository postRepository) {
        this.postRepository = postRepository;
    }

    /**
     * Vrací seznam všech článků.
     */
    //public List<Post> findAll() { return postRepository.findAll(); }
    // public Page<Post> findAll(Pageable pageable) {
    //   return postRepository.findAll(pageable);
    //}
    public Page<Post> listAll() {
        PageRequest pageRequest = PageRequest.of(0, 20);
        return postRepository.findPublishedUpToTodayOrderByPublishedDesc(pageRequest);
    }

    /**
     * Vrací detail článku.
     */
    public Optional<Post> singlePost(String slug) {
        return postRepository.singlePost(slug);
    }

}
