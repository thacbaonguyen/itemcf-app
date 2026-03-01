package com.itemcf.base.repository;

import com.itemcf.base.model.ProductSimilarity;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductSimilarityRepo extends JpaRepository<ProductSimilarity, Integer> {
    @Query("SELECT ps FROM ProductSimilarity ps " +
            "WHERE ps.id.pid1 = :pid1 " +
            "ORDER BY ps.score DESC")
    List<ProductSimilarity> findSimilarByPid1(
            @Param("pid1") int pid1,
            Pageable pageable);

    @Modifying
    @Query("DELETE FROM ProductSimilarity")
    void deleteAllInBatch();
}
