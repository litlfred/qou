"""Route A check (bean qou-nt10): the antiparticle map must dualise the WHOLE strand weight.

Exact (Fraction) arithmetic, no witness. Charges Q = T3 + B/2 for quarks
(up-quark-properties) and Q = T3 + Y/2 with Y = -1 for leptons
(lepton-word-gauge-ledger, Q = T3 + Y/6 on its normalisation).

  full dual   (T3, B) -> (-T3, -B):  u, d, ubar, dbar have four distinct charges;
                                     Q(p) = 1, Q(n) = 0, Q(e+) = -Q(e-).
  T3-only dual (T3, B) -> (-T3, B):  Q(ubar) = Q(d) = -1/3, so "anti-up" is the down
                                     quark (the one-marker no-go E1 of chirality-markers).
"""
from fractions import Fraction as F

quarks = {"u": (F(1, 2), F(1, 3)), "d": (F(-1, 2), F(1, 3))}
Q = lambda t3, b: t3 + b / 2

def run():
    ok = True
    full = {k: Q(*w) for k, w in quarks.items()}
    full.update({k + "bar": Q(-w[0], -w[1]) for k, w in quarks.items()})
    print("full dual   :", {k: str(v) for k, v in full.items()})
    ok &= len(set(full.values())) == 4
    ok &= 2 * full["u"] + full["d"] == 1 and full["u"] + 2 * full["d"] == 0
    t3only = {k + "bar": Q(-w[0], w[1]) for k, w in quarks.items()}
    print("T3-only dual:", {k: str(v) for k, v in t3only.items()})
    ok &= t3only["ubar"] == full["d"]           # collision: anti-up == down
    e = (F(-1, 2), F(-1))                         # (T3, Y), Q = T3 + Y/2
    ok &= Q(*e) == -1 and Q(-e[0], -e[1]) == 1 and Q(-e[0], e[1]) == 0
    print("electron Q, full-dual Q, T3-only-dual Q:", Q(*e), Q(-e[0], -e[1]), Q(-e[0], e[1]))
    print("ALL CHECKS:", "PASS" if ok else "FAIL")
    return ok

if __name__ == "__main__":
    raise SystemExit(0 if run() else 1)
