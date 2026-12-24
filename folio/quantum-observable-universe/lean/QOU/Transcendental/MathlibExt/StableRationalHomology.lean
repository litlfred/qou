import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
import MathlibExt.RationalHomologyDescent
import MathlibExt.RealRingHom
import QOU.Transcendental.MathlibExt.ArithmeticHomologyDimension
import QOU.Transcendental.MathlibExt.StableCohomology

/-!
# The rational homology of arithmetic groups in the stable range

Let `K` be a commutative domain that is finite over `ℚ`, and let `R` be its ring of integers.  Let
`r₁` be the number of ring homomorphisms from `K` to `ℝ`, and `r₁ + 2 r₂` the number of those to
`ℂ`.  Let `Γ` be a subgroup of `GL_N(K)` that is commensurable with `GL_N(R)`.  For `0 < q` and
`16 q + 2 ≤ N`, the space `H_q(Γ; ℚ)` has finite dimension, the dimension is the coefficient of
`X^q` in the series `normOneSeries r₁ r₂ N`, and the conjugations and inclusions from the other
commensurable subgroups to `Γ` induce isomorphisms on `H_q(-; ℚ)`.  The statement is algebraic; the
proof uses invariant forms.

A finite reduced algebra over `ℚ` is a product of such domains.  The formula is not true for a
product, because each factor has its own norm.

* `GeneralLinear.stable_rational_homology`: the statement.

Archimedean step: T3 `GeneralLinear.stable_rational_homology`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology NumberField

variable {R K : Type} [CommRing R] [CommRing K] [IsDomain K] [Algebra ℚ K] [Module.Finite ℚ K]
  [Algebra R K] [IsIntegralClosure R ℤ K] {N : ℕ} {Γ : Subgroup (GLK K (Fin N))}

/-- **The rational homology of an arithmetic group in the stable range**: it is finite, its
dimension is given by the invariant forms, and it depends only on the commensurability class. -/
theorem stable_rational_homology (hΓ : Γ.Commensurable (integralEnd R K (Fin N)).units) {q : ℕ}
    (hq : 1 ≤ q) (hN : 16 * q + 2 ≤ N) :
    Module.Finite ℚ (groupHomology (Rep.trivial ℚ Γ ℚ) q) ∧
      (∀ r₁ r₂ : ℕ, Nat.card (K →+* ℝ) = r₁ → Nat.card (K →+* ℂ) = r₁ + 2 * r₂ →
        Module.finrank ℚ (groupHomology (Rep.trivial ℚ Γ ℚ) q) =
          PowerSeries.coeff q (normOneSeries r₁ r₂ N)) ∧
      ∀ Γ' : Subgroup (GLK K (Fin N)), Γ'.Commensurable (integralEnd R K (Fin N)).units →
        ∀ (α : Γ' →* Γ) (g : GLK K (Fin N)), (∀ γ, g * (α γ : GLK K (Fin N)) = γ * g) →
          Function.Bijective (KTheory.homologyMap ℚ α q) := by
  have hK : IsField K := isField_of_isIntegral_of_isField' (Field.toIsField ℚ)
  have hf : Module.Finite ℚ K := inferInstance
  let _ : Field K := hK.toField
  have : CharZero K := algebraRat.charZero K
  obtain rfl : ‹Algebra ℚ K› = DivisionRing.toRatAlgebra := Subsingleton.elim _ _
  have : NumberField K := @NumberField.mk K _ inferInstance hf
  have hR : integralEnd R K (Fin N) = integralEnd (integralClosure ℤ K) K (Fin N) :=
    integralEnd_congr fun x => (IsIntegralClosure.isIntegral_iff (A := R) (R := ℤ)).symm.trans
      (IsIntegralClosure.isIntegral_iff (A := integralClosure ℤ K) (R := ℤ))
  rw [hR] at hΓ ⊢
  have h := finrank_rational_homology hΓ hq hN
  refine ⟨h.1, fun r₁ r₂ h₁ h₂ => ?_, fun Γ' hΓ' α g hg => ?_⟩
  · have h₃ : Nat.card (K →+* ℝ) = InfinitePlace.nrRealPlaces K := by
      let _ : Fintype {w : InfinitePlace K // w.IsReal} := Fintype.ofFinite _
      refine (RealRingHom.card_ringHom_real K).trans
        ((Nat.card_congr InfinitePlace.mkReal).trans ?_)
      rw [Nat.card_eq_fintype_card, InfinitePlace.nrRealPlaces]
      convert rfl
    have h₄ : InfinitePlace.nrComplexPlaces K = r₂ := by
      have h₅ := InfinitePlace.card_add_two_mul_card_eq_rank K
      rw [← Embeddings.card K ℂ, ← Nat.card_eq_fintype_card, h₂, ← h₃, h₁] at h₅
      omega
    rw [← h₁, h₃, ← h₄]
    exact h.2
  · obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le' hq
    obtain ⟨N, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
    have hr := stable_range (fun w : Places K => Module.finrank ℝ (PlaceField w))
      (Module.finrank_pos (R := ℚ) (M := K)) hN
    exact homologyMap_bijective (stable_restrict_bijective ℝ (K := K) hΓ hΓ' hr.1 hr.2 hg)

end MathlibExt.GeneralLinear
