"""w1dk route 1 step 2 (PREREGISTRATION_w1dk_route1_odd_L_weights_from_H2_sector.md).
Run with PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python

Exact (owner card 2026-12-20, "Rewrite them exact"): q0 is the certified proton-pin
ball (`qou_substrate.exact.q0_ball`), read as the rational at the centre of a ball of
radius < 2^-(PREC+8); the slot-1 invariants are the certified Arb balls of
`_k2_slot1_balls` at that rational; every later step is ball arithmetic, so every
printed digit is inside a proved enclosure. No working precision is set."""
import json
from fractions import Fraction as F
import sympy as sp
from flint import arb, ctx, fmpq
from qou_substrate.exact import q0_ball
from tetrahedral_3d_simplicial_binding import _k2_slot1_balls

PREC = 512
# Step 0 exact
q, z = sp.symbols('q z', positive=True)
zD = q**3/(q**2+1)
ys, ya = sp.symbols('ys ya')
sol = sp.solve([ys+ya-1, q*ys-ya/q-zD], [ys, ya])
assert sp.simplify(sol[ys]-(q**4+q**2+1)/(q**2+1)**2) == 0 and sp.simplify(sol[ya]-q**2/(q**2+1)**2) == 0
step0 = "ok: y_sym=(q^4+q^2+1)/(q^2+1)^2, y_anti=q^2/(q^2+1)^2, sum=1"


def s(b, n):
    """n significant digits of a ball whose radius is far below that place
    (trailing zeros dropped, as mpmath's nstr prints them)."""
    if b.contains(0):
        return "0.0"  # the ball contains 0 (radius far below the printed place), printed as before
    t = b.str(n, radius=False)
    if "." in t and "e" not in t:
        t = t.rstrip("0").rstrip(".")
    return t


with ctx.workprec(PREC):
    qm = q0_ball(PREC).mid()
    m, e = qm.man_exp()
    qf = F(int(m)) * F(2) ** int(e)
    q0 = arb(fmpq(qf.numerator, qf.denominator))
    r = q0**2/(q0**4+q0**2+1)
    inv = _k2_slot1_balls(qf)
    wpn = arb(1); wl = inv['w_like_over_pn']        # overall scale cancels in ratios
    V01 = wl; V10 = (16*wpn - 4*wl)/12
    h = arb(1)/2
    coef = {'10': (h, -3*h, -h), '01': (-3*h, h, -h), '00': (-h, -h, h), '11': (3*h, 3*h, h)}

    def total(V):
        return [sum((V[k]*coef[k][i] for k in V), arb(0)) for i in range(3)]
    cases = {'even_only': {'10': V10, '01': V01},
             'R1_same_isospin': {'10': V10, '01': V01, '00': r*V10, '11': r*V01},
             'R2_same_spin': {'10': V10, '01': V01, '00': r*V01, '11': r*V10}}
    out = {}; ratio = {}
    base = None
    for name, V in cases.items():
        cS, cT, cG = total(V)
        ratio[name] = cT/cG
        out[name] = dict(cS=s(cS, 20), cT=s(cT, 20), cG=s(cG, 20), cT_over_cG=s(cT/cG, 20))
        if base is None: base = cT/cG
        out[name]['rel_change_cT_over_cG_vs_even'] = s((cT/cG)/base - 1, 8)
        print(name, out[name])
    print("r =", s(r, 20), " V10/V01 =", s(V10/V01, 20), " step0:", step0)
    rs = [abs((ratio[k])/base - 1) for k in ('R1_same_isospin', 'R2_same_spin')]
    spread = abs(ratio['R1_same_isospin']/ratio['R2_same_spin'] - 1)
    tenth = arb(1)/10
    print("R1 vs R2 differ by", s(spread, 6), "; moves mix >10%:", [bool(x > tenth) for x in rs])
    comparison_boundary_experimental = {
        "schema": "qou.comparison_boundary_experimental.v1",
        "policy": (
            "Pure algebraic & Arb-ball sensitivity study of odd-L (S,T)=(0,0)/(1,1) weight assignments "
            "at the proton-pinned ambient patch q_0; no experimental values are fitted. Ambient anchor "
            "context (m_p/m_e -> q_0 and deuteron spin-triplet 10 vs spin-singlet 01 channel ratios) "
            "references CODATA 2022 and AME2020 strictly at the external comparison boundary."
        ),
        "role": "experimental_comparison_target_only",
        "targets": {
            "proton_electron_mass_ratio_anchor": {
                "value": "1836.152673426",
                "uncertainty": "0.000000032",
                "unit": "dimensionless",
                "citation": "CODATA 2022 (proton-pin calibration context for ambient patch q_0)",
                "role": "experimental_comparison_target_only",
            },
            "deuteron_binding_reference": {
                "value": "2.22456614",
                "uncertainty": "0.00000041",
                "unit": "MeV",
                "citation": "AME2020 / ENSDF/NNDC (even-L (S,T)=(1,0) deuteron channel context; unused in algebraic ratio)",
                "role": "experimental_comparison_target_only",
            },
        },
    }
    json.dump(
        dict(
            step0=step0,
            r=s(r, 30),
            cases=out,
            R1_R2_spread=s(spread, 10),
            selected="none",
            q0Anchor="proton",
            comparison_boundary_experimental=comparison_boundary_experimental,
        ),
        open("computations/nuclear/w1dk-route1-odd-L-weights.result.json", "w"),
        indent=1,
    )
