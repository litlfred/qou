import QOU.Confinement.RankGroupLieEnd

/-!
# `rank G = rank Lie G` fails for `SL₂` in characteristic two

Over a field of characteristic two, a trace-zero endomorphism `x` of a plane satisfies
`x² = s · 1` (Cayley–Hamilton with trace zero), so for every `y`

  `(ad x)² y = x² y − 2 x y x + y x² = 2 (s y − x y x) = 0`.

Every element of `𝔰𝔩₂` is ad-nilpotent, every Engel subalgebra is all of `𝔰𝔩₂`, and
`rank 𝔰𝔩₂ = dim 𝔰𝔩₂ = 3`. The diagonal torus of `SL₂` has a one-dimensional Lie algebra, so
`RankGroupEqRankLie` fails for `SL₂` with that rank datum (`not_rankGroupEqRankLie_sl_charTwo`).
This is why the instances in `RankGroupLieEnd` and `SkewAdjointRankOdd` assume `2 ≠ 0`.

The trace is read off a basis through `LinearMap.trace_smulRight`, with no matrices.

The field needs at least three elements, so that a regular element exists
(`LieAlgebra.exists_isRegular_of_finrank_le_card`); for example `𝔽₄` or `𝔽₂(t)`.

Tier: proved.
-/

namespace QOU.Atomicity.RankGroupLieCharTwo

universe u

open Module LieAlgebra QOU.Atomicity.LieRankSlEnd QOU.Atomicity.RankGroupLieEnd Cardinal

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- The trace in a basis, without matrices: `tr f = Σᵢ bᵢ*(f bᵢ)`. -/
theorem trace_eq_sum_coord {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)
    (f : Module.End K V) : LinearMap.trace K V f = ∑ i, b.coord i (f (b i)) := by
  have hf : f = ∑ i, (b.coord i).smulRight (f (b i)) := by
    refine b.ext fun j => ?_
    simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smulRight_apply,
      Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]
    rw [Finset.sum_eq_single j (fun i _ hij => by simp [Ne.symm hij]) (by simp)]
    simp
  conv_lhs => rw [hf]
  simp [map_sum, LinearMap.trace_smulRight]

omit [FiniteDimensional K V] in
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

/-- **Every element of `𝔰𝔩₂` is ad-nilpotent in characteristic two:** `(ad x)² = 0`. -/
theorem ad_sq_apply_eq_zero (h2 : (2 : K) = 0) (hV : finrank K V = 2) (x y : slEnd K V) :
    ((ad K (slEnd K V) x) ^ 2) y = 0 := by
  let b := Module.finBasisOfFinrankEq K V hV
  have hx := mul_self_eq_smul_one b (x : Module.End K V) (mem_slEnd.mp x.2)
  set s := b.coord 0 ((x : Module.End K V) (b 0)) ^ 2 +
    b.coord 0 ((x : Module.End K V) (b 1)) * b.coord 1 ((x : Module.End K V) (b 0))
  apply Subtype.ext
  simp only [pow_two, Module.End.mul_apply, ad_apply, LieSubalgebra.coe_bracket,
    LieRing.of_associative_ring_bracket, ZeroMemClass.coe_zero]
  have key : (x : Module.End K V) * ((x : Module.End K V) * y - y * x) -
      ((x : Module.End K V) * y - y * x) * x =
      ((x : Module.End K V) * x) * y + y * ((x : Module.End K V) * x) -
        (2 : K) • ((x : Module.End K V) * y * x) := by
    rw [two_smul]; noncomm_ring
  rw [key, hx, h2, zero_smul, sub_zero, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    ← two_smul K, smul_smul, h2, zero_mul, zero_smul]

theorem engel_eq_top (h2 : (2 : K) = 0) (hV : finrank K V = 2) (x : slEnd K V) :
    LieSubalgebra.engel K x = ⊤ := by
  rw [eq_top_iff]
  intro y _
  exact (LieSubalgebra.mem_engel_iff K x y).mpr ⟨2, ad_sq_apply_eq_zero h2 hV x y⟩

/-- `dim 𝔰𝔩₂ = 3`. -/
theorem finrank_slEnd_two (hV : finrank K V = 2) : finrank K (slEnd K V) = 3 := by
  let b := Module.finBasisOfFinrankEq K V hV
  let tr := LinearMap.trace K V
  have hsurj : Function.Surjective tr := by
    intro c
    refine ⟨c • (b.coord 0).smulRight (b 0), ?_⟩
    simp [tr, LinearMap.trace_smulRight]
  have hrange : finrank K (LinearMap.range tr) = 1 := by
    rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, Module.finrank_self]
  have hrn : finrank K (LinearMap.range tr) + finrank K (LinearMap.ker tr) =
      finrank K (Module.End K V) := LinearMap.finrank_range_add_finrank_ker tr
  have hE : finrank K (Module.End K V) = 4 := by rw [Module.finrank_linearMap, hV]
  have : (slEnd K V).toSubmodule = LinearMap.ker tr := by
    ext f; exact mem_slEnd
  change finrank K (slEnd K V).toSubmodule = 3
  rw [hrange, hE] at hrn
  have hk3 : finrank K (LinearMap.ker tr) = 3 := by omega
  rw [this]
  exact hk3

/-- **`rank 𝔰𝔩₂ = 3` in characteristic two**, over a field with at least three elements. -/
theorem rank_slEnd_charTwo (h2 : (2 : K) = 0) (hV : finrank K V = 2)
    (hK : (3 : Cardinal) ≤ #K) : LieAlgebra.rank K (slEnd K V) = 3 := by
  obtain ⟨x, hx⟩ := LieAlgebra.exists_isRegular_of_finrank_le_card K (slEnd K V)
    (by rw [finrank_slEnd_two hV]; exact_mod_cast hK)
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hx, engel_eq_top h2 hV x,
    ← finrank_slEnd_two hV]
  exact (LieSubalgebra.topEquiv : (⊤ : LieSubalgebra K (slEnd K V)) ≃ₗ⁅K⁆ _).toLinearEquiv.finrank_eq

/-- **T4 fails for `SL₂` in characteristic two.** The Lie algebra of the diagonal torus has
dimension `1`, while `rank 𝔰𝔩₂ = 3`, so `RankGroupEqRankLie` has no instance for this datum.
This is why the instances in `RankGroupLieEnd` and `SkewAdjointRankOdd` assume `2 ≠ 0`. -/
theorem not_rankGroupEqRankLie_sl_charTwo (h2 : (2 : K) = 0) (hV : finrank K V = 2)
    (hK : (3 : Cardinal) ≤ #K) {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) :
    ¬ @RankGroupEqRankLie K (slEnd K V) (SLEnd K V) _ _ _ _ _ _ (slGroupRank b) := by
  intro h
  haveI : Nontrivial V := Module.nontrivial_of_finrank_eq_succ hV
  haveI : Nonempty ι := b.index_nonempty
  have := h.rank_group_eq_rank_lie
  change finrank K (slToral b) = _ at this
  rw [finrank_slToral, rank_slEnd_charTwo h2 hV hK, ← Module.finrank_eq_card_basis b, hV] at this
  omega

end QOU.Atomicity.RankGroupLieCharTwo
