# Result: the categorical gravity term is not the Palatini four-form without an identification

2026-12-01, front F12. Pre-registration: `palatini_vs_categorical_preregistration.md` (committed
first, a4815c05003). **Outcome C (choice).** Nothing is adopted here.

## Checks
1. **No frame and no rank-4 module in the axioms.** `def:quantum-universe` and
   `def:quantum-observable-universe` supply a Frobenius–Hopf object A, a fibre functor τ, rigidity, a
   Frobenius form and a volume constraint on the fundamental object V. None of them supplies a
   one-form valued in a rank-4 module, or a Levi-Civita form on such a module. Measured: the words
   "tetrad", "vierbein" and "frame field" occur in no paper block (grep over the paper's `.md`). The
   only rank the axioms fix is rank τ(V) = 2 (`prop:transcription-fibre-rank-two`), and A itself has
   no fixed dimension (O(SU(2)) is infinite-dimensional). The gravity chapter itself separates gauge
   spin from spacetime spin (`rem:sym2-adjoint-spin-two-gauge-not-lorentz`).
2. **No Lean object for R_∫.** `lean/QOU` has no declaration of the Frobenius–Ricci endomorphism;
   `QOU.Core.qou_canonical_action` is an abstract context. So there is nothing to state an equality
   about in Lean.
3. **The Palatini side, derived (Lean).** In frame components the Palatini density is a fixed multiple
   of the scalar curvature: `palatini_density_eq_four_scal`, Σ_{a,b,c,d,m,n} ε_{abcd}ε^{abmn}R^{cd}_{mn}
   = 4·Scal (`QOU/Gravity/PalatiniTraceReversal.lean`; lean-direct exit 0; propext,
   Classical.choice, Quot.sound only).
4. **No model comparison is available.** The corpus states R_∫ = 0 for SU(2) at q = 1
   (categorical-action-notation-su2), with no Lean. SU(2) is three-dimensional and R_∫ is the
   curvature of the Haar integral's connection, not a Riemann curvature, so no comparison with a
   scalar curvature follows from it. Not a refutation.

## Verdict
tr(q·R_∫) can be read as the Palatini density only through three identifications the axioms do not
supply: (i) a rank-4 frame with a volume form, (ii) tr_A(R_∫) as the frame scalar curvature, and (iii)
the factor q as the normalisation. With them, check 3 makes the two agree up to a constant. Without
them, the statement has no content to prove. So the identification is a **choice**. It is not N27:
N27 says the gravity term is taken to be the Palatini form; this choice would say the categorical
term **is** that term. It would be a new register entry if adopted.

## Options (for the owner)
1. Record the negative here and keep N27 as the only Palatini choice: the categorical term and the
   Palatini term stay unrelated in the paper. (recommended)
2. Register the identification as N28 (`Choice.CategoricalGravityIsPalatini`) and state it in
   `prop:variational-equations`.
3. Formalise R_∫ in Lean first and revisit.
Default on silence: option 1.
