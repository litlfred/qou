import QOU.Confinement.RankGroupLieEnd
import Mathlib.FieldTheory.Finite.GaloisField

/-!
# `rank G = rank Lie G` fails for `SL₂` in characteristic two

Over a field of characteristic two, a trace-zero endomorphism `x` of a plane satisfies
`x² = s · 1` (Cayley–Hamilton with trace zero), so for every `y`

  `(ad x)² y = x² y − 2 x y x + y x² = 2 (s y − x y x) = 0`.

Every element of `𝔰𝔩₂` is ad-nilpotent, every Engel subalgebra is all of `𝔰𝔩₂`, and
`rank 𝔰𝔩₂ = dim 𝔰𝔩₂ = 3`. The diagonal torus of `SL₂` has a one-dimensional Lie algebra, so
`RankGroupEqRankLie` fails for `SL₂` with that rank datum (`not_rankGroupEqRankLie_sl_F4`).
This is why the instances in `RankGroupLieEnd` and `SkewAdjointRankOdd` assume `2 ≠ 0`.

The trace is read off a basis through `LinearMap.trace_smulRight`, with no matrices.

A counterexample needs one field. The statement is made for `𝔽₄ = GaloisField 2 2` and
`V = 𝔽₄²`. The general lemmas (the trace in a basis, Cayley–Hamilton for a trace-zero plane
endomorphism) are over any commutative ring. `𝔽₄` rather than `𝔽₂`: the proof takes a regular
element, which `LieAlgebra.exists_isRegular_of_finrank_le_card` provides once the field has at
least `dim 𝔰𝔩₂ = 3` elements. The same argument works over any field of characteristic two
with at least three elements.

Tier: proved.
-/

namespace QOU.Atomicity.RankGroupLieCharTwo

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

open Module LieAlgebra QOU.Atomicity.LieRankSlEnd QOU.Atomicity.RankGroupLieEnd Cardinal

section Ring

variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V]

/-- The trace in a basis, without matrices: `tr f = Σᵢ bᵢ*(f bᵢ)`. -/
theorem trace_eq_sum_coord {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)
    (f : Module.End K V) : LinearMap.trace K V f = ∑ i, b.coord i (f (b i)) := by
  have hf : f = ∑ i, (b.coord i).smulRight (f (b i)) := by
    refine b.ext fun j => ?_
    simp only [LinearMap.sum_apply, FunLike.coe_sum, Finset.sum_apply, LinearMap.smulRight_apply,
      Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]
    rw [Finset.sum_eq_single j (fun i _ hij => by simp [Ne.symm hij]) (by simp)]
    simp
  haveI := Module.Free.of_basis b
  haveI := Module.Finite.of_basis b
  conv_lhs => rw [hf]
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => LinearMap.trace_smulRight _ _

theorem coord_mul_basis {ι : Type*} [Fintype ι] (b : Basis ι K V) (x y : Module.End K V)
    (k j : ι) : b.coord k ((x * y) (b j)) = ∑ i, b.coord k (x (b i)) * b.coord i (y (b j)) := by
  rw [Module.End.mul_apply]
  conv_lhs => rw [← b.sum_repr (y (b j))]
  simp only [map_sum, map_smul, smul_eq_mul, Basis.coord_apply]
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

/-- **Cayley–Hamilton with trace zero, in a plane.** -/
theorem mul_self_eq_smul_one (b : Basis (Fin 2) K V) (x : Module.End K V)
    (htr : LinearMap.trace K V x = 0) :
    x * x = (b.coord 0 (x (b 0)) ^ 2 + b.coord 0 (x (b 1)) * b.coord 1 (x (b 0))) • 1 := by
  rw [trace_eq_sum_coord b, Fin.sum_univ_two] at htr
  simp only [Basis.coord_apply] at htr ⊢
  refine b.ext fun j => b.ext_elem fun k => ?_
  have hm := coord_mul_basis b x x k j
  simp only [Basis.coord_apply, Fin.sum_univ_two] at hm
  rw [hm]
  simp only [LinearMap.smul_apply, Module.End.one_apply, map_smul, Basis.repr_self,
    Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul]
  fin_cases j <;> fin_cases k <;> simp
  · ring
  · linear_combination (b.repr (x (b 0)) 1) * htr
  · linear_combination (b.repr (x (b 1)) 0) * htr
  · linear_combination (b.repr (x (b 1)) 1 - b.repr (x (b 0)) 0) * htr

end Ring

/-! ## The counterexample over `𝔽₄` -/

/-- `𝔽₄`. -/
abbrev F4 : Type := GaloisField 2 2

/-- The plane `𝔽₄²`. -/
abbrev V4 : Type := Fin 2 → F4

theorem two_eq_zero_F4 : (2 : F4) = 0 := by
  have := CharP.cast_eq_zero F4 2
  exact_mod_cast this

theorem finrank_V4 : finrank F4 V4 = 2 := Module.finrank_fin_fun F4

theorem three_le_card_F4 : (3 : Cardinal) ≤ #F4 := by
  haveI : Fintype F4 := Fintype.ofFinite F4
  rw [Cardinal.mk_fintype, ← Nat.card_eq_fintype_card, GaloisField.card 2 2 (by norm_num)]
  norm_num

/-- **Every element of `𝔰𝔩₂` is ad-nilpotent in characteristic two:** `(ad x)² = 0`. -/
theorem ad_sq_apply_eq_zero (x y : slEnd F4 V4) :
    ((ad F4 (slEnd F4 V4) x) ^ 2) y = 0 := by
  have h2 := two_eq_zero_F4
  have hV := finrank_V4
  let b := Module.finBasisOfFinrankEq F4 V4 hV
  have hx := mul_self_eq_smul_one b (x : Module.End F4 V4) (mem_slEnd.mp x.2)
  set s := b.coord 0 ((x : Module.End F4 V4) (b 0)) ^ 2 +
    b.coord 0 ((x : Module.End F4 V4) (b 1)) * b.coord 1 ((x : Module.End F4 V4) (b 0))
  apply Subtype.ext
  simp only [pow_two, Module.End.mul_apply, ad_apply, LieSubalgebra.coe_bracket,
    LieRing.of_associative_ring_bracket, ZeroMemClass.coe_zero]
  have key : (x : Module.End F4 V4) * ((x : Module.End F4 V4) * y - y * x) -
      ((x : Module.End F4 V4) * y - y * x) * x =
      ((x : Module.End F4 V4) * x) * y + y * ((x : Module.End F4 V4) * x) -
        (2 : F4) • ((x : Module.End F4 V4) * y * x) := by
    rw [two_smul]; simp only [mul_sub, sub_mul, mul_assoc]; abel
  rw [key, hx, h2, zero_smul, sub_zero, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    ← two_smul F4, smul_smul, h2, zero_mul, zero_smul]

theorem engel_eq_top (x : slEnd F4 V4) : LieSubalgebra.engel F4 x = ⊤ := by
  rw [eq_top_iff]
  intro y _
  exact (LieSubalgebra.mem_engel_iff F4 x y).mpr ⟨2, ad_sq_apply_eq_zero x y⟩

/-- `dim 𝔰𝔩₂ = 3`. -/
theorem finrank_slEnd_F4 : finrank F4 (slEnd F4 V4) = 3 := by
  have hV := finrank_V4
  let b := Module.finBasisOfFinrankEq F4 V4 hV
  let tr := LinearMap.trace F4 V4
  have hsurj : Function.Surjective tr := by
    intro c
    refine ⟨c • (b.coord 0).smulRight (b 0), ?_⟩
    simp [tr, LinearMap.trace_smulRight]
  have hrange : finrank F4 (LinearMap.range tr) = 1 := by
    rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, Module.finrank_self]
  have hrn : finrank F4 (LinearMap.range tr) + finrank F4 (LinearMap.ker tr) =
      finrank F4 (Module.End F4 V4) := LinearMap.finrank_range_add_finrank_ker tr
  have hE : finrank F4 (Module.End F4 V4) = 4 := by rw [Module.finrank_linearMap, hV]
  have : (slEnd F4 V4).toSubmodule = LinearMap.ker tr := by
    ext f; exact mem_slEnd
  change finrank F4 (slEnd F4 V4).toSubmodule = 3
  rw [hrange, hE] at hrn
  have hk3 : finrank F4 (LinearMap.ker tr) = 3 := by omega
  rw [this]
  exact hk3

/-- **`rank 𝔰𝔩₂ = 3` over `𝔽₄`.** -/
theorem rank_slEnd_F4 : LieAlgebra.rank F4 (slEnd F4 V4) = 3 := by
  obtain ⟨x, hx⟩ := LieAlgebra.exists_isRegular_of_finrank_le_card F4 (slEnd F4 V4)
    (by rw [finrank_slEnd_F4]; exact_mod_cast three_le_card_F4)
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank F4 x).mp hx, engel_eq_top x,
    ← finrank_slEnd_F4]
  exact (LieSubalgebra.topEquiv :
    (⊤ : LieSubalgebra F4 (slEnd F4 V4)) ≃ₗ⁅F4⁆ _).toLinearEquiv.finrank_eq

/-- **T4 fails for `SL₂` in characteristic two.** The Lie algebra of the diagonal torus has
dimension `1`, while `rank 𝔰𝔩₂ = 3`, so `RankGroupEqRankLie` has no instance for this datum.
This is why the instances in `RankGroupLieEnd` and `SkewAdjointRankOdd` assume `2 ≠ 0`. -/
theorem not_rankGroupEqRankLie_sl_F4 {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : Basis ι F4 V4) :
    ¬ @RankGroupEqRankLie F4 (slEnd F4 V4) (SLEnd F4 V4) _ _ _ _ _ _ (slGroupRank b) := by
  intro h
  haveI : Nonempty ι := b.index_nonempty
  have := h.rank_group_eq_rank_lie
  change finrank F4 (slToral b) = _ at this
  rw [finrank_slToral, rank_slEnd_F4, ← Module.finrank_eq_card_basis b, finrank_V4] at this
  omega

end QOU.Atomicity.RankGroupLieCharTwo
