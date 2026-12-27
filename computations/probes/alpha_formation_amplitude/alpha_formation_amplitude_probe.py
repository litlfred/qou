#!/usr/bin/env python3
"""Absolute α formation amplitude for 212Po from the exact oscillator four-body overlap.
See PREREGISTRATION.md. Exact part: sympy rationals/radicals (jj->LS 9j, pair projections
onto relative 0s by symbolic Gaussian integrals). Numeric part: mpmath evaluation of the
resulting closed form at the touching radius, compared with S_req (comparison only)."""
from __future__ import annotations
import json
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
import sys
from pathlib import Path

import sympy as sp
from sympy.physics.wigner import wigner_9j
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations", _ROOT / "computations" / "substrate",
           _ROOT / "computations" / "probes" / "coulomb_alpha_one_radius"):
    sys.path.insert(0, str(_p))

a, b, u, x = sp.symbols("a b u x", nonnegative=True)


def radial_norm(n, l):
    return sp.sqrt(2 * sp.factorial(n) / sp.gamma(n + l + sp.Rational(3, 2)))


def lag(n, l, t):
    return sp.assoc_laguerre(n, l + sp.Rational(1, 2), t)


def project_rel0s(n1, n2, l, ncm):
    """Bracket <ncm 0, rel 0s; 0 | (n1 l, n2 l) L=0> (b = 1, equal masses) and the
    squared norm of the full projected cm function (F1)."""
    # r1 = (R + r)/sqrt2, r2 = (R - r)/sqrt2 ; |R| = a, |r| = b, cos(R,r) = u
    r1sq = (a**2 + b**2 + 2 * a * b * u) / 2
    r2sq = (a**2 + b**2 - 2 * a * b * u) / 2
    d12 = (a**2 - b**2) / 2
    # r1^l r2^l P_l(cos12) as a polynomial in d12 and r1sq*r2sq
    t = sp.Symbol("t")
    Pl = sp.Poly(sp.legendre(l, t), t)
    solid = sum(c * d12**m[0] * (r1sq * r2sq) ** sp.Rational(l - m[0], 2) for m, c in Pl.terms())
    solid = sp.expand(solid)
    ang = (-1) ** l * sp.sqrt(2 * l + 1) / (4 * sp.pi)
    psi_poly = radial_norm(n1, l) * radial_norm(n2, l) * lag(n1, l, r1sq) * lag(n2, l, r2sq) * solid * ang
    phi_rel = radial_norm(0, 0) / sp.sqrt(4 * sp.pi)               # times e^{-b^2/2}
    # cm function f(R): integrate over r (angles: 2π ∫du, radial b) ; Gaussian e^{-(a^2+b^2)/2} e^{-b^2/2}
    integrand = sp.expand(psi_poly * phi_rel)
    ang_int = sp.integrate(integrand, (u, -1, 1)) * 2 * sp.pi
    f_poly = sp.integrate(sp.expand(ang_int * b**2) * sp.exp(-b**2), (b, 0, sp.oo))   # f(R) = f_poly * e^{-a^2/2}
    f_poly = sp.simplify(f_poly)
    phi_cm = radial_norm(ncm, 0) * lag(ncm, 0, a**2) / sp.sqrt(4 * sp.pi)
    br = sp.nsimplify(sp.simplify(4 * sp.pi * sp.integrate(sp.expand(f_poly * phi_cm * a**2) * sp.exp(-a**2), (a, 0, sp.oo))))
    norm2 = sp.simplify(4 * sp.pi * sp.integrate(sp.expand(f_poly**2 * a**2) * sp.exp(-a**2), (a, 0, sp.oo)))
    return sp.radsimp(br), sp.radsimp(norm2)


def jj_to_ls0(l):
    """Amplitude of L=0,S=0 in (l 1/2)j^2 J=0 with j = l ± 1/2 (both give the same |amp|; sign kept)."""
    out = {}
    for j in (l + sp.Rational(1, 2), l - sp.Rational(1, 2)):
        out[j] = sp.sqrt((2 * j + 1) ** 2) * wigner_9j(l, sp.Rational(1, 2), j, l, sp.Rational(1, 2), j, 0, 0, 0)
    return out


def main() -> int:
    res = {}
    # F0: (0s)^4 -> alpha
    b0, n0 = project_rel0s(0, 0, 0, 0)
    res["F0_bracket_0s0s"] = str(b0)
    # pairs: protons 1h9/2 (n=0,l=5) -> cm n=5 ; neutrons 2g9/2 (n=1,l=4) -> cm n=6
    bp, np_ = project_rel0s(0, 0, 5, 5)
    bn, nn_ = project_rel0s(1, 1, 4, 6)
    # pair cms (both l=0) -> alpha cm n=11, relative 0s
    ba, na_ = project_rel0s(5, 6, 0, 11)
    jp = jj_to_ls0(5)[sp.Rational(9, 2)]
    jn = jj_to_ls0(4)[sp.Rational(9, 2)]
    c = sp.radsimp(jp * jn * bp * bn * ba)
    res.update({"jjLS_h9/2": str(jp), "jjLS_g9/2": str(jn), "TM_pp": str(bp), "TM_nn": str(bn), "TM_alpha": str(ba),
                "c": str(c), "c2": str(sp.nsimplify(c**2))})
    f1 = all(sp.simplify(B**2 - N) == 0 for B, N in ((bp, np_), (bn, nn_), (ba, na_), (b0, n0)))
    print(json.dumps(res, indent=1), "F1", f1, flush=True)

    import coulomb_alpha_one_radius_probe as P  # noqa: E402
    from qou_substrate.precision import set_compute_dps  # noqa: E402
    set_compute_dps(P.WORK_DPS)  # explicit: do not rely on the imported module having raised dps
    mp = P.mp
    one, two, three, four = (mp.mpf(k) for k in (1, 2, 3, 4))
    cf = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / 2
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = P.codata("speed of light in vacuum").value * mp.mpf("1e15")
    m_e = P.codata("electron mass energy equivalent in mev").value
    u_ = P.codata("atomic mass constant energy equivalent in mev").value
    m_n = P.codata("proton mass energy equivalent in mev").value
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    r0 = cf * lam
    ad = 208
    hw = mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * hbar_c ** 2 / (m_n * r0 ** 2) / mp.cbrt(ad)
    bosc = hbar_c / mp.sqrt(m_n * hw)
    brel = bosc / mp.sqrt(four * ad / (ad + 4))
    rt = r0 * (mp.cbrt(ad) + mp.cbrt(4))
    c2 = mp.mpf(sp.N(c**2, 40))
    nr = 11
    x_ = rt / brel
    Rn = mp.sqrt(2 * mp.factorial(nr) / mp.gamma(nr + mp.mpf(3) / 2)) * mp.laguerre(nr, mp.mpf(1) / 2, x_**2) * mp.exp(-x_**2 / 2)
    F2 = c2 * Rn**2 / brel**3
    s_th = rt**3 * F2 / 3
    # S_req for 212Po (comparison only; NUBASE2020 294.4 ns)
    aq = one / P.ALPHA.solve_form_b_alpha_inv(P.q_at(dps=P.WORK_DPS))
    ame = P.ALPHA.load_ame2020_by_za(P.ALPHA.AME_JSON_PATH)
    ea, ep, ed = ame[(2, 4)], ame[(84, 212)], ame[(82, 208)]
    Q = (mp.mpf(ep["mass_excess_keV"]) - mp.mpf(ed["mass_excess_keV"]) - mp.mpf(ea["mass_excess_keV"])) / 1000
    m_alpha = four * u_ + mp.mpf(ea["mass_excess_keV"]) / 1000 - two * m_e
    m_d = ad * u_ + mp.mpf(ed["mass_excess_keV"]) / 1000 - 82 * m_e
    mu = m_d * m_alpha / (m_d + m_alpha)
    w = P.ALPHA.gamow_wkb_half_life_s(82, ad, Q, mu, r0, aq, hbar_c, c_fm_s)
    s_req = w["T_half_s"] / mp.mpf("294.4e-9")
    d = mp.log10(s_th / s_req)
    out = {"hbar_omega_MeV": mp.nstr(hw, 8), "b_fm": mp.nstr(bosc, 8), "b_rel_fm": mp.nstr(brel, 8),
           "R_touch_fm": mp.nstr(rt, 8), "c2": mp.nstr(c2, 12), "S_th_wigner": mp.nstr(s_th, 8),
           "S_req_212Po": mp.nstr(s_req, 8), "d_dex": mp.nstr(d, 6), "d_c2_dex": mp.nstr(mp.log10(c2 / s_req), 6)}
    checks = {"F0": sp.simplify(b0 - 1) == 0 or sp.simplify(b0 + 1) == 0, "F1": bool(f1),
              "F2_in_literature_band": -2 <= d <= -1, "F3_kappa_derived": abs(d) <= mp.mpf("0.3")}
    print(json.dumps(out, indent=1), json.dumps(checks))
    atomic_write_json(_HERE / "alpha-formation-amplitude.witness.json",
        q0_stamped({"id": "alpha-formation-amplitude-212Po", "prereg": "PREREGISTRATION.md", "exact": res, "data": out,
         "checks": {k: bool(v) for k, v in checks.items()}}, "proton"), indent=1, ensure_ascii=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
