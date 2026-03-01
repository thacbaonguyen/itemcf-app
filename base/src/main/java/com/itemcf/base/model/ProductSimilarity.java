package com.itemcf.base.model;

import jakarta.persistence.*;

@Entity
@Table(
        name = "product_similarity",
        indexes = {
                @Index(name = "idx_pid1_score", columnList = "pid1, score DESC")
        }
)
public class ProductSimilarity {
    @EmbeddedId
    private ProductSimilarityId id;

    private double score;

    public ProductSimilarity() {}

    public ProductSimilarity(int pid1, int pid2, double score) {
        this.id = new ProductSimilarityId(pid1, pid2);
        this.score = score;
    }

    public int getPid1()  { return id.getPid1(); }
    public int getPid2()  { return id.getPid2(); }
    public double getScore() { return score; }

    public ProductSimilarityId getId() { return id; }
    public void setScore(double score) { this.score = score; }
}
