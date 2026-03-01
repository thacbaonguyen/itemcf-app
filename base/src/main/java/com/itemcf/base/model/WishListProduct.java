package com.itemcf.base.model;

import jakarta.persistence.*;

@Entity
@Table(name = "wishlist_products")
public class WishListProduct {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private int productId;

    private int wishListId;

    public WishListProduct() {}

    public WishListProduct(int productId, int wishListId) {
        this.productId = productId;
        this.wishListId = wishListId;
    }

    public int getId()         { return id; }
    public int getProductId()  { return productId; }
    public int getWishListId() { return wishListId; }

    public void setProductId(int productId)   { this.productId = productId; }
    public void setWishListId(int wishListId) { this.wishListId = wishListId; }
}
