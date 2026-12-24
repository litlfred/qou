/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImContourHankelOfMemIoo
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImContourHankelStep
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImContourHankelZero

/-!
# `im_contour_hankel`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for 1/Γ. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_contour_hankel`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

/-- **Hankel's integral** for `1/Γ`, on the upper half of the contour. -/
theorem im_contour_hankel {a s : ℝ} (ha : 0 < a) (hs : 0 ≤ s) :
    (contour (hankel a s)).im = Real.pi * a ^ s / Real.Gamma (s + 1) := by
  by_cases hn : ∃ n : ℕ, (n : ℝ) = s
  · obtain ⟨n, rfl⟩ := hn
    clear hs
    induction n with
    | zero => simp [im_contour_hankel_zero]
    | succ n ih =>
      refine im_contour_hankel_step ha (by positivity) ?_
      rwa [Nat.cast_succ, add_sub_cancel_right]
  · have key : ∀ j : ℕ, (contour (hankel a (s - (⌊s⌋₊ + 2) + j))).im =
        Real.pi * a ^ (s - (⌊s⌋₊ + 2) + j) / Real.Gamma (s - (⌊s⌋₊ + 2) + j + 1) := by
      intro j
      induction j with
      | zero =>
        rw [Nat.cast_zero, add_zero]
        refine im_contour_hankel_of_mem_Ioo ha ⟨?_, ?_⟩
        · have h1 := Nat.floor_le hs
          have h2 : (⌊s⌋₊ : ℝ) ≠ s := fun h => hn ⟨_, h⟩
          have h3 := lt_of_le_of_ne h1 h2
          linarith
        · linarith [Nat.lt_floor_add_one s]
      | succ j ih =>
        refine im_contour_hankel_step ha (fun h => ?_) ?_
        · have h1 : s + (j + 1 : ℕ) = (⌊s⌋₊ + 2 : ℕ) := by push_cast at h ⊢; linarith
          have h2 : j + 1 ≤ ⌊s⌋₊ + 2 := by
            have : ((j + 1 : ℕ) : ℝ) ≤ (⌊s⌋₊ + 2 : ℕ) := by linarith
            exact_mod_cast this
          exact hn ⟨⌊s⌋₊ + 2 - (j + 1), by rw [Nat.cast_sub h2]; linarith⟩
        · rwa [Nat.cast_succ, ← add_assoc, add_sub_cancel_right]
    have h := key (⌊s⌋₊ + 2)
    push_cast at h
    rwa [sub_add_cancel] at h

end MathlibExt.BesselAiry
