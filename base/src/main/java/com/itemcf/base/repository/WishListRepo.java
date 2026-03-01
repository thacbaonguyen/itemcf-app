package com.itemcf.base.repository;

import com.itemcf.base.model.WishList;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface WishListRepo extends JpaRepository<WishList, Integer> {
    Optional<WishList> findByUserId(int userId);

    boolean existsByUserId(int userId);
}
