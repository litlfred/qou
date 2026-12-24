/-
  q-difference connections and the q-oper condition
  (def:q-local-system, def:q-oper, issue #11010).

  A q-difference connection of rank n over a ring of functions K with a q-shift
  endomorphism σ (σ f (z) = f(qz)) is an invertible linear automorphism A ∈ GL_n(K);
  its flat sections are the s with σ s = A s. A gauge transformation g ∈ GL_n(K) acts
  by g • A = σ(g) A g⁻¹ and carries flat sections of A to flat sections of g • A.

  Stated for an arbitrary group G with an endomorphism σ (G = GL_n(K) and σ the
  entrywise q-shift is the example), so nothing here depends on q being real,
  on a choice of base field, or on n.

  The rank-two q-oper condition (Frenkel–Koroteev–Sage–Zeitlin): the line
  spanned by the first basis vector is not preserved, (A e₀)₁ ≠ 0. It is invariant
  under upper-triangular (Borel) gauge transformations.

  No `sorry`, no axioms beyond Mathlib's.
-/
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic

namespace QOU.QLanglands

section Gauge

variable {G : Type*} [Group G] (σ : G →* G)

/-- The q-difference gauge action `g • A = σ(g) * A * g⁻¹`. -/
def gauge (g A : G) : G := σ g * A * g⁻¹

theorem gauge_one (A : G) : gauge σ 1 A = A := by
  simp [gauge]

theorem gauge_mul (g h A : G) : gauge σ (g * h) A = gauge σ g (gauge σ h A) := by
  simp [gauge, map_mul, mul_assoc]

/-- The gauge action is a group action of `G` on connections. -/
def gaugeAction : MulAction G G where
  smul g A := gauge σ g A
  one_smul A := gauge_one σ A
  mul_smul g h A := gauge_mul σ g h A

/-- Gauge transformations carry flat sections to flat sections: if `σ s = A * s`
then `σ (g * s) = (g • A) * (g * s)`. -/
theorem flat_gauge {A s : G} (g : G) (hs : σ s = A * s) :
    σ (g * s) = gauge σ g A * (g * s) := by
  simp [gauge, map_mul, hs, mul_assoc]

/-- Two connections are gauge equivalent iff a fundamental solution of one is
carried to a fundamental solution of the other. -/
theorem gauge_eq_iff (g A B : G) : gauge σ g A = B ↔ σ g * A = B * g := by
  constructor
  · intro h; rw [← h]; simp [gauge]
  · intro h; simp [gauge, h]

end Gauge

section Oper

variable {K : Type*} [CommRing K]

/-- First standard basis vector of `Fin 2 → K`. -/
def e0Vec : Fin 2 → K
  | 0 => 1
  | 1 => 0

/-- Second standard basis vector of `Fin 2 → K`. -/
def e1Vec : Fin 2 → K
  | 0 => 0
  | 1 => 1

private theorem vec2_decomp (v : Fin 2 → K) :
    v = v 0 • (e0Vec : Fin 2 → K) + v 1 • (e1Vec : Fin 2 → K) := by
  ext i
  fin_cases i <;> simp [e0Vec, e1Vec]

/-- The rank-two q-oper condition: `A` does not preserve the line spanned by the
first basis vector `e0Vec`. -/
def IsQOper (A : Module.End K (Fin 2 → K)) : Prop := A e0Vec 1 ≠ 0

/-- The lower-left component of `g' * A * h` when `g'` and `h` preserve `K · e0Vec`
(upper-triangular endomorphisms). -/
theorem lowerLeft_borel (g' A h : Module.End K (Fin 2 → K))
    (hg : g' e0Vec 1 = 0) (hh : h e0Vec 1 = 0) :
    (g' * A * h) e0Vec 1 = g' e1Vec 1 * A e0Vec 1 * h e0Vec 0 := by
  have h_e0 : h e0Vec = h e0Vec 0 • (e0Vec : Fin 2 → K) := by
    conv_lhs => rw [vec2_decomp (h e0Vec)]
    rw [hh, zero_smul, add_zero]
  have hA : A (h e0Vec) =
      (h e0Vec 0 * A e0Vec 0) • (e0Vec : Fin 2 → K) +
        (h e0Vec 0 * A e0Vec 1) • (e1Vec : Fin 2 → K) := by
    conv_lhs => rw [h_e0, map_smul, vec2_decomp (A e0Vec)]
    rw [smul_add, smul_smul, smul_smul]
  simp only [Module.End.mul_apply, hA, map_add, map_smul, Pi.add_apply, Pi.smul_apply,
    smul_eq_mul, hg, mul_zero, zero_add]
  ring

/-- Borel gauge transformations preserve the q-oper condition: over a domain,
if `g'` and `h` preserve `K · e0Vec` with nonzero diagonal eigenvalues `g' e1Vec 1`
and `h e0Vec 0` (for a gauge transformation, `g' = σ g` and `h = g⁻¹`), then `A` is a
q-oper iff `g' * A * h` is. -/
theorem isQOper_borel_iff [IsDomain K] (g' A h : Module.End K (Fin 2 → K))
    (hg : g' e0Vec 1 = 0) (hh : h e0Vec 1 = 0)
    (hg1 : g' e1Vec 1 ≠ 0) (hh0 : h e0Vec 0 ≠ 0) :
    IsQOper (g' * A * h) ↔ IsQOper A := by
  unfold IsQOper
  rw [lowerLeft_borel g' A h hg hh]
  constructor
  · intro H h0; exact H (by simp [h0])
  · intro H; exact mul_ne_zero (mul_ne_zero hg1 H) hh0

end Oper

end QOU.QLanglands
