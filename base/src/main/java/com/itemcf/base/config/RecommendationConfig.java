package com.itemcf.base.config;

import io.github.thacbao.itemcf.api.RecommendationEngine;
import io.github.thacbao.itemcf.port.CachePort;
import io.github.thacbao.itemcf.port.InteractionLoader;
import io.github.thacbao.itemcf.port.SimilarityStore;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RecommendationConfig {
    @Bean
    public RecommendationEngine recommendationEngine(InteractionLoader interactionLoader, SimilarityStore similarityStore,
                                                     CachePort cachePort) {

        io.github.thacbao.itemcf.config.RecommendationConfig config = io.github.thacbao.itemcf.config.RecommendationConfig.builder()
                .similarityThreshold(0.15)
                .minCommonUsers(2)
                .topKSimilar(50)
                .batchSize(1000)
                .cachePort(cachePort)
                .build();

        return new RecommendationEngine(interactionLoader, similarityStore, config);

    }
}
