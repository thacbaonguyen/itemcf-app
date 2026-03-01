package com.itemcf.base.config;

import com.itemcf.base.repository.OrderRepository;
import com.itemcf.base.repository.ReviewRepo;
import com.itemcf.base.repository.WishListProductRepo;
import com.itemcf.base.repository.WishListRepo;
import io.github.thacbao.itemcf.model.Interaction;
import io.github.thacbao.itemcf.port.InteractionLoader;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

@Component
public class JpaInteractionLoader implements InteractionLoader {
    private static final int MIN_REVIEW_RATING = 3;

    private static final double SCORE_ORDER   = 5.0;
    private static final double SCORE_WISHLIST = 3.0;

    private final OrderRepository           orderRepository;
    private final ReviewRepo          reviewRepository;
    private final WishListProductRepo wishListProductRepository;

    public JpaInteractionLoader(
            OrderRepository orderRepository,
            ReviewRepo reviewRepository,
            WishListProductRepo wishListProductRepository) {
        this.orderRepository           = orderRepository;
        this.reviewRepository          = reviewRepository;
        this.wishListProductRepository = wishListProductRepository;
    }
    @Override
    public List<Interaction> loadBatch(int offset, int limit) {
        int perSource = Math.max(1, limit / 3);
        int page      = offset / limit;

        List<Interaction> result = new ArrayList<>();

        Page<com.itemcf.base.model.Order> orders =
                orderRepository.findAllPaged(PageRequest.of(page, perSource));
        orders.forEach(o -> result.add(
                new Interaction(o.getUserId(), o.getProductId(), SCORE_ORDER)));

        Page<com.itemcf.base.model.Review> reviews =
                reviewRepository.findByRatingGreaterThanEqualPaged(
                        MIN_REVIEW_RATING, PageRequest.of(page, perSource));
        reviews.forEach(r -> result.add(
                new Interaction(r.getUserId(), r.getProductId(), r.getRating())));

        Page<Object[]> wishlistRows =
                wishListProductRepository.findAllWithUserId(PageRequest.of(page, perSource));
        wishlistRows.forEach(row -> result.add(
                new Interaction((int) row[0], (int) row[1], SCORE_WISHLIST)));

        return result;
    }
}
