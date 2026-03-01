package com.itemcf.base.model;

import jakarta.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class ProductSimilarityId implements Serializable {

    private int pid1;
    private int pid2;

    public ProductSimilarityId() {}

    public ProductSimilarityId(int pid1, int pid2) {
        this.pid1 = pid1;
        this.pid2 = pid2;
    }

    public int getPid1() { return pid1; }
    public int getPid2() { return pid2; }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof ProductSimilarityId)) return false;
        ProductSimilarityId that = (ProductSimilarityId) o;
        return pid1 == that.pid1 && pid2 == that.pid2;
    }

    @Override
    public int hashCode() {
        return Objects.hash(pid1, pid2);
    }
}