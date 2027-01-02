#!/usr/bin/env python3
"""C9-Lambda round 2: anchor principles and physics readings (issue #10846).

Preregistration (committed before this script, 4c0326464):
  docs/audits/2026-12-03-c9-lambda-anchor-preregistration.md

Under one KMS temperature, an anchor m_e = -Lambda*ln(Z_X) gives Q_beta/m_e = -2 ln q / ln Z_X
(Lean: QOU.Nuclear.NineStrandC9LambdaAnchor). mpmath throughout, proton q0 pin; CODATA only at
the comparison boundary. Readings (R1-R3) are physics readings, not derivations.
"""

from __future__ import annotations

import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402

DPS = 60


def markov3(q, word):
    """Normalised Ocneanu/Markov state on H_3, convention D, of a word in s1, s2 (+/-1).

    Hecke: s^2 = h s + 1, s^-1 = s - h. Markov: tr(x s_n) = z tr(x), tr 1 = 1.
    Uses the S3 basis {1, s1, s2, s1s2, s2s1, s1s2s1} and the trace values on it.
    """
    h = q - 1 / q
    z = q**3 / (q**2 + 1)
    # trace on the standard basis T_w
    tr = {(): 1, (1,): z, (2,): z, (1, 2): z * z, (2, 1): z * z, (1, 2, 1): z * (h * z + 1)}
    # multiply basis elements: represent elements as dict reduced-word -> coeff
    red = {(): (), (1,): (1,), (2,): (2,), (1, 2): (1, 2), (2, 1): (2, 1), (1, 2, 1): (1, 2, 1)}

    def right_mul(elem, i):
        out = {}
        for w, c in elem.items():
            if w and w[-1] == i:  # T_w T_i with l(w s_i) < l(w): T_w = T_{w'} T_i
                wp = w[:-1]
                for ww, cc in ((wp + (i,), h * c), (wp, c)):
                    out[ww] = out.get(ww, 0) + cc
            else:
                ww = w + (i,)
                if ww == (2, 1, 2):
                    ww = (1, 2, 1)
                elif ww == (1, 2, 1, 2) or ww == (2, 1, 2, 1):
                    raise RuntimeError
                out[ww] = out.get(ww, 0) + c
        # normalise (2,1,2) etc. handled above; reduce words of the form (1,2,1)+(1) handled by branch
        return out

    elem = {(): mp.mpf(1)}
    for g in word:
        i, sgn = abs(g), (1 if g > 0 else -1)
        e1 = right_mul(elem, i)
        if sgn > 0:
            elem = e1
        else:  # s^-1 = s - h
            elem = {k: e1.get(k, 0) - h * elem.get(k, 0) for k in set(e1) | set(elem)}
        # canonicalise words: (1,2,1,2)-type cannot arise for length<=3 inputs handled here
        elem = {red.get(k, k): v for k, v in elem.items()}
    return mp.fsum(c * tr[w] for w, c in elem.items())


def run() -> dict:
    with mp.workdps(max(DPS + 10, mp.dps)):
        return _run()


def _run() -> dict:
    q = q_at(DPS + 10)
    lq = mp.log(q)
    me = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
    mn = mp.mpf(codata("neutron mass energy equivalent in MeV").value_str)
    mp_ = mp.mpf(codata("proton mass energy equivalent in MeV").value_str)
    Qexp = mn - mp_ - me
    G8 = 8 * mp.catalan
    h = q - 1 / q
    z = q**3 / (q**2 + 1)
    need = Qexp / (2 * me * lq)  # Lambda/m_e for exact agreement

    # sanity: brute check of the Hecke/Markov evaluator against the closed form tr(s1 s2 s1) = z(hz+1)
    Ze = markov3(q, [1, 2, 1])
    assert abs(Ze - z * (h * z + 1)) < mp.mpf(10) ** (-DPS)
    Ze_mirror = markov3(q, [-1, -2, -1])
    Ze_framed = Ze / markov3(q, [1]) ** 3

    def anchor(Z):
        return -1 / mp.log(Z)

    rows = {
        "A1a_electron_markov_D": (anchor(Ze), "m_e = -Lambda ln tr_D(s1 s2 s1)", "forced by one temperature + CAL-1 anchor, given the electron word and convention D"),
        "A1b_electron_mirror": (anchor(Ze_mirror) if Ze_mirror < 1 else None, "mirror word", "chirality choice"),
        "A1c_electron_framed": (anchor(Ze_framed) if Ze_framed < 1 else None, "divided by tr(s)^3", "normalisation choice"),
        "R2_modular_2pi": (2 * mp.pi, "Lambda = 2 pi m_e", "reading"),
        "R3a_hagedorn_vol_over_2pi": (G8 / (2 * mp.pi), "growth Vol/2pi", "reading"),
        "R3b_hagedorn_2pi_over_vol": (2 * mp.pi / G8, "inverse", "reading"),
        "C9L_8G": (G8, "C9-Lambda as stated", "selected"),
    }
    out = {"q0Anchor": "proton", "q0Value": mp.nstr(q, 30), "q0": mp.nstr(q, 30), "need_Lambda_over_me": mp.nstr(need, 15),
           "need_lnZ_over_lnq": mp.nstr(-1 / (need * lq), 15),
           "traces": {"tr_D(s1s2s1)": mp.nstr(Ze, 20), "tr_D(mirror)": mp.nstr(Ze_mirror, 20),
                      "framed": mp.nstr(Ze_framed, 20)},
           "rows": {}, "R1_required_beta0": {}}
    for k, (lam, desc, status) in rows.items():
        if lam is None:
            out["rows"][k] = {"desc": desc, "status": status, "note": "Z >= 1: anchor energy not positive"}
            continue
        Qb = 2 * lam * me * lq
        out["rows"][k] = {"Lambda_over_me": mp.nstr(lam, 12), "Qbeta_MeV": mp.nstr(Qb, 10),
                          "err_pct": mp.nstr(100 * (Qb / Qexp - 1), 6), "desc": desc, "status": status}
    lnneed = mp.log(need)
    gvals = {"ln_q": lq, "h": h, "hbar_q": 1 - 1 / q, "sinh_carrier_sq": (mp.sqrt(q) - 1 / mp.sqrt(q)) ** 2}
    for gname, g in gvals.items():
        out["R1_required_beta0"][gname] = {"g": mp.nstr(g, 12), "beta0_needed": mp.nstr(1 / (lnneed * g), 12)}
    out["lnneed"] = mp.nstr(lnneed, 12)
    # Round 3 (preregistered in 2026-12-03-c9-lambda-round3-preregistration.md): the electron word
    # weighted by the core's rule, matrix trace on the 3-dim (2,1) weight spaces W_p, W_n, / 3.
    qi = 1 / q
    pA1 = mp.matrix([[q, 0, 0], [0, 0, 1], [0, 1, h]])
    pA2i = mp.matrix([[-h, 1, 0], [1, 0, 0], [0, 0, qi]])
    nB1 = mp.matrix([[0, 1, 0], [1, h, 0], [0, 0, q]])
    nB2i = mp.matrix([[qi, 0, 0], [0, -h, 1], [0, 1, 0]])
    r3 = {}
    for nm, (s1, s2i) in (("p", (pA1, pA2i)), ("n", (nB1, nB2i))):
        s2 = s2i ** -1
        assert mp.mnorm(s1 * s2 * s1 - s2 * s1 * s2, 1) < mp.mpf(10) ** (-DPS)
        w = s1 * s2 * s1
        r3[nm] = (w[0, 0] + w[1, 1] + w[2, 2]) / 3
    out["round3"] = {}
    for k, Z in (("B1_Wp", r3["p"]), ("B2_Wn", r3["n"]), ("B3_Wp_Kweight_qinv", r3["p"] / q)):
        lam = -1 / mp.log(Z)
        Qb = 2 * lam * me * lq
        out["round3"][k] = {"Z": mp.nstr(Z, 20), "Lambda_over_me": mp.nstr(lam, 12),
                            "Qbeta_MeV": mp.nstr(Qb, 10), "err_pct": mp.nstr(100 * (Qb / Qexp - 1), 6)}
    # Look-elsewhere for R1: nearest rational beta0 = a/r, r <= 12, per coupling (relative gap).
    # Found AFTER the run, so it is reported as a coincidence check, not a candidate.
    from fractions import Fraction
    for gname, rec in out["R1_required_beta0"].items():
        b = 1 / (lnneed * gvals[gname])
        best = min((abs(b - mp.mpf(a) / r) / b, Fraction(a, r)) for r in range(1, 13) for a in range(1, 13 * 60))
        rec["nearest_rational_r_le_12"] = str(best[1])
        rec["relative_gap"] = mp.nstr(best[0], 4)
    lam125 = mp.e ** (mp.mpf(5) / (12 * h))
    Qb125 = 2 * lam125 * me * lq
    out["R1_h_beta0_12_5_posthoc"] = {"Lambda_over_me": mp.nstr(lam125, 12), "Qbeta_MeV": mp.nstr(Qb125, 10),
                                      "err_pct": mp.nstr(100 * (Qb125 / Qexp - 1), 6),
                                      "status": "post-hoc coincidence; 12/5 has no corpus origin"}
    # Round 4 (preregistered in 2026-12-03-c9-lambda-transmutation-two-temperature-preregistration.md):
    # readings only. T1/T2: Efimov-type geometric ladder, need = q^(k n) or need/unit = q^(k n);
    # report the exponent n (an integer would be the signal). T3: XXZ/TL correlation-length
    # exponent pi^2/(2 ln q) against the needed ln(Lambda/m_e). D1: core on the E0 clock.
    unit = -1 / mp.log(Ze)
    hb = 1 - 1 / q
    E0_0 = 1 / (q * (q - 1))
    E0_t = E0_0 / (1 - hb ** 2)
    r4 = {"unit_Lambda_over_me": mp.nstr(unit, 12), "need_over_unit": mp.nstr(need / unit, 12)}
    for k in (1, 2):
        r4[f"T{k}_n_need"] = mp.nstr(mp.log(need) / (k * lq), 8)
        r4[f"T{k}_n_need_over_unit"] = mp.nstr(mp.log(need / unit) / (k * lq), 8)
    r4["T3_pi2_over_2lnq"] = mp.nstr(mp.pi ** 2 / (2 * lq), 8)
    r4["T3_ln_need"] = mp.nstr(mp.log(need), 8)
    for nm, lam in (("D1_E0_order0", E0_0), ("D1_E0_tower", E0_t)):
        Qb = 2 * lam * me * lq
        r4[nm] = {"Lambda_over_me": mp.nstr(lam, 12), "Qbeta_MeV": mp.nstr(Qb, 10),
                  "err_pct": mp.nstr(100 * (Qb / Qexp - 1), 6)}
    for n in (19, 20):
        Qb = 2 * q ** n * me * lq
        r4[f"posthoc_q^{n}_err_pct"] = mp.nstr(100 * (Qb / Qexp - 1), 6)
    out["round4"] = r4
    return out


if __name__ == "__main__":
    res = run()
    atomic_write_json(Path(__file__).with_name("qbeta-c9-lambda-anchor.witness.json"), _WB.stamp_staleness_metadata(res, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1)
    print(Path(__file__).with_name("qbeta-c9-lambda-anchor.witness.json"))
