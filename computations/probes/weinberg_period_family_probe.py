#!/usr/bin/env python3
"""Weinberg running-period family: what a target-free reduction leaves open (beans qou-mr0u, qou-d69e).

PREREGISTRATION (written before the first run; nothing below is chosen by a measured value).
  Hypothesis class H: the four corpus candidates for the scaled log-period t = ln(M_U/M_Z)/(2 pi)
    S  : Sweedler 4-hop,   t_S = 4 ln(1/(q^2-1)) / (2 pi)
    G  : Bring genus,      t_G = 4
    F  : fibre-dressed,    t_F = [2]_q^2
    Q  : quantum genus,    t_Q = [4]_q
  Invariants tested (all target-free): (i) classical limit q -> 1; (ii) small-lambda expansion
  t = 4 + c h^2 + O(h^4) with h = q - 1/q; (iii) bar parity q <-> 1/q; (iv) ordering.
  No measured sin^2 theta_W, alpha_EM or M_Z enters.  sin^2 is NOT computed here: the cleared GQW
  law 24 invAEM sin^2 = 9 invAEM - 109 t needs invAEM, and the shift between two candidates is
  d(sin^2) = -(109 / (24 invAEM)) d t, linear in t, so t-gaps are the whole content.
  selected = none.
"""
import json, sys
from pathlib import Path
sys.path[:0] = [str(Path(__file__).resolve().parents[2] / "tools" / "qou-substrate" / "python")]
import mpmath as mp
import sympy as sp
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

# Exact: q0 is the certified 60-digit pin taken as the exact rational of its binary mantissa;
# [n]_q is then rational, ln and pi stay symbolic. sp.N(x, 60) only orders and prints.
_q = q_at(60)
q = sp.Integer(_q.man) * sp.Integer(2) ** _q.exp
qi = 1 / q
def qint(n, x): return (x**n - x**(-n)) / (x - 1/x)
def nstr(v, k): return mp.nstr(mp.mpf(str(sp.N(v, 60)), prec=230), k)
two_pi = 2 * sp.pi
t = {
    "S_sweedler_4hop": 4 * sp.log(1 / (q**2 - 1)) / two_pi,
    "G_bring_genus": sp.Integer(4),
    "F_fibre_dressed_genus": qint(2, q) ** 2,
    "Q_quantum_genus": qint(4, q),
}
# symbolic: candidates as functions of h^2 (bar-even), classical limit and first q-correction
x = sp.symbols("x", positive=True)           # q = e^x, h = 2 sinh x
qs = sp.exp(x)
def qs_int(n): return sp.simplify((qs**n - qs**-n) / (qs - 1/qs))
h2 = (2 * sp.sinh(x)) ** 2
sym = {"G": sp.Integer(4), "F": qs_int(2) ** 2, "Q": qs_int(4)}
coef = {}
for k, e in sym.items():
    lim = sp.limit(e, x, 0)
    ser = sp.series(sp.expand(e.rewrite(sp.exp)), x, 0, 3).removeO()
    c = sp.nsimplify(sp.limit((e - 4) / h2, x, 0))
    bar_even = sp.simplify(e.subs(x, -x) - e) == 0
    coef[k] = {"classical_limit": str(lim), "c_in_t_eq_4_plus_c_h2": str(c), "bar_even": bool(bar_even)}
sweedler_div = sp.limit(4 * sp.log(1 / (qs**2 - 1)) / (2 * sp.pi), x, 0, "+")
coef["S"] = {"classical_limit": str(sweedler_div), "bar_even": False}
out = {
    "q0": nstr(q, 40), "q0_anchor": "proton (q_at)",
    "t": {k: nstr(v, 40) for k, v in t.items()},
    "t_minus_4_over_h2_at_q0": {k: nstr((v - 4) / (q - qi) ** 2, 20) for k, v in t.items() if k != "S_sweedler_4hop"},
    "gaps_t": {"F-G": nstr(t["F_fibre_dressed_genus"] - 4, 20), "Q-F": nstr(t["Q_quantum_genus"] - t["F_fibre_dressed_genus"], 20)},
    "symbolic": coef,
    "ordering_G_lt_F_lt_Q": bool(4 < t["F_fibre_dressed_genus"] and t["F_fibre_dressed_genus"] < t["Q_quantum_genus"]),  # exact rationals
    "selected": "none",
}
print(json.dumps(out, indent=2, default=_mpf_strict_json_default))
Path(__file__).with_suffix(".out.json").write_text(json.dumps(out, indent=2, default=_mpf_strict_json_default) + "\n")
