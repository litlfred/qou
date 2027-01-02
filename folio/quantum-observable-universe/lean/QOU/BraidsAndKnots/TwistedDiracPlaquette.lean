import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

/-!
# The curvature of the twisted Hodge–Dirac operator: absent from `tr 𝒟²`, a plaquette in `tr 𝒟⁴`

Setting of `curved-hodge-dirac-square`: the even part of `𝒟²` is
`L = Δ₀ + Δ₂ + F + F'`, where `Δ₀` and `Δ₂` are the Hodge Laplacians on `X₀` and `X₂`, `F : X₀ → X₂` is
the curvature `d₁ d₀`, and `F' : X₂ → X₀` is the cocurvature. Blocks are encoded with two orthogonal
idempotents `e₀`, `e₂` of a ring `A`.

* `trace_offdiag_zero`: an off-diagonal block has trace zero under any cyclic trace. So `F` and
  `F'` drop out of `τ(𝒟²)`.
* `trace_even_sq`: `τ(L²) = τ(Δ₀²) + τ(Δ₂²) + 2 τ(F' F)`. The curvature enters the fourth power only
  through `τ(F' F)`.
* `wilson_face`: in a commutative ring with an involution, for a face holonomy `H` with
  `H̄ H = 1`, `(H − 1)‾ (H − 1) = 2 − (H + H̄)`. With `twisted-plaquette-curvature` (the face map is
  `(H − 1) φ(v₀)`) and `F' = F̄ᵗ`, `τ(F' F)` is `Σ_faces (2 − 2 Re H)`, the Wilson plaquette action.
* `aux_field_identity`: for an additive trace and a central unit `a`,
  `τ(s X + X s − a s²) = τ(a⁻¹ X²) − τ(a (s − a⁻¹X)²)`. This is lead B of the note. It needs new
  terms in the action, so it is recorded as algebra only.

Reading in terms of the action is prose (`docs/audits/2027-01-02-twisted-dirac-yang-mills-gap.md`).
-/

namespace QOU.BraidsAndKnots.TwistedDiracPlaquette

section Blocks
variable {A R : Type*} [Ring A] [AddCommGroup R] (τ : A →+ R)
  (hc : ∀ x y : A, τ (x * y) = τ (y * x)) (e₀ e₂ : A)
  (h02 : e₀ * e₂ = 0) (h20 : e₂ * e₀ = 0)

include hc h02 in
theorem trace_offdiag_zero (y : A) : τ (e₂ * y * e₀) = 0 := by
  rw [hc (e₂ * y) e₀, ← mul_assoc, h02, zero_mul, map_zero]

include hc h20 in
theorem trace_offdiag_zero' (y : A) : τ (e₀ * y * e₂) = 0 := by
  rw [hc (e₀ * y) e₂, ← mul_assoc, h20, zero_mul, map_zero]

include hc h02 h20 in
/-- The even part `L = e₀ a e₀ + e₂ b e₂ + e₂ f e₀ + e₀ g e₂` (Laplacians, curvature `F = e₂ f e₀`,
cocurvature `F' = e₀ g e₂`): `τ(L²) = τ(Δ₀²) + τ(Δ₂²) + 2 τ(F' F)`. -/
theorem trace_even_sq (a b f g : A) :
    τ ((e₀ * a * e₀ + e₂ * b * e₂ + e₂ * f * e₀ + e₀ * g * e₂) *
        (e₀ * a * e₀ + e₂ * b * e₂ + e₂ * f * e₀ + e₀ * g * e₂))
      = τ (e₀ * a * e₀ * (e₀ * a * e₀)) + τ (e₂ * b * e₂ * (e₂ * b * e₂))
        + 2 • τ (e₀ * g * e₂ * (e₂ * f * e₀)) := by
  -- products through `e₀ e₂` or `e₂ e₀` vanish
  have k02 : ∀ x y : A, x * e₀ * (e₂ * y) = 0 := fun x y => by
    rw [show x * e₀ * (e₂ * y) = x * (e₀ * e₂) * y by noncomm_ring, h02]; noncomm_ring
  have k20 : ∀ x y : A, x * e₂ * (e₀ * y) = 0 := fun x y => by
    rw [show x * e₂ * (e₀ * y) = x * (e₂ * e₀) * y by noncomm_ring, h20]; noncomm_ring
  have ab : e₀ * a * e₀ * (e₂ * b * e₂) = 0 := by
    rw [show e₂ * b * e₂ = e₂ * (b * e₂) by noncomm_ring]; exact k02 _ _
  have af : e₀ * a * e₀ * (e₂ * f * e₀) = 0 := by
    rw [show e₂ * f * e₀ = e₂ * (f * e₀) by noncomm_ring]; exact k02 _ _
  have ba : e₂ * b * e₂ * (e₀ * a * e₀) = 0 := by
    rw [show e₀ * a * e₀ = e₀ * (a * e₀) by noncomm_ring]; exact k20 _ _
  have bg : e₂ * b * e₂ * (e₀ * g * e₂) = 0 := by
    rw [show e₀ * g * e₂ = e₀ * (g * e₂) by noncomm_ring]; exact k20 _ _
  have fb : e₂ * f * e₀ * (e₂ * b * e₂) = 0 := by
    rw [show e₂ * b * e₂ = e₂ * (b * e₂) by noncomm_ring]; exact k02 _ _
  have ff : e₂ * f * e₀ * (e₂ * f * e₀) = 0 := by
    rw [show e₂ * f * e₀ * (e₂ * f * e₀) = e₂ * f * e₀ * (e₂ * (f * e₀)) by noncomm_ring]
    exact k02 _ _
  have ga : e₀ * g * e₂ * (e₀ * a * e₀) = 0 := by
    rw [show e₀ * a * e₀ = e₀ * (a * e₀) by noncomm_ring]; exact k20 _ _
  have gg : e₀ * g * e₂ * (e₀ * g * e₂) = 0 := by
    rw [show e₀ * g * e₂ * (e₀ * g * e₂) = e₀ * g * e₂ * (e₀ * (g * e₂)) by noncomm_ring]
    exact k20 _ _
  -- off-diagonal products have trace zero
  have ag : τ (e₀ * a * e₀ * (e₀ * g * e₂)) = 0 := by
    rw [show e₀ * a * e₀ * (e₀ * g * e₂) = e₀ * (a * e₀ * e₀ * g) * e₂ by noncomm_ring]
    exact trace_offdiag_zero' τ hc e₀ e₂ h20 _
  have gb : τ (e₀ * g * e₂ * (e₂ * b * e₂)) = 0 := by
    rw [show e₀ * g * e₂ * (e₂ * b * e₂) = e₀ * (g * e₂ * e₂ * b) * e₂ by noncomm_ring]
    exact trace_offdiag_zero' τ hc e₀ e₂ h20 _
  have bf : τ (e₂ * b * e₂ * (e₂ * f * e₀)) = 0 := by
    rw [show e₂ * b * e₂ * (e₂ * f * e₀) = e₂ * (b * e₂ * e₂ * f) * e₀ by noncomm_ring]
    exact trace_offdiag_zero τ hc e₀ e₂ h02 _
  have fa : τ (e₂ * f * e₀ * (e₀ * a * e₀)) = 0 := by
    rw [show e₂ * f * e₀ * (e₀ * a * e₀) = e₂ * (f * e₀ * e₀ * a) * e₀ by noncomm_ring]
    exact trace_offdiag_zero τ hc e₀ e₂ h02 _
  have fg : τ (e₂ * f * e₀ * (e₀ * g * e₂)) = τ (e₀ * g * e₂ * (e₂ * f * e₀)) := hc _ _
  set A₀ := e₀ * a * e₀
  set B₂ := e₂ * b * e₂
  set Fc := e₂ * f * e₀
  set Gc := e₀ * g * e₂
  have expand : (A₀ + B₂ + Fc + Gc) * (A₀ + B₂ + Fc + Gc)
      = A₀ * A₀ + A₀ * B₂ + A₀ * Fc + A₀ * Gc + (B₂ * A₀ + B₂ * B₂ + B₂ * Fc + B₂ * Gc)
        + (Fc * A₀ + Fc * B₂ + Fc * Fc + Fc * Gc) + (Gc * A₀ + Gc * B₂ + Gc * Fc + Gc * Gc) := by
    noncomm_ring
  rw [expand, ab, af, ba, bg, fb, ff, ga, gg]
  simp only [map_add, ag, gb, bf, fa, fg, add_zero, zero_add, two_nsmul]
  abel

end Blocks

/-- A face with holonomy `H`, `H̄ H = 1`: `(H − 1)‾ (H − 1) = 2 − (H + H̄)`, the Wilson weight of
the face. -/
theorem wilson_face {R : Type*} [CommRing R] [StarRing R] (H : R) (hH : star H * H = 1) :
    star (H - 1) * (H - 1) = 2 - (H + star H) := by
  rw [star_sub, star_one]
  linear_combination hH

/-- Lead B of the note: for any additive `τ` and a central unit `a` (cyclicity is not needed),
`τ(s X + X s − a s s) = τ(a⁻¹ X X) − τ(a (s − a⁻¹ X)(s − a⁻¹ X))`. -/
theorem aux_field_identity {A R : Type*} [Ring A] [AddCommGroup R] (τ : A →+ R)
    (a : Aˣ) (ha : ∀ x : A, (a : A) * x = x * a)
    (s X : A) :
    τ (s * X + X * s - a * s * s)
      = τ (↑a⁻¹ * X * X) - τ (a * (s - ↑a⁻¹ * X) * (s - ↑a⁻¹ * X)) := by
  have hai : ∀ x : A, (↑a⁻¹ : A) * x = x * ↑a⁻¹ := fun x => by
    have : Commute (a : A) x := ha x
    exact (this.units_inv_left).eq
  have h1 : (a : A) * ↑a⁻¹ = 1 := a.mul_inv
  have l1 : (a : A) * (↑a⁻¹ * X) = X := by rw [← mul_assoc, h1, one_mul]
  have l2 : (a : A) * s * (↑a⁻¹ * X) = s * X := by rw [ha s, mul_assoc, l1]
  have l3 : X * (↑a⁻¹ * X) = ↑a⁻¹ * X * X := by rw [← mul_assoc, ← hai X]
  have e : (a : A) * (s - ↑a⁻¹ * X) * (s - ↑a⁻¹ * X)
      = a * s * s - s * X - X * s + ↑a⁻¹ * X * X := by
    calc (a : A) * (s - ↑a⁻¹ * X) * (s - ↑a⁻¹ * X)
        = a * s * s - a * s * (↑a⁻¹ * X) - a * (↑a⁻¹ * X) * s
          + a * (↑a⁻¹ * X) * (↑a⁻¹ * X) := by noncomm_ring
      _ = a * s * s - s * X - X * s + ↑a⁻¹ * X * X := by rw [l2, l1, l3]
  rw [e]
  simp only [map_add, map_sub]
  abel

section FourthPower
variable {A R : Type*} [Ring A] [AddCommGroup R] (τ : A →+ R)
  (hc : ∀ x y : A, τ (x * y) = τ (y * x))

include hc in
theorem rot4 (a b c d : A) : τ (a * b * c * d) = τ (b * c * d * a) := by
  rw [show a * b * c * d = a * (b * c * d) by noncomm_ring, hc]

include hc in
/-- **The fourth power of a sum, under a cyclic trace** (no commutativity, no grading):
`τ((x + y)⁴) = τ(x⁴) + τ(y⁴) + 4 τ(x³y) + 4 τ(x y³) + 4 τ(x² y²) + 2 τ(x y x y)`. -/
theorem trace_sum_fourth (x y : A) :
    τ ((x + y) * (x + y) * (x + y) * (x + y))
      = τ (x * x * x * x) + τ (y * y * y * y) + 4 • τ (x * x * x * y) + 4 • τ (x * y * y * y)
        + 4 • τ (x * x * y * y) + 2 • τ (x * y * x * y) := by
  have r := rot4 τ hc
  have expand : (x + y) * (x + y) * (x + y) * (x + y)
      = x*x*x*x + x*x*x*y + x*x*y*x + x*x*y*y + x*y*x*x + x*y*x*y + x*y*y*x + x*y*y*y
        + (y*x*x*x + y*x*x*y + y*x*y*x + y*x*y*y + y*y*x*x + y*y*x*y + y*y*y*x + y*y*y*y) := by
    noncomm_ring
  have a1 : τ (x*x*y*x) = τ (x*x*x*y) := (r _ _ _ _).trans ((r _ _ _ _).trans (r _ _ _ _))
  have a2 : τ (x*y*x*x) = τ (x*x*x*y) := (r _ _ _ _).trans (r _ _ _ _)
  have a3 : τ (y*x*x*x) = τ (x*x*x*y) := r _ _ _ _
  have b1 : τ (x*y*y*x) = τ (x*x*y*y) := (r _ _ _ _).trans ((r _ _ _ _).trans (r _ _ _ _))
  have b2 : τ (y*x*x*y) = τ (x*x*y*y) := r _ _ _ _
  have b3 : τ (y*y*x*x) = τ (x*x*y*y) := (r _ _ _ _).trans (r _ _ _ _)
  have c1 : τ (y*x*y*x) = τ (x*y*x*y) := r _ _ _ _
  have d1 : τ (y*x*y*y) = τ (x*y*y*y) := r _ _ _ _
  have d2 : τ (y*y*x*y) = τ (x*y*y*y) := (r _ _ _ _).trans (r _ _ _ _)
  have d3 : τ (y*y*y*x) = τ (x*y*y*y) := (r _ _ _ _).trans ((r _ _ _ _).trans (r _ _ _ _))
  rw [expand]
  simp only [map_add, a1, a2, a3, b1, b2, b3, c1, d1, d2, d3]
  abel

include hc in
/-- **The law behind the factor 4.** If `d` raises a degree and `d'` lowers it, the words with
unequal numbers of `d` and `d'` have trace zero. Then
`τ((d + d')⁴) = 4 τ(d² d'²) + 2 τ((d d')²)`. The first term carries the curvature `d²` of every
degree (faces, and 3-cells if present); `d² = 0` is not assumed. -/
theorem trace_dirac_fourth (d d' : A)
    (h1 : τ (d * d * d * d) = 0) (h2 : τ (d' * d' * d' * d') = 0)
    (h3 : τ (d * d * d * d') = 0) (h4 : τ (d * d' * d' * d') = 0) :
    τ ((d + d') * (d + d') * (d + d') * (d + d'))
      = 4 • τ (d * d * (d' * d')) + 2 • τ (d * d' * (d * d')) := by
  rw [trace_sum_fourth τ hc, h1, h2, h3, h4]
  simp only [mul_assoc, smul_zero, add_zero, zero_add]

end FourthPower

/-- **Exterior leg against symmetric leg for a q-doublet.** With `q · qi = 1` and the cleared
q-integers `q^n − qi^n` (that is, `(q − qi)·[n]`), the recursion
`[n+1] − [2]·[n] + [n−1] = 0` holds. It is the coefficient form of `λ₋ₜ(V)·σₜ(V) = 1` for the
doublet, `(1 − [2] t + t²)·Σ_N [N+1] tᴺ = 1`. So the graded exterior sum is the inverse of the
graded symmetric sum, and its logarithm is minus the other's. -/
theorem koszul_doublet_recursion {R : Type*} [CommRing R] (q qi : R) (h : q * qi = 1) (n : ℕ) :
    (q ^ (n + 2) - qi ^ (n + 2)) - (q + qi) * (q ^ (n + 1) - qi ^ (n + 1)) + (q ^ n - qi ^ n) = 0 := by
  have e1 : (q + qi) * q ^ (n + 1) = q ^ (n + 2) + q ^ n * (q * qi) := by ring
  have e2 : (q + qi) * qi ^ (n + 1) = qi ^ (n + 2) + qi ^ n * (q * qi) := by ring
  rw [h] at e1 e2
  linear_combination (-1 : R) * e1 + e2

end QOU.BraidsAndKnots.TwistedDiracPlaquette
