import MathlibExt.BringSchottkyHalfPlane
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits
import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.ProdPFormula

/-!
# Forms for `Γ₀(5)`: `IsForm5.sl_add_five`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsForm5.sl_add_five`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.BringSchottkyZeros MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- A form of weight `k` for `Γ₀(5)`, given by its behaviour under three generators and at the two
cusps. -/
structure IsForm5 (k : ℕ) (G : ℂ → ℂ) : Prop where
  diff : ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ G τ
  add_one : ∀ τ : ℂ, 0 < τ.im → G (τ + 1) = G τ
  low : ∀ τ : ℂ, 0 < τ.im → G (τ / (5 * τ + 1)) = (5 * τ + 1) ^ k * G τ
  ell : ∀ τ : ℂ, 0 < τ.im → G ((-2 * τ - 1) / (5 * τ + 2)) = (5 * τ + 2) ^ k * G τ
  bdd : G =O[comap Complex.im atTop] fun _ => (1 : ℝ)
  bdd_zero : (fun τ => G (-1 / τ) / τ ^ k) =O[comap Complex.im atTop] fun _ => (1 : ℝ)

/-- The expansion of `G` at the cusp `0`. -/
def sl (k : ℕ) (G : ℂ → ℂ) (τ : ℂ) : ℂ := G (-1 / τ) / τ ^ k

/-- The norm of `G` to `SL₂(ℤ)`, extended by zero to the lower half-plane. -/
def nrm (k : ℕ) (G : ℂ → ℂ) (τ : ℂ) : ℂ :=
  if 0 < τ.im then G τ * ∏ j ∈ Finset.range 5, sl k G (τ + j) else 0

variable {k : ℕ} {G : ℂ → ℂ}

theorem IsForm5.sl_add_five (hG : IsForm5 k G) {τ : ℂ} (h : 0 < τ.im) :
    sl k G (τ + 5) = sl k G τ := by
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have h5 : τ + 5 ≠ 0 := by simpa using lin_ne h one_ne_zero 5
  have h1 := hG.low (-1 / (τ + 5)) (im_neg_inv (by simpa using h))
  have e : 5 * (-1 / (τ + 5)) + 1 = τ / (τ + 5) := by field_simp; ring
  rw [e, show -1 / (τ + 5) / (τ / (τ + 5)) = -1 / τ by field_simp] at h1
  rw [sl, sl, h1, div_pow]
  field_simp

end

end MathlibExt.BringSchottkyZeros
