#!/usr/bin/env python3
"""Can 8G be derived? Readings P2-P5 of the C9-Lambda 8G question (issue #10846).

Preregistered in docs/audits/2026-12-03-c9-lambda-8g-derivation-preregistration.md (pushed before
this ran). Everything here is a reading; nothing is wired.

P2 dictionary scales  m_e Vol(B3)/hbar_q^2 and m_e Vol(B3)
P3 volume-conjecture scale  m_e Vol(B3)/(2 pi)
P4 anchor state: is any natural state's weight within the 8G window of Z* = exp(-1/8G)?
   Family (fixed in advance): convention-D Markov traces of every B3 word of length <= 6 in the
   letters s1^{+-1}, s2^{+-1}; ratios [a]_q/[b]_q, 1 <= a,b <= 8; q^{-k/2}, 1 <= k <= 8.
P5 coincidence probability of a +-0.1194 % landing for a menu of N scales (log-uniform).

Comparison values (CODATA 2022) enter only at the comparison boundary.
"""
from __future__ import annotations

import itertools
import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
for _p in (_HERE.parents[1], _HERE.parents[2] / "tools" / "qou-substrate" / "python"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402

sys.path.insert(0, str(_HERE.parents[1] / "substrate"))
from knot_volumes import vol_at  # noqa: E402 — canonical volume registry

DPS = 50

# Hyperbolic volumes of the corpus's hyperbolic knots and links, read from the canonical registry
# (computations/substrate/knot_volumes.py, SnapPy HP 50 dps; 4_1 is 2 Cl_2(pi/3) exactly); the Whitehead
# link is not in the registry and stays a decimal string. Used only for the P5 menu, a probability estimate.
VOLUMES = {
    "4_1": "registry",
    "5_2": "registry",
    "6_1": "registry",
    "6_2": "registry",
    "6_3": "registry",
    "7_4": "registry",
    "whitehead": "3.6638623767088760602",
    "borromean": None,  # 8G, computed
}


def _perm_mul(a, b):
    return tuple(a[b[i]] for i in range(3))


def _length(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])


def tr_d(q, word):
    """Convention-D Markov state on H_3(q) of a word in s1, s2 (signed ints 1, 2)."""
    h = q - 1 / q
    z = q**3 / (q**2 + 1)
    ident = (0, 1, 2)
    gen = {1: (1, 0, 2), 2: (0, 2, 1)}
    elem = {ident: mp.mpf(1)}
    for g in word:
        s = gen[abs(g)]
        out = {}
        for w, c in elem.items():
            ws = _perm_mul(w, s)
            if _length(ws) > _length(w):
                out[ws] = out.get(ws, 0) + c
            else:
                out[w] = out.get(w, 0) + h * c
                out[ws] = out.get(ws, 0) + c
        if g < 0:  # s^-1 = s - h
            out = {k: out.get(k, 0) - h * elem.get(k, 0) for k in set(out) | set(elem)}
        elem = out
    # trace on T_w: tr(T_w) by length and type
    s1, s2 = gen[1], gen[2]
    trv = {ident: mp.mpf(1), s1: z, s2: z, _perm_mul(s1, s2): z * z, _perm_mul(s2, s1): z * z,
           _perm_mul(_perm_mul(s1, s2), s1): z * (h * z + 1)}
    return mp.fsum(c * trv[w] for w, c in elem.items())


def qint(q, n):
    return (q**n - q**-n) / (q - 1 / q)


def run() -> dict:
    with mp.workdps(max(DPS + 10, mp.dps)):
        return _run()


def _run() -> dict:
    q = q_at(DPS + 10)
    lq = mp.log(q)
    hb = 1 - 1 / q
    G8 = 8 * mp.catalan
    me = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
    mn = mp.mpf(codata("neutron mass energy equivalent in MeV").value_str)
    mp_ = mp.mpf(codata("proton mass energy equivalent in MeV").value_str)
    # ---- comparison boundary ----
    Qexp = mn - mp_ - me
    need = Qexp / (2 * me * lq)
    win = abs(G8 / need - 1)  # the 8G window, relative on Lambda

    assert abs(tr_d(q, [1, 2, 1]) - q**3 * (q**4 + 1) / (q**2 + 1) ** 2) < mp.mpf(10) ** (-DPS)
    assert abs(tr_d(q, [1, 2, 1]) - tr_d(q, [2, 1, 2])) < mp.mpf(10) ** (-DPS)

    def row(lam):
        Qb = 2 * lam * me * lq
        return {"Lambda_over_me": mp.nstr(lam, 12), "Qbeta_MeV": mp.nstr(Qb, 10),
                "err_pct": mp.nstr(100 * (Qb / Qexp - 1), 6)}

    out = {"q0Anchor": "proton", "q0Value": mp.nstr(q, 30),
           "need_Lambda_over_me": mp.nstr(need, 15), "eightG": mp.nstr(G8, 20),
           "window_rel": mp.nstr(win, 8),
           "Zstar_exp_minus_inv_8G": mp.nstr(mp.e ** (-1 / G8), 15),
           "P2_dressed": row(G8 / hb**2), "P2_undressed_8G": row(G8), "P3_vol_over_2pi": row(G8 / (2 * mp.pi)),
           "P2_hbar_q_sq": mp.nstr(hb**2, 12)}

    # ---- P4 anchor-state family ----
    vals = {}
    letters = [1, -1, 2, -2]
    for n in range(1, 7):
        for w in itertools.product(letters, repeat=n):
            if any(w[i] == -w[i + 1] for i in range(n - 1)):
                continue  # not freely reduced
            vals["tr_D" + str(w)] = tr_d(q, list(w))
    for a in range(1, 9):
        for b in range(1, 9):
            if a != b:
                vals[f"[{a}]/[{b}]"] = qint(q, a) / qint(q, b)
    for k in range(1, 9):
        vals[f"q^-{k}/2"] = q ** (-mp.mpf(k) / 2)
    lam_of = {}
    for k, v in vals.items():
        if 0 < v < 1:
            lam_of[k] = -1 / mp.log(v)
    hits = sorted((abs(l / need - 1), k) for k, l in lam_of.items() if abs(l / need - 1) <= win)
    distinct = {}
    for k, l in lam_of.items():
        distinct.setdefault(mp.nstr(l, 25), k)
    band = [l for l in (mp.mpf(s) for s in distinct) if need / 2 <= l <= 2 * need]
    expected = len(band) * 2 * mp.log(1 + win) / mp.log(4)
    nearest = sorted((abs(lam_of[k] / need - 1), k) for k in distinct.values())[:5]
    out["P4"] = {"family_size": len(vals), "states_in_0_1": len(lam_of), "distinct_scales": len(distinct),
                 "distinct_in_band_need_x_half_to_2": len(band),
                 "expected_hits_if_random": mp.nstr(expected, 6),
                 "hits_within_8G_window": [[k, mp.nstr(d, 6)] for d, k in hits],
                 "nearest_five": [[k, mp.nstr(lam_of[k], 12), mp.nstr(d * 100, 5) + " %"] for d, k in nearest]}

    # ---- P5 coincidence probability ----
    w = 2 * mp.log(1 + win)
    r1 = {"E0_tower": mp.mpf(1) / (q * (q - 1)) / (1 - hb**2), "E0_order0": mp.mpf(1) / (q * (q - 1)),
          "m_e": mp.mpf(1), "8G": G8,
          "ruled_unit": -1 / mp.log(q**3 * (q**4 + 1) / (q**2 + 1) ** 2), "dressed": G8 / hb**2}
    L1 = mp.log(max(r1.values()) / min(r1.values()))
    vol = {k: (G8 if v is None else vol_at(k, DPS) if v == "registry" else mp.mpf(v)) for k, v in VOLUMES.items()}
    menu = {f"{k}x{f}": v * mp.mpf(f) for k, v in vol.items() for f in ("0.5", "1", "2")}
    L2 = mp.log(max(menu.values()) / min(menu.values()))
    vhits = sorted((abs(v / need - 1), k) for k, v in menu.items() if abs(v / need - 1) <= win)

    def p_any(N, L):
        return 1 - (1 - w / L) ** N

    out["P5"] = {"window_log_width": mp.nstr(w, 6),
                 "round1_menu": {"N": len(r1), "log_range": mp.nstr(L1, 6), "p_any_hit": mp.nstr(p_any(len(r1), L1), 4)},
                 "volume_menu": {"N": len(menu), "log_range": mp.nstr(L2, 6), "p_any_hit": mp.nstr(p_any(len(menu), L2), 4),
                                 "hits": [[k, mp.nstr(d * 100, 5) + " %"] for d, k in vhits]},
                 "note": "log-uniform prior; a probability for the menu, not for the 8G route"}
    # ---- Round 5 (preregistered in 2026-12-03-c9-lambda-round5-cal-anchors-preregistration.md):
    # one KMS temperature checked against the calibration anchors (owner-ruled words).
    mmu = me * mp.mpf(codata("muon-electron mass ratio").value_str)
    mpi_mev = mp.mpf("139.57039")  # PDG 2024 charged pion mass, MeV (CAL-3 proxy; comparison only)
    mtau_mev = mp.mpf("1776.93")   # PDG 2024 tau mass, MeV (comparison only)
    words = {"e": [1, 2, 1], "mu": [1, 1, 1, 1, -2], "tau": [1, 1, -2, 1, -2], "pi": [1, 1]}
    trs = {k: tr_d(q, w) for k, w in words.items()}
    lne = mp.log(trs["e"])
    r5 = {"traces": {k: mp.nstr(v, 15) for k, v in trs.items()}}
    r5["K1_mmu_over_me_pred"] = mp.nstr(mp.log(trs["mu"]) / lne, 12)
    r5["K1_mmu_over_me_CODATA"] = mp.nstr(mmu / me, 12)
    r5["K4_mtau_over_me_pred"] = mp.nstr(mp.log(trs["tau"]) / lne, 12)
    r5["K4_mtau_over_me_PDG"] = mp.nstr(mtau_mev / me, 12)
    for key, mass, t in (("K2_muon_anchor", mmu, trs["mu"]), ("K3_pion_anchor", mpi_mev, trs["pi"]),
                         ("electron_anchor_ruled", me, trs["e"])):
        if t >= 1:
            r5[key] = {"note": "trace >= 1: anchor energy not positive", "trace": mp.nstr(t, 15)}
            continue
        r5[key] = row(mass / (-mp.log(t)) / me)
    # Release bookkeepings on record (C9-F rules R1-R3, kms witness), on the ruled unit, with and
    # without C9-H (Q = release, or release - m_e).
    kw = __import__("json").loads((_HERE.parent / "qbeta-nine-strand-kms-amplitude.witness.json").read_text())
    rel = {k: mp.mpf(v) for k, v in kw["C9F_extra_rule_candidates"]["release_over_Lambda"].items()}
    unit = -1 / lne
    r5["releases_on_ruled_unit"] = {}
    for k, r in rel.items():
        r5["releases_on_ruled_unit"][k] = {"with_C9H": row(unit * r / (2 * lq)),
                                           "without_C9H_err_pct": mp.nstr(100 * ((unit * r - 1) * me / Qexp - 1), 6)}
    r5["needed_release_over_Lambda_on_ruled_unit"] = mp.nstr(Qexp / me / unit, 12)
    out["round5"] = r5
    return out


if __name__ == "__main__":
    res = run()
    atomic_write_json(_HERE.with_name("qbeta-c9-lambda-8g-derivation.witness.json"), _WB.stamp_staleness_metadata(res, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1)
    print(_HERE.with_name("qbeta-c9-lambda-8g-derivation.witness.json"))
