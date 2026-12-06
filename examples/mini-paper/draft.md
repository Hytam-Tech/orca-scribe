# Adaptive Retrieval Filtering for Low-Resource Question Answering

## Abstract

We evaluate a lightweight retrieval-filtering pipeline for domain-specific question answering across 1,200 test queries. Our method achieves 84.2% exact-match accuracy while reducing retrieved context length by 38% compared with dense-only baselines [@smith2023].

## 1. Introduction

In today's rapidly evolving landscape of natural language processing, it is worth noting that retrieval-augmented generation plays a pivotal role in grounding model outputs. In this study, we delve into the rich tapestry of context filtering to underscore how MRL improves downstream reliability [@smith2023; @lee2024]. Furthermore, our approach demonstrates strong efficiency gains. Moreover, it remains simple to deploy on modest hardware [@orphan2024].

## 2. Method

Given a query $q$, we score candidate passages using a two-stage ranker trained on 1,200 annotated pairs. Passages below threshold $\tau = 0.45$ are discarded prior to answer synthesis [@lee2024].

## 3. Results

Table 1 summarizes exact-match accuracy across all 1,200 test queries. Our adaptive filter reaches 82.4% accuracy with 38% fewer context tokens than the dense baseline.

## 4. Conclusion

Context filtering reduces token overhead without sacrificing retrieval precision on domain-specific benchmarks.

## References
