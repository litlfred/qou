"""Run independent mpmath solves on all cores, with an in-process memory of finished tables.

`solve_in_parallel(solver, keys, inputs)` returns {key: solver(*key)} for a solver that returns a dict of numbers. Each
worker inherits the solver and the working precision by fork, and the raw mpf tuple carries every bit back. `inputs` lists
everything the solver reads besides its key. A second call with the same inputs, precision and solver code reuses the
table, so a probe that runs the producer several times in one process solves it once.
"""
from __future__ import annotations

import multiprocessing
import os
from typing import Any, Callable

import mpmath as mp

_SOLVER: Callable[..., dict[str, Any]] | None = None
_DONE: dict[Any, dict[Any, dict[str, Any]]] = {}


def _solve_key(key: tuple[int, ...]) -> tuple[tuple[int, ...], dict[str, Any]]:
    assert _SOLVER is not None
    return key, {name: mp.mpf(val)._mpf_ for name, val in _SOLVER(*key).items()}


def _fingerprint(code: Any) -> tuple[Any, ...]:
    """Bytecode, names and constants, with nested code objects read by content: their repr holds a memory address."""
    return (code.co_code, code.co_names, tuple(_fingerprint(c) if hasattr(c, "co_code") else repr(c) for c in code.co_consts))


def solve_in_parallel(
    solver: Callable[..., dict[str, Any]], keys: list[tuple[int, ...]], inputs: Any
) -> dict[tuple[int, ...], dict[str, Any]]:
    global _SOLVER
    done = _DONE.setdefault((mp.mp.prec, repr(inputs), _fingerprint(solver.__code__)), {})
    todo = [key for key in keys if key not in done]
    if todo:
        _SOLVER = solver
        with multiprocessing.get_context("fork").Pool(os.cpu_count()) as workers:
            for key, raw in workers.imap_unordered(_solve_key, todo, chunksize=4):
                done[key] = {name: mp.mp.make_mpf(val) for name, val in raw.items()}
    return {key: dict(done[key]) for key in keys}
