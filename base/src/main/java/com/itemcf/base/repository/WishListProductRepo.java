package com.itemcf.base.repository;

import com.itemcf.base.model.WishListProduct;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface WishListProductRepo extends JpaRepository<WishListProduct, Integer> {
    @Query("SELECT wl.userId, wp.productId " +
            "FROM WishListProduct wp " +
            "JOIN WishList wl ON wl.id = wp.wishListId")
    Page<Object[]> findAllWithUserId(Pageable pageable);

    @Query("SELECT wp.productId " +
            "FROM WishListProduct wp " +
            "JOIN WishList wl ON wl.id = wp.wishListId " +
            "WHERE wl.userId = :userId")
    List<Integer> findProductIdsByUserId(@Param("userId") int userId);
}
