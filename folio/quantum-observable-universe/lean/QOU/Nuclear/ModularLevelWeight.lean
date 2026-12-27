import Mathlib.Tactic

/-!
# The level weight `t = q²` is the KMS modular factor of the standard duality form

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-modular-level-weight.md`. Carl 17:09Z: "can we derive the link?"
(the link between the Convention D level weight and a Boltzmann factor `e^{−βΔ}`).

The corpus KMS clock (`maximal-torus-kms-csco-and-sl3-modular`, after Woronowicz 1987) takes the rigid duality form
`E = [[0, 1], [−q⁻¹, 0]]` on the two-state fibre (hole, particle) and the modular operator `M_E = E⁻¹·Eᵀ`. Here `E`,
`E⁻¹` and `Eᵀ` are endomorphisms of `R²` over a commutative ring with `q` a unit; the tables are their coordinates.

* `modular_operator_std` (proved): `M_E = diag(−q, −q⁻¹)`. The ratio of its two eigenvalues is `q²`.
* `kms_density` (proved): a state whose hole and particle weights stand in the modular ratio, `w₁ = q²·w₀`, has
  particle density `ρ` with `ρ·(1 + q²) = q²` — the Convention D stationary density (`rem:exclusion-forces-convention-d`),
  which is the Fermi–Dirac occupation at fugacity `q²`.
* `equidistant_levels` (proved): weights `wₖ = t^k` step by the constant factor `t` between neighbouring levels.

So, in modular units (`β = 1` for the modular flow), one level step costs `Δ = −ln t = −2 ln q` (the logarithm is only
a label here). The energy unit that turns the modular flow into MeV is not derived. Ring-first; no measured value.
-/

namespace QOU.Nuclear.ModularLevelWeight

/-! Ring-first and basis-light: `R` is any commutative ring, `q` a unit of it, and the forms and operators are
`R`-linear endomorphisms of the fibre `R² = Fin 2 → R`. The entry tables of the narrative are the coordinates of these
maps in the standard basis; the transpose is the adjoint for the standard pairing `⟨x, y⟩ = x₀y₀ + x₁y₁`
(`estdT_adjoint`). -/

variable {R : Type*} [CommRing R]

/-- The standard pairing on the fibre, against which the transpose is taken. -/
def pair (x y : Fin 2 → R) : R := x 0 * y 0 + x 1 * y 1

/-- The endomorphism of `R²` with coordinates `(v₀, v₁) ↦ (a v₀ + b v₁, c v₀ + d v₁)`. -/
def endo2 (a b c d : R) : Module.End R (Fin 2 → R) where
  toFun v := ![a * v 0 + b * v 1, c * v 0 + d * v 1]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp <;> ring

@[simp] theorem endo2_apply_zero (a b c d : R) (v : Fin 2 → R) : endo2 a b c d v 0 = a * v 0 + b * v 1 := rfl
@[simp] theorem endo2_apply_one (a b c d : R) (v : Fin 2 → R) : endo2 a b c d v 1 = c * v 0 + d * v 1 := rfl

theorem endo2_ext {f g : Module.End R (Fin 2 → R)} (h : ∀ v, f v 0 = g v 0 ∧ f v 1 = g v 1) : f = g := by
  ext v i; fin_cases i
  · exact (h _).1
  · exact (h _).2

/-- The standard rigid duality form on the hole/particle fibre, coordinates `[[0, 1], [−q⁻¹, 0]]`. -/
def Estd (q : Rˣ) : Module.End R (Fin 2 → R) := endo2 0 1 (-((q⁻¹ : Rˣ) : R)) 0

/-- Its inverse, written out: coordinates `[[0, −q], [1, 0]]`. -/
def EstdInv (q : Rˣ) : Module.End R (Fin 2 → R) := endo2 0 (-(q : R)) 1 0

/-- The transpose of `Estd`: coordinates `[[0, −q⁻¹], [1, 0]]`. -/
def EstdT (q : Rˣ) : Module.End R (Fin 2 → R) := endo2 0 (-((q⁻¹ : Rˣ) : R)) 1 0

/-- `EstdT` is the transpose of `Estd`: its adjoint for the standard pairing. -/
theorem estdT_adjoint (q : Rˣ) (x y : Fin 2 → R) : pair (EstdT q x) y = pair x (Estd q y) := by
  simp [pair, EstdT, Estd]; ring

theorem estd_mul_inv (q : Rˣ) : Estd q * EstdInv q = 1 := by
  refine endo2_ext fun v => ⟨?_, ?_⟩ <;> simp [Estd, EstdInv, Module.End.mul_apply]

/-- **Modular operator.** `E⁻¹·Eᵀ = diag(−q, −q⁻¹)`. -/
theorem modular_operator_std (q : Rˣ) : EstdInv q * EstdT q = endo2 (-(q : R)) 0 0 (-((q⁻¹ : Rˣ) : R)) := by
  refine endo2_ext fun v => ⟨?_, ?_⟩ <;> simp [EstdInv, EstdT, Module.End.mul_apply]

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
