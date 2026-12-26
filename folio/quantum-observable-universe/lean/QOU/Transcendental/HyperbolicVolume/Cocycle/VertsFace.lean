import QOU.Transcendental.HyperbolicVolume.Cocycle.SumSVolFaces

set_option autoImplicit false

/-!
# The straight volume cocycle: `verts_face`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `verts_face`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-! ### Chains -/

/-- Real singular `n`-chains in `H³`. -/
abbrev Chain (n : ℕ) := C(Bary (Fin (n + 1)), H3) →₀ ℝ

/-- The `j`-th face of a singular `(n+1)`-simplex. -/
noncomputable def face {n : ℕ} (j : Fin (n + 2)) (τ : C(Bary (Fin (n + 2)), H3)) :
    C(Bary (Fin (n + 1)), H3) :=
  τ.comp ⟨pushB j.succAbove, continuous_pushB _⟩

/-- The boundary map `∂ τ = Σⱼ (−1)ʲ τ ∘ δⱼ`. -/
noncomputable def bdry (n : ℕ) : Chain (n + 1) →ₗ[ℝ] Chain n :=
  Finsupp.linearCombination ℝ fun τ =>
    ∑ j : Fin (n + 2), ((-1 : ℝ) ^ (j : ℕ)) • Finsupp.single (face j τ) 1

/-- **The straight volume cocycle on chains.** -/
noncomputable def volC : Chain 3 →ₗ[ℝ] ℝ := Finsupp.linearCombination ℝ volCochain

theorem verts_face {n : ℕ} (j : Fin (n + 2)) (τ : C(Bary (Fin (n + 2)), H3)) :
    verts (face j τ) = verts τ ∘ j.succAbove := by
  funext i; simp [face, verts, pushB_vertex]

end QOU.HyperbolicVolume
