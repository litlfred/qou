"""Support-split factorisation of Markov traces (pure combinatorics, no numerics).

A braid word whose generator support has an unused generator between runs lies in a product
of commuting parabolic subalgebras H_a (x) H_b ..., and the Ocneanu/Jones Markov trace is
multiplicative over them (Jones 1987).  So tr(word) = prod tr(run), each run on its own
(shorter) strand count.  Example: V0^3 V3^2 V4 on 9 strands = (V0^3 on 3) x (V0^2 V1 on 4).
Verified exactly in computations/probes/lepton_fold_trace/lepton_fold_trace_probe.py.

A word is a list of (gen, sign), gen >= 0 acting on strands gen, gen+1.
"""
from __future__ import annotations
from typing import Callable, Sequence

Word = Sequence[tuple[int, int]]


def split_support(word: Word) -> list[tuple[list[tuple[int, int]], int]]:
    """Return [(shifted_run, n_strands), ...] for the maximal runs of consecutive used generators.

    Letter order inside a run is preserved (letters of different runs commute).
    An empty word gives []."""
    used = sorted({g for g, _ in word})
    runs: list[list[int]] = []
    for g in used:
        if runs and g == runs[-1][-1] + 1:
            runs[-1].append(g)
        else:
            runs.append([g])
    out = []
    for r in runs:
        lo, hi = r[0], r[-1]
        out.append(([(g - lo, s) for g, s in word if lo <= g <= hi], hi - lo + 2))
    return out


def factored_trace(word: Word, trace: Callable[[list[tuple[int, int]], int], object], one=1):
    """prod over runs of trace(run, n_strands); `trace` is any Markov trace callable."""
    res = one
    for run, n in split_support(word):
        res = res * trace(run, n)
    return res
