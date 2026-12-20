#!/usr/bin/env python3
"""Proton labellings for the alpha-decay step (see PREREGISTRATION.md, committed before this file).

Arms P (production), A (quartet core + neutron skin), B (exact shell average), B2 (six-orientation
average, comparison). Only the proton sites change; weights, caps, Coulomb and shell term are production's.
mpmath (dps from _precision) and exact Fractions for the shell-average probabilities; no float64 arithmetic.
"""
from __future__ import annotations

import collections
import itertools
import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations/probes/alpha_q_structure"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import tetrahedral_3d_simplicial_binding as T  # noqa: E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
import diagnose as D  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

mpf = mp.mpf
MT = json.loads((ROOT / "computations/mass-table-comprehensive.witness.json").read_text(), parse_float=str)
M_P = mpf(MT["data"]["summary"]["m_p_pred_MeV"])
Q = q_at(mp.mp.dps)
EV = T.TetrahedralSimplicialEvaluator(Q, mpf(str(M_E_MEV)), M_P, max_a=430)
SH = ShellTerm(M_P, Q)
B_LIKE = EV.b_pair_mev * EV.w_like_ratio
W_FACE = EV.b_pair_mev * EV.rho_q1
W_TET = EV.b_pair_mev * EV.rho_q1 ** 2
CLASSES = [(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)]


def pts_for(A):
    return EV._fcc_pts[:A]


def shell_key(p):
    return (2 * p[0] - 1) ** 2 + (2 * p[1] - 1) ** 2 + (2 * p[2] - 1) ** 2


def cls(p):
    return (p[0] % 2, p[1] % 2, p[2] % 2)


def label_pair(A, z, pair):
    pts = pts_for(A)
    pref = [i for i in range(A) if cls(pts[i]) in pair]
    rest = [i for i in range(A) if cls(pts[i]) not in pair]
    chosen = pref[:z] if z <= len(pref) else pref + rest[: z - len(pref)]
    is_p = [False] * A
    for i in chosen:
        is_p[i] = True
    return is_p


def label_P(A, z):
    return label_pair(A, z, (CLASSES[0], CLASSES[1]))


def label_A(A, z):
    pts = pts_for(A)
    core = list(range(min(A, 2 * z)))
    pc = [i for i in core if cls(pts[i]) in (CLASSES[0], CLASSES[1])]
    nc = [i for i in core if cls(pts[i]) not in (CLASSES[0], CLASSES[1])]
    chosen = pc[:z] if z <= len(pc) else pc + nc[: z - len(pc)]
    is_p = [False] * A
    for i in chosen:
        is_p[i] = True
    return is_p


def strong_of(comp, is_p):
    e = mp.fsum(EV.b_pair_mev if is_p[u] != is_p[v] else B_LIKE for u, v, _c in comp["edge_caps"])
    f = mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    t = mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    h = mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return e / 2 + W_FACE * f + W_TET * t + EV.w_hinge * h


def ff(n, r):
    out = 1
    for i in range(r):
        out *= n - i
    return out


def strong_shell_avg(A, comp, is_p_P):
    """Exact expectation over uniform placements of arm P's per-shell proton counts inside each shell.

    The probability of a cell's label pattern depends only on which shells its vertices lie in, so
    each cell is reduced to a key of shell indices and the exact Fraction is memoised per key."""
    pts = pts_for(A)
    sk = [shell_key(p) for p in pts]
    m = collections.Counter(sk)
    k = collections.Counter(sk[i] for i in range(A) if is_p_P[i])
    pat_memo = {}

    def prob(shells, labels):
        cnt = collections.defaultdict(lambda: [0, 0])
        for s_, lab in zip(shells, labels):
            cnt[s_][0 if lab else 1] += 1
        key = tuple(sorted((s_, a, b) for s_, (a, b) in cnt.items()))
        pr = pat_memo.get(key)
        if pr is None:
            pr = Fraction(1)
            for s_, a, b in key:
                pr *= Fraction(ff(k[s_], a) * ff(m[s_] - k[s_], b), ff(m[s_], a + b))
            pat_memo[key] = pr
        return pr

    cell_memo = {}

    def p_count(verts, want):
        shells = tuple(sorted(sk[v] for v in verts))
        key = (shells, want)
        r = cell_memo.get(key)
        if r is None:
            r = Fraction(0)
            for labels in itertools.product((True, False), repeat=len(shells)):
                if sum(labels) in want:
                    r += prob(shells, labels)
            cell_memo[key] = r
        return r

    def hinge_p(t1, t2):
        shared = sorted(set(t1) & set(t2))
        o1 = sorted(set(t1) - set(shared))
        o2 = sorted(set(t2) - set(shared))
        sh = tuple(sorted(sk[v] for v in shared))
        a1 = tuple(sorted(sk[v] for v in o1))
        a2 = tuple(sorted(sk[v] for v in o2))
        key = ("h", sh, tuple(sorted((a1, a2))))
        r = cell_memo.get(key)
        if r is None:
            shells = sh + a1 + a2
            ns, n1 = len(sh), len(a1)
            r = Fraction(0)
            for labels in itertools.product((True, False), repeat=len(shells)):
                c0 = sum(labels[:ns])
                if c0 + sum(labels[ns:ns + n1]) == 2 and c0 + sum(labels[ns + n1:]) == 2:
                    r += prob(shells, labels)
            cell_memo[key] = r
        return r

    def mpq(fr):
        return mpf(fr.numerator) / fr.denominator

    e = mp.fsum(EV.b_pair_mev * mpq(pm) + B_LIKE * (1 - mpq(pm))
                for u, v, _c in comp["edge_caps"] for pm in [p_count((u, v), (1,))])
    f = mp.fsum(c * mpq(p_count((i, j, kk), (1, 2))) for i, j, kk, c in comp["tri_caps"])
    t = mp.fsum(c * mpq(p_count((i, j, kk, mm), (2,))) for i, j, kk, mm, c in comp["tet_caps"])
    h = mp.fsum(c * mpq(hinge_p(t1, t2)) for _u, _v, t1, t2, c in comp["hinge_caps"])
    return e / 2 + W_FACE * f + W_TET * t + EV.w_hinge * h


SHELL_ROW = {(r["Z"], r["N"]): (mpf(r["B_shell_MeV"]) if r.get("B_shell_MeV") else mpf(0))
             for r in MT["data"]["rows"] if r.get("B_pred_MeV") is not None}
EC_CACHE = {}


def binding(Z, N, strong, own_shell=False):
    """Amendment 1: production shell term from the row; own_shell=True recomputes it on this pre-shell B."""
    if (Z, N) not in EC_CACHE:
        EC_CACHE[(Z, N)] = mpf(coulomb_energy_mev(Z, Z + N))
    B = strong - EC_CACHE[(Z, N)]
    return B + (SH.delta_b(Z, N, B) if own_shell else SHELL_ROW[(Z, N)])


def compute_chunk(i: int, n_chunks: int) -> None:
    BA, est, comp_rows, _qn = D.load()
    keys = sorted(k for k in comp_rows if k in BA and not est[k])[i::n_chunks]
    out = {}
    for n, (Z, N) in enumerate(keys):
        A = Z + N
        z = min(Z, N)
        comp = EV.complex_for_a(A)
        isP = label_P(A, z)
        row = {"P": binding(Z, N, strong_of(comp, isP)),
               "A": binding(Z, N, strong_of(comp, label_A(A, z))),
               "B": binding(Z, N, strong_shell_avg(A, comp, isP))}
        s6 = [strong_of(comp, label_pair(A, z, pr)) for pr in itertools.combinations(CLASSES, 2)]
        row["B2"] = binding(Z, N, mp.fsum(s6) / 6)
        rec = {a: mp.nstr(v, 20) for a, v in row.items()}
        if n % 10 == 0:
            strongs = {"A": strong_of(comp, label_A(A, z)), "B": strong_shell_avg(A, comp, isP), "B2": mp.fsum(s6) / 6}
            rec["own_shell_minus_row"] = {a: mp.nstr(binding(Z, N, st, True) - row[a], 12) for a, st in strongs.items()}
        out[f"{Z},{N}"] = rec
        if n % 100 == 0:
            print("chunk", i, "progress", n, len(keys), flush=True)
    (HERE / f"part-{i}-of-{n_chunks}.json").write_text(json.dumps(out, default=_mpf_strict_json_default) + "\n")


def main() -> int:
    if len(sys.argv) > 1 and sys.argv[1] == "--chunk":
        i, n = map(int, sys.argv[2].split("/"))
        compute_chunk(i, n)
        return 0
    n_chunks = int(sys.argv[2]) if len(sys.argv) > 2 else 4
    BA, est, comp_rows, qn = D.load()
    keys = sorted(k for k in comp_rows if k in BA and not est[k])
    parts = {}
    for i in range(n_chunks):
        parts.update(json.loads((HERE / f"part-{i}-of-{n_chunks}.json").read_text()))
    arms = {a: {} for a in ("P", "A", "B", "B2")}
    gate_max = mpf(0)
    for (Z, N) in keys:
        for a in arms:
            arms[a][(Z, N)] = mpf(parts[f"{Z},{N}"][a])
        gate_max = max(gate_max, abs(arms["P"][(Z, N)] - mpf(comp_rows[(Z, N)]["B_pred_MeV"])))
    if gate_max > mpf("1e-6"):
        print("GATE FAILED: arm P does not reproduce B_pred_MeV", mp.nstr(gate_max, 5))
        return 1

    def beta_med(B):
        e = {k: B[k] - BA[k] for k in B}
        v = []
        for (Z, N) in e:
            d = (Z + 1, N - 1)
            if d in e:
                Qb = BA[d] - BA[(Z, N)] + qn
                if Qb > mpf("0.01"):
                    v.append(100 * abs(e[d] - e[(Z, N)]) / Qb)
        return len(v), D.median(v)

    res = {}
    for a, B in arms.items():
        rows, e = D.alpha_rows(B, BA, est)
        s = D.summary(rows)
        nb, bm = beta_med(B)
        rel = [abs(B[k] - BA[k]) / BA[k] * 100 for k in B]
        res[a] = {"alpha": s, "beta_n": nb, "beta_median_abs_rel_pct": bm,
                  "binding_n": len(rel), "binding_mean_abs_rel_pct": mp.fsum(rel) / len(rel),
                  "binding_median_abs_rel_pct": D.median(rel)}
    P = res["P"]

    def bar(r):
        return {"alpha_median_le_90": r["alpha"]["median_abs_rel_pct"] <= 90,
                "alpha_rough_le_2p5": r["alpha"]["median_abs_rough_MeV"] <= mpf("2.5"),
                "binding_mean_le_P_plus_0p5": r["binding_mean_abs_rel_pct"] <= P["binding_mean_abs_rel_pct"] + mpf("0.5"),
                "beta_median_le_P_plus_5": r["beta_median_abs_rel_pct"] <= P["beta_median_abs_rel_pct"] + 5}
    res["bars"] = {a: bar(res[a]) for a in ("A", "B")}
    res["predictions"] = {
        "P-A1_rough_lt_3": res["A"]["alpha"]["median_abs_rough_MeV"] < 3,
        "P-A2_binding_mean_within_1pt": abs(res["A"]["binding_mean_abs_rel_pct"] - P["binding_mean_abs_rel_pct"]) < 1,
        "P-B1_rough_lt_2": res["B"]["alpha"]["median_abs_rough_MeV"] < 2,
        "P-B2_signed_gt_5": res["B"]["alpha"]["median_signed_MeV"] > 5,
        "P-B2arm_rough_cut_20_to_50pct": mpf("0.5") <= res["B2"]["alpha"]["median_abs_rough_MeV"] / P["alpha"]["median_abs_rough_MeV"] <= mpf("0.8"),
    }
    res["gate_max_abs_MeV"] = gate_max

    def ser(x):
        if isinstance(x, dict):
            return {k: ser(v) for k, v in x.items()}
        if isinstance(x, (bool, int, str)) or x is None:
            return x
        return mp.nstr(x, 8)
    out = ser(res)
    (HERE / "result.json").write_text(json.dumps(out, indent=1, ensure_ascii=False, default=_mpf_strict_json_default) + "\n")
    (HERE / "binding-by-arm.json").write_text(json.dumps(
        {f"{Z},{N}": {a: mp.nstr(arms[a][(Z, N)], 12) for a in arms} for (Z, N) in keys}, indent=0, default=_mpf_strict_json_default) + "\n")
    print(json.dumps(out, indent=1, ensure_ascii=False, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
