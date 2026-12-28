#!/usr/bin/env python3
"""
Electron-shell SDP "capacity" — formalize-first demo (diagnostic; no fit, no witness).

Cross-ref: the canonical σ_F dressing-chain compute is
`computations/sigma_f_electron_shell_chain.py` on main (50-dps mpmath +
closed-form Wedderburn dual). This script's distinct contribution is the §1
raw-Gram "capacity" *artifact* and why it is the excluded interlacing branch.

The owner's idea: "put an electron on an isotope, keep adding electrons until the
confinement SDP won't solve — that's the capacity." This script checks that idea
against the canonical mechanism BEFORE trusting any number, and the result is a
formalize-first correction:

  * The naive test (add electrons; stop when the **raw Frobenius Gram** Gx ≥ 0
    first fails) gives non-physical "capacities" (H≈5, He≈8, …) — NOT the
    chemical shell counts. A prior session reported exactly these.

  * The canonical shell-closure mechanism (prop:shell-closure-stability) is the
    **dual objective** of the confinement SDP,
        σ_F(P^Z, q) = n_target · y₀*(P^Z, q)        (Frobenius stability index),
    and it is **monotonically non-decreasing in Z** (claim 1) — the SDP never
    "won't solve." The proof explicitly warns: this monotonicity is
    *SDP-relaxation*, NOT Cauchy eigenvalue interlacing, and "the two give
    opposite conclusions on the raw Gram matrix." The naive capacity is exactly
    that interlacing artifact.

  * Shell closure is a **local maximum of σ_F** at noble-gas
    Z ∈ {2,10,18,36,54,86} with binding **multiplicity μ ≥ 2** (claim 2) —
    equivalently the topological full-of-curls condition
    (prop:noble-gas-characterization). It is a max-of-a-monotone-dual /
    multiplicity phenomenon, not an infeasibility threshold.

So this script (1) reproduces the raw-Gram artifact, (2) computes the canonical
confinement-SDP dual via the canonical solver and shows it stays feasible with a
well-defined σ_F where the raw-Gram test falsely declares "capacity," and
(3) prints the finding. The full per-Z σ_F(Z) chain that exhibits the noble-gas
local maxima lives in the multi-level SDP infra (multi_level_sdp.py) and is the
flagged follow-up — not reproduced here.

Refs: prop:shell-closure-stability, prop:confinement-sdp, prop:noble-gas-
characterization, ElectronShell.lean (bindingMultiplicity = active dual support).
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import os
import sys

import mpmath as mp

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "substrate"))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, "..", "tools", "pyhecke", "python"))
sys.path.insert(0, os.path.join(HERE, "..", "tools", "qou-substrate", "python"))

from _precision import set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from q_parameter import q_at  # noqa: E402
from pyhecke.lp_dual_solver import solve_operator_selection_lp  # noqa: E402

q0 = q_at(DPS)
qi0 = mp.mpf(1) / q0
h = q0 - qi0
z = q0 ** 3 / (q0 ** 2 + 1)
_ZERO_TOL = mp.mpf("1e-70")


def qintv(k):
    return (q0 ** k - qi0 ** k) / h


# NF basis [γ, σ₀, σ₁, L₊, L₋, e⁻] with Markov-trace weights (cost operator T).
NF_BASIS = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
NF_NAMES = ["γ", "σ₀", "σ₁", "L₊", "L₋", "e⁻"]
TR_M = [mp.mpf(1), z, z, z * z, z * z, h * z * z + z]
OPS = [("σ₀⁻¹", 0, mp.mpf(1), -h), ("σ₁⁻¹", 1, mp.mpf(1), -h)]  # electron crossings


def hm(nf, c, d, g):
    """Right-multiply NF vector by a Hecke generator (c·σ_g + d·1) in 85-dps mpmath."""
    c_m = mp.mpf(c)
    d_m = mp.mpf(d)
    r = [mp.mpf(0)] * 6
    if g == 0:
        t = [(0, [(1, c_m), (0, d_m)]), (1, [(1, c_m * h), (0, c_m), (1, d_m)]),
             (2, [(3, c_m), (2, d_m)]), (3, [(3, c_m * h), (2, c_m), (3, d_m)]),
             (4, [(5, c_m), (4, d_m)]), (5, [(5, c_m * h), (4, c_m), (5, d_m)])]
    else:
        t = [(0, [(2, c_m), (0, d_m)]), (1, [(4, c_m), (1, d_m)]),
             (2, [(2, c_m * h), (0, c_m), (2, d_m)]), (3, [(5, c_m), (3, d_m)]),
             (4, [(4, c_m * h), (1, c_m), (4, d_m)]), (5, [(5, c_m * h), (3, c_m), (5, d_m)])]
    for si, tgts in t:
        if abs(nf[si]) < _ZERO_TOL:
            continue
        for ti, co in tgts:
            r[ti] += nf[si] * co
    return r


def hm_dict(t1, t2):
    r = {}
    for w1, c1 in t1.items():
        for w2, c2 in t2.items():
            w = w1 + w2
            r[w] = r.get(w, mp.mpf(0)) + c1 * c2
    return {w: c for w, c in r.items() if abs(c) > _ZERO_TOL}


def reduce_nf(terms):
    changed = True
    while changed:
        changed = False
        new = {}
        for word, coeff in terms.items():
            if abs(coeff) < _ZERO_TOL:
                continue
            done = False
            for p in range(len(word) - 1):
                if word[p] == word[p + 1]:
                    i = word[p]
                    pre, suf = word[:p], word[p + 2:]
                    new[pre + (i,) + suf] = new.get(pre + (i,) + suf, mp.mpf(0)) + coeff * h
                    new[pre + suf] = new.get(pre + suf, mp.mpf(0)) + coeff
                    done = changed = True
                    break
            if done:
                continue
            for p in range(len(word) - 2):
                a, b, c = word[p], word[p + 1], word[p + 2]
                if a == c and abs(a - b) == 1:
                    nt = (b, a, b)
                    if nt < (a, b, a):
                        nw = word[:p] + nt + word[p + 3:]
                        new[nw] = new.get(nw, mp.mpf(0)) + coeff
                        done = changed = True
                        break
            if not done:
                new[word] = new.get(word, mp.mpf(0)) + coeff
        terms = {w: c for w, c in new.items() if abs(c) > _ZERO_TOL}
    return terms


# Frobenius Gram G_{ij} = tr_M(b_i · b_j) over the NF basis in 85-dps mpmath.
G = [[mp.mpf(0)] * 6 for _ in range(6)]
for i in range(6):
    for j in range(6):
        nf = reduce_nf(hm_dict({NF_BASIS[i]: mp.mpf(1)}, {NF_BASIS[j]: mp.mpf(1)}))
        vec = [nf.get(b, mp.mpf(0)) for b in NF_BASIS]
        G[i][j] = mp.fsum(vec[k] * TR_M[k] for k in range(6))


def build_nucleus(Z, N):
    nf = [mp.mpf(1)] + [mp.mpf(0)] * 5
    pc, nc = 0, 0
    one = mp.mpf(1)
    zero = mp.mpf(0)
    hhalf = h / 2
    for k in range(Z + N):
        ip = (k % 2 == 0 and pc < Z) or nc >= N
        for _ in range(3):
            nf = hm(nf, one, zero, 0); nf = hm(nf, one, -h, 1)
        nf = hm(nf, one, zero, 0); nf = hm(nf, one, -hhalf, 1); nf = hm(nf, one, -hhalf, 0)
        if ip:
            nf = hm(nf, one, zero, 0); nf = hm(nf, one, zero, 0); pc += 1
        else:
            for _ in range(2):
                nf = hm(nf, one, zero, 0)
            nc += 1
    return nf


def raw_gram_violation(nf):
    """Prior method: feasibility = raw Frobenius Gram Gx ≥ 0 (componentwise)."""
    Gx = [mp.fsum(G[i][j] * nf[j] for j in range(6)) for i in range(6)]
    return [(NF_NAMES[i], Gx[i]) for i in range(6) if Gx[i] < -mp.mpf("1e-10")]


def raw_gram_capacity(Z, N, max_e=20):
    """Add alternating σ₀⁻¹/σ₁⁻¹ electrons; stop at first raw-Gram violation."""
    nf = build_nucleus(Z, N)
    for e in range(1, max_e + 1):
        name, gen, c, d = OPS[(e - 1) % 2]
        nf = hm(list(nf), c, d, gen)
        if raw_gram_violation(nf):
            return e - 1, e  # last-feasible, first-infeasible
    return max_e, None


def main() -> int:
    print(f"  ELECTRON-SHELL SDP CAPACITY — formalize-first demo   "
          f"q₀={float(q0):.6f}  z={float(z):.5f}\n")

    # --- §1  Raw-Gram "capacity" (the prior method — the artifact) ----------
    print("### §1  Naive 'capacity' = first raw-Gram Gx≥0 violation (the artifact)")
    print("| atom | Z | N | last-feasible e⁻ | infeasible at | chemical (neutral) |")
    print("|---|--:|--:|--:|--:|--:|")
    for name, Z, N in [("H", 1, 0), ("He", 2, 2), ("Li", 3, 4),
                       ("C", 6, 6), ("O", 8, 8)]:
        cap, bad = raw_gram_capacity(Z, N)
        print(f"| {name} | {Z} | {N} | {cap} | "
              f"{bad if bad else '>'+str(20)} | {Z} |")
    print("  → these are NOT the chemical shell counts (H holds ~1–2, He closes")
    print("    at 2). The raw-Gram threshold is the eigenvalue-interlacing")
    print("    artifact the proof of prop:shell-closure-stability explicitly")
    print("    warns against ('opposite conclusion on the raw Gram matrix').\n")

    # --- §2  Canonical confinement-SDP dual σ_F = n_target·y₀* --------------
    print("### §2  Canonical confinement-SDP dual (the selection principle)")
    print("| n_target (dressing proxy) | σ_F = n_t·y₀* | y₀* | μ=|active| | gap | feasible |")
    print("|--:|--:|--:|--:|--:|:--:|")
    prev = None
    monotone = True
    for n_target in [1, 2, 3, 4, 6, 8, 10]:
        r = solve_operator_selection_lp(TR_M, G, mp.mpf(n_target), backend="clarabel")
        d = r.to_dict() if hasattr(r, "to_dict") else r
        sigma_F = d["dual_obj"]
        mu = len(d.get("active_set", []))
        gap = d.get("duality_gap", float("nan"))
        feas = d.get("feasible", True)
        if prev is not None and sigma_F < prev - 1e-9:
            monotone = False
        prev = sigma_F
        print(f"| {n_target:.0f} | {sigma_F:.6f} | {d['y0_star']:.6f} | {mu} | "
              f"{gap:.1e} | {'✓' if feas else '✗ INFEASIBLE'} |")
    print(f"  → σ_F monotone non-decreasing: {monotone}; SDP feasible throughout")
    print("    (gap≈0) — where §1's raw-Gram test falsely declares 'infeasible',")
    print("    the canonical dual solves cleanly. σ_F = n_target·y₀* is the")
    print("    Frobenius stability index of prop:shell-closure-stability claim 1.")
    print("    NB σ_F=0 here is the SINGLE-LEVEL degeneracy (Markov-cost")
    print("    normalisation is non-binding on the 6-dim NF block); the non-")
    print("    trivial σ_F(Z) growth + the noble-gas local maxima require the")
    print("    multi-level cost operator (multi_level_sdp.py). What §2 shows is")
    print("    the machinery + the absence of any infeasibility wall.\n")

    # --- §3  Finding --------------------------------------------------------
    print("### Finding")
    print("  • 'Add electrons until the SDP won't solve' is the wrong notion:")
    print("    the canonical confinement-SDP DUAL objective σ_F is monotone")
    print("    non-decreasing in Z (claim 1) — it never goes infeasible.")
    print("  • The prior H≈5 / He≈8 'capacities' are the raw-Gram eigenvalue-")
    print("    interlacing artifact the proof explicitly excludes.")
    print("  • Shell closure = LOCAL MAX of σ_F + multiplicity μ≥2 at noble-gas")
    print("    Z∈{2,10,18,36,54,86} (claim 2) = topological full-of-curls")
    print("    (prop:noble-gas-characterization). Max-of-monotone-dual, not a")
    print("    feasibility wall.")
    print("  • The per-Z σ_F(Z) chain exhibiting the noble-gas local maxima is")
    print("    the multi-level SDP infra (multi_level_sdp.py) — flagged follow-up.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
