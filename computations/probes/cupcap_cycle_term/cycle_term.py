#!/usr/bin/env python3
"""Exact cup-cap cycle term for the light-nuclei bond routes (owner ruling 2026-12-07, bond word e = q - sigma).

Everything is exact in Q(q): Temperley-Lieb diagrams with loop value d = q + 1/q (tl_exact.py).
Only the last step evaluates at the proton pin q0 (read from gg-hadron-datum-table.witness.json) to
compare with the arb probe computations/probes/bond_word_cupcap/bond_word_cupcap.out.json.

Results printed:
 1. Bare routes (cells = identity): chain and K3 give exactly d^-k; the K4 "D+D pairing a" route gives
    d^-6 * q^(+-2) * <Hopf^(+-)>, with <Hopf> = q d (q^2 + q^-2) the closure of sigma_1^2.
 2. K3 context element: closing every strand except the middle nucleon's strands 3,4,5 turns the bond word
    into d^-2 * Y with Y_over = e1 + e2 - q e2e1 - q^-1 e1e2 (under: q <-> q^-1 on the last two terms).
 3. Cycle factor R(c) = d * tau(c Y) / tau(c) for the middle cell c, exact, and the readout 3 - log_d R(c).
 4. A full TL_9 check of one route with all three cells (outer cells drop out).
"""
from __future__ import annotations
import json, sys
from pathlib import Path
import sympy as sp
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from tl_exact import TL, padd, pmul, dpow, partial_close  # noqa: E402

REPO = HERE.parents[2]
q = sp.symbols("q", positive=True)
d = q + 1 / q


def tosp(p):
    return sum(sp.nsimplify(v) * q**k for k, v in p.items())


def pair_bond(i, j, var):
    over = var in ("over", "-")
    gs = list(range(3 * i + 2, 3 * j - 1))
    return ([("S" if over else "I", g) for g in gs] + [("E", 3 * j - 1)]
            + [("I" if over else "S", g) for g in reversed(gs)])


def v3(k):
    return [("S", k), ("I", k + 1)] * 3


CELL = {
    "v": v3,
    "p": lambda k: v3(k) + [("S", k), ("A", k), ("A", k + 1), ("S", k), ("S", k)],
    "n": lambda k: v3(k) + [("A", k), ("A", k), ("I", k + 1), ("S", k), ("S", k)],
}
CH3 = [(0, 1), (1, 2)]
K3 = [(0, 1), (1, 2), (0, 2)]
K4 = [(0, 2), (1, 3), (0, 1), (2, 3), (1, 2), (0, 3)]


def bonds_word(bonds, var):
    w = []
    for i, j in bonds:
        w += pair_bond(i, j, var)
    return w


def atom_word(order, bonds, var):
    after = [[] for _ in order]
    jm = 0
    for i, j in bonds:
        jm = max(jm, j)
        after[jm] += pair_bond(i, j, var)
    w = []
    for k, ch in enumerate(order):
        w += CELL[ch](3 * k) + after[k]
    return w


def word_trace_at(t, word, qv):
    """Markov trace (times d^n) of a word, with q set to an exact rational: scalars stay Fractions."""
    from fractions import Fraction
    qf = Fraction(int(qv.p), int(qv.q))
    ev = lambda p: sum((Fraction(c) * qf**k for k, c in p.items()), Fraction(0))
    dv = qf + 1 / qf
    acc = {t.ident(): Fraction(1)}
    for kind, g in word:
        L = {D: ev(c) for D, c in t.letter(kind, g).items()}
        new = {}
        for x, a in acc.items():
            for y, b in L.items():
                z, loops = t.compose(x, y)
                new[z] = new.get(z, 0) + a * b * dv**loops
        acc = {k: v for k, v in new.items() if v}
    tot = sum((a * dv ** t.closure_loops(D) for D, a in acc.items()), Fraction(0))
    return sp.Rational(tot.numerator, tot.denominator)


def main():
    out = {}
    print("1. bare routes: tau(bonds) * d^k")
    for name, bonds, nn in (("chain3", CH3, 3), ("K3", K3, 3), ("K4", K4, 4)):
        t = TL(3 * nn)
        for var in ("over", "under"):
            tau = tosp(t.trace(t.word(bonds_word(bonds, var)))) / d ** (3 * nn)
            val = sp.factor(sp.simplify(tau * d ** len(bonds)))
            out[f"bare_{name}_{var}"] = str(val)
            print(f"  {name:6s} {var:5s}  {val}")
    hopf = sp.factor(q * d * (q**2 + q**-2))
    print("  <Hopf> = closure of sigma^2 =", hopf,
          "; K4 over / (q^2 <Hopf>) =", sp.simplify(sp.sympify(out["bare_K4_over"]) / (q**2 * hopf)),
          "; K4 under / (q^-2 <mirror Hopf>) =",
          sp.simplify(sp.sympify(out["bare_K4_under"]) / (q**-2 * hopf.subs(q, 1 / q))))

    print("2. K3 context element on the middle strands (times d^2)")
    t9, t3 = TL(9), TL(3)
    I, E1, E2 = t3.ident(), t3.egen(0), t3.egen(1)
    E12, E21 = t3.compose(E1, E2)[0], t3.compose(E2, E1)[0]
    lab = {I: "1", E1: "e1", E2: "e2", E12: "e1e2", E21: "e2e1"}
    Y = {}
    for var in ("over", "under"):
        X = t9.word(bonds_word(K3, var))
        acc = {}
        for D, c in X.items():
            D3, loops = partial_close(9, D, [3, 4, 5])
            acc[D3] = padd(acc.get(D3, {}), pmul(c, dpow(loops)))
        Y[var] = {D: sp.factor(sp.simplify(tosp(c) / d**6 * d**2)) for D, c in acc.items()}
        print(f"  {var:5s}", {lab[D]: v for D, v in Y[var].items()})
        out[f"Y_{var}"] = {lab[D]: str(v) for D, v in Y[var].items()}

    print("3. cycle factor R(c) = d tau(c Y)/tau(c); readout 3 - log_d R")
    W = json.loads((REPO / "computations" / "gg-hadron-datum-table.witness.json").read_text())["data"]
    q0 = sp.Float(W["q0_summary"]["q0"], 60)
    cmp = json.loads((REPO / "computations" / "probes" / "bond_word_cupcap" / "bond_word_cupcap.out.json").read_text())
    probe = {(r["cell"][1], r["transport"]): r["L_e_per_bond_over_ln2q"] for r in cmp["rows"]
             if r["route"] == "K3 all pairs"}
    trace_of = lambda el: sum((tosp(c) * (d ** (t3.closure_loops(D) - 3)) for D, c in el.items()), 0)
    for mid in ("v", "p", "n"):
        cw = t3.word(CELL[mid](0))
        tc = trace_of(cw)
        for var in ("over", "under"):
            cY = sum(sp.expand(sum(tosp(cc) * Y[var][Dy] * d ** (t3.closure_loops(t3.compose(Dc, Dy)[0]) - 3 + t3.compose(Dc, Dy)[1])
                                for Dy in Y[var]) ) for Dc, cc in cw.items())
            R = sp.factor(sp.simplify(d * cY / tc))
            L = 3 - sp.log(R.subs(q, q0)) / sp.log(d.subs(q, q0))
            Ln = sp.N(L, 15)
            ref = probe.get((mid, var))
            out[f"R_{mid}_{var}"] = str(R)
            out[f"L_{mid}_{var}"] = str(Ln)
            print(f"  middle {mid} {var:5s} R = {R}\n      L/ln[2] = {Ln}   (arb probe, cell order with this middle: "
                  f"{float(ref)*3 if ref else 'n/a'})")

    print("4. full TL_9 check (all three cells), at exact rational q = 11/10:")
    ok = True
    for qv in (sp.Rational(11, 10),):
        for order, mid, var in (("ppn", "p", "over"), ("npn", "p", "under"), ("vnp", "n", "under")):
            if True:
                tb = word_trace_at(t9, atom_word(order, K3, var), qv)
                tf = word_trace_at(t9, atom_word(order, [], var), qv)
                lhs = tb / tf * (qv + 1 / qv) ** 3
                rhs = sp.sympify(out[f"R_{mid}_{var}"], locals={"q": q}).subs(q, qv)
                good = sp.simplify(lhs - rhs) == 0
                ok &= good
                print(f"  q={qv} {order} {var:5s} ratio*d^3 == R_{mid}_{var}: {good}")
    out["full_check"] = bool(ok)
    (HERE / "cycle_term.out.json").write_text(json.dumps(out, indent=1) + "\n")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
