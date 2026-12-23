#!/usr/bin/env python3
"""The bond-letter exchange sign in a spatial p-shell (issue #11181, bean qou-1n5o).

Preregistration: preregistration.md (Q1-Q7), committed first. A reading: the p-shell is not a
ruled object and nothing is wired. Literature spins/isospins and the 14N T=1 excitation are
comparison columns only.

Inert 0s core; 0p valence space of 12 orbitals (m_l, spin, isospin). Two-body force
V_ij = -S_ij [w10 Pi(S=1,T=0) + w01 Pi(S=0,T=1)], S_ij a spatial operator diagonal in the pair
orbital L: contact (c_0, c_1, c_2) = (1, 0, 2/5) or spatial exchange (1 + P_r)/2 = (1, 0, 1).
Exact diagonalisation in mpmath (40 dps) in (M_L, M_S, M_T) sectors; L, S, T from Casimirs.
"""
from __future__ import annotations

import itertools
import json
from pathlib import Path

import mpmath as mp
from sympy import Rational, S as SymS, N as symN
from sympy.physics.quantum.cg import CG

from qou_substrate.witness import atomic_write_json

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
with mp.workdps(max(40, mp.mp.dps)):

    W = json.load(open(REPO / "computations/probes/edge_isospin_channels/edge-isospin-channels.witness.json"))
    row = W["edge"]["V(2)^3 [ruled B]"]
    w_flav0, w_flav1 = mp.mpf(row["w_0"]), mp.mpf(row["w_1"])
    E0 = mp.mpf(W["E0_MeV"]["ruled_2026_09_05"])
    N14_T1_EXC_COMPARISON = mp.mpf("2.313")  # MeV, 14N 0+ T=1 level, comparison only

    # orbitals: (m, sz2, tz2) with sz2, tz2 in {+1, -1} (tz2 = +1 proton)
    ORB = [(m, s, t) for m in (-1, 0, 1) for s in (1, -1) for t in (1, -1)]
    NO = len(ORB)

    _cg = {}


    def cg(m1, m2, L):
        key = (m1, m2, L)
        if key not in _cg:
            _cg[key] = symN(CG(1, m1, 1, m2, L, m1 + m2).doit(), 60)
        return _cg[key]


    def spatial(c, m1p, m2p, m1, m2):
        if m1p + m2p != m1 + m2:
            return mp.mpf(0)
        M = m1 + m2
        tot = mp.mpf(0)
        for L, cL in enumerate(c):
            if cL == 0 or abs(M) > L:
                continue
            tot += cL * mp.mpf(str(cg(m1p, m2p, L) * cg(m1, m2, L)))
        return tot


    def spin_iso(w10, w01, a_p, b_p, a, b):
        """<s1' t1' s2' t2'| w10 (1+Ps)(1-Pt)/4 + w01 (1-Ps)(1+Pt)/4 |s1 t1 s2 t2>."""
        (s1p, t1p), (s2p, t2p) = a_p, b_p
        (s1, t1), (s2, t2) = a, b

        def amp(ps, pt):  # coefficient of Ps^ps Pt^pt
            ss = (s2, s1) if ps else (s1, s2)
            tt = (t2, t1) if pt else (t1, t2)
            return 1 if (ss == (s1p, s2p) and tt == (t1p, t2p)) else 0

        one, Ps, Pt, PsPt = amp(0, 0), amp(1, 0), amp(0, 1), amp(1, 1)
        return (w10 * (one + Ps - Pt - PsPt) + w01 * (one - Ps + Pt - PsPt)) / 4


    def two_body(c, w10, w01):
        """Antisymmetrised v_A[(a,b),(c,d)] for a<b, c<d (orbital indices)."""
        def v(i, j, k, l):
            (m1p, s1p, t1p), (m2p, s2p, t2p) = ORB[i], ORB[j]
            (m1, s1, t1), (m2, s2, t2) = ORB[k], ORB[l]
            sp = spatial(c, m1p, m2p, m1, m2)
            if sp == 0:
                return mp.mpf(0)
            return -sp * spin_iso(w10, w01, (s1p, t1p), (s2p, t2p), (s1, t1), (s2, t2))

        out = {}
        pairs = list(itertools.combinations(range(NO), 2))
        for (i, j) in pairs:
            for (k, l) in pairs:
                val = v(i, j, k, l) - v(i, j, l, k)
                if val != 0:
                    out[(i, j, k, l)] = val
        return out


    def qn(state):
        ML = sum(ORB[i][0] for i in state)
        MS2 = sum(ORB[i][1] for i in state)
        MT2 = sum(ORB[i][2] for i in state)
        return ML, MS2, MT2


    def sector_states(n, ML, MS2, MT2):
        return [st for st in itertools.combinations(range(NO), n) if qn(st) == (ML, MS2, MT2)]


    def annihilate(st, i):
        """Return (sign, tuple) for a_i |st>, or None."""
        if i not in st:
            return None
        pos = st.index(i)
        return (-1) ** pos, st[:pos] + st[pos + 1:]


    def create(st, i):
        if i in st:
            return None
        pos = sum(1 for x in st if x < i)
        return (-1) ** pos, st[:pos] + (i,) + st[pos:]


    def apply_two_body(V, vec):
        out = {}
        for st, amp in vec.items():
            for (i, j, k, l), val in V.items():
                # a+_i a+_j a_l a_k
                r = annihilate(st, k)
                if r is None:
                    continue
                s1, st1 = r
                r = annihilate(st1, l)
                if r is None:
                    continue
                s2, st2 = r
                r = create(st2, j)
                if r is None:
                    continue
                s3, st3 = r
                r = create(st3, i)
                if r is None:
                    continue
                s4, st4 = r
                out[st4] = out.get(st4, 0) + amp * val * s1 * s2 * s3 * s4
        return out


    def hamiltonian(V, states):
        idx = {s: n for n, s in enumerate(states)}
        H = mp.zeros(len(states), len(states))
        for c, st in enumerate(states):
            for st2, a in apply_two_body(V, {st: mp.mpf(1)}).items():
                H[idx[st2], c] += a
        return H


    # one-body raising operators
    def raise_op(kind):
        ops = []
        for i, (m, s, t) in enumerate(ORB):
            if kind == "L" and m < 1:
                j, coef = ORB.index((m + 1, s, t)), mp.sqrt(2 - m * (m + 1))
            elif kind == "S" and s == -1:
                j, coef = ORB.index((m, 1, t)), mp.mpf(1)
            elif kind == "T" and t == -1:
                j, coef = ORB.index((m, s, 1)), mp.mpf(1)
            else:
                continue
            ops.append((j, i, coef))
        return ops


    RAISE = {k: raise_op(k) for k in "LST"}


    def casimir(vec, kind, Mz):
        out = {}
        for st, amp in vec.items():
            for j, i, coef in RAISE[kind]:
                r = annihilate(st, i)
                if r is None:
                    continue
                s1, st1 = r
                r = create(st1, j)
                if r is None:
                    continue
                s2, st2 = r
                out[st2] = out.get(st2, 0) + amp * coef * s1 * s2
        val = sum(a * a for a in out.values()) + Mz * Mz + Mz
        return (-1 + mp.sqrt(1 + 4 * val)) / 2


    def ground(V, n, MT2):
        MS2 = n % 2
        states = sector_states(n, 0, MS2, MT2)
        if not states:
            return None
        H = hamiltonian(V, states)
        Ev, Q = mp.eigsy(H)
        order = sorted(range(len(states)), key=lambda k: Ev[k])
        e0, e1 = Ev[order[0]], (Ev[order[1]] if len(states) > 1 else mp.inf)
        vec = {states[r]: Q[r, order[0]] for r in range(len(states))}
        L = casimir(vec, "L", 0)
        Sq = casimir(vec, "S", mp.mpf(MS2) / 2)
        T = casimir(vec, "T", mp.mpf(MT2) / 2)
        return {"dim": len(states), "E": e0, "gap_next": e1 - e0, "L": L, "S": Sq, "T": T}


    ARMS = {
        "S": ((1, 0, Rational(2, 5)), w_flav1, w_flav0),
        "F": ((1, 0, Rational(2, 5)), w_flav0, w_flav1),
        "X": ((1, 0, 1), w_flav1, w_flav0),
    }

    checks = []


    def chk(name, ok, detail=""):
        checks.append([name, bool(ok), detail])
        print(("PASS " if ok else "FAIL ") + name + (": " + detail if detail else ""), flush=True)


    def near(x, y, tol=mp.mpf(10) ** -25):
        return abs(x - y) < tol


    res = {}
    for arm, (c, w10, w01) in ARMS.items():
        V = two_body([mp.mpf(str(SymS(x))) for x in c], w10, w01)
        res[arm] = {}
        A_list = range(5, 17) if arm == "S" else (6, 8, 14)
        for A in A_list:
            n = A - 4
            res[arm][A] = {}
            nmax_p = min(n, 6)
            for npro in range(max(0, n - 6), nmax_p + 1):
                MT2 = 2 * npro - n
                if MT2 < 0:
                    continue
                g = ground(V, n, MT2)
                if g is None:
                    continue
                res[arm][A][mp.nstr(mp.mpf(MT2) / 2, 3)] = g
                print(arm, A, "Tz", mp.mpf(MT2) / 2, {k: mp.nstr(v, 12) if k != "dim" else v for k, v in g.items()},
                      flush=True)


    def gs(arm, A, Tz):
        return res[arm][A][mp.nstr(mp.mpf(Tz), 3)]


    def lst(g):
        return (g["L"], g["S"], g["T"])


    def is_(g, L, S_, T):
        return near(g["L"], L) and near(g["S"], S_) and near(g["T"], T) and g["gap_next"] > mp.mpf(10) ** -25


    chk("Q1 arm S A=6 ground (L,S,T) = (0,1,0)", is_(gs("S", 6, 0), 0, 1, 0), str([mp.nstr(x, 8) for x in lst(gs("S", 6, 0))]))
    chk("Q2 arm S A=8 ground (0,0,0)", is_(gs("S", 8, 0), 0, 0, 0), str([mp.nstr(x, 8) for x in lst(gs("S", 8, 0))]))
    chk("Q3 arm S 14N (0,1,0) and 14C (0,0,1)", is_(gs("S", 14, 0), 0, 1, 0) and is_(gs("S", 14, 1), 0, 0, 1),
        str([[mp.nstr(x, 8) for x in lst(gs("S", 14, t))] for t in (0, 1)]))
    gap14 = (gs("S", 14, 1)["E"] - gs("S", 14, 0)["E"]) * E0
    pred = E0 * (w_flav1 - w_flav0)
    chk("Q4 arm S 14N T=1 - T=0 gap = E0 (w10 - w01) to 3 digits, > 100x below 2.313 MeV",
        abs(gap14 / pred - 1) < mp.mpf("0.0005") and gap14 * 100 < N14_T1_EXC_COMPARISON,
        f"gap {mp.nstr(gap14, 8)} MeV, predicted {mp.nstr(pred, 8)}, ratio to 2.313: {mp.nstr(N14_T1_EXC_COMPARISON / gap14, 6)}")
    q5 = all(near(g["T"], abs(mp.mpf(tz))) and g["S"] < 1 + mp.mpf(10) ** -25
             for A in res["S"] for tz, g in res["S"][A].items())
    chk("Q5 arm S A=5..16: every T_z sector ground has T = |T_z| and S <= 1", q5)
    chk("Q6 arm F: A=6 ground (0,0,1); 14N-sector ground has T = 1",
        is_(gs("F", 6, 0), 0, 0, 1) and near(gs("F", 14, 0)["T"], 1),
        str([[mp.nstr(x, 8) for x in lst(gs("F", A, 0))] for A in (6, 14)]))
    q7 = all(near(gs("X", A, tz)["S"], gs("S", A, tz)["S"], mp.mpf(10) ** -20) and
             near(gs("X", A, tz)["T"], gs("S", A, tz)["T"], mp.mpf(10) ** -20)
             for A, tz in ((6, 0), (8, 0), (14, 0), (14, 1)))
    chk("Q7 arm X same ground (S,T) as arm S at A = 6, 8, 14", q7)

    ser = {arm: {str(A): {tz: {k: (v if k == "dim" else mp.nstr(v, 25)) for k, v in g.items()}
                          for tz, g in d.items()} for A, d in r.items()} for arm, r in res.items()}
    out = {"weights": {"w_flav_T0": mp.nstr(w_flav0, 25), "w_flav_T1": mp.nstr(w_flav1, 25)},
           "E0_MeV": mp.nstr(E0, 15), "units": "E in units of E0; gap_next = next eigenvalue in the same sector",
           "arms": {"S": "spin reading, contact (1,0,2/5)", "F": "flavour reading (weights swapped), contact",
                    "X": "spin reading, spatial exchange (1,0,1)"},
           "gap_14N_T1_minus_T0_MeV": mp.nstr(gap14, 15),
           "comparison_only": {"14N_T1_excitation_MeV": "2.313"},
           "results": ser, "checks": checks}
    atomic_write_json(HERE / "pshell-exchange-sign.result.json", out, indent=1)
    print(f"{sum(c[1] for c in checks)}/{len(checks)} checks pass")
