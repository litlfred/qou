/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import CompactQuantumMetrics.OqSU2ModularNakayama

/-!
# The arctan law in formal projective coordinates, and how far it lifts to `O_q(SU(2))`

Owner, 2026-12-07 (02:09–02:10Z): *"See if we can define quantum function ring that respects
arctan change of coordinates with \calO_SU_q2 or so"*, *"Try caley form... I guess in projective
coordinates?"*, *"Formal projective"*. Preregistration:
`computations/probes/quantum_cayley_tower/PREREGISTRATION.md`.

## Formal projective form (no fractions)

A point near the identity is a pair `(a, b)` with `b` a unit and `a` in the augmentation ideal;
the affine coordinate is `t = a/b`. The arctan law `(t + t')/(1 − tt')` is, in pairs, the
polynomial law `(a, b) * (a', b') = (ab' + a'b, bb' − aa')` (`TanhChartGroupLaw`, `e = −1`). With
`i² = −1`, the projective Cayley map `(a, b) ↦ [u : v] = [b + i a : b − i a]` turns it into
coordinatewise multiplication (`cayley_mul`), and the q-involution `(a, b) ↦ (−a, b)` (the formal
inverse) swaps the two homogeneous coordinates (`cayley_bar`). No division is used.

## The lift to `O_q(SU(2))` (Woronowicz generators `α, β, γ, δ`)

On the diagonal torus `β, γ ↦ 0` the Cayley coordinates are `u = α`, `v = δ`, and the coproduct
`Δα = α ⊗ α + β ⊗ γ`, `Δδ = γ ⊗ β + δ ⊗ δ` (matrix corepresentation) is multiplicative modulo
the off-diagonal ideal `⟨β, γ⟩ ⊗ ⟨β, γ⟩`. With `X = α + δ = 2b`, `Y = α − δ = 2ia`:

* `circle_relation` — `X² − Y² = 4 + 2(q + q⁻¹) βγ`: the norm `b² + a² = 1` is deformed at the
  second stage of the `⟨β, γ⟩`-adic tower by `[2] βγ`;
* `cayley_commutator` — `XY − YX = −2(q − q⁻¹) βγ`: the two coordinates stop commuting at the same
  stage, by `h βγ`.

So the Cayley map respects the coproduct exactly on the torus and in the formal neighbourhood
modulo stage 2; at stage 2 the corrections are `[2]/2 = cosh λ` and `h/2 = sinh λ` times `βγ`.
Not formalised: the tensor coproduct itself (standard), and any Bring-side extension.
No measured value enters.
-/

namespace QOU.QuantumGroup.FormalProjectiveCayley

variable {R : Type*} [CommRing R]

/-- The arctan law on projective pairs `(a, b)`. -/
def mulC (p p' : R × R) : R × R := (p.1 * p'.2 + p'.1 * p.2, p.2 * p'.2 - p.1 * p'.1)

/-- Projective Cayley coordinates `[b + i a : b − i a]`. -/
def cayleyU (i : R) (p : R × R) : R := p.2 + i * p.1
def cayleyV (i : R) (p : R × R) : R := p.2 - i * p.1

theorem cayley_mul (i : R) (hi : i * i = -1) (p p' : R × R) :
    cayleyU i (mulC p p') = cayleyU i p * cayleyU i p' ∧
      cayleyV i (mulC p p') = cayleyV i p * cayleyV i p' := by
  constructor <;> simp only [cayleyU, cayleyV, mulC] <;> linear_combination (-(p.1 * p'.1)) * hi

/-- The q-involution (formal inverse) `(a, b) ↦ (−a, b)` swaps the two Cayley coordinates. -/
theorem cayley_bar (i : R) (p : R × R) :
    cayleyU i (-p.1, p.2) = cayleyV i p ∧ cayleyV i (-p.1, p.2) = cayleyU i p := by
  constructor <;> simp only [cayleyU, cayleyV] <;> ring

/-- The formal inverse is the inverse for the law: the product with the barred point lies on the
identity line `(0, norm)`. -/
theorem mul_bar (p : R × R) : mulC p (-p.1, p.2) = (0, p.2 * p.2 + p.1 * p.1) := by
  simp only [mulC, Prod.mk.injEq]; constructor <;> ring

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable (q : Rˣ)

theorem circle_relation :
    (α (R := R) q + δ q) * (α q + δ q) - (α q - δ q) * (α q - δ q) =
      (4 : OqSU2 R q) + ((2 : R) * ((q : R) + ((q⁻¹ : Rˣ) : R))) • (β q * γ q) := by
  have hL := rel_det_left (R := R) q
  have hR := rel_det_right (R := R) q
  have h1 : α (R := R) q * δ q = 1 + (q : R) • (β q * γ q) := by rw [← hL]; abel
  have h2 : δ (R := R) q * α q = 1 + (((q⁻¹ : Rˣ) : R)) • (β q * γ q) := by rw [← hR]; abel
  have e : (α (R := R) q + δ q) * (α q + δ q) - (α q - δ q) * (α q - δ q) =
      (α q * δ q + α q * δ q) + (δ q * α q + δ q * α q) := by
    simp only [add_mul, mul_add, sub_mul, mul_sub]; abel
  rw [e, h1, h2]
  have four : (4 : OqSU2 R q) = 1 + 1 + (1 + 1) := by norm_num
  rw [four, mul_add, add_smul, mul_smul, mul_smul, two_smul, two_smul]
  abel

/-- `XY − YX = −2 (q − q⁻¹) βγ`, written as minus twice `(q − q⁻¹) • βγ`. -/
theorem cayley_commutator :
    (α (R := R) q + δ q) * (α q - δ q) - (α q - δ q) * (α q + δ q) =
      -(((q : R) - ((q⁻¹ : Rˣ) : R)) • (β q * γ q) +
        ((q : R) - ((q⁻¹ : Rˣ) : R)) • (β q * γ q)) := by
  have hc := alpha_delta_sub_delta_alpha (R := R) q
  have e : (α (R := R) q + δ q) * (α q - δ q) - (α q - δ q) * (α q + δ q) =
      -((α q * δ q - δ q * α q) + (α q * δ q - δ q * α q)) := by
    simp only [add_mul, mul_add, sub_mul, mul_sub]; abel
  rw [e, hc]

end QOU.QuantumGroup.FormalProjectiveCayley
