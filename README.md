# lowlat-se

![tests](https://github.com/samyben701-sketch/lowlat-se/actions/workflows/tests.yml/badge.svg)

**What does each millisecond of latency cost in speech enhancement, in quality and in compute?**

This repository builds, brick by brick, low-latency speech enhancement systems
(STFT processing, causal networks, asymmetric windows, state-space models,
sample-by-sample FIR filtering) and measures their latency, quality and cost
on VoiceBank-DEMAND.

## Install

```bash
python -m venv .venv
.venv\Scripts\activate          # Windows
pip install torch --index-url https://download.pytorch.org/whl/cpu
pip install -e .[dev]
```

## Run the tests

```bash
pytest
```

## Results

Coming soon.
