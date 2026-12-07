/-
  q-difference connections and the q-oper condition
  (def:q-local-system, def:q-oper, issue #11010).

  A q-difference connection of rank n over a ring of functions K with a q-shift
  endomorphism σ (σ f (z) = f(qz)) is an invertible matrix A ∈ GL_n(K); its flat
  sections are the s with σ s = A s. A gauge transformation g ∈ GL_n(K) acts by
  g • A = σ(g) A g⁻¹ and carries flat sections of A to flat sections of g • A.

  Stated for an arbitrary group G with an endomorphism σ (G = GL_n(K) and σ the
  entrywise q-shift is the example), so nothing here depends on q being real,
  on a choice of base field, or on n.

  The rank-two q-oper condition (Frenkel–Koroteev–Sage–Zeitlin): the line
  spanned by the first basis vector is not preserved, A₁₀ ≠ 0. It is invariant
  under upper-triangular (Borel) gauge transformations.

  No `sorry`, no axioms beyond Mathlib's.
-/
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring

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

open Matrix

variable {K : Type*} [CommRing K]

/-- The rank-two q-oper condition: `A` does not preserve the line spanned by the
first basis vector. -/
def IsQOper (A : Matrix (Fin 2) (Fin 2) K) : Prop := A 1 0 ≠ 0

/-- The lower-left entry of `g' * A * h` when `g'` and `h` are upper-triangular. -/
theorem lowerLeft_borel (g' A h : Matrix (Fin 2) (Fin 2) K)
    (hg : g' 1 0 = 0) (hh : h 1 0 = 0) :
    (g' * A * h) 1 0 = g' 1 1 * A 1 0 * h 0 0 := by
  simp [Matrix.mul_apply, Fin.sum_univ_two, hg, hh]

/-- Borel gauge transformations preserve the q-oper condition: over a domain,
if `g'` and `h` are upper-triangular with nonzero diagonal entries `g' 1 1` and
`h 0 0` (for a gauge transformation, `g' = σ g` and `h = g⁻¹`), then `A` is a
q-oper iff `g' * A * h` is. -/
theorem isQOper_borel_iff [IsDomain K] (g' A h : Matrix (Fin 2) (Fin 2) K)
    (hg : g' 1 0 = 0) (hh : h 1 0 = 0) (hg1 : g' 1 1 ≠ 0) (hh0 : h 0 0 ≠ 0) :
    IsQOper (g' * A * h) ↔ IsQOper A := by
  unfold IsQOper
  rw [lowerLeft_borel g' A h hg hh]
  constructor
  · intro H h0; exact H (by simp [h0])
  · intro H; exact mul_ne_zero (mul_ne_zero hg1 H) hh0

end Oper

end QOU.QLanglands
