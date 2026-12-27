import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import QOU.Core.CuspLinkShift

/-!
# The shifts of a cusp are a lattice in the plane

Let the tiles of a developed cusp link cover the plane. Then the shifts of the closed walks are a lattice of rank two: a small shift
is zero, and a linear function that is zero on all shifts is bounded on the plane, hence zero. A basis of the lattice
consists of two primitive shifts.

Archimedean step: T3 exists_shift_basis

-- Ref: [thurston1978] Ch. 4 (the link of a cusp of a complete structure is a Euclidean torus)
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core QOU.Core.IdealGluingCombinatorics QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord
open QOU.Core.CuspLinkPoint QOU.Core.CuspWalk QOU.Core.CuspLinkCuspGroup Module

/-- **Two primitive shifts generate the shifts of a cusp.** -/
theorem exists_shift_basis {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
    {W : Fin n × Fin 4 → ℂ × ℂ} {g₀ : SL2C} (T : IsTiledLink G pair c₀ W g₀)
    (hcov : ∀ z : ℂ, ∃ j : LinkIdx G pair c₀, z ∈ linkTile W g₀ j) :
    ∃ t : Fin 2 → SL2C, (∀ b, CuspReach G pair c₀ c₀ (t b)) ∧ (∀ b, cuspShift g₀ (t b) ≠ 0) ∧
      (∀ b (t' : SL2C) (_ : CuspReach G pair c₀ c₀ t') (r : ℝ), cuspShift g₀ t' = r * cuspShift g₀ (t b) → ∃ m : ℤ, r = m) ∧
      ∀ t', CuspReach G pair c₀ c₀ t' → ∃ m : Fin 2 → ℤ, t' = t 0 ^ m 0 * t 1 ^ m 1 := by
  let L : Submodule ℤ ℂ := T.shiftLattice.toIntSubmodule
  have hL : ∀ σ, σ ∈ L ↔ ∃ t, CuspReach G pair c₀ c₀ t ∧ cuspShift g₀ t = σ := fun σ => Iff.rfl
  -- small shifts are zero
  let j₀ : LinkIdx G pair c₀ := ⟨(c₀, 1), .base⟩
  obtain ⟨w, hw, hwp⟩ := CuspLinkLabel.exists_weight_pos j₀.1.1.2
  set z := linkPoint W g₀ j₀ w with hz
  have hc : coord W g₀ j₀ z = w := coord_linkPoint (T.oriented j₀) hw.apex hw.sum
  have hcont : ∀ k, Continuous fun y : ℂ => coord W g₀ j₀ (z + y) k := fun k => by
    unfold coord
    split_ifs
    · exact continuous_const
    · unfold PlaneTriangle.cross
      refine Continuous.div_const ?_ _
      have h1 : ∀ v : ℂ, Continuous fun y : ℂ => (z + y - v).re := fun v => Complex.continuous_re.comp (by fun_prop)
      have h2 : ∀ v : ℂ, Continuous fun y : ℂ => (z + y - v).im := fun v => Complex.continuous_im.comp (by fun_prop)
      exact (continuous_const.mul (h2 _)).sub (continuous_const.mul (h1 _))
  haveI : DiscreteTopology L := by
    refine discreteTopology_of_isOpen_singleton_zero ?_
    have h1 : IsOpen {y : L | ∀ k, k ≠ j₀.1.1.2 → 0 < coord W g₀ j₀ (z + y) k} := by
      simp only [Set.setOf_forall]
      exact isOpen_iInter_of_finite fun k => isOpen_iInter_of_finite fun _ =>
        isOpen_lt continuous_const ((hcont k).comp continuous_subtype_val)
    convert h1 using 1
    ext y
    constructor
    · rintro rfl k hk
      rw [Submodule.coe_zero, add_zero, hc]
      exact hwp k hk
    · intro h
      obtain ⟨t, ht, h2⟩ := y.2
      refine Subtype.ext ?_
      change (y : ℂ) = 0
      rw [← h2]
      exact T.shift_eq_zero ht (j := j₀) (z := z) (by rw [hc]; exact hw.nonneg) (by rw [h2]; exact h)
  -- the shifts span the plane
  haveI : IsZLattice ℝ L := by
    refine ⟨?_⟩
    by_contra hne
    obtain ⟨f, hf, hle⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
    have hf0 : ∀ t, CuspReach G pair c₀ c₀ t → f (cuspShift g₀ t) = 0 := fun t ht =>
      hle (Submodule.subset_span ((hL _).2 ⟨t, ht, rfl⟩))
    -- `f` is bounded on the corners of the tiles
    have hbc : ∀ c : Fin n × Fin 4, ∃ M, 0 ≤ M ∧ ∀ j : LinkIdx G pair c₀, j.1.1 = c → ∀ k, k ≠ c.2 →
        |f (linkVertex W g₀ j k)| ≤ M := fun c => by
      by_cases hj : ∃ j : LinkIdx G pair c₀, j.1.1 = c
      · obtain ⟨j, rfl⟩ := hj
        refine ⟨∑ k, |f (linkVertex W g₀ j k)|, Finset.sum_nonneg fun k _ => abs_nonneg _, fun j' hj' k hk => ?_⟩
        have hr := j'.2
        rw [hj'] at hr
        have ht := CuspReach.closed_of_two T.wf T.pair_partner j.2 hr
        have e : linkIdxSMul ht j = j' := Subtype.ext (Prod.ext hj'.symm (by simp [linkIdxSMul]))
        rw [← e, T.shift _ ht j k hk, map_add, hf0 _ ht, add_zero]
        exact Finset.single_le_sum (f := fun k => |f (linkVertex W g₀ j k)|) (fun k _ => abs_nonneg _) (Finset.mem_univ k)
      · exact ⟨0, le_rfl, fun j h => absurd ⟨j, h⟩ hj⟩
    choose M hM0 hM using hbc
    have hbd : ∀ y : ℂ, |f y| ≤ ∑ c, M c := fun y => by
      obtain ⟨j, hj⟩ := hcov y
      have h0 := (mem_linkTile_iff (T.oriented j)).1 hj
      have e1 : f y = ∑ k, coord W g₀ j y k * f (linkVertex W g₀ j k) := by
        conv_lhs => rw [← linkPoint_coord (T.oriented j) y, linkPoint]
        rw [map_sum]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [← Complex.real_smul, map_smul, smul_eq_mul]
      rw [e1]
      calc |∑ k, coord W g₀ j y k * f (linkVertex W g₀ j k)| ≤ ∑ k, |coord W g₀ j y k * f (linkVertex W g₀ j k)| :=
            Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ k, coord W g₀ j y k * M j.1.1 := Finset.sum_le_sum fun k _ => by
            rw [abs_mul, abs_of_nonneg (h0 k)]
            obtain rfl | hk := eq_or_ne k j.1.1.2
            · rw [coord_apex, zero_mul, zero_mul]
            · exact mul_le_mul_of_nonneg_left (hM _ j rfl k hk) (h0 k)
        _ = M j.1.1 := by rw [← Finset.sum_mul, sum_coord (T.oriented j), one_mul]
        _ ≤ ∑ c, M c := Finset.single_le_sum (fun c _ => hM0 c) (Finset.mem_univ _)
    refine hf (LinearMap.ext fun y => ?_)
    by_contra hy
    change f y ≠ 0 at hy
    have hB : 0 ≤ ∑ c, M c := Finset.sum_nonneg fun c _ => hM0 c
    have h1 := hbd (((∑ c, M c + 1) / f y) • y)
    rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hy, abs_of_pos (by linarith)] at h1
    linarith
  haveI : Module.Finite ℤ L := ZLattice.module_finite ℝ L
  haveI : Module.Free ℤ L := ZLattice.module_free ℝ L
  let β : Basis (Fin 2) ℤ L := finBasisOfFinrankEq ℤ L ((ZLattice.rank ℝ L).trans Complex.finrank_real_complex)
  have hβ : ∀ b, ∃ t, CuspReach G pair c₀ c₀ t ∧ cuspShift g₀ t = β b := fun b => (β b).2
  choose t ht hs using hβ
  refine ⟨t, ht, fun b h0 => β.ne_zero b (Subtype.ext ((hs b).symm.trans h0)), fun b t' ht' r hr => ?_, fun t' ht' => ?_⟩
  · let x : L := ⟨cuspShift g₀ t', t', ht', rfl⟩
    refine ⟨β.repr x b, ?_⟩
    have h1 := β.ofZLatticeBasis_repr_apply ℝ L x b
    have h2 : (x : ℂ) = r • β.ofZLatticeBasis ℝ L b := by
      rw [Basis.ofZLatticeBasis_apply, ← hs, Complex.real_smul]
      exact hr
    rw [h2, map_smul, Basis.repr_self, Finsupp.smul_single, Finsupp.single_eq_same, smul_eq_mul, mul_one] at h1
    simpa using h1
  · let x : L := ⟨cuspShift g₀ t', t', ht', rfl⟩
    refine ⟨fun b => β.repr x b, ?_⟩
    have hz : ∀ b (m : ℤ), CuspReach G pair c₀ c₀ (t b ^ m) := fun b m =>
      (cuspGroup T.wf T.pair_partner c₀).zpow_mem (ht b) m
    refine T.eq_of_shift ht' ((hz 0 _).trans (hz 1 _)) ?_
    have h1 := congrArg (Subtype.val : L → ℂ) (β.sum_repr x)
    rw [Fin.sum_univ_two] at h1
    rw [T.shift_mul (hz 0 _) (hz 1 _), T.shift_zpow (ht 0), T.shift_zpow (ht 1), hs, hs]
    simpa using h1.symm

end QOU.HyperbolicVolume.Angled
