package com.itemcf.base.config;

import com.itemcf.base.model.ProductSimilarity;
import com.itemcf.base.repository.ProductSimilarityRepo;
import io.github.thacbao.itemcf.model.SimilarityResult;
import io.github.thacbao.itemcf.port.SimilarityStore;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class JpaSimilarityStore implements SimilarityStore {
    private final ProductSimilarityRepo repository;

    public JpaSimilarityStore(ProductSimilarityRepo repository) {
        this.repository = repository;
    }
    @Override
    public void saveAll(List<SimilarityResult> results) {
        List<ProductSimilarity> entities = results.stream()
                .map(r -> new ProductSimilarity(r.itemId1(), r.itemId2(), r.score()))
                .toList();
        repository.saveAll(entities);
    }

    @Override
    public List<SimilarityResult> findSimilar(int itemId, int topK) {
        return repository
                .findSimilarByPid1(itemId, PageRequest.of(0, topK))
                .stream()
                .map(ps -> new SimilarityResult(ps.getPid1(), ps.getPid2(), ps.getScore()))
                .toList();
    }

    @Override
    public void deleteAll() {
        repository.deleteAllInBatch();
    }
}
