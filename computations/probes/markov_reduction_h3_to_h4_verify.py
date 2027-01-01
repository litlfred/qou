"""Preflight verification: the H_4(q) Markov trace extends H_3 via the
Ind_{H3}^{H4} Markov reduction.

Motivation
----------
`QOU.Machinery.MarkovTraceOnHecke` (Lean) realizes the Markov trace concretely
for H_3(q) — sorry-free (M1) linearity, (M2) cyclicity, (M3) reduction — and
its "Extending past H_3" scope note lists the two ingredients any H_4+ Lean
formalization needs: (1) the H_4 NF basis + multiplication table, and (2) the
Ind_{H3}^{H4} Markov stabilization.  This script gives the honest compute
preflight for ingredient (2), *before* any Lean is written (per AGENTS.md
§"Formalize-first probe discipline" + the anti-laundering rule: verify the
identity symbolically/numerically first, do not hand-write an unverified
table).

What is checked
---------------
Using the SAME verified seminormal (Hoefsmit) machinery as the production
`computations/alpha/alpha_k_jones_markov_h4.py`:

  tr_M^{H_n}(beta) = sum_{lambda |- n} y_lambda * chi^lambda(beta),

with the weights y_lambda SOLVED from the n Markov-property constraints
(tr(1)=1, tr(sigma-words)=z^k, z = 1/(sqrt q + 1/sqrt q)) — the same fit the
H_3 production template uses.  Then, on H_3 words in <sigma_0, sigma_1> that
are DELIBERATELY NOT among the 5 constraint words (an over-determination
test), it verifies

  (M3-Ind)  tr_M^{H4}(x . sigma_2) = z * tr_M^{H3}(x)     [Markov reduction]
  (restr.)  tr_M^{H4}(x)           = tr_M^{H3}(x)         [trace restricts]

Both hold to float64 precision (~1e-9), matching the "randomized" numerical
cross-check tier the H_3 Lean file documents against `gram.py`.  This is
evidence, NOT a symbolic-exact proof: a Lean-grade H_4 formalization still
needs the GB-NF Fin-24 table (ingredient 1) built from the same verified
source and a cyclicity proof over Q(z,h).

Two caveats added 2026-08-22 (bean `qou-ze9n`), neither of which changes the
verdict above:

* **This file is convention C.** `z = 1/(sqrt q + 1/sqrt q)` is
  `sqrt(q)/(q+1)` = 0.4993203342; the canonical convention since the
  2026-08-15 ruling is D, `q**3/(q**2+1)` = 0.6126880371 — a 23 % difference.
  The conclusion nonetheless survives the swap: `z` is an *input* to the
  weight solve here, not an output, so the Ocneanu trace is a one-parameter
  family and the reduction holds for both. Measured in
  `markov_reduction_h3_to_h4_conventions.py`, which re-runs this same
  over-determination test at 50 dps under both, with worst residuals ~1e-51
  against a 1e-30 tolerance.
* **The float64 here was never necessary.** `BlockCache` and
  `build_seminormal_matrices_cached` accept and return `mpf`; the companion
  probe uses them at 50 dps. This file is left in float64 as the historical
  record of what the Lean docstring cites; new work should use the companion.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
# Bootstrap fixed 2026-08-22 (qou-ze9n): as committed this probe did NOT run.
# `.../pyhecke/python/pyhecke` is the package directory, but the qou-mass shim
# does `from pyhecke.syt_prefix_cache import *`, which needs its PARENT; and
# `q_parameter` imports `qou_substrate.constants`, whose path was missing
# entirely. Neither package is installable (both 404 on PyPI per AGENTS.md), so
# the omission was fatal rather than merely fragile in a clean checkout.
sys.path[:0] = [
    str(_ROOT / "computations"),
    str(_ROOT / "computations" / "substrate"),
    str(_ROOT / "computations" / "hecke"),
    str(_ROOT / "qou-mass" / "src" / "qou_mass" / "_internal"),
    str(_ROOT / "tools" / "pyhecke" / "python"),
    str(_ROOT / "tools" / "qou-substrate" / "python"),
]

import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from hecke_characters import build_seminormal_matrices_mp  # noqa: E402
from q_parameter import q_at  # noqa: E402

q = q_at(DPS)
h = q - mp.mpf(1) / q
# Markov parameter z = 1/(√q + 1/√q) (historical convention-C input parameter
# documented in header caveat; evaluated at 85-dps mpmath).
z = mp.mpf(1) / (mp.sqrt(q) + mp.mpf(1) / mp.sqrt(q))
TOL = mp.mpf("1e-60")


def partitions_of(n):
    def gen(m, mx):
        if m == 0:
            yield ()
            return
        for k in range(min(m, mx), 0, -1):
            for rest in gen(m - k, k):
                yield (k,) + rest
    return list(gen(n, n))


def _trace_mp(M: mp.matrix) -> mp.mpf:
    return mp.fsum(M[i, i] for i in range(M.rows))


def chi(shape_sigmas, word) -> mp.mpf:
    """chi_lambda(word): character of a braid word in the 85-dps seminormal rep.
    word is a list of (generator_index, +-1); sigma^{-1} = sigma - h*I."""
    d = shape_sigmas[0].rows
    I = mp.eye(d)
    M = mp.eye(d)
    for (g, s) in word:
        A = shape_sigmas[g] if s == 1 else (shape_sigmas[g] - h * I)
        M = M * A
    return _trace_mp(M)


# Markov-property constraints (tr_M(sigma-word) = z^k) that pin the n weights.
_CONSTRAINTS = {
    3: ([[], [(0, 1)], [(0, 1), (1, 1)]],
        [mp.mpf(1), z, z ** 2]),
    4: ([[], [(0, 1)], [(0, 1), (1, 1)], [(0, 1), (2, 1)], [(0, 1), (1, 1), (2, 1)]],
        [mp.mpf(1), z, z ** 2, z ** 2, z ** 3]),
}


def build_Hn(n):
    shapes = partitions_of(n)
    data = {}
    for shp in shapes:
        sig, _, _ = build_seminormal_matrices_mp(shp, q)
        data[shp] = list(sig)
    words, b = _CONSTRAINTS[n]
    A = mp.matrix([[chi(data[shp], w) for shp in shapes] for w in words])
    y_vec = mp.lu_solve(A, mp.matrix(b))
    return shapes, data, {shp: y_vec[i] for i, shp in enumerate(shapes)}


def main() -> int:
    H3 = build_Hn(3)
    H4 = build_Hn(4)
    tr3 = lambda w: mp.fsum(H3[2][s] * chi(H3[1][s], w) for s in H3[0])
    tr4 = lambda w: mp.fsum(H4[2][s] * chi(H4[1][s], w) for s in H4[0])

    print(f"q_0 = {float(q):.10f}   h = {float(h):.10f}   z = 1/(sqrt q + 1/sqrt q) = {float(z):.10f}")
    print(f"norm  tr3(1)={float(tr3([])):.10f}  tr4(1)={float(tr4([])):.10f}   (expect 1)")
    print(f"      tr3(s0)={float(tr3([(0,1)])):.10f}  tr4(s0)={float(tr4([(0,1)])):.10f}  (expect z={float(z):.10f})")
    print()

    # H_3 words (in sigma_0, sigma_1) that are NOT constraint words.
    tests = {
        "s0^2":        [(0, 1), (0, 1)],
        "s1^2":        [(1, 1), (1, 1)],
        "s0 s1 s0":    [(0, 1), (1, 1), (0, 1)],
        "s1 s0 s1":    [(1, 1), (0, 1), (1, 1)],
        "s0^2 s1":     [(0, 1), (0, 1), (1, 1)],
        "s0 s1^2":     [(0, 1), (1, 1), (1, 1)],
        "s0 s1 s0 s1": [(0, 1), (1, 1), (0, 1), (1, 1)],
        "s0^-1 s1":    [(0, -1), (1, 1)],
        "s0 s1 s0^2":  [(0, 1), (1, 1), (0, 1), (0, 1)],
    }
    hdr = f"{'x (in H3)':<13}{'tr3(x)':>13}{'tr4(x)':>13}{'tr4(x.s2)':>13}{'z*tr3(x)':>13}  red restr"
    print(hdr)
    red_ok = restr_ok = True
    for name, x in tests.items():
        t3, t4, t4s = tr3(x), tr4(x), tr4(x + [(2, 1)])
        r = abs(t4s - z * t3) < TOL
        s = abs(t4 - t3) < TOL
        red_ok &= r
        restr_ok &= s
        print(f"{name:<13}{float(t3):>13.8f}{float(t4):>13.8f}{float(t4s):>13.8f}{float(z * t3):>13.8f}  "
              f"{'OK' if r else 'FAIL':>3} {'OK' if s else 'FAIL':>5}")

    print()
    print(f"(M3-Ind)  tr4(x.s2) = z*tr3(x) : {'ALL PASS' if red_ok else 'FAIL'}")
    print(f"(restr.)  tr4(x)     = tr3(x)  : {'ALL PASS' if restr_ok else 'FAIL'}")
    ok = red_ok and restr_ok
    print(f"OVERALL: {'PASS — H4 Markov trace extends H3 via the Ind reduction' if ok else 'FAIL'}")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
