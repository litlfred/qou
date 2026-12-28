import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination

/-!
# The volume form on the space of passages

One exchange has two outcomes, `1` (nothing happens) and `σ`. The outcomes `a₀ + a₁ σ` form a free
module of rank two, with the volume form `vol a b = a₀ b₁ - a₁ b₀`. One passage of a pair is an
element of the tensor square: a `2 × 2` matrix `M`, where `M i j` is the weight of `σ₀ ^ i σ₁ ^ j`.

* `vol_flip`: `1 ∧ σ⁻¹ = 1 ∧ σ`. The volume form does not depend on writing the exchange as `σ`
  or as `σ⁻¹`, although the weight of `1` does.
* `det_step_add_step`: the determinant of a sum of two ordered steps is the product of the two
  volumes, and `exists_two_steps`: every passage is a sum of two steps.
* `isStep_iff`: a passage with weight `1` on "nothing happens" is a single ordered step exactly
  when its determinant is zero.
* `form`: the volume form of the projective space of passages. `form_congr`: every pair of
  unimodular changes of outcome preserves it, once divided by `det ^ 2`; `form_smul_add`: it
  depends only on the point of projective space; `form_chart`: on the chart where nothing has
  weight `1` it is `dx ∧ dy ∧ dz`.

-- Ref: [leitner2026] def:photon, prop:photon-volume-form
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonVolume

open Matrix

variable {R : Type*} [CommRing R]

/-- The volume form on the outcomes of one exchange. -/
def vol (a b : Fin 2 → R) : R := a 0 * b 1 - a 1 * b 0

/-- The coordinates of the outcome `a₀ + a₁ σ` in the basis `1, σ⁻¹`, where `σ = σ⁻¹ + h`. -/
def flip (h : R) (a : Fin 2 → R) : Fin 2 → R := ![a 0 + h * a 1, a 1]

/-- The volume form is the same in the basis `1, σ` and in the basis `1, σ⁻¹`. -/
theorem vol_flip (h : R) (a b : Fin 2 → R) : vol (flip h a) (flip h b) = vol a b := by
  simp [vol, flip]; ring

/-- `flip` is the change of basis: it names the same element of any algebra. -/
theorem flip_eval {A : Type*} [Ring A] [Algebra R A] (h : R) (s t : A) (hs : s = t + h • 1)
    (a : Fin 2 → R) :
    a 0 • (1 : A) + a 1 • s = flip h a 0 • (1 : A) + flip h a 1 • t := by
  simp [flip, hs, add_smul, smul_smul, mul_comm h (a 1)]; abel

/-- The matrix of `flip`. -/
def flipMatrix (h : R) : Matrix (Fin 2) (Fin 2) R := !![1, h; 0, 1]

theorem flip_eq (h : R) (a : Fin 2 → R) : flip h a = flipMatrix h *ᵥ a := by
  ext i; fin_cases i <;> simp [flip, flipMatrix, mulVec, dotProduct, Fin.sum_univ_two]

@[simp] theorem det_flipMatrix (h : R) : (flipMatrix h).det = 1 := by
  simp [flipMatrix, det_fin_two]

/-- One ordered step: outcome `a` at the first exchange, then outcome `b` at the second. -/
def step (a b : Fin 2 → R) : Matrix (Fin 2) (Fin 2) R := vecMulVec a b

theorem det_step (a b : Fin 2 → R) : (step a b).det = 0 := by
  simp [step, det_fin_two, vecMulVec_apply]; ring

/-- **The determinant of two steps is the product of their volumes.** -/
theorem det_step_add_step (a a' b b' : Fin 2 → R) :
    (step a b + step a' b').det = vol a a' * vol b b' := by
  simp [step, vol, det_fin_two, vecMulVec_apply]; ring

/-- Every passage is a sum of two steps. -/
theorem exists_two_steps (M : Matrix (Fin 2) (Fin 2) R) :
    ∃ a a' b b' : Fin 2 → R, M = step a b + step a' b' :=
  ⟨![1, 0], ![0, 1], M 0, M 1, by
    ext i j; fin_cases i <;> simp [step]⟩

/-- **A passage in which nothing has weight `1` is one ordered step iff its determinant is `0`.** -/
theorem isStep_iff (M : Matrix (Fin 2) (Fin 2) R) (h0 : M 0 0 = 1) :
    (∃ a b, M = step a b) ↔ M.det = 0 := by
  constructor
  · rintro ⟨a, b, rfl⟩; exact det_step a b
  · intro hd
    rw [det_fin_two, h0] at hd
    refine ⟨![1, M 1 0], ![1, M 0 1], ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [step, vecMulVec_apply, h0]
    linear_combination hd

/-- The photon with colour weights `φ₀, φ₁, φ₀₁`: the matrix of
`1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹`, where `σ₁⁻¹ = σ₁ - h`. -/
def photon (h φ₀ φ₁ φ₀₁ : R) : Matrix (Fin 2) (Fin 2) R := !![1, φ₁; φ₀ - h * φ₀₁, φ₀₁]

/-- The determinant of a photon in its colour weights. -/
theorem det_photon (h φ₀ φ₁ φ₀₁ : R) :
    (photon h φ₀ φ₁ φ₀₁).det = φ₀₁ - (φ₀ - h * φ₀₁) * φ₁ := by
  simp [photon, det_fin_two]; ring

/-- A photon is a single ordered step iff `φ₀₁ = (φ₀ - h φ₀₁) φ₁`. -/
theorem photon_isStep_iff (h φ₀ φ₁ φ₀₁ : R) :
    (∃ a b, photon h φ₀ φ₁ φ₀₁ = step a b) ↔ φ₀₁ = (φ₀ - h * φ₀₁) * φ₁ := by
  rw [isStep_iff _ (by simp [photon]), det_photon, sub_eq_zero]

/-- A passage with invertible weight `x₀` on "nothing happens" is a multiple of exactly one
photon: the colour weights are coordinates on that chart. -/
theorem existsUnique_photon (h : R) (M : Matrix (Fin 2) (Fin 2) R) (h0 : IsUnit (M 0 0)) :
    ∃! φ : R × R × R, M = M 0 0 • photon h φ.1 φ.2.1 φ.2.2 := by
  obtain ⟨u, hu⟩ := h0
  have e : M 0 0 * (↑u⁻¹ : R) = 1 := by rw [← hu]; exact u.mul_inv
  refine ⟨(↑u⁻¹ * (M 1 0 + h * M 1 1), ↑u⁻¹ * M 0 1, ↑u⁻¹ * M 1 1), ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [photon]
    · linear_combination (-(M 0 1)) * e
    · linear_combination (-(M 1 0)) * e
    · linear_combination (-(M 1 1)) * e
  · rintro ⟨x, y, z⟩ hM
    have h01 := congrFun (congrFun hM 0) 1
    have h10 := congrFun (congrFun hM 1) 0
    have h11 := congrFun (congrFun hM 1) 1
    simp [photon] at h01 h10 h11
    simp only [Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · linear_combination (-(↑u⁻¹ : R)) * h10 - h * (↑u⁻¹ : R) * h11 - x * e
    · linear_combination (-(↑u⁻¹ : R)) * h01 - y * e
    · linear_combination (-(↑u⁻¹ : R)) * h11 - z * e

/-- **The determinant does not depend on writing either exchange as `σ` or as `σ⁻¹`.** -/
theorem det_flip (h k : R) (M : Matrix (Fin 2) (Fin 2) R) :
    (flipMatrix h * M * (flipMatrix k)ᵀ).det = M.det := by
  rw [det_mul, det_mul, det_transpose, det_flipMatrix, det_flipMatrix, one_mul, mul_one]

/-- The two channels of an exchange, `σ = q` and `σ = -q⁻¹`: the matrix of channel values has
determinant `[2] ^ 2 det M`. -/
theorem det_channels (q qi : R) (M : Matrix (Fin 2) (Fin 2) R) :
    (!![1, q; 1, -qi] * M * (!![1, q; 1, -qi])ᵀ).det = (q + qi) ^ 2 * M.det := by
  rw [det_mul, det_mul, det_transpose, det_fin_two_of]; ring

/-- The four weights of a passage, in the order `1, σ₀, σ₁, σ₀σ₁`. -/
def flat (M : Matrix (Fin 2) (Fin 2) R) : Fin 4 → R := ![M 0 0, M 1 0, M 0 1, M 1 1]

/-- The degree-four form on the space of passages: at the passage `c` it takes the tangent
vectors `t₁, t₂, t₃` to the determinant with rows `c, t₁, t₂, t₃`. -/
def form (c t₁ t₂ t₃ : Matrix (Fin 2) (Fin 2) R) : R :=
  (Matrix.of ![flat c, flat t₁, flat t₂, flat t₃]).det

/-- The matrix of `M ↦ P M Qᵀ` on the four weights. -/
def both (P Q : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 4) (Fin 4) R :=
  !![P 0 0 * Q 0 0, P 1 0 * Q 0 0, P 0 0 * Q 1 0, P 1 0 * Q 1 0;
     P 0 1 * Q 0 0, P 1 1 * Q 0 0, P 0 1 * Q 1 0, P 1 1 * Q 1 0;
     P 0 0 * Q 0 1, P 1 0 * Q 0 1, P 0 0 * Q 1 1, P 1 0 * Q 1 1;
     P 0 1 * Q 0 1, P 1 1 * Q 0 1, P 0 1 * Q 1 1, P 1 1 * Q 1 1]

theorem det_both (P Q : Matrix (Fin 2) (Fin 2) R) :
    (both P Q).det = P.det ^ 2 * Q.det ^ 2 := by
  simp [both, det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring

theorem flat_mul (P Q M : Matrix (Fin 2) (Fin 2) R) :
    flat (P * M * Qᵀ) = flat M ᵥ* both P Q := by
  ext i
  fin_cases i <;>
    simp [flat, both, vecMul, dotProduct, mul_apply, Fin.sum_univ_succ] <;> ring

/-- A change of outcome `P` at the first exchange and `Q` at the second multiplies the form by
`det P ^ 2 det Q ^ 2`. -/
theorem form_congr (P Q c t₁ t₂ t₃ : Matrix (Fin 2) (Fin 2) R) :
    form (P * c * Qᵀ) (P * t₁ * Qᵀ) (P * t₂ * Qᵀ) (P * t₃ * Qᵀ)
      = P.det ^ 2 * Q.det ^ 2 * form c t₁ t₂ t₃ := by
  rw [form, form, ← det_both, mul_comm, ← det_mul]
  congr 1
  ext i j
  fin_cases i <;> simp [flat_mul, mul_apply, vecMul, dotProduct]

/-- The form is homogeneous of degree four, and does not see the part of a tangent vector along
`c`. With `det (l • c) ^ 2 = l ^ 4 det c ^ 2`, the quotient `form / det ^ 2` is a volume form on
the projective space of passages, away from the single steps. -/
theorem form_smul_add (l m₁ m₂ m₃ : R) (c t₁ t₂ t₃ : Matrix (Fin 2) (Fin 2) R) :
    form (l • c) (l • t₁ + m₁ • c) (l • t₂ + m₂ • c) (l • t₃ + m₃ • c)
      = l ^ 4 * form c t₁ t₂ t₃ := by
  simp [form, flat, det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring

theorem det_smul_sq (l : R) (c : Matrix (Fin 2) (Fin 2) R) :
    (l • c).det ^ 2 = l ^ 4 * c.det ^ 2 := by
  simp [det_fin_two]; ring

/-- **The volume form of the projective space of passages is natural.** Where `det c` has inverse
`d`, the value `d ^ 2 · form` is unchanged when either exchange is written with `σ⁻¹` in place of
`σ`. -/
theorem volume_flip (h k d : R) (c t₁ t₂ t₃ : Matrix (Fin 2) (Fin 2) R) (hd : c.det * d = 1) :
    (flipMatrix h * c * (flipMatrix k)ᵀ).det * d = 1 ∧
    d ^ 2 * form (flipMatrix h * c * (flipMatrix k)ᵀ) (flipMatrix h * t₁ * (flipMatrix k)ᵀ)
        (flipMatrix h * t₂ * (flipMatrix k)ᵀ) (flipMatrix h * t₃ * (flipMatrix k)ᵀ)
      = d ^ 2 * form c t₁ t₂ t₃ := by
  rw [det_flip, form_congr]; simp [hd]

/-- The derivative of the photon in the direction `(x, y, z)` of its colour weights. -/
def tangent (h x y z : R) : Matrix (Fin 2) (Fin 2) R := !![0, y; x - h * z, z]

/-- **On the chart of photons the form is `dφ₀ ∧ dφ₁ ∧ dφ₀₁`.** -/
theorem form_chart (h φ₀ φ₁ φ₀₁ : R) (x y z : Fin 3 → R) :
    form (photon h φ₀ φ₁ φ₀₁) (tangent h (x 0) (y 0) (z 0)) (tangent h (x 1) (y 1) (z 1))
        (tangent h (x 2) (y 2) (z 2))
      = (Matrix.of fun i => ![x i, y i, z i]).det := by
  simp [form, flat, photon, tangent, det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring

/-- Braid conjugation identifies photons with different weights: for the half twist
`D = s₀ s₁ s₀`, conjugation exchanges `φ₀` and `φ₁` when `φ₀₁ = 0`. -/
theorem half_twist {A : Type*} [Ring A] [Algebra R A] (s₀ s₁ : A)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (φ₀ φ₁ : R) :
    (s₀ * s₁ * s₀) * (1 + φ₀ • s₀ + φ₁ • s₁) = (1 + φ₁ • s₀ + φ₀ • s₁) * (s₀ * s₁ * s₀) := by
  have e₀ : (s₀ * s₁ * s₀) * s₀ = s₁ * (s₀ * s₁ * s₀) := by rw [hb]; simp only [mul_assoc] at hb ⊢; rw [← hb]
  have e₁ : (s₀ * s₁ * s₀) * s₁ = s₀ * (s₀ * s₁ * s₀) := by simp only [mul_assoc] at hb ⊢; rw [hb]
  simp only [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc, e₀, e₁]
  abel

end QOU.StandardModel.PhotonVolume
