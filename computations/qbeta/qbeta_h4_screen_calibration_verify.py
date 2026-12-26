#!/usr/bin/env python3
"""qbeta_h4_screen_calibration_verify.py — bean qou-tti3 (8we6 critical-eye):
adversarial re-verification of the O(u^4) screen machinery BEFORE building on
its nine negatives.

The Route-A gate-fail audit (2026-07-13) and the mid-word screen rest on an
UNSTATED calibration identity between the cheap criterion and the full ladder:

    Delta(net)_4 = f(q) * Delta(net)_3,   phi_i := [s^i] log f(1+s)
    =>  Dc2 = phi_4 / U2[4]                      (U2 = s-series of u^2)
        Dc3 = (phi_6 - Dc2 * U2[6]) / U3[6]      (U3 = s-series of u^3)

with u = b*hbar_q^2, b = sqrt(q^4+q^2+1)/(q^2+1), hbar_q = (q-1)/q, so
U2[4] = b(1)^2 = 3/4 and U3[6] = b(1)^3 = 3*sqrt(3)/8. If this identity is
wrong, the screen's FAIL verdicts are miscalibrated and the nine negatives
are unreliable. This probe verifies it three independent ways:

  [1] SYMBOLIC: derive U2/U3 series from the ladder's own u(q), state the
      identity exactly.
  [2] SYNTHETIC TEST VECTORS: run the actual ladder solver (ladder_cks) on
      dnet3 * g(q) for three constructed g with known log-series (t^4, t^2,
      t^3 seeds; t = q-1) and check the predicted Dc2/Dc3 EXACTLY. These are
      machinery test vectors, not physics candidates — nothing is tuned.
  [3] CROSS-PROBE + INDEPENDENT ENGINE: recompute phi_4/phi_6 for all nine
      published candidates (three Route-A framings + six mid-word) with
      (i) the sympy screen method and (ii) an independent Cauchy-integral
      engine (mpmath.taylor method='quad' — no sympy series), then check the
      Route-A full-ladder c2 shifts (+12, +13/6, -40 exactly) against
      Dc2 = (4/3)*phi_4.

Also reports the screen's documented blind spot: the odd coefficients
[s^5], [s^7] of log f (odd-ladder leakage) for all nine candidates, which
the even-only criterion never inspects.

auditOnly; NO production wiring; NO fit. Scope-(a) throughout.
Witness: qbeta-h4-screen-calibration-verify.witness.json
"""
from __future__ import annotations

from fractions import Fraction
import json
import sys
import time
from pathlib import Path

import sympy as sp
import mpmath
from mpmath import mp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ROOT))

from qbeta_h4_route_a_gate_probe import (  # noqa: E402
    q, s, ladder_cks,
)

NS = 8  # series order for the calibration algebra

# Exact Laurent polynomials in Q[q, q^-1] represented as {exp: Fraction}
_LP_ONE = {0: Fraction(1)}
_LP_HA = {1: Fraction(1), -1: Fraction(-1)}
_LP_NEG_HA = {1: Fraction(-1), -1: Fraction(1)}
_LP_NEG_HALF_HA = {1: Fraction(-1, 2), -1: Fraction(1, 2)}


def _lp_add(a, b):
    out = dict(a)
    for e, c in b.items():
        nv = out.get(e, Fraction(0)) + c
        if nv:
            out[e] = nv
        elif e in out:
            del out[e]
    return out


def _lp_sub(a, b):
    out = dict(a)
    for e, c in b.items():
        nv = out.get(e, Fraction(0)) - c
        if nv:
            out[e] = nv
        elif e in out:
            del out[e]
    return out


def _lp_mul(a, b):
    out = {}
    for e1, c1 in a.items():
        for e2, c2 in b.items():
            e = e1 + e2
            nv = out.get(e, Fraction(0)) + c1 * c2
            if nv:
                out[e] = nv
            elif e in out:
                del out[e]
    return out


def _lp_to_sympy(lp):
    if not lp:
        return sp.Integer(0)
    return sum(sp.Rational(c.numerator, c.denominator) * q**e for e, c in sorted(lp.items()))


def _inv_lp(gen):
    return {(gen,): _LP_ONE, (): _LP_NEG_HA}


def _mul_terms_lp(a_terms, b_terms):
    res = {}
    for wa, ca in a_terms.items():
        for wb, cb in b_terms.items():
            w = wa + wb
            prod = _lp_mul(ca, cb)
            if not prod:
                continue
            prev = res.get(w)
            merged = prod if prev is None else _lp_add(prev, prod)
            if merged:
                res[w] = merged
            elif w in res:
                del res[w]
    return res


def _reduce_lp(terms_dict, max_iterations=20000):
    terms = {w: c for w, c in terms_dict.items() if c}
    changed, iteration = True, 0
    while changed and iteration < max_iterations:
        changed = False
        new_terms = {}
        for word, coeff in terms.items():
            if not coeff:
                continue
            reduced_this = False
            for pos in range(len(word) - 1):
                if word[pos] == word[pos + 1] and word[pos] >= 0:
                    i = word[pos]
                    w1 = word[:pos] + (i,) + word[pos + 2:]
                    w2 = word[:pos] + word[pos + 2:]
                    c1 = _lp_mul(coeff, _LP_HA)
                    m1 = c1 if w1 not in new_terms else _lp_add(new_terms[w1], c1)
                    if m1:
                        new_terms[w1] = m1
                    elif w1 in new_terms:
                        del new_terms[w1]
                    m2 = coeff if w2 not in new_terms else _lp_add(new_terms[w2], coeff)
                    if m2:
                        new_terms[w2] = m2
                    elif w2 in new_terms:
                        del new_terms[w2]
                    reduced_this = changed = True
                    break
            if reduced_this:
                continue
            for pos in range(len(word) - 1):
                i_gen, j_gen = word[pos], word[pos + 1]
                if abs(i_gen - j_gen) >= 2 and i_gen > j_gen and i_gen >= 0 and j_gen >= 0:
                    nw = word[:pos] + (j_gen, i_gen) + word[pos + 2:]
                    mn = coeff if nw not in new_terms else _lp_add(new_terms[nw], coeff)
                    if mn:
                        new_terms[nw] = mn
                    elif nw in new_terms:
                        del new_terms[nw]
                    reduced_this = changed = True
                    break
            if reduced_this:
                continue
            for pos in range(len(word) - 2):
                a, b, c = word[pos], word[pos + 1], word[pos + 2]
                if a == c and a >= 0 and b >= 0 and abs(a - b) == 1 and (b, a, b) < (a, b, a):
                    nw = word[:pos] + (b, a, b) + word[pos + 3:]
                    mn = coeff if nw not in new_terms else _lp_add(new_terms[nw], coeff)
                    if mn:
                        new_terms[nw] = mn
                    elif nw in new_terms:
                        del new_terms[nw]
                    reduced_this = changed = True
                    break
            if not reduced_this:
                mn = coeff if word not in new_terms else _lp_add(new_terms[word], coeff)
                if mn:
                    new_terms[word] = mn
                elif word in new_terms:
                    del new_terms[word]
        terms = new_terms
        iteration += 1
    assert iteration < max_iterations, "reducer did not terminate"
    return terms


def _crossing_lp(type_i, type_j, gen):
    if type_i == type_j == "u":
        return {(gen,): _LP_ONE}
    if type_i == type_j == "d":
        return {(gen,): _LP_ONE, (): _LP_NEG_HA}
    if {type_i, type_j} == {"u", "d"}:
        return {(gen,): _LP_ONE, (): _LP_NEG_HALF_HA}
    return {(gen,): _LP_ONE}


def _baryon_lp(core, types):
    elem = dict(core)
    for i in range(len(types)):
        for j in range(i + 1, len(types)):
            elem = _reduce_lp(_mul_terms_lp(elem, _crossing_lp(types[i], types[j], i)))
    return elem


def _conj_s2_lp(terms):
    return _reduce_lp(_mul_terms_lp(_mul_terms_lp({(2,): _LP_ONE}, terms), _inv_lp(2)))


def _net_lp(terms):
    acc = {}
    for coeff in terms.values():
        acc = _lp_add(acc, coeff)
    return acc


def _build_all_fast():
    """Exact Q[q, q^-1] rebuild of H3 baseline, 6 mid-word candidates, and 3 Route-A framings."""
    sig1_inv = _inv_lp(1)
    unit = _reduce_lp(_mul_terms_lp({(0,): _LP_ONE}, sig1_inv))
    b3 = _reduce_lp(_mul_terms_lp(_reduce_lp(_mul_terms_lp(unit, unit)), unit))
    n3, p3 = _baryon_lp(b3, ["u", "d", "d"]), _baryon_lp(b3, ["u", "u", "d"])
    dnet3_lp = _lp_sub(_net_lp(n3), _net_lp(p3))

    comm12 = _reduce_lp(_mul_terms_lp(
        _mul_terms_lp({(1,): _LP_ONE}, {(2,): _LP_ONE}),
        _mul_terms_lp(_inv_lp(1), _inv_lp(2)),
    ))
    comm21i = _reduce_lp(_mul_terms_lp(
        _mul_terms_lp({(2,): _LP_ONE}, _inv_lp(1)),
        _mul_terms_lp(_inv_lp(2), {(1,): _LP_ONE}),
    ))
    core5 = _reduce_lp(_mul_terms_lp(_mul_terms_lp(_mul_terms_lp(_mul_terms_lp(
        unit, {(2,): _LP_ONE}), unit), _inv_lp(2)), unit))

    def baryon_c6(types):
        elem = dict(b3)
        pairs = [(0, 1), (0, 2), (1, 2)]
        for idx, (i, j) in enumerate(pairs):
            elem = _reduce_lp(_mul_terms_lp(elem, _crossing_lp(types[i], types[j], i)))
            if idx == 0:
                elem = _reduce_lp(_mul_terms_lp(elem, {(2,): _LP_ONE}))
            elif idx == 1:
                elem = _reduce_lp(_mul_terms_lp(elem, _inv_lp(2)))
        return elem

    core1 = _conj_s2_lp(b3)
    e_word = {(1, 2, 1): _LP_ONE}
    sig2 = {(2,): _LP_ONE}
    unit4 = _reduce_lp(_mul_terms_lp(_mul_terms_lp(unit, sig2), sig1_inv))
    b4 = _reduce_lp(_mul_terms_lp(_reduce_lp(_mul_terms_lp(unit4, unit4)), unit4))

    framings_lp = {
        "A1_brane_hopf_strand": (_baryon_lp(b3, ["u", "d", "d", "b"]),
                                 _baryon_lp(b3, ["u", "u", "d", "b"])),
        "A2_lepton_strand": (_reduce_lp(_mul_terms_lp(n3, e_word)),
                             _reduce_lp(_mul_terms_lp(p3, e_word))),
        "A3_brunnian4_core": (_baryon_lp(b4, ["u", "d", "d"]),
                              _baryon_lp(b4, ["u", "u", "d"])),
    }
    cands_lp = {
        "C1_conj_core": (_baryon_lp(core1, ["u", "d", "d"]), _baryon_lp(core1, ["u", "u", "d"])),
        "C2_conj_baryon": (_conj_s2_lp(n3), _conj_s2_lp(p3)),
        "C3_comm_12_append": (_reduce_lp(_mul_terms_lp(n3, comm12)), _reduce_lp(_mul_terms_lp(p3, comm12))),
        "C4_comm_21inv_append": (_reduce_lp(_mul_terms_lp(n3, comm21i)), _reduce_lp(_mul_terms_lp(p3, comm21i))),
        "C5_straddle_core": (_baryon_lp(core5, ["u", "d", "d"]), _baryon_lp(core5, ["u", "u", "d"])),
        "C6_crossing_straddle": (baryon_c6(["u", "d", "d"]), baryon_c6(["u", "u", "d"])),
    }
    return dnet3_lp, framings_lp, cands_lp


def _frac_ser_inv(a, order):
    inv0 = Fraction(1) / a[0]
    out = [Fraction(0)] * (order + 1)
    out[0] = inv0
    for n in range(1, order + 1):
        acc = Fraction(0)
        for k in range(1, n + 1):
            if a[k]:
                acc += a[k] * out[n - k]
        out[n] = -acc * inv0
    return out


def _frac_ser_mul(a, b, order):
    out = [Fraction(0)] * (order + 1)
    for i, ai in enumerate(a):
        if ai:
            for j in range(order + 1 - i):
                if b[j]:
                    out[i + j] += ai * b[j]
    return out


def log_f_coeffs_sympy(dnet3, dnet4, order=7):
    """Exact [s^1..s^order] of log(dnet4/dnet3) via exact QQ[[s]] logarithmic derivative."""
    f = sp.cancel(sp.together(dnet4) / sp.together(dnet3))
    num, den = sp.fraction(sp.together(f.subs(q, 1 + s)))
    p_num = sp.Poly(sp.expand(num), s, domain="QQ")
    p_den = sp.Poly(sp.expand(den), s, domain="QQ")
    a = [Fraction(0)] * (order + 1)
    b = [Fraction(0)] * (order + 1)
    for (deg,), c in p_num.terms():
        if deg <= order:
            a[deg] = Fraction(int(c.p), int(c.q))
    for (deg,), c in p_den.terms():
        if deg <= order:
            b[deg] = Fraction(int(c.p), int(c.q))
    f_ser = _frac_ser_mul(a, _frac_ser_inv(b, order), order)
    f_deriv = [Fraction(n + 1) * f_ser[n + 1] for n in range(order)] + [Fraction(0)]
    q_ser = _frac_ser_mul(f_deriv, _frac_ser_inv(f_ser, order), order)
    return [sp.Rational(q_ser[i - 1].numerator, q_ser[i - 1].denominator * i)
            for i in range(1, order + 1)]


def _laurent_eval_mp(expr):
    """Compile a Laurent polynomial in q into a fast exact-Horner mpmath evaluator."""
    num, den = sp.fraction(sp.together(expr))
    p_num = sp.Poly(sp.expand(num), q, domain="QQ")
    p_den = sp.Poly(sp.expand(den), q, domain="QQ")
    num_c = [mp.mpf(int(c.p)) / mp.mpf(int(c.q)) for c in p_num.all_coeffs()]
    den_c = [mp.mpf(int(c.p)) / mp.mpf(int(c.q)) for c in p_den.all_coeffs()]

    def _ev(qv):
        return mp.polyval(num_c, qv) / mp.polyval(den_c, qv)

    return _ev


def log_f_coeffs_numeric(dnet3, dnet4, order=7, radius="0.08"):
    """Independent engine: extract [s^1..s^order] of log(f(1+s)) by a Cauchy
    contour integral (mpmath.taylor method='quad') — well-conditioned and
    genuinely independent of sympy's symbolic series algorithm.

    f = dnet4/dnet3; both vanish to first order at q=1 so f(1)=L (finite,
    nonzero) and g(s)=log(f(1+s)) is analytic on a disk about 0 (as long as
    f has no zero inside). We integrate g on the complex circle |s|=radius;
    the principal-branch log is single-valued there when f is zero-free in
    the disk. The constant coefficient (log L, branch-dependent) is discarded;
    only s^1..s^order are compared. (The quad method is well-conditioned at
    order 8, unlike a Vandermonde fit on clustered points.)
    """
    f3 = _laurent_eval_mp(dnet3)
    f4 = _laurent_eval_mp(dnet4)

    def g(sv):
        qv = 1 + sv
        return mpmath.log(f4(qv) / f3(qv))

    coeffs = mpmath.taylor(g, 0, order, method="quad", radius=mp.mpf(radius))
    return [coeffs[i] for i in range(1, order + 1)]


def main() -> int:
    with mp.workdps(max(60, mp.dps)):
        return _run_main()


def _run_main() -> int:
    t0 = time.monotonic()
    print("=" * 78)
    print(" 8we6 critical-eye: screen-calibration verification (bean qou-tti3)")
    print("=" * 78)

    # ── [0] rebuild H3 baseline + candidates via exact Q[q, q^-1] reducer ──
    dnet3_lp, framings_lp, cands_lp = _build_all_fast()
    dnet3 = _lp_to_sympy(dnet3_lp)
    print(f"\n[0] rebuilt H3 Delta(net) + six mid-word candidates "
          f"({time.monotonic()-t0:.1f}s)")

    # ── [1] symbolic calibration identity from the ladder's own u(q) ──
    hbar = (q - 1) / q
    b = sp.sqrt(q**4 + q**2 + 1) / (q**2 + 1)
    u = b * hbar**2
    u_ser = sp.series(u.subs(q, 1 + s), s, 0, NS + 1).removeO()
    u2_ser = sp.expand(u_ser * u_ser)
    u3_ser = sp.expand(u2_ser * u_ser)
    U2 = [sp.simplify(sp.nsimplify(u2_ser.coeff(s, i))) for i in range(NS + 1)]
    U3 = [sp.simplify(sp.nsimplify(u3_ser.coeff(s, i))) for i in range(NS + 1)]
    ok_u24 = sp.simplify(U2[4] - sp.Rational(3, 4)) == 0
    ok_u36 = sp.simplify(U3[6] - 3 * sp.sqrt(3) / 8) == 0
    print(f"\n[1] U2[4] = {U2[4]}  (== 3/4: {ok_u24})")
    print(f"    U2[6] = {U2[6]}")
    print(f"    U3[6] = {U3[6]}  (== 3*sqrt(3)/8: {ok_u36})")
    print("    identity: Dc2 = (4/3)*phi_4 ;  Dc3 = (phi_6 - Dc2*U2[6]) / U3[6]")

    # ── [2] synthetic test vectors through the REAL ladder solver ──
    t = q - 1
    vectors = {
        "V1_t4_seed": 1 + t**4,      # phi_4 = 1, phi_6 = 0
        "V2_t2_seed": 1 + t**2,      # phi_2 = 1, phi_4 = -1/2, phi_6 = 1/3
        "V3_t3_seed": 1 + t**3,      # odd seed: phi_3 = 1, phi_4 = 0, phi_6 = -1/2
    }
    print("\n[2] synthetic test vectors (real ladder_cks run on dnet3*g):")
    c_base, _ = ladder_cks(dnet3, label="H3-baseline")
    vec_results = {}
    for name, g in vectors.items():
        phis = log_f_coeffs_sympy(dnet3, sp.expand(dnet3 * g))
        pred_dc2 = sp.simplify(phis[3] * sp.Rational(4, 3))
        pred_dc3 = sp.simplify((phis[5] - pred_dc2 * U2[6]) / U3[6])
        c_syn, _ = ladder_cks(sp.expand(dnet3 * g), label=name)
        dc2 = sp.simplify(c_syn[2] - c_base[2])
        dc3 = sp.simplify(c_syn[3] - c_base[3])
        ok2 = sp.simplify(dc2 - pred_dc2) == 0
        ok3 = sp.simplify(dc3 - pred_dc3) == 0
        if not ok2:  # exact simplify can miss surds; confirm numerically
            ok2 = abs(mp.mpf(str(sp.N(dc2 - pred_dc2, 40)))) < mp.mpf("1e-30")
        if not ok3:
            ok3 = abs(mp.mpf(str(sp.N(dc3 - pred_dc3, 40)))) < mp.mpf("1e-30")
        print(f"    {name}: phi_4={phis[3]}  phi_6={phis[5]}  "
              f"Dc2 pred={pred_dc2} meas={sp.nsimplify(dc2)} [{ok2}]  "
              f"Dc3 pred≈{sp.N(pred_dc3, 12)} meas≈{sp.N(dc3, 12)} [{ok3}]")
        vec_results[name] = {
            "g": str(g), "phi_4": str(phis[3]), "phi_6": str(phis[5]),
            "dc2_pred": str(pred_dc2), "dc2_measured": str(sp.nsimplify(dc2)),
            "dc3_pred": str(sp.N(pred_dc3, 30)), "dc3_measured": str(sp.N(dc3, 30)),
            "dc2_match": bool(ok2), "dc3_match": bool(ok3),
        }

    # ── [3] nine published candidates: two-engine phi + cross-probe check ──
    print("\n[3] nine published candidates — sympy vs independent numeric phi:")
    # published full-ladder c2 shifts (exact, from the Route-A audit)
    published_dc2 = {"A1_brane_hopf_strand": sp.Integer(12),
                     "A2_lepton_strand": sp.Rational(13, 6),
                     "A3_brunnian4_core": sp.Integer(-40)}

    nine = {}
    for name, (en, ep) in {**framings_lp, **cands_lp}.items():
        dnet4_lp = _lp_sub(_net_lp(en), _net_lp(ep))
        if dnet4_lp == dnet3_lp:
            nine[name] = {"verdict": "TRIVIAL (== Delta(net)_3)"}
            print(f"    {name:22s}: TRIVIAL")
            continue
        dnet4 = _lp_to_sympy(dnet4_lp)
        phis_sym = log_f_coeffs_sympy(dnet3, dnet4)
        phis_num = log_f_coeffs_numeric(dnet3, dnet4)
        max_dev = max(abs(mp.mpf(str(sp.N(phis_sym[i], 50))) - phis_num[i])
                      for i in range(7))
        engines_agree = max_dev < mp.mpf("1e-18")
        entry = {
            "phi": {f"s^{i+1}": str(phis_sym[i]) for i in range(7)},
            "phi_numeric_max_dev": mp.nstr(max_dev, 5),
            "engines_agree_1e-18": bool(engines_agree),
            "odd_leakage_s5": str(phis_sym[4]),
            "odd_leakage_s7": str(phis_sym[6]),
        }
        line = (f"    {name:22s}: phi_4={sp.nsimplify(phis_sym[3])}  "
                f"phi_6={sp.nsimplify(phis_sym[5])}  "
                f"engines_agree={engines_agree} (dev {mp.nstr(max_dev, 3)})")
        if name in published_dc2:
            pred = sp.simplify(phis_sym[3] * sp.Rational(4, 3))
            ok = sp.simplify(pred - published_dc2[name]) == 0
            entry["dc2_pred_from_phi4"] = str(pred)
            entry["dc2_published"] = str(published_dc2[name])
            entry["cross_probe_match"] = bool(ok)
            line += f"  Dc2 pred={pred} vs published={published_dc2[name]} [{ok}]"
        print(line)
        nine[name] = entry

    # ── witness ──
    xchecks = [v for v in nine.values() if "cross_probe_match" in v]
    agree = [v for v in nine.values() if "engines_agree_1e-18" in v]
    witness = {
        "computation": "qbeta-h4-screen-calibration-verify",
        "description": (
            "Critical-eye verification of the O(u^4) screen machinery (bean "
            "8we6 follow-up, qou-tti3): (1) symbolic derivation of the "
            "screen-to-ladder calibration identity Dc2=(4/3)phi_4, "
            "Dc3=(phi_6-Dc2*U2[6])/U3[6] from the ladder's own u(q); (2) three "
            "synthetic test vectors run through the real ladder solver "
            "(machinery test, not physics; nothing tuned); (3) two-engine "
            "recomputation of phi_4/phi_6 for all nine published candidates "
            "(sympy series vs independent mpmath Vandermonde fit) + cross-probe "
            "check of the Route-A exact c2 shifts against the identity. Also "
            "reports the screen's odd-coefficient blind spot [s^5],[s^7]. "
            "auditOnly; no fit; scope-(a)."
        ),
        "audit_only": True,
        "parameters": {"series_order": NS, "numeric_dps": 60,
                       "numeric_fit_h": "1e-3"},
        "calibration": {
            "U2_s4": str(U2[4]), "U2_s6": str(U2[6]), "U3_s6": str(U3[6]),
            "identity": "Dc2=(4/3)*phi_4; Dc3=(phi_6-Dc2*U2[6])/U3[6]",
        },
        "synthetic_vectors": vec_results,
        "nine_candidates": nine,
        "assertions": [
            {"label": "U2[4] == 3/4 and U3[6] == 3*sqrt(3)/8",
             "passed": bool(ok_u24 and ok_u36)},
            {"label": "all synthetic vectors: ladder shifts match identity",
             "passed": all(v["dc2_match"] and v["dc3_match"]
                           for v in vec_results.values())},
            {"label": "odd seed V3 does not shift c2 (odd-blindness confirmed)",
             "passed": vec_results["V3_t3_seed"]["dc2_measured"] == "0"},
            {"label": "both engines agree on phi to 1e-18 (all candidates)",
             "passed": all(v["engines_agree_1e-18"] for v in agree)},
            {"label": "Route-A published exact c2 shifts match (4/3)*phi_4",
             "passed": all(v["cross_probe_match"] for v in xchecks)},
        ],
    }
    witness["allPassed"] = all(a["passed"] for a in witness["assertions"])
    from witness_base import WitnessBuilder  # noqa: E402
    WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__,
                                            engine="sympy")
    import os
    witness["scriptFile"] = os.path.basename(__file__)
    witness["durationMs"] = int((time.monotonic() - t0) * 1000)
    out = HERE / "qbeta-h4-screen-calibration-verify.witness.json"
    with open(out, "w", encoding="utf-8") as f:
        json.dump(witness, f, indent=2, ensure_ascii=False, default=str)
        f.write("\n")
    print(f"\n  allPassed: {witness['allPassed']}")
    print(f"  Witness: {out.name}   ({time.monotonic() - t0:.1f}s wall)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
