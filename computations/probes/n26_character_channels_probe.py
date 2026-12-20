#!/usr/bin/env python3
"""N26 character channels of the six-term normal forms (preregistered).

Owner ruling 2026-12-14 (card "A: character channels"): the basis-coefficient
quantities quoted for nucleon and atom normal forms (the coefficient on
e^- = T_{s0 s1 s0}, and the coefficient sum `net`) depend on the basis chosen
for H_3(q) and are not class functions. This probe re-expresses each displayed
normal form N = sum_w c_w T_w through the class-function split

    tr_M(N) = sum_{lambda |- 3} y_lambda chi_lambda(N),

with exact characters of H_3(q) (Hecke relation T^2 = (q - q^-1) T + 1) and
the Markov weights y_lambda at convention D, z_D = q^3/(q^2+1).

Preregistration: docs/audits/2026-12-14-n26-invariant-rework-plan.md
section "Preregistration: character channels". Written before the first run.

Arithmetic: sympy exact over Q(q); numbers evaluated with mpmath at the
proton-pinned q0, read exactly as a rational from the 50-digit string
in qou_substrate.constants; only the final readout is decimal. No float64.
Input precision: the coefficient vectors are the 3-decimal values displayed
in the content blocks, read as exact rationals; results carry that precision.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q

# --- exact 2-dim (standard) representation of H_3(q) ------------------------
# Gauge: off-diagonal (0,1) entry 1; solve for the rest, rejecting the
# reducible solutions. Then check Hecke + braid relations exactly.
T0 = sp.Matrix([[q, 0], [0, -1 / q]])
x, w = sp.symbols("x w")
T1g = sp.Matrix([[x, 1], [w, h - x]])  # trace h: eigenvalues q, -1/q
eqs = list(T1g * T1g - h * T1g - sp.eye(2))
eqs += list(T0 * T1g * T0 - T1g * T0 * T1g)
sols = sp.solve([sp.simplify(e) for e in eqs], [x, w], dict=True)
sols = [s for s in sols if sp.simplify(s[w]) != 0]
T1 = sp.simplify(T1g.subs(sols[0]))
assert sp.simplify(T1 * T1 - h * T1 - sp.eye(2)) == sp.zeros(2)
assert sp.simplify(T0 * T1 * T0 - T1 * T0 * T1) == sp.zeros(2)

WORDS = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
NAMES = ["1", "s0", "s1", "s0s1", "s1s0", "s0s1s0"]
GEN2 = {0: T0, 1: T1}


def chi21(word):
    M = sp.eye(2)
    for g in word:
        M = M * GEN2[g]
    return sp.simplify(M.trace())


CHI = {
    "(3)": [q ** len(wd) for wd in WORDS],
    "(21)": [chi21(wd) for wd in WORDS],
    "(111)": [(-1 / q) ** len(wd) for wd in WORDS],
}
DIM = {"(3)": 1, "(21)": 2, "(111)": 1}

# --- Markov weights at convention D -----------------------------------------
zD = q ** 3 / (q ** 2 + 1)
y3, y21, y111 = sp.symbols("y3 y21 y111")
Y = {"(3)": y3, "(21)": y21, "(111)": y111}
tr_word = lambda i: sum(Y[l] * CHI[l][i] for l in Y)
ysol = sp.solve([tr_word(0) - 1, tr_word(1) - zD, tr_word(3) - zD ** 2],
                [y3, y21, y111], dict=True)[0]
ysol = {k: sp.simplify(v) for k, v in ysol.items()}
YV = {l: ysol[Y[l]] for l in Y}
TRM = [sp.simplify(tr_word(i).subs(ysol)) for i in range(6)]
assert sp.simplify(TRM[5] - (h * zD ** 2 + zD)) == 0, "tr(s0s1s0) != h z^2 + z"
assert sp.simplify(TRM[4] - zD ** 2) == 0
assert sp.simplify(YV["(111)"]) == 0, "convention D must kill (111)"

# --- normal forms as displayed in the content blocks ------------------------
F = lambda s: Fraction(s)
NF = {
    "hydrogen A(1,0)": ["0.090", "1.018", "-0.024", "0.213", "0.112", "0.080"],
    "helium4 N(2,2)": ["0.041", "-0.133", "0.169", "-0.071", "-0.297", "1.040"],
    "helium4 A(2,2)": ["0.236", "-0.061", "0.176", "0.384", "-0.037", "1.190"],
    "li6": ["0.087", "0.130", "0.455", "0.205", "1.288", "0.589"],
    "proton (confinement)": ["-0.100", "0.036", "0.998", "0.099", "0.009", "-0.043"],
}
# Same two nucleons from computations/confinement-operator-selection.witness.json
# (candidates/<nucleon>/"B3 = (s0 s1^-1)^3"/nf). That producer is float64; the
# decimal strings are read as exact rationals, so they carry ~16 digits at best.
_W = Path(__file__).resolve().parents[1] / "confinement-operator-selection.witness.json"
if _W.exists():
    _wd = json.loads(_W.read_text())
    for _nuc in ("proton", "neutron"):
        for _k, _v in _wd.get("candidates", {}).get(_nuc, {}).items():
            if _k.startswith("B"):
                NF[f"{_nuc} (witness, float64 producer)"] = list(_v["nf"])


def q0_str():
    """Proton-pinned q0 as a 50-digit string (needs mpmath + python-flint)."""
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] /
                           "tools/qou-substrate/python"))
    from qou_substrate import constants as C  # noqa: E402
    if not C.HAS_MPMATH:
        raise SystemExit("qou_substrate mp layer unavailable "
                         "(pip install python-flint); refusing a float q0")
    return C.Q_50_DIGIT_STR


Q0 = sp.Rational(q0_str())  # exact rational from the 50-digit string


def ev(expr):
    """Exact substitution of the rational q0 (decimal only at readout)."""
    return expr.subs(q, Q0)


def nstr(x, n):
    return str(sp.N(x, n))


def main():
    out = {"q0": nstr(Q0, 40),
           "y_lambda_exact": {l: str(sp.factor(v)) for l, v in YV.items()},
           "y_lambda_at_q0": {l: nstr(ev(v), 15) for l, v in YV.items()},
           "chi21_exact": {NAMES[i]: str(sp.factor(CHI["(21)"][i])) for i in range(6)},
           "elements": {}}
    for name, cs in NF.items():
        c = [sp.Rational(F(s).numerator, F(s).denominator) for s in cs]
        chis = {l: sp.simplify(sum(c[i] * CHI[l][i] for i in range(6))) for l in CHI}
        chan = {l: sp.simplify(YV[l] * chis[l]) for l in CHI}
        trm_basis = sp.simplify(sum(c[i] * TRM[i] for i in range(6)))
        trm_chan = sp.simplify(sum(chan.values()))
        assert sp.simplify(trm_basis - trm_chan) == 0
        net = sum(c)
        rec = {
            "chi_at_q0": {l: nstr(ev(v), 6) for l, v in chis.items()},
            "channel_at_q0": {l: nstr(ev(v), 6) for l, v in chan.items()},
            "tr_M_at_q0": nstr(ev(trm_basis), 6),
            "net_coefficient_sum": nstr(net, 6),
            "coefficient_on_s0s1s0": cs[5],
            "net_equals_chi_at_q_eq_1": nstr(chis["(3)"].subs(q, 1), 6),
        }
        out["elements"][name] = rec
    print(json.dumps(out, indent=1, ensure_ascii=False))
    Path(__file__).with_suffix(".out.json").write_text(
        json.dumps(out, indent=1, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
