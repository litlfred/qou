"""w1dk route 1 step 4 (PREREGISTRATION_w1dk_route1_odd_L_from_range_overlap.md).
PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python

Exact (owner card 2026-12-20, "Rewrite them exact"): q0 is the certified proton-pin
ball; S = exp(-d/xi) is an Arb ball (a closed-form cut with a proved radius), so every
printed digit is inside a proved enclosure. No working precision is set."""
import json
from flint import arb, ctx
from qou_substrate.exact import q0_ball

PREC = 512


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
    q = q0_ball(PREC); r = q**2/(q**4+q**2+1)
    d = arb(3)/2
    rows = []
    for name, xi in [("lambda", arb(1)), ("a=lambda/2", arb(1)/2), ("d=3lambda/2", arb(3)/2), ("2lambda", arb(2)), ("lambda/4", arb(1)/4)]:
        S = (-d/xi).exp(); rho = (1-S)/(1+S)
        rows.append(dict(xi=name, S=s(S, 10), rho=s(rho, 10), rel_to_r=s(rho/r-1, 6)))
        print(rows[-1])
    print("r=", s(r, 12))
    json.dump(dict(r=s(r, 20), rows=rows, selected="none"), open("computations/nuclear/w1dk-route1-odd-L-range-overlap.result.json", "w"), indent=1)
