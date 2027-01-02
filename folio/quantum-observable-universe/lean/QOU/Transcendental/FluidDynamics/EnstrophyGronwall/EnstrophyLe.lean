/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.FluidDynamics.EnstrophyGronwall.LeMulExp

/-!
# The enstrophy stays finite

Archimedean step: T3 `enstrophy_le` (integration of the enstrophy inequality)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.EnstrophyGronwall

open Set

/-- **The enstrophy stays finite.** If `E' ≤ -2νΩ` and `Ω' ≤ (S/2ν)(E + Ω)Ω`, then
`Ω(t) ≤ Ω(0) exp(S E(0) t / 2ν + S E(0) / 4ν²)`. -/
theorem enstrophy_le {E Ω E' Ω' : ℝ → ℝ} {S ν T : ℝ} (hν : 0 < ν) (hS : 0 ≤ S)
    (hE0 : ∀ t ∈ Icc 0 T, 0 ≤ E t) (hΩ0 : ∀ t ∈ Icc 0 T, 0 ≤ Ω t)
    (hE : ∀ t ∈ Icc 0 T, HasDerivAt E (E' t) t) (hΩ : ∀ t ∈ Icc 0 T, HasDerivAt Ω (Ω' t) t)
    (hEle : ∀ t ∈ Icc 0 T, E' t ≤ -2 * ν * Ω t)
    (hΩle : ∀ t ∈ Icc 0 T, Ω' t ≤ S / (2 * ν) * (E t + Ω t) * Ω t)
    {t : ℝ} (ht : t ∈ Icc 0 T) :
    Ω t ≤ Ω 0 * Real.exp (S * E 0 * t / (2 * ν) + S * E 0 / (4 * ν ^ 2)) := by
  have h0 : (0 : ℝ) ∈ Icc 0 T := ⟨le_rfl, ht.1.trans ht.2⟩
  have hEanti : ∀ s ∈ Icc 0 T, E s ≤ E 0 := by
    have : AntitoneOn E (Icc 0 T) := by
      refine antitoneOn_of_deriv_nonpos (convex_Icc 0 T)
        (fun s hs => (hE s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hE s (interior_subset hs)).differentiableAt.differentiableWithinAt) ?_
      intro s hs
      have hs' := interior_subset hs
      rw [(hE s hs').deriv]
      have := mul_nonneg hν.le (hΩ0 s hs')
      linarith [hEle s hs']
    exact fun s hs => this h0 hs hs.1
  have key := le_mul_exp (f := Ω) (f' := Ω')
    (g := fun s => S * E 0 / (2 * ν) * s - S / (4 * ν ^ 2) * E s)
    (g' := fun s => S * E 0 / (2 * ν) * 1 - S / (4 * ν ^ 2) * E' s) hΩ
    (fun s hs => ((hasDerivAt_id s).const_mul _).sub ((hE s hs).const_mul _)) ?_ ht
  · refine key.trans ?_
    have hpos := hΩ0 0 h0
    gcongr
    have : 0 ≤ S / (4 * ν ^ 2) * E t := mul_nonneg (by positivity) (hE0 t ht)
    have e1 : S * E 0 * t / (2 * ν) = S * E 0 / (2 * ν) * t := by ring
    have e2 : S * E 0 / (4 * ν ^ 2) = S / (4 * ν ^ 2) * E 0 := by ring
    rw [e1, e2]; linarith
  · intro s hs
    refine (hΩle s hs).trans (mul_le_mul_of_nonneg_right ?_ (hΩ0 s hs))
    have a1 : S / (2 * ν) * E s ≤ S / (2 * ν) * E 0 :=
      mul_le_mul_of_nonneg_left (hEanti s hs) (by positivity)
    have a2 : S / (4 * ν ^ 2) * E' s ≤ S / (4 * ν ^ 2) * (-2 * ν * Ω s) :=
      mul_le_mul_of_nonneg_left (hEle s hs) (by positivity)
    have a3 : S / (4 * ν ^ 2) * (-2 * ν * Ω s) = -(S / (2 * ν) * Ω s) := by field_simp; ring
    have a4 : S * E 0 / (2 * ν) * 1 = S / (2 * ν) * E 0 := by ring
    rw [a4]; linarith [mul_add (S / (2 * ν)) (E s) (Ω s)]

end QOU.FluidDynamics.EnstrophyGronwall
