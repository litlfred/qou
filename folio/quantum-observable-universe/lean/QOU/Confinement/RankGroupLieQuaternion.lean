import QOU.Confinement.AtomicityGroupRank
import MathlibExt.LieRankBaseChange
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Lie.EngelSubalgebra

/-!
# `rank G = rank Lie G` for every form of `SL₂`

Over a field `K`, every form of `SL₂` is the norm-one group `SL₁(a, b)` of a quaternion algebra
`ℍ[K, a, b]` (`i² = a`, `j² = b`, `ij = −ji = k`). Its Lie algebra is the algebra of pure
quaternions (`re = 0`) with the commutator bracket. The form is split when `ℍ[K, a, b] ≅ M₂(K)`
and non-split when `ℍ[K, a, b]` is a division algebra, for example `(−1, −1)` over `ℚ`, whose
norm-one group is the rational compact `SU(2)`.

* `rank_pure_eq_one`: over an infinite field with `2 ≠ 0` and `a ≠ 0`, the pure quaternions
  have Lie rank `1`. On `span(j, k)`, `(ad i)² = 4a`, so the Engel subalgebra of `i` is `K i`.
* `toral a b = K i`: the Lie algebra of the torus `K(i)¹ ⊆ SL₁(a, b)`, of dimension `1`.
* `rankGroupEqRankLie_quaternion`: T4 for `SL₁(a, b)`, split or not.
* `rank_baseChange_pure`: the rank stays `1` after any field extension
  (`LieAlgebra.rank_baseChange`), so a form and its split form agree.
* `rankGroupEqRankLie_compact_su2`: the rational compact form `(−1, −1)`.

Tier: proved.
-/

open Module LieAlgebra Quaternion TensorProduct

namespace QOU.Atomicity.RankGroupLieQuaternion

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {K : Type*} [Field K] (a b : K)

/-- The pure quaternions `re = 0`, a Lie subalgebra of `ℍ[K, a, b]` under the commutator. -/
def pure : LieSubalgebra K ℍ[K,a,b] where
  carrier := {x | x.re = 0}
  add_mem' := by
    intro x y hx hy
    simp only [Set.mem_setOf_eq, QuaternionAlgebra.re_add] at *
    rw [hx, hy, add_zero]
  zero_mem' := rfl
  smul_mem' := by
    intro c x hx
    simp only [Set.mem_setOf_eq, QuaternionAlgebra.re_smul, smul_eq_mul] at *
    rw [hx, mul_zero]
  lie_mem' := by
    intro x y hx hy
    simp only [Set.mem_setOf_eq] at *
    rw [Ring.lie_def, QuaternionAlgebra.re_sub, QuaternionAlgebra.re_mul,
      QuaternionAlgebra.re_mul, hx, hy]
    ring

theorem mem_pure {x : ℍ[K,a,b]} : x ∈ pure a b ↔ x.re = 0 := Iff.rfl

/-- `i` as a pure quaternion. -/
def iP : pure a b := ⟨⟨0, 1, 0, 0⟩, rfl⟩

theorem iP_ne_zero : iP a b ≠ 0 := by
  intro h
  have := congrArg (fun x : pure a b => (x : ℍ[K,a,b]).imI) h
  simp [iP] at this

/-- `ad i` kills the `i`-coordinate. -/
theorem imI_lie_iP (y : pure a b) : ((⁅iP a b, y⁆ : pure a b) : ℍ[K,a,b]).imI = 0 := by
  simp only [LieSubalgebra.coe_bracket, Ring.lie_def, QuaternionAlgebra.imI_sub,
    QuaternionAlgebra.imI_mul, iP]
  ring

/-- On `span(j, k)`, `(ad i)² = 4a`. -/
theorem ad_iP_sq (y : pure a b) (hy : (y : ℍ[K,a,b]).imI = 0) :
    ⁅iP a b, ⁅iP a b, y⁆⁆ = (4 * a) • y := by
  have hre : (y : ℍ[K,a,b]).re = 0 := y.2
  apply Subtype.ext
  simp only [LieSubalgebra.coe_bracket, SetLike.val_smul, Ring.lie_def, iP]
  ext <;> simp [hre, hy] <;> ring

theorem ad_iP_pow_two_mul (y : pure a b) (hy : (y : ℍ[K,a,b]).imI = 0) (m : ℕ) :
    ((ad K (pure a b) (iP a b)) ^ (2 * m)) y = (4 * a) ^ m • y := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [show 2 * (m + 1) = 2 + 2 * m by ring, pow_add, Module.End.mul_apply, ih, map_smul,
      pow_two, Module.End.mul_apply, ad_apply, ad_apply, ad_iP_sq a b y hy, smul_smul, pow_succ,
      mul_comm ((4 * a) ^ m)]

/-- **The Engel subalgebra of `i` is `K i`** (`2 ≠ 0`, `a ≠ 0`). -/
theorem engel_iP_le (h2 : (2 : K) ≠ 0) (ha : a ≠ 0) :
    (LieSubalgebra.engel K (iP a b)).toSubmodule ≤ K ∙ iP a b := by
  intro y hy
  obtain ⟨n, hn⟩ := (LieSubalgebra.mem_engel_iff K (iP a b) y).mp hy
  set c := (y : ℍ[K,a,b]).imI
  set y' := y - c • iP a b
  have hy' : (y' : ℍ[K,a,b]).imI = 0 := by
    simp [y', c, iP]
  have hi : ∀ k : ℕ, ((ad K (pure a b) (iP a b)) ^ (k + 1)) (iP a b) = 0 := by
    intro k
    rw [pow_succ, Module.End.mul_apply, ad_apply, lie_self, map_zero]
  have hzero : ((ad K (pure a b) (iP a b)) ^ (2 * (n + 1))) y' = 0 := by
    rw [show 2 * (n + 1) = (n + 2) + n by ring, pow_add, Module.End.mul_apply]
    have : ((ad K (pure a b) (iP a b)) ^ n) y' = 0 := by
      rcases n with _ | k
      · simp only [pow_zero, Module.End.one_apply] at hn ⊢
        simp [y', hn, c, iP]
      · simp only [y', map_sub, map_smul, hn, hi k, smul_zero, sub_zero]
    rw [this, map_zero]
  rw [ad_iP_pow_two_mul a b y' hy', smul_eq_zero] at hzero
  have h4 : (4 * a) ^ (n + 1) ≠ 0 := by
    refine pow_ne_zero _ (mul_ne_zero ?_ ha)
    rw [show (4 : K) = 2 * 2 by norm_num]
    exact mul_ne_zero h2 h2
  have hy0 : y' = 0 := hzero.resolve_left h4
  rw [Submodule.mem_span_singleton]
  exact ⟨c, by rw [← sub_eq_zero]; simpa [y'] using congrArg Neg.neg hy0⟩

/-- **The pure quaternions have Lie rank `1`** (infinite field, `2 ≠ 0`, `a ≠ 0`). -/
theorem rank_pure_eq_one [Infinite K] (h2 : (2 : K) ≠ 0) (ha : a ≠ 0) :
    rank K (pure a b) = 1 := by
  apply le_antisymm
  · calc rank K (pure a b) ≤ finrank K (LieSubalgebra.engel K (iP a b)) :=
          rank_le_finrank_engel K (iP a b)
      _ ≤ finrank K (K ∙ iP a b) := Submodule.finrank_mono (engel_iP_le a b h2 ha)
      _ = 1 := finrank_span_singleton (iP_ne_zero a b)
  · obtain ⟨x, hx⟩ := exists_isRegular K (pure a b)
    rw [← (isRegular_iff_finrank_engel_eq_rank K x).mp hx, Nat.one_le_iff_ne_zero]
    intro h0
    have hbot : (LieSubalgebra.engel K x).toSubmodule = ⊥ :=
      Submodule.finrank_eq_zero.mp h0
    have hx0 : x = 0 := by
      have : x ∈ (LieSubalgebra.engel K x).toSubmodule := LieSubalgebra.self_mem_engel K x
      rwa [hbot, Submodule.mem_bot] at this
    have hi : iP a b ∈ (LieSubalgebra.engel K x).toSubmodule :=
      (LieSubalgebra.mem_engel_iff K x _).mpr ⟨1, by simp [hx0]⟩
    rw [hbot, Submodule.mem_bot] at hi
    exact iP_ne_zero a b hi

/-- **Every extension keeps the rank**: `rank L (L ⊗ 𝔭) = 1` for any nonzero `K`-algebra `L`,
for example a field extension. -/
theorem rank_baseChange_pure [Infinite K] (h2 : (2 : K) ≠ 0) (ha : a ≠ 0)
    (L : Type*) [CommRing L] [Nontrivial L] [Algebra K L] :
    rank L (L ⊗[K] pure a b) = 1 := by
  rw [rank_baseChange K L (pure a b) (algebraMap K L).injective, rank_pure_eq_one a b h2 ha]

/-- The norm-one group `SL₁(a, b)`: units `u` with `ū u = 1`. -/
def SLOne : Subgroup ℍ[K,a,b]ˣ where
  carrier := {u | star (u : ℍ[K,a,b]) * u = 1}
  one_mem' := by simp
  mul_mem' := by
    intro u v hu hv
    simp only [Set.mem_setOf_eq, Units.val_mul, star_mul] at *
    rw [mul_assoc, ← mul_assoc (star (u : ℍ[K,a,b])), hu, one_mul, hv]
  inv_mem' := by
    intro u hu
    simp only [Set.mem_setOf_eq] at *
    have hinv : ((u⁻¹ : ℍ[K,a,b]ˣ) : ℍ[K,a,b]) = star (u : ℍ[K,a,b]) :=
      Units.inv_eq_of_mul_eq_one_left hu
    rw [hinv, star_star]
    calc (u : ℍ[K,a,b]) * star (u : ℍ[K,a,b])
        = (u : ℍ[K,a,b]) * ((u⁻¹ : ℍ[K,a,b]ˣ) : ℍ[K,a,b]) := by rw [hinv]
      _ = 1 := Units.mul_inv u

/-- The Lie algebra of the torus `K(i)¹ ⊆ SL₁(a, b)`: the line `K i`. -/
noncomputable def toral : Submodule K (pure a b) := K ∙ iP a b

theorem finrank_toral : finrank K (toral a b) = 1 :=
  finrank_span_singleton (iP_ne_zero a b)

/-- Rank datum of `SL₁(a, b)`: the dimension of the Lie algebra of the torus `K(i)¹`. -/
noncomputable def slOneGroupRank : AlgebraicGroupRank (SLOne a b) :=
  ⟨finrank K (toral a b)⟩

/-- **T4 for every form of `SL₂`** (infinite field, `2 ≠ 0`, `a ≠ 0`). -/
theorem rankGroupEqRankLie_quaternion [Infinite K] (h2 : (2 : K) ≠ 0) (ha : a ≠ 0) :
    @RankGroupEqRankLie K (pure a b) (SLOne a b) _ _ _ _ _ _ (slOneGroupRank a b) := by
  refine @RankGroupEqRankLie.mk K (pure a b) (SLOne a b) _ _ _ _ _ _ (slOneGroupRank a b) ?_
  change finrank K (toral a b) = _
  rw [finrank_toral, rank_pure_eq_one a b h2 ha]

/-- **The rational compact `SU(2)`**, the non-split form `(−1, −1)` over `ℚ`. -/
theorem rankGroupEqRankLie_compact_su2 :
    @RankGroupEqRankLie ℚ (pure (-1 : ℚ) (-1)) (SLOne (-1 : ℚ) (-1)) _ _ _ _ _ _
      (slOneGroupRank (-1 : ℚ) (-1)) :=
  rankGroupEqRankLie_quaternion (-1) (-1) (by norm_num) (by norm_num)

end QOU.Atomicity.RankGroupLieQuaternion
