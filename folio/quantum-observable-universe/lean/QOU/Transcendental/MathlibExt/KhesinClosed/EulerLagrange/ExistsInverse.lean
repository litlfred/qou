import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.HasDerivForce

/-!
# Curves of smallest energy satisfy the geodesic equation: `exists_inverse`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 exists_inverse
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)
variable {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ}

/-- The inverse of a metric, as an operator, is of class `C¹`. -/
lemma exists_inverse (hg : ContDiff ℝ 1 g) (hp : ∀ x v, v ≠ 0 → 0 < g x v v) :
    ∃ J : R3 → R3 →L[ℝ] R3, (∀ x, ContDiffAt ℝ 1 J x) ∧
      ∀ x v, J x (evals (g x v)) = v ∧ evals (g x (J x v)) = v := by
  let Bx : R3 → R3 →L[ℝ] R3 := fun x => evals ∘L g x
  have hBx : ContDiff ℝ 1 Bx := contDiff_const.clm_comp hg
  refine ⟨fun x => (Bx x).inverse, fun x => ?_, fun x v => ?_⟩
  · obtain ⟨e, he⟩ := exists_equiv (hp x)
    have h1 := contDiffAt_map_inverse (n := 1) (𝕜 := ℝ) e
    rw [he] at h1
    exact h1.comp x hBx.contDiffAt
  · obtain ⟨e, he⟩ := exists_equiv (hp x)
    have h1 : Bx x = (e : R3 →L[ℝ] R3) := he.symm
    have h2 : ∀ v, evals (g x v) = e v := fun v => congrArg (fun T : R3 →L[ℝ] R3 => T v) h1
    beta_reduce
    rw [h1, ContinuousLinearMap.inverse_equiv, h2, h2]
    exact ⟨e.symm_apply_apply v, e.apply_symm_apply v⟩

end MathlibExt.KhesinClosed
