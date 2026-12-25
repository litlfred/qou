/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Two rules for alternating maps

Over any commutative ring, for an alternating map `f` of a family of vectors.

* `AlternatingMap.map_piecewise`: replace the vectors `x u`, `u ∈ S`, by `g u`, one after the other, if each difference
  `x u - g u` is a combination of the vectors `g w` that come earlier.
* `AlternatingMap.map_two_rows`: how `f` depends on two places filled with `p + s • w` and `q - t • w`.

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LinkDiagram

open Finset Function

variable {R M N ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [DecidableEq ι]

/-- A combination of the other vectors may be added. -/
lemma map_update_add_span (f : M [⋀^ι]→ₗ[R] N) (y : ι → M) (a : ι) (v d : M) (T : Set ι) (hT : a ∉ T)
    (hd : d ∈ Submodule.span R (y '' T)) : f (update y a (v + d)) = f (update y a v) := by
  rw [f.map_update_add]
  suffices h : f (update y a d) = 0 by rw [h, add_zero]
  induction hd using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨w, hw, rfl⟩ := hx
    have hne : w ≠ a := fun e => hT (e ▸ hw)
    refine f.map_eq_zero_of_eq _ (i := a) (j := w) ?_ hne.symm
    rw [update_self, update_of_ne hne]
  | zero => exact f.map_update_zero _ _
  | add x z _ _ hx hz => rw [f.map_update_add, hx, hz, add_zero]
  | smul c x _ hx => rw [f.map_update_smul, hx, smul_zero]

/-- **Replace vectors one after the other.** -/
theorem map_piecewise (f : M [⋀^ι]→ₗ[R] N) (x g : ι → M) (ρ : ι → ℕ) (S : Finset ι)
    (h : ∀ u ∈ S, x u - g u ∈ Submodule.span R (g '' {w | w ∈ S ∧ ρ w < ρ u})) : f x = f (S.piecewise g x) := by
  induction S using Finset.induction_on_max_value ρ with
  | empty => rw [piecewise_empty]
  | insert a s ha hmax ih =>
    rw [ih fun u hu => ?_]
    · have hx : s.piecewise g x = update (s.piecewise g x) a (g a + (x a - g a)) := by
        rw [add_sub_cancel]
        nth_rw 1 [← update_eq_self a (s.piecewise g x)]
        rw [piecewise_eq_of_notMem _ _ _ ha]
      rw [hx, map_update_add_span f _ a _ _ (↑s) (by simpa using ha), ← piecewise_insert]
      refine Submodule.span_mono ?_ (h a (mem_insert_self a s))
      rintro _ ⟨w, ⟨hw, hl⟩, rfl⟩
      have hws : w ∈ s := (mem_insert.1 hw).resolve_left fun e => by rw [e] at hl; exact lt_irrefl _ hl
      exact ⟨w, hws, piecewise_eq_of_mem _ _ _ hws⟩
    · refine Submodule.span_mono ?_ (h u (mem_insert_of_mem hu))
      rintro _ ⟨w, ⟨hw, hl⟩, rfl⟩
      exact ⟨w, ⟨(mem_insert.1 hw).resolve_left fun e => by
        rw [e] at hl; exact absurd (hmax u hu) (not_le.2 hl), hl⟩, rfl⟩

/-- **Two places** filled with `p + s • w` and `q - t • w`. -/
theorem map_two_rows (f : M [⋀^ι]→ₗ[R] N) (y : ι → M) {a b : ι} (hab : a ≠ b) (p q w : M) (s t : R) :
    f (update (update y a (p + s • w)) b (q - t • w)) = f (update (update y a p) b q) +
      s • f (update (update y a w) b q) - t • f (update (update y a p) b w) := by
  have h0 : f (update (update y a w) b w) = 0 :=
    f.map_eq_zero_of_eq _ (i := a) (j := b) (by rw [update_self, update_of_ne hab, update_self]) hab
  have e : ∀ u v : M, update (update y a u) b v = update (update y b v) a u := fun u v => update_comm hab _ _ _
  rw [sub_eq_add_neg, ← neg_smul, f.map_update_add, f.map_update_smul, e, f.map_update_add, f.map_update_smul, e,
    f.map_update_add, f.map_update_smul, ← e, ← e, ← e, ← e, h0]
  module

end MathlibExt.LinkDiagram
