#!/usr/bin/env python3
"""Per-edge braid algebra split by pair isospin; consequences for ΔB(³H), ΔB(¹⁴C).

Preregistration: preregistration.md in this directory (committed first, 0a7dec9dd).

One edge = two nucleon blocks on six strands, free word F = V(0)^3 V(3)^3,
V(s) = σ_s σ_{s+1}^{-1}, bond letter X on the interface generator σ_2.
Jimbo representation on (C^2)^{⊗n}, convention-D Markov trace = quantum trace
with K = diag(q, q^{-1}) per strand (checked below). Pair channels Π_T from the
U_q(sl_2) Casimir; nucleon blocks projected to isospin 1/2.

mpmath only. No measured value enters any computed quantity; AME/ENSDF values
are printed as comparisons at the end and are never inputs.
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(COMP))

from q_parameter import q_at  # noqa: E402

mp.mp.dps = 60
Q0 = mp.mpf(q_at())

# --------------------------------------------------------------------------
# dense operators on (C^2)^{⊗n}; bit 0 = u (K-weight q), 1 = d (q^{-1})
# --------------------------------------------------------------------------


def idx_bits(i, n):
    return [(i >> (n - 1 - s)) & 1 for s in range(n)]


def kweight(i, n, q):
    b = idx_bits(i, n)
    return q ** (b.count(0) - b.count(1))


def eye(n):
    return mp.eye(2 ** n)


def local2(q):
    """Jimbo Ř in basis (uu, ud, du, dd); eigenvalues q (x3), -1/q."""
    h = q - 1 / q
    R = mp.zeros(4, 4)
    R[0, 0] = q
    R[1, 2] = 1
    R[2, 1] = 1
    R[2, 2] = h
    R[3, 3] = q
    return R


def left_mul_local(M, s, L, n):
    """Return (L acting on strands s, s+1) * M, L a 4x4 matrix."""
    N = 2 ** n
    out = mp.zeros(N, N)
    sh = n - 2 - s
    for i in range(N):
        a = (i >> sh) & 3
        base = i & ~(3 << sh)
        for a2 in range(4):
            c = L[a2, a]
            if c == 0:
                continue
            i2 = base | (a2 << sh)
            for j in range(N):
                v = M[i, j]
                if v != 0:
                    out[i2, j] += c * v
    return out


def sigma(q, inv=False):
    L = local2(q)
    if inv:
        L = L - (q - 1 / q) * mp.eye(4)
    return L


def word_matrix(letters, n, q):
    """letters: list of (s, inv) read left to right; returns product."""
    M = eye(n)
    for s, inv in reversed(letters):
        M = left_mul_local(M, s, sigma(q, inv), n)
    return M


def V(s):
    return [(s, False), (s + 1, True)]


def ktrace(M, n, q, sel=None):
    tot = mp.mpf(0)
    for i in range(2 ** n):
        if sel is not None and not sel(i):
            continue
        tot += kweight(i, n, q) * M[i, i]
    return tot


# --------------------------------------------------------------------------
# U_q(sl2): Δ(K)=K⊗K, Δ(E)=E⊗K+1⊗E, Δ(F)=F⊗1+K^{-1}⊗F (checked against Ř)
# --------------------------------------------------------------------------


def uq_gens(strands, n, q):
    N = 2 ** n
    E = mp.zeros(N, N)
    F = mp.zeros(N, N)
    Kd = [mp.mpf(1)] * N
    for i in range(N):
        b = idx_bits(i, n)
        Kd[i] = mp.mpf(1)
        for s in strands:
            Kd[i] *= q if b[s] == 0 else 1 / q
    for pos, s in enumerate(strands):
        later = strands[pos + 1:]
        earlier = strands[:pos]
        for i in range(N):
            b = idx_bits(i, n)
            if b[s] == 1:  # E: d -> u, coefficient prod_{later} K
                c = mp.mpf(1)
                for t in later:
                    c *= q if b[t] == 0 else 1 / q
                j = i ^ (1 << (n - 1 - s))
                E[j, i] += c
            else:  # F: u -> d, coefficient prod_{earlier} K^{-1}
                c = mp.mpf(1)
                for t in earlier:
                    c *= 1 / q if b[t] == 0 else q
                j = i ^ (1 << (n - 1 - s))
                F[j, i] += c
    return E, F, Kd


def casimir(strands, n, q):
    E, F, Kd = uq_gens(strands, n, q)
    C = F * E
    h = q - 1 / q
    for i in range(2 ** n):
        C[i, i] += (q * Kd[i] + 1 / (q * Kd[i])) / h ** 2
    return C


def cval(j, q):
    h = q - 1 / q
    return (q ** (2 * j + 1) + q ** (-(2 * j + 1))) / h ** 2


def projector(C, j, others, q, N):
    P = mp.eye(N)
    for j2 in others:
        P = P * (C - cval(j2, q) * mp.eye(N)) / (cval(j, q) - cval(j2, q))
    return P


def maxabs(M):
    return max(abs(x) for x in M)


# --------------------------------------------------------------------------
def main() -> int:
    q = Q0
    h = q - 1 / q
    br = q + 1 / q
    out: dict = {"q0": mp.nstr(q, 40)}
    checks = []

    # -- convention checks on 2 strands
    R = word_matrix([(0, False)], 2, q)
    zD = ktrace(R, 2, q) / ktrace(eye(2), 2, q)
    checks.append(("markov z = z_D", abs(zD - q ** 3 / (q ** 2 + 1)) < mp.mpf(10) ** -50))
    E2, F2, K2 = uq_gens([0, 1], 2, q)
    comm = max(maxabs(R * E2 - E2 * R), maxabs(R * F2 - F2 * R))
    checks.append(("Ř commutes with Δ(E), Δ(F)", comm < mp.mpf(10) ** -50))

    n = 6
    N = 2 ** n
    Fw = word_matrix(V(0) * 3 + V(3) * 3, n, q)
    I6 = eye(n)
    s2 = word_matrix([(2, False)], n, q)
    s2i = word_matrix([(2, True)], n, q)
    bonds = {
        "V(2)^3 [ruled B]": word_matrix(V(2) * 3, n, q),
        "e = q - s2": q * I6 - s2,
        "T = (s2+s2^-1)/2": (s2 + s2i) / 2,
        "s2": s2,
        "B10": word_matrix(V(1) + V(2) * 2 + V(1) + V(2) * 2, n, q),
        "B10 reverse": word_matrix(V(2) * 2 + V(1) + V(2) * 2 + V(1), n, q),
    }

    # corpus cross-check (bond_word_options): L2(V^3), r(e) = 1/[2]
    trF = ktrace(Fw, n, q)
    L2V3 = -mp.log(ktrace(Fw * bonds["V(2)^3 [ruled B]"], n, q) / trF)
    # The corpus value is READ from its producer's witness, not typed
    # (witness-value copy ratchet): binding_single_pipeline_comparison records
    # the bare V(2)^3 deuteron bond as ell_bond_deuteron_bare_V3.
    _pc = json.loads((HERE.parents[1] / "binding-single-pipeline-comparison.witness.json").read_text())
    L2V3_corpus = mp.mpf(_pc["data"]["headline"]["gg_t3_pipeline_summary"]["ell_bond_deuteron_bare_V3"])
    checks.append(("L2(V^3) = ell_bond_deuteron_bare_V3 (corpus, binding-single-pipeline-comparison)",
                   abs(L2V3 - L2V3_corpus) < mp.mpf(10) ** -18))
    re = ktrace(Fw * bonds["e = q - s2"], n, q) / trF
    checks.append(("r(e) = 1/[2] (corpus)", abs(re - 1 / br) < mp.mpf(10) ** -50))

    # projectors
    Ctot = casimir(list(range(6)), n, q)
    CA = casimir([0, 1, 2], n, q)
    CB = casimir([3, 4, 5], n, q)
    PA = projector(CA, mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    PB = projector(CB, mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    Pi = {T: projector(Ctot, mp.mpf(T), [mp.mpf(t) for t in range(4) if t != T], q, N)
          for T in (0, 1)}
    checks.append(("F commutes with total Casimir", maxabs(Fw * Ctot - Ctot * Fw) < mp.mpf(10) ** -45))
    checks.append(("F commutes with block projectors",
                   max(maxabs(Fw * PA - PA * Fw), maxabs(Fw * PB - PB * Fw)) < mp.mpf(10) ** -45))

    def tz(i):
        b = idx_bits(i, n)
        return mp.mpf(b.count(0) - b.count(1)) / 2

    def blockQ(i):
        b = idx_bits(i, n)
        return (b[0:3].count(0) - 1, b[3:6].count(0) - 1)

    G = {T: Pi[T] * PA * PB * Fw for T in (0, 1)}
    edge = {}
    e1_dev = mp.mpf(0)
    for name, X in bonds.items():
        row = {}
        for T in (0, 1):
            r = ktrace(G[T] * X, n, q) / ktrace(G[T], n, q)
            row[f"r_{T}"] = r
            row[f"w_{T}"] = -mp.log(r) if r > 0 else None
            # E1: weight-space restriction
            for m in range(-T, T + 1):
                sel = (lambda i, m=m: tz(i) == m)
                rm = ktrace(G[T] * X, n, q, sel) / ktrace(G[T], n, q, sel)
                e1_dev = max(e1_dev, abs(rm - r))
        # sector-diagonal readout with nucleon blocks (pp, nn, np, pn)
        Gb = PA * PB * Fw
        for lab, sec in {"pp": (1, 1), "nn": (0, 0), "np": (0, 1), "pn": (1, 0)}.items():
            sel = (lambda i, sec=sec: blockQ(i) == sec)
            row[f"sector_{lab}"] = ktrace(Gb * X, n, q, sel) / ktrace(Gb, n, q, sel)
        edge[name] = row
    checks.append(("E1: channel ratio independent of T_z (<1e-45)", e1_dev < mp.mpf(10) ** -45))

    # ---------------- nine strands: ³H vs ³He mirror ----------------
    n9 = 9
    letters9 = V(0) * 3 + V(3) * 3 + V(6) * 3

    def apply_word_vec(vec, letters, q):
        for s, inv in reversed(letters):
            L = sigma(q, inv)
            new = {}
            sh = n9 - 2 - s
            for i, v in vec.items():
                a = (i >> sh) & 3
                base = i & ~(3 << sh)
                for a2 in range(4):
                    c = L[a2, a]
                    if c != 0:
                        k = base | (a2 << sh)
                        new[k] = new.get(k, 0) + c * v
            vec = new
        return vec

    # block isospin-1/2 projector on 3 strands (8x8), applied locally
    C3 = casimir([0, 1, 2], 3, q)
    P3 = projector(C3, mp.mpf(1) / 2, [mp.mpf(3) / 2], q, 8)

    def apply_block_proj(vec, blk):
        sh = n9 - 3 - 3 * blk
        new = {}
        for i, v in vec.items():
            a = (i >> sh) & 7
            base = i & ~(7 << sh)
            for a2 in range(8):
                c = P3[a2, a]
                if c != 0:
                    k = base | (a2 << sh)
                    new[k] = new.get(k, 0) + c * v
        return new

    def nucleus_ratio(bond_letters, n_u):
        """Σ over weight space with n_u up-quarks of <i| P P P F X |i>, ratio to X = 1."""
        num = mp.mpf(0)
        den = mp.mpf(0)
        for ups in itertools.combinations(range(n9), n_u):
            i = 0
            for s in range(n9):
                if s not in ups:
                    i |= 1 << (n9 - 1 - s)
            for word, acc in ((letters9 + bond_letters, "num"), (letters9, "den")):
                vec = apply_word_vec({i: mp.mpf(1)}, word, q)
                for blk in range(3):
                    vec = apply_block_proj(vec, blk)
                val = vec.get(i, 0)
                if acc == "num":
                    num += val
                else:
                    den += val
        return num / den

    nine = {}
    for name, bl in {"V(2)^3,V(5)^3": V(2) * 3 + V(5) * 3,
                     "B10 at 2 and 5": V(1) + V(2) * 2 + V(1) + V(2) * 2 + V(4) + V(5) * 2 + V(4) + V(5) * 2}.items():
        r_h3 = nucleus_ratio(bl, 4)   # 4u5d: T_z = -1/2 (³H)
        r_he3 = nucleus_ratio(bl, 5)  # 5u4d: T_z = +1/2 (³He)
        nine[name] = {"r_3H": r_h3, "r_3He": r_he3, "L_3H": -mp.log(r_h3), "L_3He": -mp.log(r_he3),
                      "mirror_diff": -mp.log(r_h3) + mp.log(r_he3)}
    e2_dev = max(abs(v["mirror_diff"]) for v in nine.values())
    checks.append(("E2: strong mirror ΔL(³H−³He) = 0 on nine strands (<1e-45)", e2_dev < mp.mpf(10) ** -45))

    # ---------------- ¹⁴C: complete-graph T(T+1) coefficient ----------------
    from qou_substrate import constants as C  # noqa: E402
    me = mp.mpf(str(C.M_E_MEV))
    hbar_q = 1 - 1 / q
    c_q = 1 / (q - 1)
    E0_ruled = me * c_q ** 2 * hbar_q / (1 - hbar_q ** 2)
    E0_order0 = me / (q * (q - 1))
    kappa_star = mp.mpf("1.2084")  # PR #10932 diagnostic, comparison only
    kap = {}
    for name, row in edge.items():
        if row["w_0"] is None or row["w_1"] is None:
            kap[name] = None
            continue
        d = (row["w_0"] - row["w_1"]) / 2
        kap[name] = {"(w0-w1)/2": d, "kappa_E0_ruled_MeV": E0_ruled * d,
                     "kappa_E0_order0_MeV": E0_order0 * d,
                     "ratio_to_kappa_star_ruled": E0_ruled * d / kappa_star}

    # ---------------- report ----------------
    def s(x, k=12):
        return None if x is None else mp.nstr(x, k)

    print(f"q0 = {mp.nstr(q, 25)}")
    for name, ok in checks:
        print(f"[{'PASS' if ok else 'FAIL'}] {name}")
    print("\nper-edge channel values (r_T = channel trace ratio, w_T = -ln r_T)")
    for name, row in edge.items():
        print(f"  {name:20s} w0={s(row['w_0'])}  w1={s(row['w_1'])}  "
              f"r0={s(row['r_0'])} r1={s(row['r_1'])}")
        print(f"  {'':20s} sector pp={s(row['sector_pp'])} nn={s(row['sector_nn'])} "
              f"np={s(row['sector_np'])} pn={s(row['sector_pn'])}")
    print("\nnine strands (³H 4u5d vs ³He 5u4d, blocks projected to isospin 1/2)")
    for name, v in nine.items():
        print(f"  {name:16s} L(3H)={s(v['L_3H'],20)} L(3He)={s(v['L_3He'],20)} diff={s(v['mirror_diff'],5)}")
    print(f"\nE0 arms: ruled 2026-09-05 = {s(E0_ruled)} MeV, order-zero = {s(E0_order0)} MeV")
    print("complete-graph T(T+1) coefficient kappa = E0 (w0-w1)/2 (graph not ruled):")
    for name, k in kap.items():
        if k is None:
            print(f"  {name:20s} undefined (a channel ratio is <= 0)")
        else:
            print(f"  {name:20s} (w0-w1)/2={s(k['(w0-w1)/2'])}  kappa={s(k['kappa_E0_ruled_MeV'])} / "
                  f"{s(k['kappa_E0_order0_MeV'])} MeV  [/kappa* = {s(k['ratio_to_kappa_star_ruled'],5)}]")
    print("comparison only: kappa* = 1.2084 MeV (PR #10932 diagnostic, from AME); not an input.")

    wit = {
        "probe": "edge_isospin_channel_probe",
        "q0": mp.nstr(q, 40),
        "q0Anchor": "proton",
        "checks": {k: bool(v) for k, v in checks},
        "edge": {k: {kk: s(vv, 30) for kk, vv in row.items()} for k, row in edge.items()},
        "nine_strand_mirror": {k: {kk: s(vv, 30) for kk, vv in v.items()} for k, v in nine.items()},
        "E0_MeV": {"ruled_2026_09_05": s(E0_ruled, 30), "order_zero": s(E0_order0, 30)},
        "complete_graph_kappa": {k: (None if v is None else {kk: s(vv, 30) for kk, vv in v.items()})
                                 for k, v in kap.items()},
        "comparison_only": {"kappa_star_MeV": "1.2084", "source": "PR #10932 diagnostic"},
        "fitted_parameters": 0,
    }
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    _WB_prov.stamp_staleness_metadata(wit, script_path=__file__, engine=wit.get("engine") or "python")
    (HERE / "edge-isospin-channels.witness.json").write_text(json.dumps(wit, indent=1, ensure_ascii=False, default=str) + "\n")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    sys.exit(main())
