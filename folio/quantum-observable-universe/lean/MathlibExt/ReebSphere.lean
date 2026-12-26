import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Tactic.LinearCombination

/-!
# Contact forms on the 3-sphere with a prescribed return map
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate
open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

/-- The ambient space `ℂ² = ℝ⁴`. -/
abbrev E := ℂ × ℂ

/-- The unit sphere of `ℂ²`. -/
def sphere : Set E := {p | normSq p.1 + normSq p.2 = 1}

/-- `v` is tangent at `p` to the sphere centred at `0` through `p`. -/
def Tangent (p v : E) : Prop := (conj p.1 * v.1).re + (conj p.2 * v.2).re = 0

/-- The exterior derivative of the 1-form `α`. -/
def dForm (α : E → E →L[ℝ] ℝ) (p u v : E) : ℝ := fderiv ℝ α p u v - fderiv ℝ α p v u

/-- `α` restricts to a contact form on the unit sphere: `dα` is nondegenerate on the kernel of `α` in each
tangent space, and `α` does not vanish there. In dimension 3 this says `α ∧ dα ≠ 0`. -/
def IsContact (α : E → E →L[ℝ] ℝ) : Prop :=
  ∀ p ∈ sphere, (∃ v, Tangent p v ∧ α p v ≠ 0) ∧
    ∀ u, Tangent p u → α p u = 0 → (∀ v, Tangent p v → α p v = 0 → dForm α p u v = 0) → u = 0

/-- `R` is the Reeb field of `α` on the unit sphere. -/
def IsReeb (α : E → E →L[ℝ] ℝ) (R : E → E) : Prop :=
  ∀ p ∈ sphere, Tangent p (R p) ∧ α p (R p) = 1 ∧ ∀ v, Tangent p v → dForm α p (R p) v = 0

/-- `v ↦ Im (conj a * v)`. -/
def imMul (a : ℂ) : ℂ →L[ℝ] ℝ := imCLM.comp ((ContinuousLinearMap.mul ℝ ℂ) (conj a))

@[simp] theorem imMul_apply (a v : ℂ) : imMul a v = (conj a * v).im := rfl

/-- `a ↦ imMul a`, as a linear map. -/
def imMulL : ℂ →L[ℝ] ℂ →L[ℝ] ℝ :=
  ((ContinuousLinearMap.compL ℝ ℂ ℂ ℝ) imCLM).comp ((ContinuousLinearMap.mul ℝ ℂ).comp
    (conjCLE : ℂ →L[ℝ] ℂ))

@[simp] theorem imMulL_apply (a v : ℂ) : imMulL a v = (conj a * v).im := rfl

/-- The standard form `x₁dy₁ - y₁dx₁` on the first factor. -/
def form₁ : E →L[ℝ] E →L[ℝ] ℝ :=
  ((ContinuousLinearMap.compL ℝ E ℂ ℝ).flip (ContinuousLinearMap.fst ℝ ℂ ℂ)).comp
    (imMulL.comp (ContinuousLinearMap.fst ℝ ℂ ℂ))

/-- The standard form `x₂dy₂ - y₂dx₂` on the second factor. -/
def form₂ : E →L[ℝ] E →L[ℝ] ℝ :=
  ((ContinuousLinearMap.compL ℝ E ℂ ℝ).flip (ContinuousLinearMap.snd ℝ ℂ ℂ)).comp
    (imMulL.comp (ContinuousLinearMap.snd ℝ ℂ ℂ))

@[simp] theorem form₁_apply (p v : E) : form₁ p v = (conj p.1 * v.1).im := rfl
@[simp] theorem form₂_apply (p v : E) : form₂ p v = (conj p.2 * v.2).im := rfl

/-- The perturbed form `x₁dy₁ - y₁dx₁ + (1 + m)(x₂dy₂ - y₂dx₂)`. -/
def form (m : E → ℝ) (p : E) : E →L[ℝ] ℝ := form₁ p + form₂ p + m p • form₂ p

theorem form_apply (m : E → ℝ) (p v : E) :
    form m p v = (conj p.1 * v.1).im + (conj p.2 * v.2).im + m p * (conj p.2 * v.2).im := rfl

theorem dForm_form {m : E → ℝ} {p : E} {m' : E →L[ℝ] ℝ} (hm : HasFDerivAt m m' p) (u v : E) :
    dForm (form m) p u v = 2 * (conj u.1 * v.1).im + 2 * (conj u.2 * v.2).im +
      (m' u * (conj p.2 * v.2).im - m' v * (conj p.2 * u.2).im) + 2 * m p * (conj u.2 * v.2).im := by
  have h : HasFDerivAt (form m) (form₁ + form₂ + (m p • form₂ + m'.smulRight (form₂ p))) p :=
    ((form₁.hasFDerivAt).add (form₂.hasFDerivAt)).add (hm.smul form₂.hasFDerivAt)
  unfold dForm
  rw [h.fderiv]
  have a : ∀ a b : ℂ, (conj b * a).im = -(conj a * b).im := fun a b => by
    simp [Complex.mul_im]; ring
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.smulRight_apply, form₁_apply, form₂_apply, smul_eq_mul]
  rw [a u.1 v.1, a u.2 v.2]
  ring

theorem contDiff_form {m : E → ℝ} (hm : ContDiff ℝ ∞ m) : ContDiff ℝ ∞ (form m) := by
  unfold form
  exact ((form₁.contDiff).add form₂.contDiff).add (hm.smul form₂.contDiff)

/-! ### The chart `(θ, Z) ↦ (Z e, s e)`, `e = exp(iθ)` -/

/-- Tangent vectors in the chart: a tangent vector at `(Z e, s e)` is `((a + iZτ) e, (σ + isτ) e)`. -/
theorem exists_coords {e : ℂ} (he : normSq e = 1) (Z : ℂ) {s : ℝ} (hs : s ≠ 0) (u : E) :
    ∃ (a : ℂ) (τ σ : ℝ), u = ((a + I * Z * τ) * e, (σ + I * s * τ) * e) := by
  have h : conj e * e = 1 := by rw [mul_comm, mul_conj, he]; simp
  set w := u.2 * conj e with hw
  refine ⟨u.1 * conj e - I * Z * (w.im / s : ℝ), w.im / s, w.re, Prod.ext ?_ ?_⟩
  · simp only; linear_combination (-u.1) * h
  · have : (w.re : ℂ) + I * s * (w.im / s : ℝ) = w := by
      have hs' : (s : ℂ) ≠ 0 := by exact_mod_cast hs
      push_cast
      rw [show I * s * (w.im / s) = w.im * I by rw [mul_assoc, mul_div_cancel₀ _ hs', mul_comm]]
      exact re_add_im w
    simp only [this]
    rw [hw]; linear_combination (-u.2) * h

section Coords

variable {e Z a b : ℂ} {s τ σ τ' σ' : ℝ}

/-- `Re` and `Im` of `conj (x e) * (y e)` do not depend on the unit vector `e`. -/
theorem conj_mul_unit (he : normSq e = 1) (x y : ℂ) : conj (x * e) * (y * e) = conj x * y := by
  have h : conj e * e = 1 := by rw [mul_comm, mul_conj, he]; simp
  rw [map_mul]; linear_combination (conj x * y) * h

theorem tangent_coords (he : normSq e = 1) :
    Tangent (Z * e, s * e) ((a + I * Z * τ) * e, (σ + I * s * τ) * e) ↔
      (conj Z * a).re + s * σ = 0 := by
  simp only [Tangent, conj_mul_unit he]
  simp only [mul_re, mul_im, add_re, add_im, conj_re, conj_im, ofReal_re, ofReal_im, I_re, I_im]
  constructor <;> intro h <;> linarith

theorem std_coords (he : normSq e = 1) (h : (conj Z * a).re + s * σ = 0)
    (h' : (conj Z * b).re + s * σ' = 0) :
    (conj ((a + I * Z * τ) * e) * ((b + I * Z * τ') * e)).im +
      (conj ((σ + I * s * τ) * e) * ((σ' + I * s * τ') * e)).im = (conj a * b).im := by
  rw [conj_mul_unit he, conj_mul_unit he]
  simp only [mul_re, mul_im, add_re, add_im, conj_re, conj_im, ofReal_re, ofReal_im, I_re, I_im]
    at h h' ⊢
  linear_combination τ' * h - τ * h'

end Coords

end MathlibExt.ReebSphere
