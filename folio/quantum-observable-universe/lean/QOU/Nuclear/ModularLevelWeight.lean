import Mathlib.Tactic

/-!
# The level weight `t = q²` is the KMS modular factor of the standard duality form

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-modular-level-weight.md`. Carl 17:09Z: "can we derive the link?"
(the link between the Convention D level weight and a Boltzmann factor `e^{−βΔ}`).

The corpus KMS clock (`maximal-torus-kms-csco-and-sl3-modular`, after Woronowicz 1987) takes the rigid duality form
`E = [[0, 1], [−q⁻¹, 0]]` on the two-state fibre (hole, particle) and the modular operator `M_E = E⁻¹·Eᵀ`. Here `E`,
`E⁻¹` and `Eᵀ` are `2 × 2` coordinate arrays over a commutative ring with `q` a unit, acting on `R²` and multiplied
by the explicit row-by-column product.

* `modular_operator_std` (proved): `M_E = diag(−q, −q⁻¹)`. The ratio of its two eigenvalues is `q²`.
* `kms_density` (proved): a state whose hole and particle weights stand in the modular ratio, `w₁ = q²·w₀`, has
  particle density `ρ` with `ρ·(1 + q²) = q²` — the Convention D stationary density (`rem:exclusion-forces-convention-d`),
  which is the Fermi–Dirac occupation at fugacity `q²`.
* `equidistant_levels` (proved): weights `wₖ = t^k` step by the constant factor `t` between neighbouring levels.

So, in modular units (`β = 1` for the modular flow), one level step costs `Δ = −ln t = −2 ln q` (the logarithm is only
a label here). The energy unit that turns the modular flow into MeV is not derived. Ring-first; no measured value.
-/

namespace QOU.Nuclear.ModularLevelWeight

/-! Ring-first: `R` is any commutative ring and `q` a unit of it. The forms and operators on the fibre
`R² = Fin 2 → R` are given by their coordinate arrays `A : Fin 2 → Fin 2 → R`, acting by `act2` and composed by the
explicit product `mul2`; `act2_mul2` checks that `mul2` is composition of the actions, and `act2_add`, `act2_smul` that
each array acts `R`-linearly. The transpose is the adjoint for the standard pairing `⟨x, y⟩ = x₀y₀ + x₁y₁`
(`estdT_adjoint`). -/

variable {R : Type*} [CommRing R]

/-- The standard pairing on the fibre, against which the transpose is taken. -/
def pair (x y : Fin 2 → R) : R := x 0 * y 0 + x 1 * y 1

/-- The coordinate array `[[a, b], [c, d]]`. -/
def endo2 (a b c d : R) : Fin 2 → Fin 2 → R := ![![a, b], ![c, d]]

/-- The action of a coordinate array on the fibre: `(v₀, v₁) ↦ (A₀₀ v₀ + A₀₁ v₁, A₁₀ v₀ + A₁₁ v₁)`. -/
def act2 (A : Fin 2 → Fin 2 → R) (v : Fin 2 → R) : Fin 2 → R := fun i => A i 0 * v 0 + A i 1 * v 1

/-- The explicit row-by-column product of two coordinate arrays. -/
def mul2 (A B : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun i j => A i 0 * B 0 j + A i 1 * B 1 j

/-- The identity array. -/
def one2 : Fin 2 → Fin 2 → R := endo2 1 0 0 1

@[simp] theorem endo2_apply_zero (a b c d : R) (v : Fin 2 → R) : act2 (endo2 a b c d) v 0 = a * v 0 + b * v 1 :=
  rfl
@[simp] theorem endo2_apply_one (a b c d : R) (v : Fin 2 → R) : act2 (endo2 a b c d) v 1 = c * v 0 + d * v 1 :=
  rfl

/-- Each array acts additively. -/
theorem act2_add (A : Fin 2 → Fin 2 → R) (v w : Fin 2 → R) : act2 A (v + w) = act2 A v + act2 A w := by
  funext i; simp only [act2, Pi.add_apply]; ring

/-- Each array acts `R`-homogeneously. -/
theorem act2_smul (A : Fin 2 → Fin 2 → R) (r : R) (v : Fin 2 → R) : act2 A (r • v) = r • act2 A v := by
  funext i; simp only [act2, Pi.smul_apply, smul_eq_mul]; ring

/-- The product is composition of the actions. -/
theorem act2_mul2 (A B : Fin 2 → Fin 2 → R) (v : Fin 2 → R) : act2 (mul2 A B) v = act2 A (act2 B v) := by
  funext i; simp only [act2, mul2]; ring

/-- The identity array acts as the identity. -/
theorem act2_one2 (v : Fin 2 → R) : act2 (one2 : Fin 2 → Fin 2 → R) v = v := by
  funext i; fin_cases i <;> simp [one2, act2, endo2]

/-- An array is determined by its action (evaluate on the standard basis). -/
theorem endo2_ext {A B : Fin 2 → Fin 2 → R} (h : ∀ v, act2 A v = act2 B v) : A = B := by
  funext i j
  have h0 := congrFun (h ![1, 0]) i
  have h1 := congrFun (h ![0, 1]) i
  simp [act2] at h0 h1
  fin_cases j
  · exact h0
  · exact h1

/-- The standard rigid duality form on the hole/particle fibre, coordinates `[[0, 1], [−q⁻¹, 0]]`. -/
def Estd (q : Rˣ) : Fin 2 → Fin 2 → R := endo2 0 1 (-((q⁻¹ : Rˣ) : R)) 0

/-- Its inverse, written out: coordinates `[[0, −q], [1, 0]]`. -/
def EstdInv (q : Rˣ) : Fin 2 → Fin 2 → R := endo2 0 (-(q : R)) 1 0

/-- The transpose of `Estd`: coordinates `[[0, −q⁻¹], [1, 0]]`. -/
def EstdT (q : Rˣ) : Fin 2 → Fin 2 → R := endo2 0 (-((q⁻¹ : Rˣ) : R)) 1 0

/-- `EstdT` is the transpose of `Estd`: its adjoint for the standard pairing. -/
theorem estdT_adjoint (q : Rˣ) (x y : Fin 2 → R) : pair (act2 (EstdT q) x) y = pair x (act2 (Estd q) y) := by
  simp [pair, EstdT, Estd]; ring

theorem estd_mul_inv (q : Rˣ) : mul2 (Estd q) (EstdInv q) = one2 := by
  funext i j; fin_cases i <;> fin_cases j <;> simp [mul2, Estd, EstdInv, one2, endo2]

/-- **Modular operator.** `E⁻¹·Eᵀ = diag(−q, −q⁻¹)`. -/
theorem modular_operator_std (q : Rˣ) :
    mul2 (EstdInv q) (EstdT q) = endo2 (-(q : R)) 0 0 (-((q⁻¹ : Rˣ) : R)) := by
  funext i j; fin_cases i <;> fin_cases j <;> simp [mul2, EstdInv, EstdT, endo2]

/-- The two modular eigenvalues stand in the ratio `q²`: `(−q⁻¹)·q² = −q` for a unit `q`. -/
theorem modular_ratio (q : Rˣ) : (-((q⁻¹ : Rˣ) : R)) * (q : R) ^ 2 = -q := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := by simp
  linear_combination (-(q : R)) * hq

/-- **KMS density.** Hole weight `w₀`, particle weight `w₁ = t·w₀`, density `ρ = w₁/(w₀ + w₁)` written
`ρ·(w₀ + w₁) = w₁`: then `ρ·(1 + t) = t` when `w₀` is not a zero divisor (over a field: `w₀ ≠ 0`). At `t = q²` this is
Convention D's `ρ = q²/(1 + q²)`. -/
theorem kms_density {w₀ w₁ t ρ : R} (hw : w₀ ∈ nonZeroDivisors R) (h1 : w₁ = t * w₀) (hρ : ρ * (w₀ + w₁) = w₁) :
    ρ * (1 + t) = t := by
  rw [h1] at hρ
  have : (ρ * (1 + t) - t) * w₀ = 0 := by linear_combination hρ
  exact sub_eq_zero.mp ((mem_nonZeroDivisors_iff.mp hw).2 _ this)

/-- **Equidistant levels.** Weights `t^k` step by the constant factor `t`. -/
theorem equidistant_levels (t : R) (k : ℕ) : t ^ (k + 1) = t * t ^ k := by ring

end QOU.Nuclear.ModularLevelWeight
