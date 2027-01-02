/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.FluidDynamics.EnstrophyGronwall.EnstrophyLe
import QOU.Transcendental.FluidDynamics.EnstrophyGronwall.ExistsSmall

/-!
# The enstrophy is bounded for all time

Archimedean step: T3 `enstrophy_le_all_time` (the two previous steps on consecutive windows)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.EnstrophyGronwall

open Set

/-- **The enstrophy is bounded for all time.** Under the two inequalities on `[0, ∞)`,
`Ω(t) ≤ max(Ω(0), E(0)/2ν) exp(S E(0)/2ν + S E(0)/4ν²)`. -/
theorem enstrophy_le_all_time {E Ω E' Ω' : ℝ → ℝ} {S ν : ℝ} (hν : 0 < ν) (hS : 0 ≤ S)
    (hE0 : ∀ t, 0 ≤ t → 0 ≤ E t) (hΩ0 : ∀ t, 0 ≤ t → 0 ≤ Ω t)
    (hE : ∀ t, 0 ≤ t → HasDerivAt E (E' t) t) (hΩ : ∀ t, 0 ≤ t → HasDerivAt Ω (Ω' t) t)
    (hEle : ∀ t, 0 ≤ t → E' t ≤ -2 * ν * Ω t)
    (hΩle : ∀ t, 0 ≤ t → Ω' t ≤ S / (2 * ν) * (E t + Ω t) * Ω t) {t : ℝ} (ht : 0 ≤ t) :
    Ω t ≤ max (Ω 0) (E 0 / (2 * ν)) *
      Real.exp (S * E 0 / (2 * ν) + S * E 0 / (4 * ν ^ 2)) := by
  have hEanti : ∀ s, 0 ≤ s → E s ≤ E 0 := fun s hs => by
    have : AntitoneOn E (Icc 0 s) := by
      refine antitoneOn_of_deriv_nonpos (convex_Icc 0 s)
        (fun r hr => (hE r hr.1).continuousAt.continuousWithinAt)
        (fun r hr => (hE r (interior_subset hr).1).differentiableAt.differentiableWithinAt) ?_
      intro r hr
      have hr' := (interior_subset hr).1
      rw [(hE r hr').deriv]
      have := mul_nonneg hν.le (hΩ0 r hr')
      linarith [hEle r hr']
    exact this ⟨le_rfl, hs⟩ ⟨hs, le_rfl⟩ hs
  -- a start `r ≤ t`, at distance at most `1`, where the enstrophy is already small
  obtain ⟨r, hr0, hrt, hr1, hr⟩ : ∃ r, 0 ≤ r ∧ r ≤ t ∧ t - r ≤ 1 ∧
      Ω r ≤ max (Ω 0) (E 0 / (2 * ν)) := by
    rcases le_total t 1 with h | h
    · exact ⟨0, le_rfl, ht, by linarith, le_max_left _ _⟩
    · obtain ⟨r, hr, hle⟩ := exists_small (E := E) (Ω := Ω) (E' := E') (s := t - 1) hν
        (hE0 _ (by linarith)) (hEanti (t - 1) (by linarith))
        (fun s hs => hE s (by linarith [hs.1])) (fun s hs => hEle s (by linarith [hs.1]))
      exact ⟨r, by linarith [hr.1], by linarith [hr.2], by linarith [hr.1],
        hle.trans (le_max_right _ _)⟩
  have sh : ∀ {f : ℝ → ℝ} {f' s : ℝ}, HasDerivAt f f' (r + s) →
      HasDerivAt (fun x => f (r + x)) f' s := fun h => h.comp_const_add r _
  have key := enstrophy_le (E := fun s => E (r + s)) (Ω := fun s => Ω (r + s))
    (E' := fun s => E' (r + s)) (Ω' := fun s => Ω' (r + s)) (T := t - r) hν hS
    (fun s hs => hE0 _ (by linarith [hs.1])) (fun s hs => hΩ0 _ (by linarith [hs.1]))
    (fun s hs => sh (hE _ (by linarith [hs.1]))) (fun s hs => sh (hΩ _ (by linarith [hs.1])))
    (fun s hs => hEle _ (by linarith [hs.1])) (fun s hs => hΩle _ (by linarith [hs.1]))
    (t := t - r) ⟨by linarith, le_rfl⟩
  simp only [add_sub_cancel, add_zero] at key
  refine key.trans ?_
  have hEr := hEanti r hr0
  have hEr0 := hE0 r hr0
  have h00 := hE0 0 le_rfl
  have hmax : 0 ≤ max (Ω 0) (E 0 / (2 * ν)) := (hΩ0 0 le_rfl).trans (le_max_left _ _)
  have e1 : S * E r * (t - r) ≤ S * E 0 := by
    calc S * E r * (t - r) ≤ S * E r * 1 := by gcongr
      _ ≤ _ := by rw [mul_one]; gcongr
  gcongr

end QOU.FluidDynamics.EnstrophyGronwall
