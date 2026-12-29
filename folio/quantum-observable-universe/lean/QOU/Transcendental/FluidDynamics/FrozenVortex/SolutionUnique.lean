/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.ODE.ExistUnique

/-!
# Uniqueness on a closed interval

Two solutions of `y' = W (s, y)` on a closed interval that agree at one time, which may be an end
point, agree on the whole interval. The field is Lipschitz in the space variable.

Archimedean step: T3 solution_unique
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- `f` solves `y' = W (s, y)` on `[a, b]`. -/
def Solves (W : ℝ → E → E) (a b : ℝ) (f : ℝ → E) : Prop :=
  ∀ s ∈ Icc a b, HasDerivWithinAt f (W s (f s)) (Icc a b) s

/-- **Uniqueness.** -/
theorem solution_unique {W : ℝ → E → E} {a b : ℝ} {K : NNReal}
    (hW : ∀ s ∈ Icc a b, LipschitzWith K (W s)) {f g : ℝ → E} (hf : Solves W a b f)
    (hg : Solves W a b g) {t : ℝ} (ht : t ∈ Icc a b) (h : f t = g t) {s : ℝ} (hs : s ∈ Icc a b) :
    f s = g s := by
  have cont : ∀ {k : ℝ → E}, Solves W a b k → ContinuousOn k (Icc a b) := fun hk r hr =>
    (hk r hr).continuousWithinAt
  rcases le_total t s with l | l
  · have sub : Icc t b ⊆ Icc a b := Icc_subset_Icc_left ht.1
    have right : ∀ {k : ℝ → E}, Solves W a b k → ∀ r ∈ Ico t b,
        HasDerivWithinAt k (W r (k r)) (Ici r) r := fun hk r hr =>
      (hk r (sub (Ico_subset_Icc_self hr))).mono_of_mem_nhdsWithin
        (Icc_mem_nhdsGE_of_mem ⟨ht.1.trans hr.1, hr.2⟩)
    exact ODE_solution_unique_of_mem_Icc_right (s := fun _ => univ)
      (fun r hr => (hW r (sub (Ico_subset_Icc_self hr))).lipschitzOnWith) ((cont hf).mono sub)
      (right hf) (fun _ _ => mem_univ _) ((cont hg).mono sub) (right hg) (fun _ _ => mem_univ _) h
      ⟨l, hs.2⟩
  · have sub : Icc a t ⊆ Icc a b := Icc_subset_Icc_right ht.2
    have left : ∀ {k : ℝ → E}, Solves W a b k → ∀ r ∈ Ioc a t,
        HasDerivWithinAt k (W r (k r)) (Iic r) r := fun hk r hr =>
      (hk r (sub (Ioc_subset_Icc_self hr))).mono_of_mem_nhdsWithin
        (Icc_mem_nhdsLE_of_mem ⟨hr.1, hr.2.trans ht.2⟩)
    exact ODE_solution_unique_of_mem_Icc_left (s := fun _ => univ)
      (fun r hr => (hW r (sub (Ioc_subset_Icc_self hr))).lipschitzOnWith) ((cont hf).mono sub)
      (left hf) (fun _ _ => mem_univ _) ((cont hg).mono sub) (left hg) (fun _ _ => mem_univ _) h
      ⟨hs.1, l⟩

end QOU.FluidDynamics.FrozenVortex
