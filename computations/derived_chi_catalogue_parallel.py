#!/usr/bin/env python3
"""derived_chi_catalogue_parallel.py — parallel wrapper around
pyhecke_native.chi_q_via_gp for the catalogue sweep.

## Backends

Default (2026-12-07, bean qou-mtx9): **one batched
`chi_lambdas_via_gp` call**, a single Geck–Pfeiffer reduction for all
partitions; same output, 17× faster than 4 threads at ⁴He. The two
per-shape backends below stay available via `force_backend`; when one of
them is asked for without naming which, `detect_backend` picks:

  - **ThreadPoolExecutor** (preferred when available)
    Requires pyhecke_native >= 0.9.0 with the `py.allow_threads` GIL
    release on `chi_q_via_gp` (see
    `docs/audits/2026-06-07-pyhecke-native-gil-release-patch.md`).
    Lightweight: no IPC, shared memory.

  - **ProcessPoolExecutor** (fallback)
    Sidesteps the GIL by spawning subprocesses. Works with any
    pyhecke_native version but ~10-20% slower due to IPC + fork
    overhead. Used automatically when the GIL-release detection
    fails (older pyhecke_native installed).

## Auto-detection

On first call, we measure a tiny probe: sequential vs 2-thread time
on a 4-partition slice. If threads give > 1.3× speedup, the GIL is
released and threads are the better choice. The result is cached for
the lifetime of the process.

## Usage

    from derived_chi_catalogue_parallel import parallel_chi_q_via_gp_batch
    results = parallel_chi_q_via_gp_batch(
        partitions=parts,
        n_strands=n,
        word=word,
        workers=os.cpu_count(),
    )
    # results: dict[tuple[int,...], list[tuple[int, str]]]
"""
from __future__ import annotations

import os
import sys
import time
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
from pathlib import Path
from typing import Iterable

# ── pyhecke_native import (shared across backends) ────────────────

HERE = Path(__file__).resolve().parent
_PYHECKE_PATH = str(HERE.parent.parent / "tools" / "pyhecke-native" / "python")
if _PYHECKE_PATH not in sys.path:
    sys.path.insert(0, _PYHECKE_PATH)

import pyhecke_native as ph  # noqa: E402

# ── GIL-release auto-detection (cached after first call) ──────────

_BACKEND_DETECTED: str | None = None
"""'threads' if the installed pyhecke_native releases the GIL on
chi_q_via_gp; 'processes' otherwise. None until first call."""


def detect_backend(
    probe_partitions: list[tuple[int, ...]] | None = None,
    probe_n: int = 6,
    probe_word: list[tuple[int, int]] | None = None,
) -> str:
    """Empirically detect whether threads scale on this pyhecke_native
    install. Caches the result globally."""
    global _BACKEND_DETECTED
    if _BACKEND_DETECTED is not None:
        return _BACKEND_DETECTED

    # Build a small probe: deuteron-like braid, all 11 partitions of 6.
    if probe_partitions is None:
        probe_partitions = [tuple(p) for p in ph.partitions_of(probe_n)]
    if probe_word is None:
        # Trivial 4-crossing word in B_6 — enough compute to measure but
        # fast enough that detection adds < 0.1 s.
        probe_word = [(1, 1), (1, 3), (1, 5), (-1, 2)]

    def _one(lam: tuple[int, ...]) -> object:
        return ph.chi_q_via_gp(list(lam), probe_n, list(probe_word))

    # Repeat probe to reduce noise.
    repeats = 4
    t0 = time.monotonic()
    for _ in range(repeats):
        for p in probe_partitions:
            _one(p)
    seq_time = (time.monotonic() - t0) / repeats

    t0 = time.monotonic()
    for _ in range(repeats):
        with ThreadPoolExecutor(max_workers=2) as ex:
            list(ex.map(_one, probe_partitions))
    thr_time = (time.monotonic() - t0) / repeats

    speedup = seq_time / thr_time if thr_time > 0 else 1.0
    # Threshold 1.3x — comfortably above noise, below the ~2x theoretical.
    _BACKEND_DETECTED = "threads" if speedup > 1.3 else "processes"
    return _BACKEND_DETECTED


# ── Worker for ProcessPoolExecutor (must be picklable) ────────────


def _chi_q_via_gp_worker(args: tuple) -> tuple[tuple[int, ...], list[tuple[int, str]]]:
    """Compute one character. Re-imports pyhecke_native inside the
    worker process."""
    partition, n_strands, word = args
    here = Path(__file__).resolve().parent
    pyhecke_path = str(here.parent.parent / "tools" / "pyhecke-native" / "python")
    if pyhecke_path not in sys.path:
        sys.path.insert(0, pyhecke_path)
    import pyhecke_native as ph_local
    laurent = ph_local.chi_q_via_gp(list(partition), n_strands, list(word))
    pairs: list[tuple[int, str]] = sorted(
        (int(d), str(c)) for (d, c) in laurent
    )
    return (tuple(partition), pairs)


# ── Worker for ThreadPoolExecutor (shares process state) ──────────


def _chi_q_via_gp_thread(args: tuple) -> tuple[tuple[int, ...], list[tuple[int, str]]]:
    partition, n_strands, word = args
    laurent = ph.chi_q_via_gp(list(partition), n_strands, list(word))
    pairs: list[tuple[int, str]] = sorted(
        (int(d), str(c)) for (d, c) in laurent
    )
    return (tuple(partition), pairs)


# ── Public API ────────────────────────────────────────────────────


def parallel_chi_q_via_gp_batch(
    partitions: Iterable[tuple[int, ...]],
    n_strands: int,
    word: list[tuple[int, int]],
    *,
    workers: int | None = None,
    chunksize: int = 4,
    force_backend: str | None = None,
) -> dict[tuple[int, ...], list[tuple[int, str]]]:
    """Parallel batch over partitions for a single (n_strands, word).

    Args:
      workers: thread / process pool size. Defaults to `os.cpu_count()`.
      chunksize: ProcessPool chunksize (ignored for ThreadPool).
      force_backend: 'batched' (default) / 'threads' / 'processes'.

    Returns dict keyed by partition tuple.

    ## Backend selection

    In order of preference at runtime:

    1. **Thread pool** — primary path when the GIL release on
       `chi_q_via_gp` is present (pyhecke_native v0.9.0+ with Patch 1):
       per-partition calls in Python threads, ~Nx on N-core boxes
       with no IPC overhead.
    2. **Process pool** — fallback for older pyhecke_native installs
       (Patch 1 missing). Sidesteps the GIL via process isolation;
       ~Nx with subprocess + IPC overhead.

    Auto-detection between threads and processes is driven by
    `detect_backend()`, which empirically times threaded vs sequential
    on a small probe and caches the choice for the process lifetime.

    **Default since 2026-12-07: the Rust batched `chi_lambdas_via_gp`**
    (bean qou-mtx9), one Geck–Pfeiffer reduction for all partitions.
    PR #1952 measured it slower than threads (5Li 11.1 s vs 49.7 s);
    that predates the cyclic-shift completion (qou-b2ie), which made
    the per-shape reduction the dominant cost. Re-measured on a 4-core
    box, same output dict exactly: triton (n = 9, 30 λ) 0.24 s threaded
    vs 0.06 s batched; ⁴He (n = 12, 77 λ) 115.9 s threaded vs 6.6 s
    batched (`probes/chi_batched_gp/`). `force_backend="threads"` or
    `"processes"` keeps the per-shape paths for comparison.
    """
    if workers is None:
        workers = os.cpu_count() or 1
    part_list = list(partitions)
    if not part_list:
        return {}
    args_list = [(p, n_strands, word) for p in part_list]
    if force_backend in (None, "batched"):
        laurents = ph.chi_lambdas_via_gp(
            [list(p) for p in part_list], n_strands, list(word))
        return {
            tuple(p): sorted((int(d), str(c)) for (d, c) in lau)
            for p, lau in zip(part_list, laurents)
        }
    if workers == 1 or len(args_list) <= 1:
        return dict(_chi_q_via_gp_thread(a) for a in args_list)

    backend = force_backend or detect_backend()

    if backend == "threads":
        with ThreadPoolExecutor(max_workers=workers) as ex:
            results = list(ex.map(_chi_q_via_gp_thread, args_list))
    else:
        # Processes — re-import inside each worker.
        with ProcessPoolExecutor(max_workers=workers) as ex:
            results = list(ex.map(_chi_q_via_gp_worker, args_list, chunksize=chunksize))
    return dict(results)
