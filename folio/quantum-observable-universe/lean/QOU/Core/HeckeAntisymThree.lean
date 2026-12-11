import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic

/-!
# Degree-3 Woronowicz wedge: the Hecke (anti)symmetriser on three strands

Extends `QOU.Core.WoronowiczHeckeWedge` (degree 2) to degree 3, as in the Nichols–Woronowicz
picture (Woronowicz 1989; Bazlov, Adv. Math. 2006, arXiv:math/0409206): `Ω³` is the image of
the braided antisymmetriser on `Ω¹ ⊗ Ω¹ ⊗ Ω¹`.

Let `s₁, s₂` in an `R`-algebra `E` satisfy the Hecke relation `sᵢ² = h sᵢ + 1` and the braid
relation `s₁s₂s₁ = s₂s₁s₂`, and let `λ` be **either** root of `t² = h t + 1`
(`λ = −q⁻¹` gives the antisymmetriser, `λ = q` the symmetriser, for `h = q − q⁻¹`).  Put

  `X = ∑_{w ∈ S₃} λ^{ℓ(w)} T_w = (1 + λ s₁)(1 + λ s₂ + λ² s₂ s₁)`.

Then, over any commutative ring (no field, no ordering):

* `left_eigen₁`, `left_eigen₂`, `right_eigen₁`, `right_eigen₂`: `sᵢ X = X sᵢ = λ X`
  (swapping two forms costs `λ`);
* `sq`: `X² = (1 + λ²)(1 + λ² + λ⁴) X`, i.e. `X² = [2]_{λ²}[3]_{λ²} X`, so `X` is a projector
  up to the `λ²`-factorial `[3]!`, the braided factorial of Majid's braided binomial theorem.

No `sorry`; no empirical input.
-/

namespace QOU.Core.HeckeAntisymThree

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
variable (s₁ s₂ : E) (h l : R)

/-- `X = (1 + λ s₁)(1 + λ s₂ + λ² s₂ s₁)`. -/
def X : E := (1 + l • s₁) * (1 + l • s₂ + (l * l) • (s₂ * s₁))

variable {s₁ s₂ h l}

/-- The degree-2 step: `s (1 + λ s) = λ (1 + λ s)` and `(1 + λ s) s = λ (1 + λ s)`. -/
lemma eig2 {s : E} (hs : s * s = h • s + 1) (hl : l * l = h * l + 1) :
    s * (1 + l • s) = l • (1 + l • s) ∧ (1 + l • s) * s = l • (1 + l • s) := by
  constructor
  · rw [mul_add, mul_one, mul_smul_comm, hs]
    linear_combination (norm := module) -(hl • s)
  · rw [add_mul, one_mul, smul_mul_assoc, hs]
    linear_combination (norm := module) -(hl • s)

omit [Ring E] [Algebra R E] in
/-- `λ = −q⁻¹` is a root of `t² = (q − q⁻¹) t + 1` (antisymmetriser), for a unit `q`. -/
lemma antisym_root (q : Rˣ) :
    (-(↑q⁻¹ : R)) * (-(↑q⁻¹ : R)) = ((q : R) - ↑q⁻¹) * (-(↑q⁻¹ : R)) + 1 := by
  have := q.mul_inv
  linear_combination this

omit [Ring E] [Algebra R E] in
/-- `λ = q` is the other root (symmetriser). -/
lemma sym_root (q : Rˣ) : (q : R) * q = ((q : R) - ↑q⁻¹) * q + 1 := by
  have := q.mul_inv
  linear_combination this

variable (hs₁ : s₁ * s₁ = h • s₁ + 1) (hs₂ : s₂ * s₂ = h • s₂ + 1)
  (hb : s₁ * s₂ * s₁ = s₂ * s₁ * s₂) (hl : l * l = h * l + 1)
include hb

/-- The three coset factorisations of `X` (the last three use the braid relation). -/
lemma X_alt : X s₁ s₂ l = (1 + l • s₂) * (1 + l • s₁ + (l * l) • (s₁ * s₂)) := by
  have hb' : s₁ * (s₂ * s₁) = s₂ * (s₁ * s₂) := by rw [← mul_assoc, hb, mul_assoc]
  unfold X
  simp only [mul_add, add_mul, one_mul, mul_one, smul_mul_assoc, mul_smul_comm,
    ← mul_assoc]
  simp only [mul_assoc, hb']
  module

omit hb in
lemma X_right₁ : X s₁ s₂ l = (1 + l • s₂ + (l * l) • (s₁ * s₂)) * (1 + l • s₁) := by
  unfold X
  simp only [mul_add, add_mul, one_mul, mul_one, smul_mul_assoc, mul_smul_comm,
    mul_assoc]
  module

lemma X_right₂ : X s₁ s₂ l = (1 + l • s₁ + (l * l) • (s₂ * s₁)) * (1 + l • s₂) := by
  have hb' : s₁ * (s₂ * s₁) = s₂ * (s₁ * s₂) := by rw [← mul_assoc, hb, mul_assoc]
  unfold X
  simp only [mul_add, add_mul, one_mul, mul_one, smul_mul_assoc, mul_smul_comm,
    mul_assoc, hb']
  module

include hs₁ hl in
omit hb in
theorem left_eigen₁ : s₁ * X s₁ s₂ l = l • X s₁ s₂ l := by
  unfold X; rw [← mul_assoc, (eig2 hs₁ hl).1, smul_mul_assoc]

include hs₂ hl in
theorem left_eigen₂ : s₂ * X s₁ s₂ l = l • X s₁ s₂ l := by
  rw [X_alt hb, ← mul_assoc, (eig2 hs₂ hl).1, smul_mul_assoc]

include hs₁ hl in
omit hb in
theorem right_eigen₁ : X s₁ s₂ l * s₁ = l • X s₁ s₂ l := by
  rw [X_right₁, mul_assoc, (eig2 hs₁ hl).2, mul_smul_comm]

include hs₂ hl in
theorem right_eigen₂ : X s₁ s₂ l * s₂ = l • X s₁ s₂ l := by
  rw [X_right₂ hb, mul_assoc, (eig2 hs₂ hl).2, mul_smul_comm]

include hs₁ hs₂ hl in
/-- **`X² = (1 + λ²)(1 + λ² + λ⁴) X`** — a projector up to the braided factorial. -/
theorem sq : X s₁ s₂ l * X s₁ s₂ l = ((1 + l ^ 2) * (1 + l ^ 2 + l ^ 4)) • X s₁ s₂ l := by
  have e1 := right_eigen₁ (s₂ := s₂) hs₁ hl
  have e2 := right_eigen₂ hs₂ hb hl
  have e21 : X s₁ s₂ l * (s₂ * s₁) = (l * l) • X s₁ s₂ l := by
    rw [← mul_assoc, e2, smul_mul_assoc, e1, smul_smul]
  have hsplit : X s₁ s₂ l * X s₁ s₂ l = X s₁ s₂ l * (1 + l • s₁) *
      (1 + l • s₂ + (l * l) • (s₂ * s₁)) := by
    conv_lhs => arg 2; unfold X
    rw [← mul_assoc]
  have hA : X s₁ s₂ l * (1 + l • s₁) = (1 + l * l) • X s₁ s₂ l := by
    rw [mul_add, mul_one, mul_smul_comm, e1, smul_smul]; module
  have hB : X s₁ s₂ l * (1 + l • s₂ + (l * l) • (s₂ * s₁)) =
      (1 + l * l + l * l * (l * l)) • X s₁ s₂ l := by
    rw [mul_add, mul_add, mul_one, mul_smul_comm, mul_smul_comm, e2, e21, smul_smul, smul_smul]
    module
  rw [hsplit, hA, smul_mul_assoc, hB, smul_smul]
  congr 1; ring

end QOU.Core.HeckeAntisymThree
