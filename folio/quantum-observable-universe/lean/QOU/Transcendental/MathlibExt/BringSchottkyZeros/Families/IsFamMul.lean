import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.FEll

/-!
# Families of forms: `IsFam.mul`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.mul`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics Equiv
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- Three functions which the generators of `Γ₀(5)` permute, up to the weight `k` and the constants
`c`, `d`, `e`. A form with a character is a constant family. -/
structure IsFam (k : ℕ) (c d e : ℂ) (G : Fin 3 → ℂ → ℂ) : Prop where
  diff : ∀ i, ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ (G i) τ
  add_one : ∀ i, ∀ τ : ℂ, 0 < τ.im → G i (τ + 1) = c * G (swap 1 2 i) τ
  low : ∀ i, ∀ τ : ℂ, 0 < τ.im → G i (τ / (5 * τ + 1)) = d * (5 * τ + 1) ^ k * G (swap 0 2 i) τ
  ell : ∀ i, ∀ τ : ℂ, 0 < τ.im →
    G i ((-2 * τ - 1) / (5 * τ + 2)) = e * (5 * τ + 2) ^ k * G (swap 0 1 i) τ
  bdd : ∀ i, G i =O[comap Complex.im atTop] fun _ => (1 : ℝ)
  bdd_zero : ∀ i, (fun τ => G i (-1 / τ) / τ ^ k) =O[comap Complex.im atTop] fun _ => (1 : ℝ)

variable {k l : ℕ} {c d e c' d' e' : ℂ} {G H : Fin 3 → ℂ → ℂ}

theorem IsFam.mul (hG : IsFam k c d e G) (hH : IsFam l c' d' e' H) :
    IsFam (k + l) (c * c') (d * d') (e * e') fun i τ => G i τ * H i τ where
  diff i τ h := (hG.diff i τ h).mul (hH.diff i τ h)
  add_one i τ h := by rw [hG.add_one i τ h, hH.add_one i τ h]; ring
  low i τ h := by rw [hG.low i τ h, hH.low i τ h]; ring
  ell i τ h := by rw [hG.ell i τ h, hH.ell i τ h]; ring
  bdd i := by simpa using (hG.bdd i).mul (hH.bdd i)
  bdd_zero i := by
    simpa [pow_add, mul_div_mul_comm] using (hG.bdd_zero i).mul (hH.bdd_zero i)

end

end MathlibExt.BringSchottkyZeros
