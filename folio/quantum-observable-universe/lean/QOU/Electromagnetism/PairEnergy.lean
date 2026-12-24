import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The energy of two charges, from a quadratic action of the connection

Ref: [leitner2026] `prop:variational-equations` item 2 (the abelian gauge action
`‖d₁ A‖² − 2⟨A, J⟩`) and `prop:qou-canonical-action` (which has no such quadratic term).

Let `B` be a symmetric bilinear form on the potentials and `J` a linear form, the current. The action
is `S(A) = B(A, A) − 2 J(A)`. Everything is over a commutative ring, with no inverse of the form.

* `action_add`: the first variation of `S` at `A` is `2 (B(A, a) − J(a))`; so `A` is stationary when
  `B(A, ·) = J` (`Solves`).
* `action_solution`, `solution_unique_value`: the stationary value is `−J(A)`, and it is the same for
  every solution.
* `pair_energy`: for two currents the stationary value is the two single values minus
  `2 J₁(A₂)`, and `J₁(A₂) = J₂(A₁)`. This cross term is the whole interaction.
* `solves_scale`, `pair_scale`: a unit `c` in front of `B` divides the cross term by `c`. So the
  equation of the field does not fix the strength, and `c = −1` reverses the sign of the interaction.
* `no_quadratic_term`: if the action has no quadratic term, only `J = 0` has a stationary potential.
  Then there is no field of a charge, and no pair energy.
* `current_conserved`: if `B` does not see gradients, a current with a solution vanishes on them.
* `static_const_gauge`, `static_massless`: a potential along time that is constant in space and time
  is a gradient. So any gauge invariant field operator kills it: the static field has no mass term.

Not claimed: that the paper's action has a quadratic term, its strength or its sign.
-/

namespace QOU.Electromagnetism.PairEnergy

variable {R M G : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup G] [Module R G]

/-- Twice the action of a potential `A` with quadratic term `B` and current `J`. -/
def action (B : M →ₗ[R] M →ₗ[R] R) (J : M →ₗ[R] R) (A : M) : R := B A A - 2 * J A

/-- `A` solves the field equation of the current `J`. -/
def Solves (B : M →ₗ[R] M →ₗ[R] R) (J : M →ₗ[R] R) (A : M) : Prop := B A = J

/-- **First variation.** -/
theorem action_add (B : M →ₗ[R] M →ₗ[R] R) (hB : ∀ x y, B x y = B y x) (J : M →ₗ[R] R) (A a : M) :
    action B J (A + a) = action B J A + 2 * (B A a - J a) + B a a := by
  simp only [action, map_add, LinearMap.add_apply]
  linear_combination hB a A

/-- **The stationary value.** -/
theorem action_solution {B : M →ₗ[R] M →ₗ[R] R} {J : M →ₗ[R] R} {A : M} (h : Solves B J A) :
    action B J A = -J A := by
  rw [action, h]; ring

/-- **Reciprocity.** The potential of one current, read by the other, is symmetric. -/
theorem reciprocity {B : M →ₗ[R] M →ₗ[R] R} (hB : ∀ x y, B x y = B y x) {J₁ J₂ : M →ₗ[R] R}
    {A₁ A₂ : M} (h₁ : Solves B J₁ A₁) (h₂ : Solves B J₂ A₂) : J₁ A₂ = J₂ A₁ := by
  rw [← h₁, ← h₂, hB]

/-- The stationary value does not depend on the solution, for instance on the gauge. -/
theorem solution_unique_value {B : M →ₗ[R] M →ₗ[R] R} (hB : ∀ x y, B x y = B y x)
    {J : M →ₗ[R] R} {A A' : M} (h : Solves B J A) (h' : Solves B J A') : J A = J A' :=
  reciprocity hB h' h ▸ rfl

/-- **The energy of two charges.** The stationary value for two currents is the two separate values
minus twice the potential of one, read by the other. -/
theorem pair_energy {B : M →ₗ[R] M →ₗ[R] R} (hB : ∀ x y, B x y = B y x) {J₁ J₂ : M →ₗ[R] R}
    {A₁ A₂ : M} (h₁ : Solves B J₁ A₁) (h₂ : Solves B J₂ A₂) :
    Solves B (J₁ + J₂) (A₁ + A₂) ∧
      action B (J₁ + J₂) (A₁ + A₂) = action B J₁ A₁ + action B J₂ A₂ - 2 * J₁ A₂ := by
  have h : Solves B (J₁ + J₂) (A₁ + A₂) := by rw [Solves, map_add, h₁, h₂]
  refine ⟨h, ?_⟩
  rw [action_solution h, action_solution h₁, action_solution h₂]
  simp only [map_add, LinearMap.add_apply]
  linear_combination reciprocity hB h₁ h₂

/-- A unit in front of the quadratic term divides the potential. -/
theorem solves_scale {B : M →ₗ[R] M →ₗ[R] R} {J : M →ₗ[R] R} {A : M} (c : Rˣ)
    (h : Solves B J A) : Solves ((c : R) • B) J (((c⁻¹ : Rˣ) : R) • A) := by
  rw [Solves, LinearMap.smul_apply, map_smul, h, smul_smul, Units.mul_inv, one_smul]

/-- **The strength is free.** With `c B` in place of `B`, the pair term is divided by `c`; at
`c = −1` it changes sign. -/
theorem pair_scale (c : Rˣ) (J₁ : M →ₗ[R] R) (A₂ : M) :
    J₁ (((c⁻¹ : Rˣ) : R) • A₂) = ((c⁻¹ : Rˣ) : R) * J₁ A₂ := by
  rw [map_smul, smul_eq_mul]

/-- **Without a quadratic term no charge has a field.** -/
theorem no_quadratic_term (J : M →ₗ[R] R) (A : M) : Solves 0 J A ↔ J = 0 := by
  rw [Solves, LinearMap.zero_apply, eq_comm]

/-- **Gauge invariance conserves the current.** -/
theorem current_conserved {B : M →ₗ[R] M →ₗ[R] R} (d : G →ₗ[R] M) (hd : ∀ A g, B A (d g) = 0)
    {J : M →ₗ[R] R} {A : M} (h : Solves B J A) (g : G) : J (d g) = 0 := by
  rw [← h, hd]

/-! ## The static field -/

variable {V : Type*}

/-- The gradient on space times discrete time: the time component and the space component. -/
def grad (g : V → ℤ → R) : (V → ℤ → R) × (V → V → ℤ → R) :=
  (fun v n => g v (n + 1) - g v n, fun v w n => g w n - g v n)

/-- The potential of a charge at rest: a time component that does not depend on time. -/
def static (φ : V → R) : (V → ℤ → R) × (V → V → ℤ → R) := (fun v _ => φ v, 0)

/-- A static potential that is constant in space is a gradient. -/
theorem static_const_gauge (c : R) :
    static (fun _ : V => c) = grad (fun (_ : V) n => (n : R) * c) := by
  refine Prod.ext ?_ ?_
  · funext v n; simp only [static, grad]; push_cast; ring
  · funext v w n; simp [static, grad]

/-- **Gauge invariance makes the static field massless.** A field operator that kills every gradient
kills the constant static potential. -/
theorem static_massless {N : Type*} [Zero N] (Q : (V → ℤ → R) × (V → V → ℤ → R) → N)
    (hQ : ∀ g, Q (grad g) = 0) (c : R) : Q (static fun _ => c) = 0 := by
  rw [static_const_gauge, hQ]

end QOU.Electromagnetism.PairEnergy
