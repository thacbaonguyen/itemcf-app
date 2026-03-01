package com.itemcf.base.repository;

import com.itemcf.base.model.Review;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

@Repository
public interface ReviewRepo extends JpaRepository<Review, Integer> {
    @Query("SELECT r FROM Review r WHERE r.rating >= :minRating")
    Page<Review> findByRatingGreaterThanEqualPaged(
            @Param("minRating") int minRating,
            Pageable pageable);

    @Query("SELECT r.productId FROM Review r " +
            "WHERE r.userId = :userId AND r.rating >= :minRating")
    List<Integer> findProductIdsByUserIdAndMinRating(
            @Param("userId") int userId,
            @Param("minRating") int minRating);
}
