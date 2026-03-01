package com.itemcf.base.config;

import io.github.thacbao.itemcf.api.RecommendationEngine;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;


@Component
public class SimilarityScheduler {
    private static final Logger log = LoggerFactory.getLogger(SimilarityScheduler.class);

    private final RecommendationEngine engine;

    public SimilarityScheduler(RecommendationEngine engine) {
        this.engine = engine;
    }

    /**
     * Runs the full similarity recalculation pipelin
     * Default: every night at 2:00 AM
     */
    @Scheduled(cron = "${itemcf.schedule.cron:0 0 2 * * *}")
    public void recalculate() {
        log.info("Scheduled ItemCF recalculation started");
        try {
            engine.calculateAndStoreSimilarities();
            log.info("Scheduled ItemCF recalculation completed successfully");
        } catch (Exception e) {
            log.error("Scheduled ItemCF recalculation failed", e);
        }
    }
}
