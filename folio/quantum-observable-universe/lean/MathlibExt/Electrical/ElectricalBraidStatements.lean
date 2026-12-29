import MathlibExt.Electrical.ElectricalBraidFamily
import MathlibExt.Electrical.ElectricalBraidKennelly
import Mathlib.LinearAlgebra.Pi

/-!
# The electrical braid relation, in one statement

`electrical_braid_relation` states every item of the page of that name.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace MathlibExt.Electrical

/-- **The electrical braid relation**, over a commutative ring `k`, with `S · Si = 1`.
(1) The relation for `e² = f² = 0`, `e f e = e`, `f e f = f`. (2) The maps `(x₀, x₁) ↦ (x₁, 0)` and
`(x₀, x₁) ↦ (0, x₀)`, whose matrices are the two matrix units, satisfy these relations, so (1) holds for
them. (3) The family with `e f e = t e`, `f e f = t f` and `S = a + c + t a b c`. (4) The star with
conductances `a⁻¹`, `c⁻¹`, `b` to the terminals `1`, `2`, `0` and centre `3`: the inverse of the degree of
the centre is `a c S⁻¹`, and eliminating the centre leaves the three parameters of (1). -/
theorem electrical_braid_relation {k : Type*} [CommRing k] (a b c : k) :
    (∀ Si : k, (a + c + a * b * c) * Si = 1 →
      (∀ {A : Type*} [Ring A] [Algebra k A] (e f : A), e * e = 0 → f * f = 0 → e * f * e = e → f * e * f = f →
        (1 + a • e) * (1 + b • f) * (1 + c • e)
          = (1 + (b * c * Si) • f) * (1 + (a + c + a * b * c) • e) * (1 + (a * b * Si) • f)) ∧
      ∃ e f : Module.End k (Fin 2 → k), (∀ x, e x = ![x 1, 0]) ∧ (∀ x, f x = ![0, x 0]) ∧
        (e * e = 0 ∧ f * f = 0 ∧ e * f * e = e ∧ f * e * f = f) ∧
        (1 + a • e) * (1 + b • f) * (1 + c • e)
          = (1 + (b * c * Si) • f) * (1 + (a + c + a * b * c) • e) * (1 + (a * b * Si) • f)) ∧
    (∀ t Si : k, (a + c + t * a * b * c) * Si = 1 →
      ∀ {A : Type*} [Ring A] [Algebra k A] (e f : A), e * e = 0 → f * f = 0 → e * f * e = t • e →
        f * e * f = t • f → (1 + a • e) * (1 + b • f) * (1 + c • e)
          = (1 + (b * c * Si) • f) * (1 + (a + c + t * a * b * c) • e) * (1 + (a * b * Si) • f)) ∧
    ∀ ai ci Si : k, a * ai = 1 → c * ci = 1 → (a + c + a * b * c) * Si = 1 →
      degree (tStar ai ci b) 3 = ai + ci + b ∧ (ai + ci + b) * (a * c * Si) = 1 ∧
      - elim (lapOf (tStar ai ci b)) 3 (a * c * Si) 1 2 = Si ∧
      - elim (lapOf (tStar ai ci b)) 3 (a * c * Si) 1 0 = b * c * Si ∧
      - elim (lapOf (tStar ai ci b)) 3 (a * c * Si) 2 0 = a * b * Si := by
  refine ⟨fun Si hS => ⟨fun e f he hf h1 h2 => electrical_braid e f he hf h1 h2 a b c Si hS, ?_⟩,
    fun t Si hS _ _ _ e f he hf h1 h2 => BraidFamily.electrical_braid_deformed e f t he hf h1 h2 a b c Si hS,
    fun ai ci Si ha hc hS => ?_⟩
  · let e : Module.End k (Fin 2 → k) := LinearMap.pi ![LinearMap.proj 1, 0]
    let f : Module.End k (Fin 2 → k) := LinearMap.pi ![0, LinearMap.proj 0]
    have he : ∀ x, e x = ![x 1, 0] := fun x => by ext i; fin_cases i <;> rfl
    have hf : ∀ x, f x = ![0, x 0] := fun x => by ext i; fin_cases i <;> rfl
    have h1 : e * e = 0 := LinearMap.ext fun x => by
      rw [Module.End.mul_apply, he, he]; ext i; fin_cases i <;> rfl
    have h2 : f * f = 0 := LinearMap.ext fun x => by
      rw [Module.End.mul_apply, hf, hf]; ext i; fin_cases i <;> rfl
    have h3 : e * f * e = e := LinearMap.ext fun x => by
      rw [Module.End.mul_apply, Module.End.mul_apply, he, hf, he]; rfl
    have h4 : f * e * f = f := LinearMap.ext fun x => by
      rw [Module.End.mul_apply, Module.End.mul_apply, hf, he, hf]; rfl
    exact ⟨e, f, he, hf, ⟨h1, h2, h3, h4⟩, electrical_braid e f h1 h2 h3 h4 a b c Si hS⟩
  · have hd : (ai + ci + b) * (a * c * Si) = 1 := by
      linear_combination hS + c * Si * ha + a * Si * hc
    have h := electrical_braid_params_eq_elim a b c ai ci Si (a * c * Si) ha hc hS
      (by rw [degree_tStar_center]; exact hd)
    exact ⟨degree_tStar_center ai ci b, hd, h.2⟩

end MathlibExt.Electrical
