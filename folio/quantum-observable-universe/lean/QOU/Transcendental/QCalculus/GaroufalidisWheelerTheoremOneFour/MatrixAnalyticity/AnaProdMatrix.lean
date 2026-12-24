/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnaRatValue

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_prodMatrix`

Analyticity of matrices of functions.

Archimedean step: T3 `ana_prodMatrix`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ana_prodMatrix {A B : E → Fin (n + 1) → ℂ} {q t : E → ℂ} {x : E} (integrand : ∀ i, MultiAnalytic (fun y => A y i) x) (hB : ∀ i, MultiAnalytic (fun y => B y i) x)
    (hq : MultiAnalytic q x) (ht : MultiAnalytic t x) (h0 : q x ≠ 0) (hb : ∀ i, B x i ≠ 0) (h : ArgOff (A x) (B x) (q x) (t x)) (i j : Fin (n + 1)) :
    MultiAnalytic (fun y => entry (Ring.inverse (prodMatrix (A y) (B y) (q y) (t y))) i j) x := by
  have hu : IsUnit (prodMatrix (A x) (B x) (q x) (t x)) :=
    (LinearMap.isUnit_iff_ker_eq_bot _).2 (LinearMap.ker_eq_bot'.2 fun v hv => ratValue_ker hb h0 h fun i => congrFun hv i)
  refine ana_inv (M := fun y => prodMatrix (A y) (B y) (q y) (t y)) (fun i l => ?_) hu i j
  simp only [prodMatrix, entry_ofEntries]
  refine ana_ratValue integrand hB hq (((hq.pow l).inv (pow_ne_zero _ h0)).mul ht) h0 (sub_ne_zero.2 fun h2 => (h.nat h0 l).1 0 (by rw [← h2]; ring)) (h.PP_ne h0 hb l) _

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
