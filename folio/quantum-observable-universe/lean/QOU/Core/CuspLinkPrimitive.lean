import Mathlib.GroupTheory.Archimedean
import Mathlib.Data.Set.Countable
import QOU.Core.CuspLinkLabelAction
import QOU.Core.CuspLinkLine

/-!
# The shifts of the closed walks around a cusp

The shift of a closed walk is additive (`IsTiledLink.shift_mul`). A shift that is not zero is an integer multiple of a
primitive one, because small shifts are zero (`IsTiledLink.exists_primitive`). There are only countably many tiles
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

/-- **A shift that is not zero is an integer multiple of a primitive shift.** -/
theorem exists_primitive {t₀ : SL2C} (ht₀ : CuspReach G pair c₀ c₀ t₀) (h0 : cuspShift g₀ t₀ ≠ 0) :
    ∃ t, ∃ _ : CuspReach G pair c₀ c₀ t, ∃ m : ℤ, cuspShift g₀ t ≠ 0 ∧ cuspShift g₀ t₀ = m * cuspShift g₀ t ∧
      ∀ (t' : SL2C) (_ : CuspReach G pair c₀ c₀ t') (r : ℝ), cuspShift g₀ t' = r * cuspShift g₀ t → ∃ m : ℤ, r = m := by
  set σ := cuspShift g₀ t₀ with hσ
  let H : AddSubgroup ℝ :=
    { carrier := {r | ∃ t, CuspReach G pair c₀ c₀ t ∧ cuspShift g₀ t = r * σ}
      zero_mem' := ⟨1, .base, by rw [T.shift_one]; simp⟩
      add_mem' := by
        rintro a b ⟨s, hs, h1⟩ ⟨t, ht, h2⟩
        exact ⟨s * t, hs.trans ht, by rw [T.shift_mul hs ht, h1, h2]; push_cast; ring⟩
      neg_mem' := by
        rintro a ⟨s, hs, h1⟩
        refine ⟨s ^ (-1 : ℤ), by rw [zpow_neg_one]; exact hs.symm T.wf T.pair_partner, ?_⟩
        rw [T.shift_zpow hs, h1]; push_cast; ring }
  -- small shifts are zero
  let j : LinkIdx G pair c₀ := ⟨(c₀, 1), .base⟩
  obtain ⟨w, hw, hwp⟩ := exists_weight_pos j.1.1.2
  set z := linkPoint W g₀ j w with hz
  have hc : coord W g₀ j z = w := coord_linkPoint (T.oriented j) hw.apex hw.sum
  obtain ⟨δ, hδ, h1⟩ := exists_pos_of_affine (P := fun k => k ≠ j.1.1.2) (A := coord W g₀ j z)
    (fun k hk => by rw [hc]; exact hwp k hk) (fun k => coord W g₀ j (z + σ) k - coord W g₀ j z k)
  have hd : Disjoint (H : Set ℝ) (Set.Ioo 0 δ) := by
    refine Set.disjoint_left.2 fun r hr hr' => ?_
    obtain ⟨t, ht, h2⟩ := hr
    have h3 : ∀ k, k ≠ j.1.1.2 → 0 < coord W g₀ j (z + r * σ) k := fun k hk => by
      rw [coord_line]
      exact h1 r (by rw [abs_of_pos hr'.1]; exact hr'.2.le) k hk
    have h4 : z + r * σ ∈ linkTile W g₀ (linkIdxSMul ht j) := by
      rw [mem_linkTile_iff (T.oriented _), ← h2, T.coord_smul ht, hc]
      exact hw.nonneg
    have h5 := congrArg (fun j : LinkIdx G pair c₀ => j.1.2) (T.eq_of_pos h3 h4)
    have h6 : t = 1 := by simpa [linkIdxSMul, j] using h5
    rw [h6, T.shift_one] at h2
    exact (mul_ne_zero (by exact_mod_cast hr'.1.ne') h0) h2.symm
  obtain ⟨b, hb⟩ := AddSubgroup.cyclic_of_isolated_zero hδ hd
  have hmem : ∀ r, r ∈ H ↔ ∃ m : ℤ, m • b = r := fun r => by rw [hb, AddSubgroup.mem_closure_singleton]
  obtain ⟨m, hm⟩ := (hmem 1).1 ⟨t₀, ht₀, by simp [hσ]⟩
  obtain ⟨t, ht, h2⟩ := (hmem b).2 ⟨1, one_zsmul b⟩
  have hb0 : b ≠ 0 := fun e => by rw [e, smul_zero] at hm; exact zero_ne_one hm
  refine ⟨t, ht, m, ?_, ?_, fun t' ht' r hr => ?_⟩
  · rw [h2]; exact mul_ne_zero (by exact_mod_cast hb0) h0
  · rw [zsmul_eq_mul] at hm
    rw [h2, ← mul_assoc, ← Complex.ofReal_intCast, ← Complex.ofReal_mul, hm, Complex.ofReal_one, one_mul]
  · obtain ⟨m', hm'⟩ := (hmem (r * b)).1 ⟨t', ht', by rw [hr, h2]; push_cast; ring⟩
    rw [zsmul_eq_mul] at hm'
    exact ⟨m', (mul_right_cancel₀ hb0 hm').symm⟩

end IsTiledLink

end QOU.Core.CuspLinkCoord
