# Preregistration: Kostant pair with the Killing form as the source of a 1/(Omega+4) symmetry-energy shape (2026-12-07)

Written and committed before any score below is computed. Diagnostic, scope (a), nothing wired, no measured value in any
derivation; AME2020 enters only through `need` in `../g2_twist_isospin_slope/per_row.json` (the 1009 beta- transitions of
`beta_isospin_step_probe.py`). Bean qou-8d6i lead 4 ("Kostant cubic Dirac as origin of T(T+1)"). Sibling option A
(sector-share ln C(n,k)) is a different test, done on branch claude/sector-share-symmetry-2026-12-07.

## Literature (read first)
- Kostant, *Dirac cohomology for the cubic Dirac operator*, math/0208048 (held, read 2026-12-05, see
  `docs/audits/2026-12-05-dirac-induced-characters.md`): equal rank g ⊃ r, D^2 = Cas_g ⊗ 1 - ζ(Cas_r) + const, with the
  Casimirs taken for the invariant form B of g restricted to r; for V trivial the r-types of the spinor S are
  τ•0 = τρ_g - ρ_r, τ ∈ W^1, each once. Kostant, Duke Math. J. 100 (1999): not held.
- Howe duality for Λ(C^Ω ⊗ C^4) (conjugate shapes), Wigner 1937 (SU(4) supermultiplet), corpus
  `QOU/Nuclear/NucleonSU4Characters.lean` (`casimir4x_eq_content`, `casimir4x_symmetric_shape`: on the most symmetric
  shape 4C_2 = 4(S^2+T^2+2S+4T), trace normalisation).
- Killing form of sl(N): B(X,Y) = 2N tr(XY) (Humphreys, *Intro. to Lie Algebras*, §6 exercise; Bourbaki Lie VIII).

## What is derived (exact, `kostant_check.py`, rationals)
For g = su(Ω+4) ⊃ h = s(u(Ω) ⊕ u(4)), V trivial: the spinor of g/h is the nucleon Fock space Λ(C^Ω ⊗ C^4) (dim 2^{4Ω}),
its h-types are the Howe pairs [f] ⊗ [f~], and every one has h-Casimir Ω(Ω+4) in the trace form (checked Ω = 1..6),
i.e. Ω/2 in the Killing form. This restates Wigner/Howe; it adds no character.

## The one new ingredient, and the named choice it rests on
Kostant's D needs an invariant form on g. On simple g it is unique up to scale; the scale-free one is the Killing form,
B = 2N·tr with N = Ω + 4. If the energy unit ε is attached to the Killing normalisation (CHOICE K, Conditional, not
derived), the su(4) Casimir enters as C_2/(2(Ω+4)), and on the most symmetric shape the isospin part is
ε·T(T+4)/(2(Ω+4)). Ω is the orbital count; two readings are fixed now, no others scored:
- Ω = A/4 (fewest orbitals that hold A nucleons in the most symmetric shape): shape K16 = T(T+4)·2/(A+16);
- Ω = A (one orbital per nucleon): shape K4 = T(T+4)/(2(A+4)).
The energy scale ε is NOT derived; it is fitted once per shape below and reported as the "required ε", never adopted.

## Test (beta- step, the 1009 rows)
d = N - Z of the parent, T = |d|/2 parent, T' = |d-2|/2 daughter. Candidate x = f(T) - f(T') at fixed A (cost of parent
minus daughter, same sign convention as the ladder column `pauli` and control C2 of the G2 preregistration).
Residuals: r0 = need - model; r1 = need - model - pauli (after the Pauli ladder).
Shapes, each with ONE free scale, fitted with an intercept (centred R^2) and without (uncentred R^2):
- K16, K4 (Kostant–Killing);
- W0 = T(T+4)/A (Wigner Casimir, no softening; the key control: the softening is the only new part);
- C2 = (4d - 4)/A (classical step; control).
Decoy null: Wc = T(T+4)/(A + c), c = 0, 1, ..., 100 (101 shapes); report the rank of c = 16 and c = 4 by R^2.
Samples: all 1009; odd-A parents; light end A <= 40 (sibling's advice: the softening can only separate there).
mpmath at 80 dps.

## Predictions
- P1. On r1 every shape has |ΔR^2| < 0.02 or a negative fitted ε (the ladder already overshoots; sibling result).
- P2. On r0 (all rows) |R^2(K16) - R^2(W0)| < 0.02 and |R^2(K4) - R^2(W0)| < 0.02.
- P3. On r0, A <= 40, neither c = 16 nor c = 4 is in the top decile of the c-grid.
- P4. The required ε for K16 on r0 (all rows, intercept) is positive.
## Success criterion for the lead (fixed now)
c = 16 or c = 4 in the top decile of the c-grid on r1 for both all rows and A <= 40, with positive ε. Otherwise the
lead is reported as negative for the beta step, whatever P1-P4 give.

## Outcome (written after `score_probe.py`; result in `score_result.json`)
- P1 mostly held: on r1 all R^2 < 0.06 (K16 0.018 all rows, 0.048 odd A; K4 0.032 / 0.056, slightly over the 0.02 bound with ε > 0).
- P2 FALSE: on r0 K16 beats W0 by 0.17 (all rows, intercept: 0.403 vs 0.236; A <= 40: 0.669 vs 0.333). It does not beat the ladder column itself (0.450; A <= 40: 0.750), and is close to the classical C2 (0.373).
- P3 split: A <= 40, r0, intercept: c = 16 ranks 18/101 (held); without intercept c = 16 ranks 1/101 (failed).
- P4 held: required ε(K16, r0, all, intercept) = 36.7 MeV (> 0); without intercept 15.5 MeV. Not derived, not adopted.
- Success criterion FAILED: on r1 (after the ladder) c = 4 ranks 3/101 on all rows but 94/101 at A <= 40; c = 16 ranks 17 and 87.
Verdict: the Killing-form 1/(A+16) is a better-shaped 1/A term than the bare Wigner Casimir before the Pauli ladder, but after the
ladder it explains nothing more: the ladder already carries this counting. Lead 4 is negative for the beta step.
