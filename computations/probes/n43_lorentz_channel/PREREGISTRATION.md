# N43: does the Lorentz channel of the well supply the factor 2? (frozen before any run)

Thread "Derive N43 spin-orbit normalisation" (2026-12-13). Scope (a). Nothing wired, no measured value enters.

## Literature first
Ginocchio, *On the relativistic foundations of pseudospin symmetry in nuclei*, arXiv nucl-th/9710019 (read):
H = alpha.p + beta(m + V_S) + V_V; the upper component obeys sigma.p (E + m + V_S - V_V)^-1 sigma.p + V_V + V_S,
so the spin-orbit term depends on the well only through V_V - V_S; SU(2) spin symmetry at V_S = V_V (no l.s),
pseudospin symmetry at V_S = -V_V. Serot-Walecka 1986 (held as `serot-walecka1986`, bibliography only): nuclear
mean fields have V_S ~ -V_V. Corpus already on main: the tensor (Reeb, Dirac-oscillator) coupling gives -f with
no 1/2 and the vector well gives V'/(4m^2 r) (audit 2026-12-05-thomas-half-test); the factor 1/2 has no forcing
argument (audit 2026-12-05-n43-factor-half-derivation).

## Claims (exact sympy, harmonic S = s r^2/2, V = k r^2/2, tensor f)
Extend the Thomas-half reduction (same two exact l = 1 sigma.L eigenstates) with a scalar potential.
- P1. The exact sigma.L coefficient c depends on (s, k) only through k - s.
- P2. Scalar only (k = 0, s) equals vector only with k = -s, exactly.
- P3. Balanced well (s = -k) equals vector only at 2k, exactly; at leading order c(balanced) = 2 c(vector only).
- P4. Tensor term: at leading order c = -f + (k - s)/(4 m^2); the -f piece does not depend on s or k.

## Verdict rule
If P1-P4 hold: an exact factor 2 in the well-borne l.s is equivalent to the balance S' = -V'; the Reeb
(tensor) term is channel-blind, so its Lorentz structure cannot give N43's 1/2. Then check the corpus operator
D = q^-1 nabla + hbar_q i_xi nabla (spinor module, PodlesSpinorModule.lean) for an identity-coupled (vector)
term. None present: the corpus does not fix the balance, and N43's 1/2 is reduced to that unstated choice, not
derived. Any P failing: report it and stop.
Lean (sorry-free, generic ring): the position-dependent Reeb lift identity (aD + M G)^2 = a^2 D^2 + a[D,M]G + M^2
(constant lift gives no spin-orbit source), and the linear equivalence c(balanced) = 2 c(vector) iff s = -k.
