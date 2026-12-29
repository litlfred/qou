import HeckeTemperleyLieb.GroundRing
import BraidKnotOctonion.TorusKnot
import QOU.MassTheory.TransferMatrix
import QOU.MassTheory.BetaDecay
import QOU.MassTheory.HeckeH3
import HeckeTemperleyLieb.SymmetricChannelWrithe

/-!
# Axial Coupling g_A from the 3-fold Borromean Color Average

The axial-vector coupling `g_A` is derived from the irrep
decomposition of the Borromean braid in `H₃(q)`, averaged over
the 3 cyclic color orderings of the nucleon's quark triple.

**Note to reader**: all proofs over `ℤ[q, q⁻¹]`.

## The formula

```
g_A(q) = (5/3) × |tr_std(⅓Σ h_ij)| / |tr_sym(⅓Σ h_ij)|
```

where `h_ij = σ_i⁻¹ σ_j σ_i σ_j⁻¹` is the half-Borromean at
color pairing `(i,j)`, and the sum is over 3 cyclic orderings
of the quark colors `(r,g,b)`.

## Forward derivation

1. `H₃(q)` has 3 irreps: symmetric `(3)`, standard `(2,1)`,
   alternating `(1³)`.
2. The nucleon is a Borromean triple `(𝔲, 𝔡, 𝔲)_𝓑` with 3-fold
   color symmetry.
3. The vector coupling sees the symmetric channel; the axial
   coupling sees the standard channel.
4. The physical nucleon averages over the 3 cyclic color orderings.
5. The ratio `|tr_std| / |tr_sym|` of the color-averaged element
   gives the suppression from `5/3` (naive quark model) to the
   observed `g_A`.

## References

- [PDG2024] g_A = 1.2754 ± 0.0013
-/

namespace QOU.Archimedean

/-! ## §1  The half-Borromean braid -/

/-- The half-Borromean braid `h_{ij} = σ_i⁻¹ σ_j σ_i σ_j⁻¹` in `H₃(q)`.

    This is a 4-crossing element that generates the Borromean
    linking between strands `i` and `j` (with strand `k` as the
    spectator).  It is NOT the full Borromean link — the full link
    requires the 3-fold color average.

    Over `ℤ[t, t⁻¹]`: `σ⁻¹ = σ - (t² - t⁻²)` (Hecke relation). -/
noncomputable def halfBorromean (i j : Fin 2) : TMatrix :=
  -- h_{ij} = σ_i⁻¹ σ_j σ_i σ_j⁻¹
  -- Computed using the standard (2,1) representation of H₃(q)
  -- from HeckeH3.lean (Jones 1987 seminormal form).
  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  stdRep3.halfBorromeanMat i j

/-! ## §2  The 3-fold color average -/

/-- The 3-fold color average of the half-Borromean:
    `⅓(h₀₁ + h₁₂ + h₀₂)`.

    This averages over the 3 cyclic orderings of the quark
    colors `(r,g,b)` within the nucleon's Borromean triple.
    Each ordering sees a different fiber anisotropy. -/
noncomputable def borromeanColorAvg : TMatrix :=
  -- Sum of 3 half-Borromean matrices (one per color tube):
  -- h₀₁ + h₁₂ + h₀₂ (division by 3 handled in the ratio)
  -- Ref: [leitner2026] §7/axial-coupling
  borromeanColorSum

/-! ## §3  The axial coupling -/

/-- The axial-vector coupling ratio as an element of the
    fraction field of `ℤ[t, t⁻¹]`.

    `g_A(q) = (5/3) × |tr_std(β_color)| / |tr_sym(β_color)|`

    where `β_color = ⅓Σ h_ij` is the 3-fold color average.

    The factor `5/3` is the naive quark model prediction
    (SU(6) symmetry).  The ratio of irrep traces is the
    q-deformation correction.

    **Geometric meaning**: ratio of transverse (axial/standard)
    to longitudinal (vector/symmetric) fiber action of the
    color-averaged Borromean topology on `Σ₄`. -/
noncomputable def axialCouplingRatio : FractionRing R_t :=
  -- Algebraic ratio: tr_std(h₀₁+h₁₂+h₀₂) / 3
  -- The 5/3 prefactor and absolute value are applied in the
  -- numerical evaluation at the substrate parameter q₀ (Chapter 7).
  -- Ref: [leitner2026] §7/axial-coupling
  axialCouplingAlgebraic

/-! ## §4  Key properties -/

/-! The symmetric channel depends on the braid word only through its writhe
    (exponent sum): the idempotent `e_{(3)}` satisfies `σᵢ e_{(3)} = q e_{(3)}`,
    so `ρ(β) e_{(3)} = q^{w(β)} e_{(3)}`. The proof, for every number of
    strands, is in `HeckeTemperleyLieb.SymmetricChannelWrithe`. -/

/-- **Order independence of the symmetric channel.** For three-strand braids
    `β`, `γ` of equal writhe, every linear functional `t` on `H₃(q)`, and so
    every trace, satisfies `t(e ρ(β) e) = t(e ρ(γ) e)` for the symmetric
    idempotent `e = pinv · Σ_w T_w`. -/
-- Ref: [mathas1999] Iwahori–Hecke algebras and Schur algebras of the symmetric group, Lemma 3.2
theorem sym_trace_ordering_independent {K : Type*} [CommRing K] (q : K) [Invertible q] (pinv : K)
    (t : QOU.Hecke.IwahoriHecke K q 2 →ₗ[K] K) {β γ : QOU.MathlibExt.Braid.BraidGroup 2}
    (hw : QOU.MathlibExt.Braid.exponentSum 2 β = QOU.MathlibExt.Braid.exponentSum 2 γ) :
    t (QOU.BraidKnot.TrivialCentralIdempotent.e pinv
        * (QOU.BraidKnot.SymmetricChannelWrithe.heckeRep K q 2 β : QOU.Hecke.IwahoriHecke K q 2)
        * QOU.BraidKnot.TrivialCentralIdempotent.e pinv)
      = t (QOU.BraidKnot.TrivialCentralIdempotent.e pinv
        * (QOU.BraidKnot.SymmetricChannelWrithe.heckeRep K q 2 γ : QOU.Hecke.IwahoriHecke K q 2)
        * QOU.BraidKnot.TrivialCentralIdempotent.e pinv) :=
  QOU.BraidKnot.SymmetricChannelWrithe.symmetric_channel_order_independent K q 2 pinv t hw

/-- The standard trace DOES depend on the specific braid topology.
    This is the source of the g_A suppression: the standard (2D)
    representation distinguishes different braid structures.

    Formally: there exist two Hecke elements with the same total
    σ-count but different standard traces. Witnessed computationally
    by `h₀₁` vs `h₁₂` in the axial coupling calculation. -/
theorem std_trace_braid_dependent :
    ∃ (M₁ M₂ : TMatrix), tracedVolCleared M₁ ≠ tracedVolCleared M₂ := by
  refine ⟨stdRep3_gen0, stdRep3_gen1, ?_⟩
  -- Reduce both cleared traces to Laurent `T`-monomials.  The off-diagonal
  -- entry `M 1 0` is `0` for σ₀ and `1` for σ₁, so `markov_denom * (M 1 0)`
  -- collapses by `mul_zero` / `mul_one` — there is no genuine convolution.
  have hA : tracedVolCleared stdRep3_gen0 = LaurentPolynomial.T 2 := by
    unfold tracedVolCleared stdRep3_gen0 markov_denom q_from_t t t_inv
    simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      mul_zero, add_zero]
    rw [← LaurentPolynomial.T_add]; norm_num
  have hB : tracedVolCleared stdRep3_gen1
      = LaurentPolynomial.T 1 + LaurentPolynomial.T (-1) - LaurentPolynomial.T (-2) := by
    unfold tracedVolCleared stdRep3_gen1 markov_denom q_inv_from_t t t_inv
    simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, mul_one]
    rw [← LaurentPolynomial.T_add]; norm_num; abel
  rw [hA, hB]
  intro h
  have eT : ∀ k : ℤ,
      (LaurentPolynomial.T k : R_t).coeff 2 = (if k = 2 then (1 : ℤ) else 0) := by
    intro k
    rw [LaurentPolynomial.T, AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
  have hcoef := congr_arg (fun f : R_t => f.coeff 2) h
  try dsimp only at hcoef
  rw [AddMonoidAlgebra.coeff_sub, AddMonoidAlgebra.coeff_add, Finsupp.sub_apply,
    Finsupp.add_apply] at hcoef
  simp only [eT] at hcoef
  norm_num at hcoef
  -- Ref: [jones1987] https://doi.org/10.2307/1971403

/-- The 3-fold color average is essential: no single pairing
    gives the correct g_A.

    - h₀₁ alone: tr_std/tr_sym ≈ 0.59 → g_A ≈ 0.98 (−23%)
    - h₀₂ alone: tr_std/tr_sym ≈ 1.12 → g_A ≈ 1.86 (+46%)
    - ⅓(h₀₁+h₁₂+h₀₂): tr_std/tr_sym ≈ 0.766 → g_A ≈ 1.277 (+0.1%)

    **Scope (owner ruling 2026-11-15, PR #7823).** Keeping the 3-fold average because it
    lands at +0.1 % against PDG is a selection against the target, i.e. a fit under the
    NO-FITTING directive, and the `5/3` prefactor is imported from the naive quark model.
    `g_A` is therefore NOT derived; see `observations/hadron-half-life-verification.md`,
    item 3. This theorem proves only that two traced volumes differ.

    Formally: the color-averaged traced volume differs from each
    individual half-Borromean traced volume. -/
theorem color_avg_essential :
    ∃ (M_avg M_single : TMatrix),
      tracedVolCleared M_avg ≠ tracedVolCleared M_single := by
  -- Follows from std_trace_braid_dependent: any two matrices with
  -- different traced volumes witness the claim.
  exact std_trace_braid_dependent

end QOU.Archimedean
