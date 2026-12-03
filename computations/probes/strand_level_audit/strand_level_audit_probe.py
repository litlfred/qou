#!/usr/bin/env python3
"""Strand-level audit, tests T1 and T2 (see PREREGISTRATION.md, committed first).

T1: zero point of the slot-1 binding functional. With NO bond letters, is
    B_split = A*m1(V^3, n=3) - m1(V^3 x ... x V^3, n=3A) zero?
T2: the binding row's A = 3, 4 strong binding recomputed on the full 9/12-strand
    word (ratios read from the k4-colour-tower-slots witness), same b_pair and
    the table's own Coulomb term.

The slot-1 evaluator is copied verbatim (logic) from
computations/probes/tetrahedral_3d_electrical_stokes_binding_table_probe.py
(compute_k2_slot1_invariants_85dps), and cross-checked against its K_2 value.
mpmath only; proton pin; AME numbers are comparison only.
"""
from __future__ import annotations

import json
import sys
import time
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for _rel in ("tools/qou-substrate/python", "schemas/witness-schema/python", "computations"):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402

DPS = 60
mp.mp.dps = DPS


def build(q: mp.mpf):
    one = mp.mpf(1)
    h = q - one / q

    @lru_cache(maxsize=None)
    def qint(m):
        return (q**m - q ** (-m)) / h

    @lru_cache(maxsize=None)
    def qfact(m):
        out = one
        for i in range(1, m + 1):
            out *= qint(i)
        return out

    def tri(a, b, c):
        return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b

    def delta(a, b, c):
        return mp.sqrt(qfact((a + b - c) // 2) * qfact((a - b + c) // 2) * qfact((-a + b + c) // 2) / qfact((a + b + c) // 2 + 1))

    @lru_cache(maxsize=None)
    def sixj(j1, j2, j3, j4, j5, j6):
        if not (tri(j1, j2, j3) and tri(j1, j5, j6) and tri(j4, j2, j6) and tri(j4, j5, j3)):
            return mp.mpf(0)
        a1, a2, a3, a4 = (j1 + j2 + j3) // 2, (j1 + j5 + j6) // 2, (j4 + j2 + j6) // 2, (j4 + j5 + j3) // 2
        b1, b2, b3 = (j1 + j2 + j4 + j5) // 2, (j2 + j3 + j5 + j6) // 2, (j3 + j1 + j6 + j4) // 2
        s = mp.mpf(0)
        for t in range(max(a1, a2, a3, a4), min(b1, b2, b3) + 1):
            term = qfact(t + 1) / (qfact(t - a1) * qfact(t - a2) * qfact(t - a3) * qfact(t - a4) * qfact(b1 - t) * qfact(b2 - t) * qfact(b3 - t))
            s += -term if t % 2 else term
        return delta(j1, j2, j3) * delta(j1, j5, j6) * delta(j4, j2, j6) * delta(j4, j5, j3) * s

    def lam1(c, sign):
        v = q ** (mp.mpf(c * (c + 2)) / 4)
        if ((2 - c) // 2) % 2:
            v = -v
        return v if sign == 1 else one / v

    @lru_cache(maxsize=None)
    def paths1(n):
        ps = [(1,)]
        for _ in range(n - 1):
            ps = [p + (j,) for p in ps for j in range(abs(p[-1] - 1), p[-1] + 2, 2)]
        out = {}
        for p in ps:
            out.setdefault(p[-1], []).append(p)
        return out

    @lru_cache(maxsize=None)
    def op_sparse(n, g, sign, j_tot):
        plist = paths1(n)[j_tot]
        idx = {p: i for i, p in enumerate(plist)}
        rows = {}
        if g == 0:
            for i, p in enumerate(plist):
                rows.setdefault(i, []).append((i, lam1(p[1], sign)))
            return rows
        for i, p in enumerate(plist):
            a, e, jr = p[g - 1], p[g], p[g + 1]
            for e2 in range(abs(a - 1), a + 2, 2):
                if not tri(e2, 1, jr):
                    continue
                p2 = p[:g] + (e2,) + p[g + 1:]
                if p2 not in idx:
                    continue
                val = mp.mpf(0)
                for c in (0, 2):
                    if not tri(a, c, jr):
                        continue
                    ph = -one if ((a + 2 + jr) // 2) % 2 else one
                    u1 = ph * mp.sqrt(qint(e2 + 1) * qint(c + 1)) * sixj(a, 1, e2, 1, jr, c)
                    u0 = ph * mp.sqrt(qint(e + 1) * qint(c + 1)) * sixj(a, 1, e, 1, jr, c)
                    val += u1 * lam1(c, sign) * u0
                if val != 0:
                    rows.setdefault(idx[p2], []).append((i, val))
        return rows

    kp = (qint(3) * lam1(2, 1) + qint(1) * lam1(0, 1)) / qint(2)
    km = (qint(3) * lam1(2, -1) + qint(1) * lam1(0, -1)) / qint(2)
    a_fr = one / mp.sqrt(kp * km)
    b_fr = mp.sqrt(km / kp)

    def f_tower(x):
        tot, t, step = mp.mpf(0), x / q, q ** (-2)
        thresh = mp.mpf(10) ** (-(DPS + 4))
        while True:
            term = mp.log1p(t)
            tot += term
            if abs(term) < thresh:
                break
            t *= step
        return h * tot

    f1 = f_tower(one)

    def R_of(n, word, w_fn):
        an, a2n = a_fr**n, a_fr ** (2 * n)
        one_sum = tr_w = tr_dw = mp.mpf(0)
        for j_tot, plist in paths1(n).items():
            wj = w_fn(j_tot)
            if wj == 0:
                continue
            d = len(plist)
            cur = [[one if r == c else mp.mpf(0) for c in range(d)] for r in range(d)]
            for g, sgn in word:
                rows = op_sparse(n, g, sgn, j_tot)
                scale = b_fr if sgn == 1 else one / b_fr
                nxt = [[mp.mpf(0)] * d for _ in range(d)]
                for r, ents in rows.items():
                    acc = [mp.mpf(0)] * d
                    for k, v in ents:
                        vk = scale * v
                        ck = cur[k]
                        for c in range(d):
                            acc[c] += vk * ck[c]
                    nxt[r] = acc
                cur = nxt
            one_sum += wj * d
            tr_w += wj * an * mp.fsum(cur[i][i] for i in range(d))
            tr_dw += wj * a2n * mp.fsum(x * x for row in cur for x in row)
        return one_sum * tr_dw / (tr_w * tr_w)

    def m1(n, word, w_fn):
        return f_tower(1 / R_of(n, word, w_fn)) - f1, R_of(n, word, w_fn)

    return qint, m1, f_tower


def main() -> int:
    t0 = time.monotonic()
    q = q_at(DPS)
    qint, m1, f_tower = build(q)
    one = mp.mpf(1)
    markov = lambda j: qint(j + 1)
    w0 = lambda j: one if j % 2 == 0 else mp.mpf(0)
    w1 = lambda j: one if j % 2 == 1 else mp.mpf(0)

    def nucleon(k):  # V_{3k}^3 = (sigma_{3k} sigma_{3k+1}^{-1})^3
        return [(3 * k, 1), (3 * k + 1, -1)] * 3

    out = {"q0": mp.nstr(q, 30), "dps": DPS, "T1": {}, "checks": {}}
    m_nuc_mk, R_nuc_mk = m1(3, nucleon(0), markov)
    m_nuc_w, R_nuc_w = m1(3, nucleon(0), w1)

    # cross-check against the production evaluator's K_2 Markov value
    k2 = nucleon(0) + nucleon(1) + [(2, 1), (3, -1)] * 3
    m_k2, _ = m1(6, k2, markov)
    b1_k2 = 2 * m_nuc_mk - m_k2
    out["checks"]["b1_k2_markov"] = mp.nstr(b1_k2, 25)
    out["checks"]["b1_k2_markov_witness"] = "0.0020553682194719018282990299034863846"
    print("b1_K2 markov", mp.nstr(b1_k2, 20))

    bonded = {  # B_1(K_A) from k4-colour-tower-slots witness, Cell G slot 1 (markov, weight)
        2: ("0.0020553682194719018282990299034863846", "0.0013210459331011331309808899024720139"),
        3: ("0.0064895141", "0.0048686885"),   # K_3 over
        4: ("0.0136383698", "0.0109823720"),   # K_4 D+D a over
    }
    for A in (2, 3, 4):
        n = 3 * A
        word = sum((nucleon(k) for k in range(A)), [])
        wfa = w0 if A % 2 == 0 else w1
        m_s_mk, R_s_mk = m1(n, word, markov)
        m_s_w, R_s_w = m1(n, word, wfa)
        bs_mk = A * m_nuc_mk - m_s_mk
        bs_w = A * m_nuc_w - m_s_w
        row = {
            "R_nucleon_markov": mp.nstr(R_nuc_mk, 25),
            "R_split_markov": mp.nstr(R_s_mk, 25),
            "R_nucleon_pow_A_markov": mp.nstr(R_nuc_mk**A, 25),
            "P1_rel_dev": mp.nstr(abs(R_s_mk / R_nuc_mk**A - 1), 5),
            "B_split_markov": mp.nstr(bs_mk, 20),
            "B_split_over_bonded_markov": mp.nstr(bs_mk / mp.mpf(bonded[A][0]), 10),
            "R_split_weight": mp.nstr(R_s_w, 25),
            "B_split_weight": mp.nstr(bs_w, 20),
            "B_split_over_bonded_weight": mp.nstr(bs_w / mp.mpf(bonded[A][1]), 10),
        }
        out["T1"][f"A={A}"] = row
        print(A, json.dumps(row, default=str), f"{time.monotonic()-t0:.1f}s", flush=True)

    # T2: arithmetic on witness values
    t3d = json.loads((REPO / "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json").read_text())
    bpair = mp.mpf(t3d["data"]["derived_scales_from_me_q0"]["b_pair_me_q0_MeV"])
    bench = {r["nuclide"]: r for r in t3d["data"]["representative_benchmarks_10"]}
    ame = {"3H": mp.mpf("8.4817962"), "4He": mp.mpf("28.2956624")}
    ratios = {"3H": (mp.mpf("3.15734870"), mp.mpf("3.68548015")), "4He": (mp.mpf("6.63548736"), mp.mpf("8.31339151"))}
    out["T2"] = {}
    for nuc in ("3H", "4He"):
        z = bench[nuc]["zero_fit_3d_tetrahedral_beta_coulomb"]
        coul = mp.mpf(z["coulomb_3d_MeV"])
        graph_strong = mp.mpf(z["e_sum_MeV"]) + mp.mpf(z["f_sum_MeV"]) + mp.mpf(z["t_sum_MeV"]) + mp.mpf(z["h_sum_MeV"])
        r = {"table_B_MeV": mp.nstr(mp.mpf(z["B_pred_MeV"]), 10), "table_strong_over_bpair": mp.nstr(graph_strong / bpair, 10),
             "edges_only_over_bpair": mp.nstr(mp.mpf(z["e_sum_MeV"]) / bpair, 10)}
        for arm, rat in zip(("markov", "weight"), ratios[nuc]):
            b = rat * bpair - coul
            r[f"fullword_{arm}_B_MeV"] = mp.nstr(b, 10)
            r[f"fullword_{arm}_rel_err_vs_AME"] = mp.nstr(b / ame[nuc] - 1, 6)
        r["table_rel_err_vs_AME"] = mp.nstr(mp.mpf(z["B_pred_MeV"]) / ame[nuc] - 1, 6)
        out["T2"][nuc] = r
        print(nuc, json.dumps(r, default=str))
    # T3 (POST-REGISTRATION follow-up, not preregistered): the table's isospin ratio
    # w_like/w_pn = B(chain, J>=2 even)/B(chain, J even) with and without the zero point.
    w2 = lambda j: one if (j >= 2 and j % 2 == 0) else mp.mpf(0)
    chain = nucleon(0) + [(2, 1), (3, -1)] * 3 + nucleon(1)
    split = nucleon(0) + nucleon(1)
    t3 = {}
    for nm, wf in (("pn_w0", w0), ("like_w2", w2)):
        bb = 2 * m_nuc_w - m1(6, chain, wf)[0]
        bs = 2 * m_nuc_w - m1(6, split, wf)[0]
        t3[nm] = (bb, bs)
    out["T3_post_registration"] = {
        k: {"bonded": mp.nstr(v[0], 15), "split": mp.nstr(v[1], 15), "bond_only": mp.nstr(v[0] - v[1], 15)} for k, v in t3.items()
    }
    out["T3_post_registration"]["w_like_over_pn_table"] = mp.nstr(t3["like_w2"][0] / t3["pn_w0"][0], 15)
    out["T3_post_registration"]["w_like_over_pn_zero_point_removed"] = mp.nstr(
        (t3["like_w2"][0] - t3["like_w2"][1]) / (t3["pn_w0"][0] - t3["pn_w0"][1]), 15)
    print("T3", json.dumps(out["T3_post_registration"], default=str))
    out["elapsed_s"] = round(time.monotonic() - t0, 1)
    from qou_substrate.witness import atomic_write_json

    atomic_write_json(HERE / "result.json", out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
