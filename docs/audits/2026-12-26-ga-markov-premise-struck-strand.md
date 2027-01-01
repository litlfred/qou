# g_A: where the Markov premise lives

Date 2026-12-26. Thread "Derive generations, chirality and mixing". It follows PR #19842 (the
closure-trace restatement) and `docs/audits/2026-12-18-sm-conditional-vud-ga.md` step 6.
Preregistration: `computations/probes/vud_ga_cabibbo_cayley/PREREGISTRATION-struck-strand.md`,
written before the Lean. No measured value enters.

## Literature
- Jones, "Index for subfactors", Invent. Math. 72 (1983): the Markov condition
  tr(x e_n) = δ⁻¹ tr(x) defines a unique trace on the TL tower.
- Wassermann, PhD thesis (Warwick, 1981), and S. T. Moore, "Limits of traces of Temperley–Lieb
  algebras", J. Algebra (2024), doi:10.1016/j.jalgebra.2023.12.018, arXiv:2212.11592,
  Cor. 3.10: at generic q, the positive extremal normalised traces on TL_∞ form a one-parameter
  family (0 < γ ≤ 1/4 in Moore's parametrisation), and the Jones trace is one member. J. Wahl,
  arXiv:2006.07312, Table 1, gives the same family as λ ∈ [1/2, 1]. So consistency across strand
  counts, positivity and extremality do not force the Markov trace.

## Results (Lean `QOU/StandardModel/GaStruckStrandClosure.lean`, no sorry, axioms ⊆ propext, Classical.choice, Quot.sound)
All of S1–S3 held as preregistered.
- `closeStruck_isTrace_iff` (S1): close the struck (third) strand with the normalised categorical
  partial trace, then evaluate the spectator pair with any normalised t₂. The result is a trace on
  TL₃ if and only if t₂(U₁) = δ⁻¹. Cyclicity carries the δ⁻¹ of the closed strand onto the pair.
- `closeStruck_eq_jones`, `closeStruck_jw2`: such a state is the Jones trace, so [2]² τ̂(f₂) = [3].
- `markov_eq_closeStruck` (S2): every normalised Markov trace has this form.
- `nucleonBlock_ne_closeStruck` (S3): the nucleon (2,1) block character is not of this form unless
  δ² = 2.

## Verdict
The premise "g_A^(0) is read in the Markov state" is equivalent to a one-strand statement: **the
struck quark's strand is closed by the bare categorical trace, with nothing inserted on it**. Given
that, the trace property of the state forces the spectator weight [3]/[2]², with no further
choice. The premise is **not forced**, for two reasons:
- (i) the nucleon block reading violates it (S3);
- (ii) closing with the current inserted is also a trace but not Markov (`currentLoop_not_markov`
  on main).

Stability across strand counts does not force it either (S4, cited). It stays a named premise.
Nothing is adopted, and no block changes without Carl's card.

## Follow-up: the premise is a choice of readout layer
Owner tap 2026-12-26 16:35:02Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMAKWDwBD4CtqXnqxvR662sw), option
"Keep open, add Lean only". `def:quantum-observable-universe` gives two canonical readouts: a closed diagram
through End(𝟙) ≅ R, and the module trace on a free fibre. Together they cut the one-parameter family of
TL traces down to two candidates.
- The closed-diagram readout is the categorical trace, which is the Jones/Markov trace (`closeStruck_eq_jones`).
- The fibre readout on V^{⊗3} is the module trace (8, 2δ, 2δ, 2, 2). On TL_n it is the member
  w_n(λ) = (λ+1)/2ⁿ of the family. `fibreTrace_isTrace`; `fibreTrace_markov_iff`: Markov only when δ² = 4.
- The nucleon (2,1) block character is the module trace on the (2,1) fibre, so it is a fibre readout.

So the Markov premise is equivalent to "g_A^(0) is read as a closed diagram". The axioms do not say which
layer g_A is read in, so this stays open. Nothing is adopted.
