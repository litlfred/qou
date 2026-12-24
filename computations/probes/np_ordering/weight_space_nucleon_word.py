"""Owner card 2026-12-07 (option A): u/d from the representation convention D forces.

QOU.Confinement.OverStrandWeight: convention D's Markov property forces K = diag(q, q^-1) on
V = <u, d>, fixing u = T3 = +1/2; FlavourDoubletFourStrands' scoping note: the J4 label is the
three-strand isospin multiplicity, not n vs p. So the derived u/d is the weight. On V^{x3} the
Jimbo R-matrix acts on the weight spaces M_{+1} = <uud, udu, duu> (proton) and
M_{-1} = <ddu, dud, udd> (neutron) by the matrices of QOU.QBeta.WeightSpaceNucleon.

This probe traces the production 11-letter nucleon word, with every crossing an R-matrix letter
(flavour carried by the state, not by the letter), on M_{+1} and M_{-1}, exactly over Q(q).
It also records that R acts on uu and on dd by the same eigenvalue q, so a dd crossing is s,
not s^-1. No measured value is used.
Run: python3 computations/probes/np_ordering/weight_space_nucleon_word.py
"""
import sympy as sp

q = sp.symbols('q', positive=True)
h = q - 1/q
Q0 = sp.Rational('1.109978582751380808')
I3 = sp.eye(3)
SP = [sp.Matrix([[q, 0, 0], [0, 0, 1], [0, 1, h]]), sp.Matrix([[0, 1, 0], [1, h, 0], [0, 0, q]])]
SM = [sp.Matrix([[q, 0, 0], [0, h, 1], [0, 1, 0]]), sp.Matrix([[h, 1, 0], [1, 0, 0], [0, 0, q]])]


def word(gens, letters):
    x = I3
    for d, g in letters:
        x = x * (gens[g] + d*I3)
    return sp.simplify(x)


def main():
    for name, gens in (("M+1", SP), ("M-1", SM)):
        for g in (0, 1):
            assert sp.simplify(gens[g]**2 - h*gens[g] - I3) == sp.zeros(3)
        assert sp.simplify(gens[0]*gens[1]*gens[0] - gens[1]*gens[0]*gens[1]) == sp.zeros(3)
    print("Hecke and braid relations hold on both weight spaces.")
    print("R on uu: q uu; R on dd: q dd  -> a like-flavour crossing is s for u and for d alike.")
    S, INV, AVG = 0, -h, -h/2
    core = [(S, 0), (INV, 1)]*3
    # the production word with every pair crossing a plain R letter (flavour is in the state)
    w = core + [(S, 0), (S, 0), (S, 1)] + [(S, 0), (S, 0)]
    tp = sp.factor(word(SP, w).trace()); tn = sp.factor(word(SM, w).trace())
    print(f"tr_M+1(word) - tr_M-1(word) = {sp.simplify(tp - tn)}")
    print(f"tr_M+1(word) = {tp}  (= {sp.N(tp.subs(q, Q0), 15)} at q0)")
    # pivot: quantum trace weight q^{2 T3} = q^m on the weight space m
    print(f"quantum traces: p = q*T, n = T/q; n/p = q^-2 = {sp.N(Q0**-2, 15)}")
    print("energy map E = -E0 ln(q^m T) (WeightSpaceNucleonReal.np_eq_cell): E_n - E_p = 2 E0 ln q > 0;"
          f" 2 ln q0 = {sp.N(2*sp.log(Q0), 15)}")
    # the production letter rule, for comparison, read through the energy map
    tr_prod = {"p": sp.Rational('0.629328402202921918'), "n": sp.Rational('0.475133517156')}
    print("production word under the same energy map: E_n - E_p = E0 ln(tr p / tr n) ="
          f" {sp.N(sp.log(tr_prod['p']/tr_prod['n']), 12)} E0  (n above p; the tower reads the trace"
          " the other way round)")


if __name__ == "__main__":
    main()
