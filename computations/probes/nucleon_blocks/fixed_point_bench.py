#!/usr/bin/env python3
"""fixed_point_bench.py: the fixed-point word engine against the mpf engine (bean qou-brng).

Reading 3 at q0 needs dg[T] = (x K)_TT on every two-row S^lambda. The mpf engine (sparse_word_gt) spends its
time in mpmath scalar arithmetic. sparse_word_gt_fixed does the same sparse products on Python ints scaled by
2^B, with an a-priori error bound. Checks:
  FX1  every lambda: |dg_fixed - dg_mpf| <= err_bound + mpf tolerance  (A = 4 and A = 5 bond words)
  FX2  error bound below the reading-3 tolerance 10^-(dps-12)
  FX3  A = 5 batch of 12 words sharing a core: prefix_word_diagonals_fixed_many gives the same integers as
       word-by-word calls; reports the batch time per word over all lambda
Reports the per-word speedup over all two-row lambda. Nothing fitted; AME not read.
"""
from __future__ import annotations
import json, sys, time
from pathlib import Path
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.precision import f64_repr_strings  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
set_compute_dps(40)  # raise precision before any mpf is built
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import nucleon_blocks as nb  # noqa: E402

WORDS = {4: [1, 4, 2, 5, 5, 7, 8, 1, 7], 5: [1, 4, 2, 5, 5, 7, 8, 10, 11, 12, 9]}


def V(s):
    return [(s, False), (s + 1, True)]


def two_row(n):
    return [(n - k, k) for k in range(n // 2 + 1)]


def run(A):
    N = 3 * A
    F = nb.field("q0")
    pw = [nb.letters(F, V(0) * 3)] * A
    K = nb.letters(F, [lt for s in WORDS[A] for lt in V(s)])
    t_mpf = t_fix = 0.0
    worst, bound = mp.mpf(0), mp.mpf(0)
    for lam in two_row(N):
        lam2 = (tuple(lam) + (0,))[:2]
        blk, P = nb.prefix_columns_from_blocks(F, lam2, A, pw)
        nb.gt_basis(lam2)
        for g in range(N - 1):  # build the shared generator columns outside both timings
            nb._GTC.setdefault((F.name, lam2, g), nb.gt_generator_columns(F, lam2, g))
        t = time.time()
        Kc = nb.sparse_word_gt(F, lam2, K)
        dg = [mp.fsum(P[j].get(T, 0) * v for j, v in Kc[T].items()) for T in range(len(P))]
        t_mpf += time.time() - t
        t = time.time()
        dgf, err = nb.prefix_word_diagonal_fixed(F, lam2, P, K)
        t_fix += time.time() - t
        worst = max(worst, max(abs(a - b) for a, b in zip(dg, dgf)))
        bound = max(bound, err)
    return {"A": A, "word": "".join(f"V{s}" for s in WORDS[A]), "mpf_s": round(t_mpf, 2),
            "fixed_s": round(t_fix, 2), "speedup": round(t_mpf / t_fix, 1),
            "max_diff": mp.nstr(worst, 3), "fixed_err_bound": mp.nstr(bound, 3)}, worst, bound, F


def batch5():
    import itertools
    A, N = 5, 15
    F = nb.field("q0")
    pw = [nb.letters(F, V(0) * 3)] * A
    core = [1, 4, 2, 5, 5, 7, 8, 10]
    words = [core + list(e) for e in itertools.product((10, 11, 12), repeat=3)][:12]
    Ks = [nb.letters(F, [lt for s in w for lt in V(s)]) for w in words]
    t_one = t_many = 0.0
    same = True
    for lam in two_row(N):
        lam2 = (tuple(lam) + (0,))[:2]
        blk, P = nb.prefix_columns_from_blocks(F, lam2, A, pw)
        for g in range(N - 1):
            nb._GTC.setdefault((F.name, lam2, g), nb.gt_generator_columns(F, lam2, g))
        t = time.time()
        one = [nb.prefix_word_diagonal_fixed(F, lam2, P, K) for K in Ks]
        t_one += time.time() - t
        t = time.time()
        many = nb.prefix_word_diagonals_fixed_many(F, lam2, P, Ks)
        t_many += time.time() - t
        same &= all(a[0] == b[0] for a, b in zip(one, many))
    return {"A": 5, "words": len(words), "single_per_word_s": round(t_one / len(words), 2),
            "batch_per_word_s": round(t_many / len(words), 2), "FX3": same}


def main():
    out, ok = [], True
    for A in (4, 5):
        r, worst, bound, F = run(A)
        fx1 = worst <= bound + F.tol
        fx2 = bound < F.tol
        r["FX1"], r["FX2"] = fx1, fx2
        ok &= fx1 and fx2
        print(json.dumps(r, default=_mpf_json_default), flush=True)
        out.append(r)
    r = batch5()
    ok &= r["FX3"]
    print(json.dumps(r, default=_mpf_json_default), flush=True)
    out.append(r)
    (HERE / "fixed-point-bench.witness.json").write_text(json.dumps(
        q0_stamped(f64_repr_strings({"scriptFile": "computations/probes/nucleon_blocks/fixed_point_bench.py", "B_bits": 256, "runs": out,
         "all_pass": ok}), "proton"), indent=1, default=_mpf_json_default) + "\n")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
