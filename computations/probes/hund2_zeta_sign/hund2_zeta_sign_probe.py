#!/usr/bin/env python3
"""Hund's second rule and the spin-orbit sign from the Coulomb kernel (bean qou-zf2b).

Preregistered in PREREGISTRATION.md (this directory, commit 82a9e32218) before
this script. Exact arithmetic only (sympy rationals). No measured value.

Q1. For l^N, l = 1, 2, the energies of the largest-S terms as linear forms in
    the Slater integrals F^k (one configuration, first order), by the
    diagonal-sum method on the Slater-Condon diagonal elements. Then the
    condition for the largest-L term to be lowest among them, tested against
    F^{k'} <= F^k (k' > k) and F^k > 0, and checked on hydrogenic radial functions.
Q2. dV/dr = Q_enc(r)/r^2 for the nucleus plus a hydrogenic closed-shell density,
    exact, and its sign.
"""
from __future__ import annotations
import json
from itertools import combinations
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)
import sympy as sp
from sympy.physics.wigner import wigner_3j

HERE = Path(__file__).resolve().parent
HALF = sp.Rational(1, 2)


def ck(k, l, m1, m2):
    """Gaunt coefficient c^k(l m1, l m2) (Condon-Shortley)."""
    return sp.simplify(sp.Integer(-1) ** m1 * (2 * l + 1) * wigner_3j(l, k, l, 0, 0, 0) * wigner_3j(l, k, l, -m1, m1 - m2, m2))


def diag_energy(det, l, F):
    e = 0
    for (m1, s1), (m2, s2) in combinations(det, 2):
        for k in range(0, 2 * l + 1, 2):
            e += ck(k, l, m1, m1) * ck(k, l, m2, m2) * F[k]
            if s1 == s2:
                e -= ck(k, l, m1, m2) ** 2 * F[k]
    return sp.expand(e)


def maxS_terms(l, n, F):
    orbs = [(m, s) for m in range(-l, l + 1) for s in (HALF, -HALF)]
    dets = list(combinations(orbs, n))
    S = max(sum(o[1] for o in d) for d in dets)
    tr = {}
    for d in dets:
        if sum(o[1] for o in d) != S:
            continue
        ML = sum(o[0] for o in d)
        tr[ML] = sp.expand(tr.get(ML, 0) + diag_energy(d, l, F))
    cnt = {}
    for d in dets:
        if sum(o[1] for o in d) == S:
            ML = sum(o[0] for o in d)
            cnt[ML] = cnt.get(ML, 0) + 1
    out = {}
    for L in range(max(cnt), -1, -1):
        c = cnt.get(L, 0) - cnt.get(L + 1, 0)
        assert c in (0, 1), (l, n, L, c)  # each L occurs at most once at S max
        if c == 1:
            out[L] = sp.expand(tr.get(L, 0) - tr.get(L + 1, 0))
    return S, out


# hydrogenic radial functions P = r R, Z = 1 (as in p_shell_term_ratio.py)
r1, r2 = sp.symbols("r1 r2", positive=True)
P = {"2p": r1**2 * sp.exp(-r1 / 2) / (2 * sp.sqrt(6)),
     "3d": 4 * r1**3 * sp.exp(-r1 / 3) / (81 * sp.sqrt(30))}


def Fk(k, a):
    f1 = P[a] ** 2
    f2 = (P[a] ** 2).subs(r1, r2)
    inner = sp.integrate(f2 * r2**k, (r2, 0, r1)) / r1 ** (k + 1) + sp.integrate(f2 / r2 ** (k + 1), (r2, r1, sp.oo)) * r1**k
    return sp.nsimplify(sp.simplify(sp.integrate(sp.expand(f1 * inner), (r1, 0, sp.oo))))


report = {"bean": "qou-zf2b", "preregistration": "computations/probes/hund2_zeta_sign/PREREGISTRATION.md",
          "Q1": [], "Q2": {}}
Fs = {k: sp.Symbol(f"F{k}", positive=True) for k in (0, 2, 4)}
LLET = "SPDFGHI"
hyd = {"p": {k: Fk(k, "2p") for k in (0, 2)}, "d": {k: Fk(k, "3d") for k in (0, 2, 4)}}
print("hydrogenic F^k: 2p", hyd["p"], " 3d", hyd["d"])
for l, name in ((1, "p"), (2, "d")):
    for n in range(1, 2 * (2 * l + 1)):
        S, terms = maxS_terms(l, n, Fs)
        Ls = sorted(terms, reverse=True)
        row = {"shell": f"{name}^{n}", "S": str(S), "terms": {f"{int(2*S+1)}{LLET[L]}": str(terms[L]) for L in Ls}}
        if len(Ls) > 1:
            conds = []
            for L in Ls[1:]:
                diff = sp.expand(terms[L] - terms[Ls[0]])  # must be > 0 for H2
                # write diff = a F2 + b F4; condition with F2 >= F4 (F^4 <= F^2 in F^k units)
                a, b = diff.coeff(Fs[2]), diff.coeff(Fs[4]) if l == 2 else 0
                # Fs are the radial integrals F^k themselves. Worst case under
                # 0 < F^4 <= F^2: the difference is linear in F^4, so check both ends.
                dR = diff
                G2 = Fs[2]
                worst = min(dR.subs(Fs[4], 0), dR.subs(Fs[4], Fs[2])) if l == 2 else dR
                hval = dR.subs({Fs[2]: hyd['d'][2], Fs[4]: hyd['d'][4]}) if l == 2 else dR.subs(Fs[2], hyd['p'][2])
                conds.append({"vs": f"{int(2*S+1)}{LLET[L]}", "E_other_minus_E_H2": str(diff),
                              "F4_over_F2_threshold": str(sp.solve(sp.Eq(dR.subs(Fs[4], sp.Symbol("x")*Fs[2]), 0), sp.Symbol("x"))) if l == 2 else None,
                              "positive_for_all_0<F^4<=F^2": bool(sp.simplify(worst / G2) > 0),
                              "worst_case_over_F^2": str(sp.simplify(worst / G2)),
                              "hydrogenic_3d_value": str(sp.nsimplify(hval))})
            row["H2_conditions"] = conds
        report["Q1"].append(row)
        print(row["shell"], row["terms"], row.get("H2_conditions", ""))

# Q2: nucleus Z=1 plus 1s^2 shielded density? use neutral-like test: charge Z=2, 1s^2 hydrogenic at Z=2
r = sp.Symbol("r", positive=True)
Z = 2
rho1s = 4 * Z**3 * r**2 * sp.exp(-2 * Z * r)  # radial probability density of one 1s electron
Qenc = Z - 2 * sp.integrate(rho1s.subs(r, sp.Symbol("t", positive=True)), (sp.Symbol("t", positive=True), 0, r))
Qenc = sp.simplify(Qenc)
report["Q2"] = {"case": "He-like: nucleus Z=2 with a hydrogenic 1s^2 density at Z=2",
                "Q_enc(r)": str(Qenc), "Q_enc(0+)": str(sp.limit(Qenc, r, 0)), "Q_enc(oo)": str(sp.limit(Qenc, r, sp.oo)),
                "dV_dr": "Q_enc(r)/r^2 (Gauss, 1/r kernel)",
                "general": "For any spherical density with N_e(<r) < Z at every finite r, Q_enc > 0, so dV/dr > 0. "
                           "zeta_nl > 0 then needs the Pauli coefficient 1/(2 m^2 c^2) > 0, not in QOU."}
print("Q2", report["Q2"])
(HERE / "hund2-zeta-sign.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(report, "independent",
    reason="reads no value of q0: exact symbolic Wigner 3j / Slater-Condon spin-orbit sign checks"), script_path=__file__, engine="sympy", q0_anchor=False), indent=1) + "\n")
