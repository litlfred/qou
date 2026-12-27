import Mathlib.Data.Set.Countable
import QOU.Core.CuspLinkLabelAction
import QOU.Core.CuspLinkLine

/-!
# The shifts of the closed walks around a cusp

The shift of a closed walk is additive (`IsTiledLink.shift_mul`), so the shifts are a group (`IsTiledLink.shiftLattice`), and
closed walks with the same shift have the same holonomy (`IsTiledLink.eq_of_shift`). There are only countably many tiles
(`countable_linkIdx`), and each walk has a label (`exists_labelReach`).

-- Ref: [thurston1978] Ch. 4 (the cusp group acts on the link plane by translations)
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkCoord

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.QuaternionPoincare QOU.Core.AngledGluing
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkPoint QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkLabel
open QOU.Core.CuspLinkLine QOU.Core.CuspLinkOrient QOU.Core.CuspLinkOrient

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  {W : Fin n × Fin 4 → ℂ × ℂ} {g₀ : SL2C}

/-- There are countably many tiles. -/
theorem countable_linkIdx : Countable (LinkIdx G pair c₀) := by
  let S : ℕ → Set ((Fin n × Fin 4) × SL2C) := fun m => Nat.rec {(c₀, 1)}
    (fun _ S => ⋃ k : Fin 4, (fun p => (((G.partner p.1.1 k).1, G.perm p.1.1 k p.1.2), p.2 * (pair p.1.1 k)⁻¹)) '' S) m
  have h1 : ∀ m, (S m).Countable := fun m => by
    induction m with
    | zero => exact Set.countable_singleton _
    | succ m ih => exact Set.countable_iUnion fun k => ih.image _
  refine ((Set.countable_iUnion h1).mono fun p hp => ?_).to_subtype
  have h2 : ∀ {c h}, CuspReach G pair c₀ c h → ∃ m, (c, h) ∈ S m := fun hr => by
    induction hr with
    | base => exact ⟨0, rfl⟩
    | @step c h k hk _ ih =>
      obtain ⟨m, hm⟩ := ih
      exact ⟨m + 1, Set.mem_iUnion.2 ⟨k, _, hm, rfl⟩⟩
  exact Set.mem_iUnion.2 (h2 hp)

/-- Each walk has a label. -/
theorem exists_labelReach {A : Type*} [AddCommGroup A] (a : Side n → A) {c : Fin n × Fin 4} {h : SL2C}
    (r : CuspReach G pair c₀ c h) : ∃ b, LabelReach G pair a c₀ c h b := by
  induction r with
  | base => exact ⟨0, .base⟩
  | step k hk _ ih => exact ih.elim fun b hb => ⟨_, .step k hk hb⟩

namespace IsTiledLink

variable (T : IsTiledLink G pair c₀ W g₀)
include T

/-- **The shift is additive.** -/
theorem shift_mul {s t : SL2C} (hs : CuspReach G pair c₀ c₀ s) (ht : CuspReach G pair c₀ c₀ t) :
    cuspShift g₀ (s * t) = cuspShift g₀ s + cuspShift g₀ t := by
  let j : LinkIdx G pair c₀ := ⟨(c₀, 1), .base⟩
  have hk := (linkCorners_ne c₀.2).1
  have h1 := T.shift _ (hs.trans ht) j _ hk
  rw [linkIdx_mul_smul hs ht, T.shift s hs _ _ hk, T.shift t ht _ _ hk] at h1
  linear_combination -h1

theorem shift_one : cuspShift g₀ 1 = 0 := by
  have := T.shift_mul .base .base
  rwa [one_mul, left_eq_add] at this

theorem shift_zpow {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (m : ℤ) : cuspShift g₀ (t ^ m) = m * cuspShift g₀ t := by
  let f : cuspGroup T.wf T.pair_partner c₀ →* Multiplicative ℂ :=
    { toFun := fun s => .ofAdd (cuspShift g₀ s.1)
      map_one' := congrArg Multiplicative.ofAdd T.shift_one
      map_mul' := fun s s' => congrArg Multiplicative.ofAdd (T.shift_mul s.2 s'.2) }
  have h := congrArg Multiplicative.toAdd (map_zpow f ⟨t, ht⟩ m)
  rw [toAdd_zpow, zsmul_eq_mul] at h
  exact h

/-- Closed walks with the same shift have the same holonomy. -/
theorem eq_of_shift {s t : SL2C} (hs : CuspReach G pair c₀ c₀ s) (ht : CuspReach G pair c₀ c₀ t)
    (h : cuspShift g₀ s = cuspShift g₀ t) : s = t := by
  have h1 := congrArg (fun j : LinkIdx G pair c₀ => j.1.2) (T.smul_congr hs ht h ⟨(c₀, 1), .base⟩)
  simpa [linkIdxSMul] using h1

/-- **The lattice of the shifts of the closed walks.** -/
def shiftLattice : AddSubgroup ℂ where
  carrier := {σ | ∃ t, CuspReach G pair c₀ c₀ t ∧ cuspShift g₀ t = σ}
  zero_mem' := ⟨1, .base, T.shift_one⟩
  add_mem' := by
    rintro _ _ ⟨s, hs, rfl⟩ ⟨t, ht, rfl⟩
    exact ⟨s * t, hs.trans ht, T.shift_mul hs ht⟩
  neg_mem' := by
    rintro _ ⟨s, hs, rfl⟩
    refine ⟨s ^ (-1 : ℤ), by rw [zpow_neg_one]; exact hs.symm T.wf T.pair_partner, ?_⟩
    rw [T.shift_zpow hs]; push_cast; ring

/-- A shift that keeps a point strictly inside a tile there is zero. -/
theorem shift_eq_zero {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) {j : LinkIdx G pair c₀} {z : ℂ}
    (h0 : ∀ k, 0 ≤ coord W g₀ j z k) (h : ∀ k, k ≠ j.1.1.2 → 0 < coord W g₀ j (z + cuspShift g₀ t) k) :
    cuspShift g₀ t = 0 := by
  have h4 : z + cuspShift g₀ t ∈ linkTile W g₀ (linkIdxSMul ht j) := by
    rw [mem_linkTile_iff (T.oriented _), T.coord_smul ht]
    exact h0
  have h5 := congrArg (fun j : LinkIdx G pair c₀ => j.1.2) (T.eq_of_pos h h4)
  have h6 : t = 1 := by simpa [linkIdxSMul] using h5
  rw [h6, T.shift_one]

/-- **A linear function that is zero on all shifts is zero**, when the tiles cover the plane: it takes finitely many values
at the corners of the tiles, so it is bounded. -/
theorem linear_eq_zero (hcov : ∀ z : ℂ, ∃ j : LinkIdx G pair c₀, z ∈ linkTile W g₀ j) {a b : ℝ}
    (hf0 : ∀ t, CuspReach G pair c₀ c₀ t → a * (cuspShift g₀ t).re + b * (cuspShift g₀ t).im = 0) : a = 0 ∧ b = 0 := by
  let f : ℂ → ℝ := fun z => a * z.re + b * z.im
  have fadd : ∀ z w, f (z + w) = f z + f w := fun z w => by simp only [f, Complex.add_re, Complex.add_im]; ring
  have fmul : ∀ (r : ℝ) z, f (r * z) = r * f z := fun r z => by
    simp only [f, Complex.re_ofReal_mul, Complex.im_ofReal_mul]; ring
  have fsum : ∀ g : Fin 4 → ℂ, f (∑ k, g k) = ∑ k, f (g k) := fun g => by
    simp only [Fin.sum_univ_four, fadd]
  replace hf0 : ∀ t, CuspReach G pair c₀ c₀ t → f (cuspShift g₀ t) = 0 := hf0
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
      rw [← e, T.shift _ ht j k hk, fadd, hf0 _ ht, add_zero]
      exact Finset.single_le_sum (f := fun k => |f (linkVertex W g₀ j k)|) (fun k _ => abs_nonneg _) (Finset.mem_univ k)
    · exact ⟨0, le_rfl, fun j h => absurd ⟨j, h⟩ hj⟩
  choose M hM0 hM using hbc
  have hbd : ∀ y : ℂ, |f y| ≤ ∑ c, M c := fun y => by
    obtain ⟨j, hj⟩ := hcov y
    have h0 := (mem_linkTile_iff (T.oriented j)).1 hj
    have e1 : f y = ∑ k, coord W g₀ j y k * f (linkVertex W g₀ j k) := by
      conv_lhs => rw [← linkPoint_coord (T.oriented j) y, linkPoint]
      rw [fsum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [fmul]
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
  have h0 : ∀ y, f y = 0 := fun y => by
    by_contra hy
    have hB : 0 ≤ ∑ c, M c := Finset.sum_nonneg fun c _ => hM0 c
    have h1 := hbd (((∑ c, M c + 1) / f y : ℝ) * y)
    rw [fmul, div_mul_cancel₀ _ hy, abs_of_pos (by linarith)] at h1
    linarith
  exact ⟨by simpa [f] using h0 1, by simpa [f] using h0 Complex.I⟩

end IsTiledLink

end QOU.Core.CuspLinkCoord
