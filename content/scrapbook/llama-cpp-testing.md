---
title: llama.cpp Testing
description: llama-bench results for a small Qwen3 model across a mini PC, laptops and a Raspberry Pi cluster
date: 2025-10-17T08:27:46+11:00
tags:
  - AI
  - Benchmarks
---
Quick `llama-bench` runs of Qwen3 1.7B (Q4_K - Medium) on whatever hardware I had lying around. `pp512` is prompt processing and `tg128` is text generation, both in tokens per second.

## Geekom A8

| model                    |     size | params | backend    |  test |            t/s |
| ------------------------ | -------: | -----: | ---------- | ----: | -------------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC,Vulkan | pp512 | 1024.7 ± 10.49 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC,Vulkan | tg128 |   60.31 ± 0.26 |

## MacBook Air

| model                    |     size | params | backend    | threads |  test |           t/s |
| ------------------------ | -------: | -----: | ---------- | ------: | ----: | ------------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | Metal,BLAS |       4 | pp512 | 755.02 ± 0.66 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | Metal,BLAS |       4 | tg128 |  64.31 ± 0.26 |

## Raspberry Pi 5 (CPU)

| model                    |     size | params | backend | threads |  test |          t/s |
| ------------------------ | -------: | -----: | ------- | ------: | ----: | -----------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | CPU     |       4 | pp512 | 27.71 ± 0.37 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | CPU     |       4 | tg128 |  9.45 ± 0.22 |

## Raspberry Pi cluster (RPC)

Requirements:

```sh
sudo apt-get install build-essential cmake git
```

Build:

```sh
mkdir build-rpc
cd build-rpc
cmake .. -DGGML_RPC=ON -DGGML_CPU_KLEIDIAI=ON -DBUILD_SHARED_LIBS=OFF
cmake --build . --config Release
```

Baseline:

| model                    |     size | params | backend | ngl |  test |          t/s |
| ------------------------ | -------: | -----: | ------- | --: | ----: | -----------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 | pp512 | 14.95 ± 0.02 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 | tg128 |  8.20 ± 0.05 |

With flash attention:

| model                    |     size | params | backend | ngl |  fa |  test |          t/s |
| ------------------------ | -------: | -----: | ------- | --: | --: | ----: | -----------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 |   1 | pp512 | 12.36 ± 5.34 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 |   1 | tg128 |  7.80 ± 0.49 |

With row split mode:

| model                    |     size | params | backend | ngl |  sm |  fa |  test |          t/s |
| ------------------------ | -------: | -----: | ------- | --: | --: | --: | ----: | -----------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 | row |   1 | pp512 | 14.93 ± 0.02 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 | row |   1 | tg128 |  8.25 ± 0.13 |

With no KV offloading:

| model                    |     size | params | backend | ngl | nkvo |  fa |  test |          t/s |
| ------------------------ | -------: | -----: | ------- | --: | ---: | --: | ----: | -----------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 |    1 |   1 | pp512 | 14.45 ± 0.01 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | RPC     |  99 |    1 |   1 | tg128 |  3.12 ± 0.01 |

**Summary:** really need to run this with bigger models.

## 2015 MacBook Pro

RPC build:

| model                    |     size | params | backend | threads |  test |          t/s |
| ------------------------ | -------: | -----: | ------- | ------: | ----: | -----------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | CPU     |       4 | pp512 | 27.50 ± 3.28 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | CPU     |       4 | tg128 | 12.34 ± 0.51 |

BLAS build:

| model                    |     size | params | backend | threads |  test |          t/s |
| ------------------------ | -------: | -----: | ------- | ------: | ----: | -----------: |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | BLAS    |       4 | pp512 | 42.60 ± 2.53 |
| qwen3 1.7B Q4_K - Medium | 1.19 GiB | 2.03 B | BLAS    |       4 | tg128 | 12.35 ± 0.99 |
