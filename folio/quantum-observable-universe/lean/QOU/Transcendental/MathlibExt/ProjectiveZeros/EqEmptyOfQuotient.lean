/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.EqEmptyOfFunction
import Mathlib.Analysis.Analytic.Polynomial

set_option autoImplicit false

/-!
# Projective curves: `eq_empty_of_quotient`


Archimedean step: T3 `eq_empty_of_quotient`
-/

open MvPolynomial Topology ContDiff

namespace ProjectiveZeros

/-- **A quotient of two forms with finite fibres.** Let `s` be an open and closed part of a smooth projective curve, and let `N` and `D` be
forms of the same degree. If `D` has no zero on `s` and `N = c D` has finitely many solutions on `s` for each `c`, then `s` is empty. -/
theorem eq_empty_of_quotient {m : ℕ} {P : Fin m → MvPolynomial (Fin (m + 2)) ℂ} (hP : ∀ j, ∃ d, (P j).IsHomogeneous d)
    (hs : ∀ v : Fin (m + 2) → ℂ, v ≠ 0 → (∀ j, eval v (P j) = 0) → Module.finrank ℂ (tangent P v) ≤ 2) {s : Set (zeros (Set.range P))}
    (hs1 : IsClopen s) {d : ℕ} {N D : MvPolynomial (Fin (m + 2)) ℂ} (hN : N.IsHomogeneous d) (hD : D.IsHomogeneous d)
    (h0 : ∀ x ∈ s, ∀ v, v ≠ 0 → x.1 = proj v → eval v D ≠ 0)
    (hfin : ∀ c, {x ∈ s | ∃ v, v ≠ 0 ∧ x.1 = proj v ∧ eval v N = c * eval v D}.Finite) : s = ∅ := by
  have hI : ∀ p ∈ Set.range P, ∃ d, p.IsHomogeneous d := Set.forall_mem_range.2 hP
  choose V hV0 hVz hVp using fun x : zeros (Set.range P) => x.2
  refine eq_empty_of_function hP hs hs1 (fun x => eval (V x) N / eval (V x) D) (fun x hx l hl => ?_) fun c => (hfin c).subset fun x hx =>
    ⟨hx.1, V x, hV0 x, hVp x, (div_eq_iff (h0 x hx.1 _ (hV0 x) (hVp x))).1 hx.2⟩
  refine ⟨fun v => eval v N / eval v D, ?_, ((isOpen_coord l).eventually_mem hl).mono fun y hy => ?_⟩
  · have han : ∀ p : MvPolynomial (Fin (m + 2)) ℂ, AnalyticAt ℂ (fun v => eval v p) (aff l x) := fun p =>
      AnalyticAt.aeval_mvPolynomial (𝕜 := ℂ) (f := fun v => v)
        (fun i => (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) i).analyticAt _) p
    exact (han N).div (han D) (h0 x hx _ (aff_ne_zero hl) (aff_spec hI hl).2)
  · obtain ⟨h1, h2⟩ := aff_of_proj hy (hV0 y) (hVp y)
    change eval (V y) N / eval (V y) D = _
    rw [congrArg (fun v => eval v N) h2, congrArg (fun v => eval v D) h2, eval_smul_of_isHomogeneous hN, eval_smul_of_isHomogeneous hD,
      mul_div_mul_left _ _ (pow_ne_zero d h1)]

end ProjectiveZeros
