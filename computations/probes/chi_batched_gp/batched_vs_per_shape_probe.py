"""P1 + P3 gate for the batched-GP conversion (beans qou-mtx9, qou-za3q).

For each (n, word) a converted producer uses, compare
  per-shape   [chi_q_via_gp(λ, n, w) for λ]           (old path)
  batched     chi_lambdas_via_gp([λ...], n, w)        (new path)
as exact Python objects, and time both (median of 3). Exact only: the
outputs are integer Laurent coefficients as strings; nothing is rounded.
Preregistration: PREREGISTRATION.md in this directory.
"""
from __future__ import annotations

import json
import statistics
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]

import pyhecke_native as ph  # noqa: E402
from derived_chi_catalogue_matrix_m import _word_for_braid_word_3a  # noqa: E402


def cases():
    for label, Z, N in (("deuteron", 1, 1), ("triton", 1, 2),
                        ("helium-3", 2, 1), ("helium-4", 2, 2)):
        n, w = _word_for_braid_word_3a(Z, N)
        yield label, n, list(w)
    # bridge-factor / catalogue harness test words (n = 3, 4, 6)
    yield "hopf-n3", 3, [(1, 1), (1, 2), (1, 1)]
    yield "mixed-n4", 4, [(1, 1), (1, 2), (1, 3), (-1, 2)]
    yield "probe-n6", 6, [(1, 1), (1, 3), (1, 5), (-1, 2)]


def timed(f, reps=3):
    ts, out = [], None
    for _ in range(reps):
        t0 = time.perf_counter()
        out = f()
        ts.append(time.perf_counter() - t0)
    return out, statistics.median(ts)


def main() -> int:
    rows, ok = [], True
    for label, n, w in cases():
        shapes = [list(p) for p in ph.partitions_of(n)]
        reps = 1 if n >= 12 else 3
        per, t_per = timed(lambda: [ph.chi_q_via_gp(s, n, w) for s in shapes], reps)
        bat, t_bat = timed(lambda: ph.chi_lambdas_via_gp(shapes, n, w), reps)
        eq = per == bat
        ok &= eq
        rows.append({"case": label, "n": n, "word_len": len(w),
                     "shapes": len(shapes), "exact_equal": eq,
                     "per_shape_s": round(t_per, 4), "batched_s": round(t_bat, 4),
                     "speedup": round(t_per / t_bat, 1) if t_bat else None})
        print(f"{label:>10} n={n:>2} |w|={len(w):>3} p={len(shapes):>3}  "
              f"equal={eq}  per-shape {t_per:8.3f}s  batched {t_bat:8.3f}s  "
              f"x{t_per / t_bat if t_bat else float('inf'):.1f}", flush=True)
    (HERE / "batched_vs_per_shape.json").write_text(
        json.dumps({"all_exact_equal": ok, "rows": rows}, indent=2) + "\n")
    print("P1", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
