import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.Module

/-!
# `d_q²` on horizontal forms through the Lie derivative along `ξ`

Block: `prop:categorical-dq-squared-horizontal`.

`M` is the module of forms over a commutative ring `R`, `d` the exterior derivative,
`ι` the contraction with the Reeb generator `ξ` and `θ` the wedge with the contact form.
The inputs are `d² = 0` and the Cartan relation `ι ∘ θ + θ ∘ ι = 1`, which is the graded
Leibniz rule of `ι` together with the normalisation `Θ(ξ) = 1`. The Lie derivative along
`ξ` is `L = ι ∘ d + d ∘ ι`.
-/

namespace QOU.DqSquaredHorizontal

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The Lie derivative along `ξ`, by Cartan's formula: `L = ι ∘ d + d ∘ ι`. -/
def lie (d ι : Module.End R M) : Module.End R M := ι * d + d * ι

/-- The contact projection `π_V = θ ∘ ι`: contract along `ξ`, then wedge with `Θ`. -/
def piV (ι θ : Module.End R M) : Module.End R M := θ * ι

/-- `d_q = p • d + (1 - p) • (π_V ∘ d)` with `p = q⁻¹`. -/
def dq (d ι θ : Module.End R M) (p : R) : Module.End R M :=
  p • d + (1 - p) • (piV ι θ * d)

/-- `L` commutes with `d`, because `d² = 0`. -/
theorem lie_comm_d (d ι : Module.End R M) (hd : d * d = 0) :
    lie d ι * d = d * lie d ι := by
  simp only [lie, add_mul, mul_add, mul_assoc, hd, mul_zero, zero_add]
  rw [← mul_assoc d d ι, hd, zero_mul, add_zero]

/-- On horizontal forms the contraction of `dα` is the Lie derivative. -/
theorem iota_d_of_horizontal (d ι : Module.End R M) {α : M} (hα : ι α = 0) :
    ι (d α) = lie d ι α := by
  simp [lie, hα]

/-- `π_V dα = θ (L α)` for horizontal `α`. -/
theorem piV_d_of_horizontal (d ι θ : Module.End R M) {α : M} (hα : ι α = 0) :
    piV ι θ (d α) = θ (lie d ι α) := by
  rw [piV, Module.End.mul_apply, iota_d_of_horizontal d ι hα]

/-- For horizontal `α`, `d_q α = q⁻¹ dα + (1 - q⁻¹) θ (L α)`. -/
theorem dq_of_horizontal (d ι θ : Module.End R M) (p : R) {α : M} (hα : ι α = 0) :
    dq d ι θ p α = p • d α + (1 - p) • θ (lie d ι α) := by
  rw [dq, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply,
    Module.End.mul_apply, piV_d_of_horizontal d ι θ hα]

/-- **Horizontal forms** (`prop:categorical-dq-squared-horizontal`). Let `d² = 0` and let
`α` be horizontal, `ι α = 0`.

1. `π_V dα = Θ ∧ L α`.
2. `d_q² α = 0` if `q = 1` or `L α = 0`.
3. If `L α = 0`, then `dα` is horizontal and `ξ`-invariant, and `d_q α = q⁻¹ dα`. -/
theorem categorical_dq_squared_horizontal (d ι θ : Module.End R M) (hd : d * d = 0)
    (q : Rˣ) {α : M} (hα : ι α = 0) :
    piV ι θ (d α) = θ (lie d ι α) ∧
    ((q = 1 ∨ lie d ι α = 0) → dq d ι θ ↑q⁻¹ (dq d ι θ ↑q⁻¹ α) = 0) ∧
    (lie d ι α = 0 →
      ι (d α) = 0 ∧ lie d ι (d α) = 0 ∧ dq d ι θ ↑q⁻¹ α = (↑q⁻¹ : R) • d α) := by
  have hdd : ∀ x, d (d x) = 0 := fun x => by
    simpa using congrArg (fun f : Module.End R M => f x) hd
  have hinv : lie d ι α = 0 →
      ι (d α) = 0 ∧ lie d ι (d α) = 0 ∧ dq d ι θ ↑q⁻¹ α = (↑q⁻¹ : R) • d α := by
    intro hL
    refine ⟨by rw [iota_d_of_horizontal d ι hα, hL], ?_, ?_⟩
    · have h := congrArg (fun f : Module.End R M => f α) (lie_comm_d d ι hd)
      simpa [hL] using h
    · rw [dq_of_horizontal d ι θ _ hα, hL, map_zero, smul_zero, add_zero]
  refine ⟨piV_d_of_horizontal d ι θ hα, ?_, hinv⟩
  rintro (rfl | hL)
  · simp [dq, hdd]
  · obtain ⟨-, -, h⟩ := hinv hL
    rw [h, map_smul, dq, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply,
      Module.End.mul_apply, hdd, map_zero, smul_zero, smul_zero, add_zero, smul_zero]

end QOU.DqSquaredHorizontal
