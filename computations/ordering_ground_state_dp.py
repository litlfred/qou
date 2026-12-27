#!/usr/bin/env python3
"""Exact ground-state nucleon ordering: the global argmin of Phi_nuc (bean qou-jtge).

Phi_nuc of a p/n word o of length A is the bare nucleon-chain functional of
``probes/ground_state_ordering_argmin_sweep.phi_from_ordering``:

    Phi_nuc(o) = sum_{i < A-1} log |c_+ mu_+(i) + c_- mu_-(i)|,

where mu_{+-}(i) are the products of the transfer eigenfactors of strand i
against every strand to its right. All transfer factors are polynomials in
one matrix and commute (``QOU.MassTheory.TransferFactorCommute``), so the
term at position i depends only on the type o[i] and on the COUNTS (a, b) of
protons and neutrons to its right. Write T(t, a, b) for that term.

A word is then a monotone lattice path from (Z, N) to (0, 0): each step
spends one p or one n, and costs T(type, counts left after the step). So
the minimum of Phi_nuc over all C(A, Z) words is a shortest path on the
(Z+1) x (N+1) grid,

    f(0, 0) = 0,
    f(a, b) = min( T(p, a-1, b) + f(a-1, b),  T(n, a, b-1) + f(a, b-1) ),

computed exactly in O(Z N) steps. This is a global argmin, not a local
search. The last strand has no strand to its right, so it contributes no
term (T(t, 0, 0) = 0), matching the sweep.

Tie rule: where the two branches agree to 1e-25, take p. The 23 orderings
the old Rust search left at a Phi_nuc minimum (all A <= 24; 10 of them
have a tie on the path) follow the same rule, so the rule reproduces every
entry that was already a ground state. A tie anywhere on the chosen path is
recorded as ``tied: true``.

Inputs: the proton q0 (``q_at``) under convention D. No measured value
enters; the output is a word. Arithmetic is mpmath at 40 dps.

Usage:
    python3 -u ordering_ground_state_dp.py --check     # DP vs exhaustive, A <= 12
    python3 -u ordering_ground_state_dp.py --rebuild   # rewrite ordering-cache.json
"""
from __future__ import annotations

import argparse
import itertools
import json
import pathlib
import sys
from functools import lru_cache

_HERE = pathlib.Path(__file__).resolve().parent
sys.path[:0] = [str(_HERE), str(_HERE / "probes"), str(_HERE / "substrate")]
import _path_bridge  # noqa: E402,F401
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402

DPS = 60
SOURCE = "phi-nuc-exact-dp"
CACHE_FILE = _HERE / "ordering-cache.json"


def _tie_tol():
    return mp.mpf("1e-25")


@lru_cache(maxsize=1)
def _kernel():
    import ground_state_ordering_argmin_sweep as G
    set_compute_dps(DPS)
    return G.Kernel(50)


def _term(K, t: str, a: int, b: int):
    """T(t, a, b): log-magnitude of strand type t with a p and b n to its right."""
    if a == 0 and b == 0:
        return mp.mpf(0)
    q, qi, c = K.q, K.qi, K.c
    if t == "p":
        mu_p, mu_m = q ** a * c ** b, (-qi) ** a * (-c) ** b
    else:
        mu_p, mu_m = c ** a * qi ** b, (-c) ** a * (-q) ** b
    return mp.log(abs(K.cp * mu_p + K.cm * mu_m))


def phi_nuc(word: list[str]):
    """Phi_nuc of a p/n word by the O(A) count form."""
    K = _kernel()
    a = word.count("p")
    b = len(word) - a
    s = mp.mpf(0)
    for t in word:
        if t == "p":
            a -= 1
        else:
            b -= 1
        s += _term(K, t, a, b)
    return s


def ground_state(Z: int, N: int):
    """Return (word, Phi_nuc minimum, tied) for the global argmin."""
    K = _kernel()
    tie_tol = _tie_tol()
    f = {(0, 0): mp.mpf(0)}
    choice = {}
    tie = {}
    for s in range(1, Z + N + 1):
        for a in range(max(0, s - N), min(Z, s) + 1):
            b = s - a
            cands = []
            if a > 0:
                cands.append((_term(K, "p", a - 1, b) + f[(a - 1, b)], "p"))
            if b > 0:
                cands.append((_term(K, "n", a, b - 1) + f[(a, b - 1)], "n"))
            best = cands[0]
            for c in cands[1:]:
                if c[0] < best[0] - tie_tol:
                    best = c
            f[(a, b)] = best[0]
            choice[(a, b)] = best[1]
            tie[(a, b)] = (len(cands) == 2
                           and abs(cands[0][0] - cands[1][0]) < tie_tol)
    word, tied = [], False
    a, b = Z, N
    while (a, b) != (0, 0):
        t = choice[(a, b)]
        tied |= tie[(a, b)]
        word.append(t)
        a, b = (a - 1, b) if t == "p" else (a, b - 1)
    return word, f[(Z, N)], tied


def ordering(Z: int, N: int) -> list[int]:
    """Ground-state ordering as 0/1 (1 = proton), the cache's encoding."""
    return [1 if t == "p" else 0 for t in ground_state(Z, N)[0]]


def check(max_a: int = 12) -> int:
    """DP minimum equals the exhaustive minimum for every Z + N <= max_a."""
    _kernel()
    tie_tol = _tie_tol()
    n = 0
    for A in range(2, max_a + 1):
        for Z in range(0, A + 1):
            word, val, _ = ground_state(Z, A - Z)
            assert abs(phi_nuc(word) - val) < tie_tol, (Z, A - Z)
            m = min(phi_nuc(["p" if i in s else "n" for i in range(A)])
                    for s in map(set, itertools.combinations(range(A), Z)))
            assert abs(m - val) < tie_tol, (Z, A - Z)
            n += 1
    print(f"check: DP minimum == exhaustive minimum for {n} nuclei, A <= {max_a}")
    return n


def rebuild() -> dict:
    """Rewrite every key of ordering-cache.json with the exact argmin."""
    old = json.loads(CACHE_FILE.read_text())
    new, moved = {}, 0
    for key, e in old.items():
        Z, N = e["Z"], e["N"]
        word, _, tied = ground_state(Z, N)
        o = [1 if t == "p" else 0 for t in word]
        moved += o != e["ordering"]
        new[key] = {"A": Z + N, "N": N, "Z": Z, "ordering": o,
                    "source": SOURCE, "tied": tied}
    with open(CACHE_FILE, "w") as fh:
        json.dump(new, fh, indent=2, sort_keys=True, default=_mpf_strict_json_default)
        fh.write("\n")
    print(f"rebuild: {len(new)} entries, {moved} orderings changed")
    return new


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--check-max-a", type=int, default=12)
    ap.add_argument("--rebuild", action="store_true")
    args = ap.parse_args()
    if args.check or not args.rebuild:
        check(args.check_max_a)
    if args.rebuild:
        rebuild()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
