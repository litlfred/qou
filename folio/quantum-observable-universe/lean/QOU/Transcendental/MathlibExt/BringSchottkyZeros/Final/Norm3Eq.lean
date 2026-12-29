import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Existence.OneZero

/-!
# The relation in genus 4: `norm3_eq`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `norm3_eq`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open BringSchottkyRelation MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The rationalised relation between the theta constants of genus 4 is `F 0` at `(5τ, τ)`. -/
theorem norm3_eq {τ : ℂ} (h : 0 < τ.im) :
    2 ^ 16 * norm3 (prodP ![0, 0, 0, 0] 0 τ) (prodP ![0, 0, 0, 1] 0 τ)
      (prodP ![0, 0, 0, 0] 1 τ) = F 0 (5 * τ) τ := by
  obtain ⟨h1, h2, h3⟩ := prodP_formula h
  have e : ∀ a b c : ℂ, 2 ^ 16 * norm3 a b c = norm3 (2 ^ 8 * a) (2 ^ 8 * b) (2 ^ 8 * c) :=
    fun a b c => by rw [norm3, norm3]; ring
  rw [e, h1, h2, h3]
  simp only [← (th_eq_theta _).1, ← (th_eq_theta _).2.1, ← (th_eq_theta _).2.2]
  show _ = rel 1 1 _ _ _ _ _ _
  simp only [norm3, rel, core]
  ring

end

end MathlibExt.BringSchottkyZeros
