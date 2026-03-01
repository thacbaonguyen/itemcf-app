package com.itemcf.base.controller;

import com.itemcf.base.config.SimilarityScheduler;
import com.itemcf.base.repository.OrderRepository;
import com.itemcf.base.repository.ReviewRepo;
import com.itemcf.base.repository.WishListProductRepo;
import io.github.thacbao.itemcf.api.RecommendationEngine;
import io.github.thacbao.itemcf.model.RecommendationResult;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

@RestController
public class ApiController {
    private final RecommendationEngine engine;
    private final SimilarityScheduler scheduler;
    private final OrderRepository orderRepository;
    private final ReviewRepo reviewRepo;
    private final WishListProductRepo wishListProductRepo;

    public ApiController(RecommendationEngine engine, SimilarityScheduler scheduler,
                         OrderRepository orderRepository, ReviewRepo reviewRepo,
                         WishListProductRepo wishListProductRepo) {
        this.engine = engine;
        this.scheduler = scheduler;
        this.orderRepository = orderRepository;
        this.reviewRepo = reviewRepo;
        this.wishListProductRepo = wishListProductRepo;
    }

    @GetMapping("/similar/{id}")
    public ResponseEntity<?> similar(@PathVariable("id") int id) {
        List<RecommendationResult> rs = engine.getSimilarItems(id, 10);
        return new ResponseEntity<>(rs, HttpStatus.OK);
    }

    @GetMapping("/recommended/{userId}")
    public ResponseEntity<?> recommended(@PathVariable("userId") int userId) {
        Set<Integer> set = new HashSet<>(orderRepository.findProductIdsByUserId(userId));
        set.addAll(reviewRepo.findProductIdsByUserIdAndMinRating(userId, 3));
        set.addAll(wishListProductRepo.findProductIdsByUserId(userId));
        List<RecommendationResult> rs = engine.getRecommendationsForUser(userId, set, 10);
        return new ResponseEntity<>(rs, HttpStatus.OK);
    }

    @PostMapping("/recalculate")
    public String recalculate() {
        scheduler.recalculate();
        return "Done";
    }
}
