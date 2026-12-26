#!/usr/bin/env python3
"""The spin reading of the bond letter V(2)^3, tested on 14C / 14N (issue #11121, PR #11125).

Preregistration: preregistration.md (P1-P4), committed first. A reading: nothing is wired.
kappa* and literature isospins are comparison columns only.

Model (i): Pauli map bond by bond on isospin sites (A = 14, T3 graph and chain).
Model (ii): spin (x) isospin sites, bond acting on the Pauli-allowed (SU(4)-antisymmetric) pair
space only; A = 2, 3, 4 complete graph, A = 6, 8 T3 graph. mpmath Lanczos with residual bound;
the scipy seed is a seed only.
"""
from __future__ import annotations

import importlib.util
import itertools
import json
import sys
from pathlib import Path

import mpmath as mp
from qou_substrate.witness import atomic_write_json

HERE = Path(__file__).resolve().parent
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(50, mp.mp.dps))


def load(name, rel):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / rel)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


iso = load("iso", "isobar_ground_state_chain/isobar_ground_state_chain_probe.py")
nbv = load("nbv", "nucleus_bond_valence/nucleus_bond_valence_probe.py")
W = json.load(open(iso.EDGE_WITNESS))
row = W["edge"]["V(2)^3 [ruled B]"]
w_flav0, w_flav1 = mp.mpf(row["w_0"]), mp.mpf(row["w_1"])
# spin reading: w_spin(S) = w_flav(T = S); Pauli s-wave: T=0 <-> S=1, T=1 <-> S=0
wp0, wp1 = w_flav1, w_flav0          # weight of channel (S=1,T=0), (S=0,T=1)
E0 = mp.mpf(W["E0_MeV"]["ruled_2026_09_05"])
kstar = mp.mpf(W["comparison_only"]["kappa_star_MeV"])
checks = []


def chk(name, ok, detail=""):
    checks.append([name, bool(ok), detail])
    print(("PASS " if ok else "FAIL ") + name + (": " + detail if detail else ""), flush=True)


def graph(A):
    return nbv.construct("T3", A)  # complete for A <= 4


# ---------------------------------------------------------------- model (i)
def iso_ground_T(A, edges):
    """Lowest state of sum T_a.T_b (antiferro) in each T_z >= 0 sector: (T_z, T, lambda)."""
    out = {}
    half = mp.mpf(A) / 2
    for k in range((A + 1) // 2, A + 1):
        Tz = mp.mpf(k) - half
        n, entries = iso.int_matrix_4H(A, k, edges)
        lam, res, v = iso.lowest_eig_mp(n, entries, "SA")
        out[mp.nstr(Tz, 3)] = {"T": iso.total_T_of(A, k, v), "lambda": lam, "res": res}
    return out


A = 14
res_i = {}
for gname in ("T3", "chain"):
    E = nbv.construct(gname, A)
    sp_ = {}
    for k, Tz in ((7, 0), (8, 1)):
        n, entries = iso.int_matrix_4H(A, k, E)
        lam, r, v = iso.lowest_eig_mp(n, entries, "SA")
        sp_[Tz] = {"lambda": lam, "T": iso.total_T_of(A, k, v), "res": r}
    gap = sp_[1]["lambda"] - sp_[0]["lambda"]
    dw = wp0 - wp1
    res_i[gname] = {"T_14N": mp.nstr(sp_[0]["T"], 10), "T_14C": mp.nstr(sp_[1]["T"], 10),
                    "gap_T1_T0": mp.nstr(gap, 20),
                    "kappa_eff_MeV": mp.nstr(E0 * dw * gap / 2, 8),
                    "kappa_eff_over_kappa_star_comparison": mp.nstr(E0 * dw * gap / 2 / kstar, 6),
                    "max_res": mp.nstr(max(s["res"] for s in sp_.values()), 4)}
    print("model (i)", gname, res_i[gname], flush=True)
tol = mp.mpf(10) ** -20
chk("P1 14N T = 0 and 14C T = 1 on T3 and chain (model i)",
    all(abs(mp.mpf(res_i[g]["T_14N"])) < mp.mpf(10) ** -8 and abs(mp.mpf(res_i[g]["T_14C"]) - 1) < mp.mpf(10) ** -8
        for g in res_i))
ke = mp.mpf(res_i["T3"]["kappa_eff_MeV"])
chk("P2 0.004 < kappa_eff(T3) < 0.007 MeV, below 1 % of kappa*",
    mp.mpf("0.004") < ke < mp.mpf("0.007") and ke / kstar < mp.mpf("0.01"), mp.nstr(ke, 6))


# ---------------------------------------------------------------- model (ii)
# site code c = 2*s + t, s = spin bit (0 up), t = isospin bit (0 up = proton)
def sswap(x, a, b):
    x = list(x)
    sa, ta = divmod(x[a], 2)
    sb, tb = divmod(x[b], 2)
    x[a], x[b] = 2 * sb + ta, 2 * sa + tb
    return tuple(x)


def tswap(x, a, b):
    x = list(x)
    sa, ta = divmod(x[a], 2)
    sb, tb = divmod(x[b], 2)
    x[a], x[b] = 2 * sa + tb, 2 * sb + ta
    return tuple(x)


def fswap(x, a, b):
    x = list(x)
    x[a], x[b] = x[b], x[a]
    return tuple(x)


def sector(A, ks, kt):
    sts = [x for x in itertools.product(range(4), repeat=A)
           if sum(1 for c in x if c // 2 == 0) == ks and sum(1 for c in x if c % 2 == 0) == kt]
    return sts, {x: i for i, x in enumerate(sts)}


def bond_entries(A, ks, kt, edges, scale=4):
    """scale * H, H = sum_bonds -[(wp0+wp1)(1 - P_sP_t) + (wp0-wp1)(P_s - P_t)]/4."""
    sts, idx = sector(A, ks, kt)
    acc = {}
    sp_ = (wp0 + wp1) / 4 * scale
    sm = (wp0 - wp1) / 4 * scale
    for r, x in enumerate(sts):
        for a, b in edges:
            for y, c in ((x, -sp_), (fswap(x, a, b), sp_), (sswap(x, a, b), -sm), (tswap(x, a, b), sm)):
                key = (r, idx[y])
                acc[key] = acc.get(key, 0) + c
    return sts, idx, [(r, c, v) for (r, c), v in acc.items() if v != 0]


def casimir_expect(sts, idx, vec, A, which):
    sw = tswap if which == "t" else sswap
    tot = mp.mpf(0)
    for r, x in enumerate(sts):
        if vec[r] == 0:
            continue
        for a, b in itertools.combinations(range(A), 2):
            tot += vec[r] * vec[idx[sw(x, a, b)]]
    val = mp.mpf(3) * A / 4 + tot - mp.mpf(A) * (A - 1) / 4
    return (-1 + mp.sqrt(1 + 4 * val)) / 2


res_ii = {}
agree = True
p3 = True
for A_ in (2, 3, 4, 6, 8):
    E = graph(A_)
    ks = A_ // 2
    iso_i = iso_ground_T(A_, E)
    res_ii[A_] = {"edges": len(E), "sectors": {}}
    for kt in range((A_ + 1) // 2, A_ + 1):
        Tz = mp.mpf(kt) - mp.mpf(A_) / 2
        sts, idx, ent = bond_entries(A_, ks, kt, E)
        n = len(sts)
        lam, r, v = iso.lowest_eig_mp(n, ent, "SA")
        rows = iso.to_rows(n, ent)
        for _ in range(60):  # run 2: extra restarts until the preregistered 1e-30 residual
            if r < mp.mpf(10) ** -31:
                break
            lam4, r4, v = iso._lanczos_refine(rows, n, v, "SA")
            lam, r = lam4 / 4, r4 / 4
        T = casimir_expect(sts, idx, v, A_, "t")
        S = casimir_expect(sts, idx, v, A_, "s")
        Ti = iso_i[mp.nstr(Tz, 3)]["T"]
        res_ii[A_]["sectors"][mp.nstr(Tz, 3)] = {"dim": n, "E_ground": mp.nstr(lam, 20), "T": mp.nstr(T, 12),
                                                 "S": mp.nstr(S, 12), "res": mp.nstr(r, 4),
                                                 "model_i_T": mp.nstr(Ti, 12)}
        p3 &= abs(T - abs(Tz)) < tol and r < mp.mpf(10) ** -30
        agree &= abs(T - Ti) < mp.mpf(10) ** -8
        print("model (ii)", A_, mp.nstr(Tz, 3), res_ii[A_]["sectors"][mp.nstr(Tz, 3)], flush=True)
d = res_ii[2]["sectors"]["0.0"]
chk("P3 ground of every T_z sector has T = |T_z| (A = 2,3,4,6,8), and 2H is S = 1, T = 0",
    p3 and abs(mp.mpf(d["S"]) - 1) < tol and abs(mp.mpf(d["T"])) < tol)
chk("P4 models (i) and (ii) agree on ground T in every computed sector", agree)

out = {"weights": {"w_flav_T0": mp.nstr(w_flav0, 20), "w_flav_T1": mp.nstr(w_flav1, 20),
                   "spin_reading_w_S1_T0": mp.nstr(wp0, 20), "spin_reading_w_S0_T1": mp.nstr(wp1, 20)},
       "E0_MeV": mp.nstr(E0, 15), "kappa_star_comparison_MeV": mp.nstr(kstar, 6),
       "model_i_A14": res_i, "model_ii": {str(k): v for k, v in res_ii.items()},
       "checks": checks}
atomic_write_json(HERE / "spin-reading-14c.result.json", out, indent=1)
print(f"{sum(c[1] for c in checks)}/{len(checks)} checks pass")
