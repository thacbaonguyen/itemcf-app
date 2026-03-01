package com.itemcf.base.repository;

import com.itemcf.base.model.Order;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.data.jpa.repository.JpaRepository;

import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer> {
    @Query("SELECT o FROM Order o")
    Page<Order> findAllPaged(Pageable pageable);

    @Query("SELECT o.productId FROM Order o WHERE o.userId = :userId")
    List<Integer> findProductIdsByUserId(@Param("userId") int userId);
}
