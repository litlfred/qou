/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.BraidDiagram
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Isotopy

set_option autoImplicit false

/-!
# The skew picture of a braid word has the same closure

`deltaEquiv_skew`: moving the middle vertices of the crossings from `1/2` to `3/4` is a braid isotopy, so the closures are
Δ-equivalent.

Archimedean step: T3 deltaEquiv_skew

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot

theorem deltaEquiv_skew {n : ℕ} (w : BraidWord n) : DeltaEquiv (closureLink w)
    ((skewBraid w (3 / 4) (by norm_num) (by norm_num)).genClosure (skew_distinct (by norm_num) (by norm_num))) := by
  -- move the middle vertices from `1/2` to `3/4`
  have h0 : ∀ t : unitInterval, (0 : ℝ) < 1 / 2 + t.1 / 4 := fun t => by linarith [t.2.1]
  have h1 : ∀ t : unitInterval, 1 / 2 + t.1 / 4 < (1 : ℝ) := fun t => by linarith [t.2.2]
  have h := GenBraid.deltaEquiv_of_isotopy (fun t => skewBraid w (1 / 2 + t.1 / 4) (h0 t) (h1 t))
    (fun j => by
      change Continuous fun t : unitInterval => ((j.val / 2 : ℕ) : ℝ) + (j.val % 2 : ℕ) * (1 / 2 + t.1 / 4)
      fun_prop)
    (fun p j => by
      change Continuous fun t : unitInterval => (skewY w p (j.val / 2) ((j.val % 2 : ℕ) * (1 / 2 + t.1 / 4)), _)
      unfold skewY; fun_prop) (fun _ => rfl) (fun t => skew_distinct (h0 t) (h1 t))
  have e : ∀ B : GenBraid n (2 * w.length), B = geomBraid w → ∀ hB : B.Distinct, B.genClosure hB = closureLink w := by
    rintro _ rfl hB; exact (closureLink_eq_genClosure w).symm
  have e0 : skewBraid w (1 / 2 + (0 : unitInterval).1 / 4) (h0 0) (h1 0) = geomBraid w := by
    rw [← skewBraid_half (w := w) (by norm_num) (by norm_num)]
    congr 1; norm_num
  have e1 : ∀ (θ : ℝ) (a : 0 < θ) (b : θ < 1), θ = 3 / 4 → (skewBraid w θ a b).genClosure (skew_distinct a b) =
      (skewBraid w (3 / 4) (by norm_num) (by norm_num)).genClosure (skew_distinct (by norm_num) (by norm_num)) := by
    rintro _ a b rfl; rfl
  rw [e _ e0, e1 _ _ _ (by norm_num)] at h
  exact h

end QOU.MathlibExt.PL.GeomBraid
