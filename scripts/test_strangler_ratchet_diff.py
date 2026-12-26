#!/usr/bin/env python3
"""Tests for scripts/strangler-ratchet-diff.py: the parallel pool gives the same
results and raises the same failure as the serial loop (2026-12-26)."""

from __future__ import annotations

import importlib.util
import threading
import time
import unittest
from pathlib import Path

SCRIPT_PATH = Path(__file__).resolve().parent / "strangler-ratchet-diff.py"
spec = importlib.util.spec_from_file_location("strangler_ratchet_diff", SCRIPT_PATH)
assert spec and spec.loader
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)


def _jobs(delays: dict, fail: set = frozenset()):
    def make(k, d):
        def run():
            time.sleep(d)
            if k in fail:
                raise RuntimeError(f"{k[0]} {k[1]} failed")
            return (k, threading.get_ident())
        return run
    return {k: make(k, d) for k, d in delays.items()}


class PoolTests(unittest.TestCase):
    def test_parallel_equals_serial(self) -> None:
        delays = {("a", "head"): 0.05, ("a", "base"): 0.01, ("transcendental-per-theorem", "head"): 0.1,
                  ("transcendental-per-theorem", "base"): 0.1, ("b", "head"): 0.0, ("b", "base"): 0.02}
        ser = {k: v[0] for k, v in mod._run_pool(_jobs(delays), 1).items()}
        par = {k: v[0] for k, v in mod._run_pool(_jobs(delays), 4).items()}
        self.assertEqual(ser, par)
        self.assertEqual(list(ser), list(delays))  # serial keeps registry order

    def test_parallel_uses_workers(self) -> None:
        delays = {(f"g{i}", s): 0.2 for i in range(4) for s in ("head", "base")}
        t0 = time.time()
        mod._run_pool(_jobs(delays), 4)
        self.assertLess(time.time() - t0, 1.2)  # serial would take 1.6 s

    def test_failure_is_the_one_serial_hits_first(self) -> None:
        delays = {("a", "head"): 0.3, ("a", "base"): 0.0, ("b", "head"): 0.0, ("b", "base"): 0.0}
        fail = {("a", "head"), ("b", "head")}
        for workers in (1, 4):
            with self.assertRaisesRegex(RuntimeError, "^a head failed$"):
                mod._run_pool(_jobs(delays, fail), workers)


if __name__ == "__main__":
    unittest.main()
