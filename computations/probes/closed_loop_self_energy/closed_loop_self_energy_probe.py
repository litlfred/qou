#!/usr/bin/env python3
"""Closed-loop self-energy probe (issue #10974). Preregistration: PREREGISTRATION.md (own commit).

Exact sympy / Fractions; mpmath at 50 dps for the cross-checks. No measured value enters E1-E6.
E7 restates the comparison numbers quoted in PR #10962 and adopts nothing.
"""
import json, re, subprocess, sys
from fractions import Fraction
from pathlib import Path
import sympy as sp
import mpmath as mp

mp.mp.dps = 50
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
results, fails = {}, []

def check(name, ok, detail):
    results[name] = {"pass": bool(ok), "detail": detail}
    print(("PASS " if ok else "FAIL ") + name + ": " + json.dumps(detail, default=str))
    if not ok:
        fails.append(name)

# ---------------- E1: components, self-writhe, linking of braid closures ----------------
def closure_data(word, n):
    """word: list of (i, sign) with sigma_i acting on positions i, i+1 (0-based)."""
    pos = list(range(n))           # pos[p] = strand id at position p
    crossings = []                 # (strand_a, strand_b, sign)
    perm = list(range(n))
    for i, s in word:
        a, b = pos[i], pos[i + 1]
        crossings.append((a, b, s))
        pos[i], pos[i + 1] = b, a
    # strand id now at position p: pos[p]; closure joins top position p to bottom position p
    nxt = {pos[p]: p for p in range(n)}   # strand pos[p] continues as strand p
    comp, seen = [], set()
    for s0 in range(n):
        if s0 in seen:
            continue
        c, s = [], s0
        while s not in seen:
            seen.add(s); c.append(s); s = nxt[s]
        comp.append(sorted(c))
    cid = {s: k for k, c in enumerate(comp) for s in c}
    f = [0] * len(comp)
    lk2 = {}
    for a, b, s in crossings:
        if cid[a] == cid[b]:
            f[cid[a]] += s
        else:
            key = tuple(sorted((cid[a], cid[b])))
            lk2[key] = lk2.get(key, 0) + s
    lk = {f"{k[0]}-{k[1]}": Fraction(v, 2) for k, v in lk2.items()}
    return {"components": comp, "sizes": [len(c) for c in comp], "self_writhe": f, "lk": lk}

P, M = +1, -1
words = {
    "neutrino": ([], 1),
    "beta_Bor": ([(0, P), (1, M)] * 3, 3),
    "electron": ([(0, P), (1, P), (0, P)], 3),
    "muon": ([(0, P)] * 4 + [(1, M)], 3),
    "tau": ([(0, P)] * 6, 2),
}
E1 = {k: closure_data(*v) for k, v in words.items()}
exp = {
    "neutrino": ([1], [0], {}),
    "beta_Bor": ([1, 1, 1], [0, 0, 0], {"pairs_all_zero": True}),
    "electron": ([2, 1], [1, 0], {"lk": Fraction(1)}),
    "muon": ([1, 2], [0, -1], {"lk": Fraction(2)}),
    "tau": ([1, 1], [0, 0], {"lk": Fraction(3)}),
}
for k, (sizes, fw, extra) in exp.items():
    d = E1[k]
    ok = d["sizes"] == sizes and d["self_writhe"] == fw
    if "lk" in extra:
        ok = ok and list(d["lk"].values()) == [extra["lk"]]
    if extra.get("pairs_all_zero"):
        ok = ok and all(v == 0 for v in d["lk"].values())
    check(f"E1_{k}", ok, {"sizes": d["sizes"], "self_writhe": d["self_writhe"],
                          "lk": {a: str(b) for a, b in d["lk"].items()}})

# ---------------- E3: Moebius energy of a round loop, exact ----------------
R, th, lam = sp.symbols("R theta lambda", positive=True)
# E = L * int_0^L (chord^-2 - D^-2) du with u = R*theta; by symmetry 2 * int_0^pi
integrand = (1 / (2 * R * sp.sin(th / 2)) ** 2 - 1 / (R * th) ** 2) * R
anti = sp.integrate(sp.simplify(integrand), th)
half = sp.limit(anti, th, sp.pi, "-") - sp.limit(anti, th, 0, "+")
E_circle = sp.simplify(2 * sp.pi * R * 2 * half)
E_scaled = sp.simplify(E_circle.subs(R, lam * R))
f_num = lambda t: 1 / (4 * mp.sin(t / 2) ** 2) - 1 / t ** 2
with mp.workdps(120):  # run 1 used 50 dps; cancellation near theta = 0 cost ~20 digits
    E_mp = 2 * mp.pi * 2 * mp.quad(f_num, [0, mp.mpf(10) ** -6, mp.mpf(10) ** -2, mp.pi / 2, mp.pi])
check("E3_moebius_round_loop_eq_4", E_circle == 4 and E_scaled == 4 and abs(E_mp - 4) < mp.mpf(10) ** -40,
      {"sympy": str(E_circle), "scaled_lambda_R": str(E_scaled), "mpmath_50dps": mp.nstr(E_mp, 45)})

# ---------------- E4: Coulomb and Biot-Savart loop self-energy with a core ----------------
x = sp.symbols("x", positive=True)       # x = a/R
th0 = 2 * sp.asin(x / 2)                 # chord = a
I_C = sp.integrate(1 / (2 * sp.sin(th / 2)), (th, th0, 2 * sp.pi - th0))
I_C = sp.simplify(-2 * sp.log(sp.tan(th0 / 4)))   # closed form; checked numerically below
I_V = sp.simplify(I_C - 4 * sp.cos(th0 / 2))     # cos(theta) = 1 - 2 sin^2(theta/2)
def num(Iexpr, xv, kind):
    t0 = 2 * mp.asin(xv / 2)
    g = (lambda t: 1 / (2 * mp.sin(t / 2))) if kind == "C" else (lambda t: mp.cos(t) / (2 * mp.sin(t / 2)))
    with mp.workdps(90):  # run 1 used 50 dps: endpoint singularity cost the last digits
        return +mp.quad(g, [t0, 2 * t0, mp.pi, 2 * mp.pi - 2 * t0, 2 * mp.pi - t0])
rows, ok4 = [], True
for e in (2, 4, 8, 16):
    xv = mp.mpf(10) ** -e
    c_cf = mp.mpf(sp.N(I_C.subs(x, sp.Rational(1, 10 ** e)), 60))
    v_cf = mp.mpf(sp.N(I_V.subs(x, sp.Rational(1, 10 ** e)), 60))
    c_q, v_q = num(I_C, xv, "C"), num(I_V, xv, "V")
    ok4 &= abs(c_cf - c_q) < mp.mpf(10) ** -35 and abs(v_cf - v_q) < mp.mpf(10) ** -35
    rows.append({"a_over_R": f"1e-{e}", "R*E_coulomb / (Q^2/4pi)": mp.nstr(c_cf, 20),
                 "minus 2ln(4R/a)": mp.nstr(c_cf - 2 * mp.log(4 / xv), 12),
                 "R*E_vortex / (rho Gamma^2 R^2/4)": mp.nstr(v_cf, 20)})
lead_C = sp.limit(I_C / sp.log(1 / x), x, 0, "+")
lead_V = sp.limit(I_V / sp.log(1 / x), x, 0, "+")
check("E4_core_dependence", ok4 and lead_C == 2 and lead_V == 2,
      {"leading_coeff_of_ln(R/a)": [str(lead_C), str(lead_V)], "rows": rows})

# ---------------- E5: corpus search for a definition of a_q / L_q ----------------
pat = r"(^|[^A-Za-z\\])(a_q|L_q)\s*(=|\\coloneqq|:=)"  # run 1 lacked the left boundary and matched \lambda_q
out = subprocess.run(["grep", "-rnE", pat, str(ROOT / "folio/quantum-observable-universe"), "--include=*.md"],
                     capture_output=True, text=True).stdout.strip().splitlines()
defs = [l for l in out if "kelvin" in l or "vortex" in l]  # run 1 also kept "Hodge core" prose
check("E5_no_definition_of_core_radius", len(defs) == 0, {"grep_pattern": pat, "hits_total": len(out),
                                                           "vortex_core_hits": defs})

# E5b, ADDED AFTER THE RUN (post hoc, not preregistered): read the E5 hits. The one vortex hit
# defines L_q = L/(2*pi), a rescaling of the filament length L, so it is not a function of q alone;
# no hit defines the core radius a_q.
a_hits = [l for l in out if re.search(r"(^|[^A-Za-z\\])a_q\s*(=|\\coloneqq|:=)", l)]
L_hits_via_L = all("L/(2\\pi)" in l or "L_q = L" in l for l in defs)
check("E5b_POSTHOC_reading", len(a_hits) == 0 and L_hits_via_L,
      {"a_q_definitions": a_hits, "L_q_hits_defined_via_physical_L": L_hits_via_L,
       "note": "post hoc; does not count toward the preregistered tally"})

# ---------------- E6: charge algebra and abelian balancing ----------------
a, b, X = sp.symbols("a b x")
selfsum = lambda Q: sum(qi ** 2 for qi in Q)
pairsum = lambda Q: sum(Q[i] * Q[j] for i in range(3) for j in range(i + 1, 3))
uud, udd = (a, a, b), (a, b, b)
d_self = sp.expand(selfsum(udd) - selfsum(uud))
d_pair = sp.expand(pairsum(udd) - pairsum(uud))
Q1, Q2 = sp.symbols("Q1 Q2")
theta = lambda Q: X ** (Q ** 2)
M = sp.simplify(theta(Q1 + Q2) / (theta(Q1) * theta(Q2)))
r_bal = sp.Rational(1, 2)  # self exponent per Q^2 = 1, pair exponent per Q1Q2 = 2
ok6 = (d_self == d_pair == sp.expand(b ** 2 - a ** 2)
       and d_self.subs({a: sp.Rational(2, 3), b: sp.Rational(-1, 3)}) == sp.Rational(-1, 3)
       and sp.simplify(M - X ** (2 * Q1 * Q2)) == 0)
check("E6_charge_algebra_and_balancing", ok6, {"d_self": str(d_self), "d_pair": str(d_pair),
                                                 "monodromy": str(M), "r_balancing": str(r_bal)})

# ---------------- E7: window for a self term (quoted #10962 numbers, nothing adopted) ----------------
Ep, lo, hi = Fraction("-0.367"), Fraction("-0.58"), Fraction("-1.30")
r_lo, r_hi = lo / Ep - 1, hi / Ep - 1
E_half = Ep * (1 + Fraction(1, 2))
ok7 = (Fraction("0.5795") < r_lo < Fraction("0.5805") and Fraction("2.5415") < r_hi < Fraction("2.5425")
       and E_half == Fraction("-0.5505"))  # exact; floats below are display only
check("E7_window", ok7, {"r_min": str(r_lo), "r_max": str(r_hi), "r_min_dec": f"{float(r_lo):.4f}",
                         "r_max_dec": f"{float(r_hi):.4f}", "E_at_r_half": str(E_half),
                         "inside_band": bool(hi <= E_half <= lo)})

prereg = [k for k in results if "POSTHOC" not in k]
json.dump({"probe": "closed_loop_self_energy", "issue": 10974, "checks": results,
           "preregistered_pass": sum(results[k]["pass"] for k in prereg), "preregistered_total": len(prereg)},
          open(HERE / "closed_loop_self_energy.result.json", "w"), indent=2, default=str)
print(f"preregistered: {sum(results[k]['pass'] for k in prereg)}/{len(prereg)} held; post hoc checks listed separately")
sys.exit(1 if fails else 0)
