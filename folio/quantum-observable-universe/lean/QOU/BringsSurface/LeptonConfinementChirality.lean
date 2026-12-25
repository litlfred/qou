/-
Copyright (c) 2026 litlfred. All rights reserved.

# The (2,1) character of the lepton ladder and of its mirrors

The two-dimensional block of the Hecke algebra `H₃(q)` is realised by

    σ₀ ↦ [[q, 1], [0, -q⁻¹]],     σ₁ ↦ [[-q⁻¹, 0], [1, q]].

This file proves, over any field with `q ≠ 0`:

1. the matrices satisfy the Hecke relation `(σ - q)(σ + q⁻¹) = 0` and the braid
   relation `σ₀σ₁σ₀ = σ₁σ₀σ₁`, and the stated inverses are inverses;
2. a **mirror law** for every word: replacing each letter by its inverse gives
   `χ(w̄)(q) = (-1)^{|w|} · χ(w)(-q⁻¹)`, where `χ` is the trace of the block;
3. the exact values of `χ` on the ruled lepton words and their mirrors:
   `χ(e) = 0`, `χ(μ) = -χ(μ̄)`, `χ(τ) = -χ(τ̄)`, as explicit Laurent polynomials;
4. over an ordered ring with `1 < q`: `χ(μ) < 0 < χ(μ̄)` and `χ(τ) < 0 < χ(τ̄)`.

The words are the ruled `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀⁶σ₁⁻¹` (owner rulings
2026-11-29, 2026-12-04). So the condition `χ ≥ 0` keeps exactly one chirality of
each of `μ` and `τ`, the same one for both: the mirror of the ruled word. It
holds with equality on `e`. The numerical anchor `q₀` plays no role: item 4 holds for every
`q > 1`. Nothing here assumes or tests an identification with physical leptons.

Words use the convention of `LinkAnnulusGenerationIndex`: letters `±1`, `±2`
stand for `σ₀^{±1}`, `σ₁^{±1}`.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

namespace QOU.BringsSurface.LeptonConfinementChirality

/-! Ring-first: everything is stated over a commutative ring `R`, with the deformation
parameter a unit `q : Rˣ` (so `q⁻¹` is the unit inverse, never a field division).
Characters are stated with the denominator `q⁵` cleared. -/

/-- A 2×2 array, kept as four entries so that identities close by `ring`. -/
@[ext] structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

variable {R : Type*} [CommRing R]

namespace M2

def mul (m n : M2 R) : M2 R :=
  ⟨m.a * n.a + m.b * n.c, m.a * n.b + m.b * n.d,
   m.c * n.a + m.d * n.c, m.c * n.b + m.d * n.d⟩

def one : M2 R := ⟨1, 0, 0, 1⟩

def smul (s : R) (m : M2 R) : M2 R := ⟨s * m.a, s * m.b, s * m.c, s * m.d⟩

/-- Conjugation by `diag(1, -1)`. -/
def conjD (m : M2 R) : M2 R := ⟨m.a, -m.b, -m.c, m.d⟩

def tr (m : M2 R) : R := m.a + m.d

theorem conjD_mul (m n : M2 R) : conjD (mul m n) = mul (conjD m) (conjD n) := by
  ext <;> simp [conjD, mul] <;> ring

theorem smul_mul_smul (s t : R) (m n : M2 R) :
    mul (smul s m) (smul t n) = smul (s * t) (mul m n) := by
  ext <;> simp [smul, mul] <;> ring

theorem tr_conjD (m : M2 R) : tr (conjD m) = tr m := rfl

theorem tr_smul (s : R) (m : M2 R) : tr (smul s m) = s * tr m := by
  simp [tr, smul]; ring

end M2

open M2

/-- The images of `σ₀`, `σ₁` and their inverses in the two-dimensional block. -/
def s0 (q : Rˣ) : M2 R := ⟨q, 1, 0, -(↑q⁻¹ : R)⟩
def s0i (q : Rˣ) : M2 R := ⟨(↑q⁻¹ : R), 1, 0, -(q : R)⟩
def s1 (q : Rˣ) : M2 R := ⟨-(↑q⁻¹ : R), 0, 1, q⟩
def s1i (q : Rˣ) : M2 R := ⟨-(q : R), 0, 1, (↑q⁻¹ : R)⟩

section Relations

variable (q : Rˣ)

theorem s0_mul_s0i : mul (s0 q) (s0i q) = (one : M2 R) := by
  ext <;> simp [mul, s0, s0i, one]

theorem s1_mul_s1i : mul (s1 q) (s1i q) = (one : M2 R) := by
  ext <;> simp [mul, s1, s1i, one]

/-- Hecke relation `σ² = (q - q⁻¹)σ + 1`, for `σ₀`. -/
theorem s0_hecke :
    mul (s0 q) (s0 q) = (⟨((q : R) - ↑q⁻¹) * q + 1, ((q : R) - ↑q⁻¹), 0,
      ((q : R) - ↑q⁻¹) * (-(↑q⁻¹ : R)) + 1⟩ : M2 R) := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  ext <;> simp [mul, s0] <;> grind

/-- Hecke relation `σ² = (q - q⁻¹)σ + 1`, for `σ₁`. -/
theorem s1_hecke :
    mul (s1 q) (s1 q) = (⟨((q : R) - ↑q⁻¹) * (-(↑q⁻¹ : R)) + 1, 0, ((q : R) - ↑q⁻¹),
      ((q : R) - ↑q⁻¹) * q + 1⟩ : M2 R) := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  ext <;> simp [mul, s1] <;> grind

end Relations

theorem braid (q : Rˣ) :
    mul (mul (s0 q) (s1 q)) (s0 q) = (mul (mul (s1 q) (s0 q)) (s1 q) : M2 R) := by
  ext <;> simp [mul, s0, s1]

/-- A braid word: `1, -1, 2, -2` for `σ₀, σ₀⁻¹, σ₁, σ₁⁻¹`. -/
abbrev Word := List Int

def gen (q : Rˣ) : Int → M2 R
  | 1 => s0 q
  | -1 => s0i q
  | 2 => s1 q
  | -2 => s1i q
  | _ => one

def eval (q : Rˣ) : Word → M2 R
  | [] => one
  | g :: w => mul (gen q g) (eval q w)

/-- The (2,1) character: trace of the two-dimensional block. -/
def chi (q : Rˣ) (w : Word) : R := tr (eval q w)

def mirror (w : Word) : Word := w.map (fun g => -g)

def IsLetter (g : Int) : Prop := g = 1 ∨ g = -1 ∨ g = 2 ∨ g = -2

theorem gen_neg (q : Rˣ) (g : Int) (hg : IsLetter g) :
    gen q (-g) = smul (-1) (conjD (gen (-q⁻¹) g) : M2 R) := by
  rcases hg with rfl | rfl | rfl | rfl <;>
    (ext <;> simp [gen, s0, s0i, s1, s1i, smul, conjD])

theorem eval_mirror (q : Rˣ) (w : Word) (hw : ∀ g ∈ w, IsLetter g) :
    eval q (mirror w) = smul ((-1) ^ w.length) (conjD (eval (-q⁻¹) w) : M2 R) := by
  induction w with
  | nil => ext <;> simp [eval, mirror, smul, conjD, one]
  | cons g w ih =>
    have hg : IsLetter g := hw g (by simp)
    have hw' : ∀ x ∈ w, IsLetter x := fun x hx => hw x (by simp [hx])
    have ih' := ih hw'
    simp only [mirror, List.map_cons] at ih' ⊢
    rw [eval, ih', gen_neg q g hg, smul_mul_smul, eval, conjD_mul]
    congr 1
    simp [pow_succ]

/-- **Mirror law.** For every word in the four letters,
`χ(w̄)(q) = (-1)^{|w|} χ(w)(-q⁻¹)`. -/
theorem chi_mirror (q : Rˣ) (w : Word) (hw : ∀ g ∈ w, IsLetter g) :
    chi q (mirror w) = (-1) ^ w.length * (chi (-q⁻¹) w : R) := by
  rw [chi, eval_mirror q w hw, tr_smul, tr_conjD, chi]

/-! ## The ruled lepton words -/

def wordE : Word := [1, 2, 1]
def wordMu : Word := [1, 1, 1, 1, -2]
def wordTau : Word := [1, 1, 1, 1, 1, 1, -2]

theorem chi_e (q : Rˣ) : (chi q wordE : R) = 0 := by
  simp [chi, eval, wordE, gen, mul, s0, s1, one, tr]

/-- `q⁵ χ_μ(q) = -(q¹⁰ - q⁸ + q⁶ - q⁴ + q² - 1)`. -/
theorem chi_mu (q : Rˣ) :
    (q : R) ^ 5 * chi q wordMu = -((q : R) ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [chi, eval, wordMu, gen, mul, s0, s1i, one, tr]; grind

theorem chi_muBar (q : Rˣ) :
    (q : R) ^ 5 * chi q (mirror wordMu) = (q : R) ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [chi, eval, mirror, wordMu, gen, mul, s0i, s1, one, tr]; grind

/-- `q⁷ χ_τ(q) = -(q¹⁴ - q¹² + q¹⁰ - q⁸ + q⁶ - q⁴ + q² - 1)`. -/
theorem chi_tau (q : Rˣ) :
    (q : R) ^ 7 * chi q wordTau =
      -((q : R) ^ 14 - q ^ 12 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [chi, eval, wordTau, gen, mul, s0, s1i, one, tr]; grind

theorem chi_tauBar (q : Rˣ) :
    (q : R) ^ 7 * chi q (mirror wordTau) =
      (q : R) ^ 14 - q ^ 12 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [chi, eval, mirror, wordTau, gen, mul, s0i, s1, one, tr]; grind

/-! ## Signs for `q > 1`, over an ordered commutative ring -/

section Signs

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `q¹⁰ - q⁸ + q⁶ - q⁴ + q² - 1 = (q² - 1)(q⁴ + q² + 1)(q⁴ - q² + 1)`, positive for `q > 1`. -/
theorem numMu_pos (q : F) (hq : 1 < q) : 0 < q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
  have h1 : 0 < q ^ 2 - 1 := by nlinarith
  have h2 : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  have h3 : 0 < q ^ 4 - q ^ 2 + 1 := by nlinarith [sq_nonneg (q ^ 2 - 1)]
  have : q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1
      = (q ^ 2 - 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - q ^ 2 + 1) := by ring
  rw [this]; positivity

/-- `q¹⁴ - q¹² + q¹⁰ - q⁸ + q⁶ - q⁴ + q² - 1 = (q² - 1)(q⁴ + 1)(q⁸ + 1)`, positive for `q > 1`. -/
theorem numTau_pos (q : F) (hq : 1 < q) :
    0 < q ^ 14 - q ^ 12 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
  have h1 : 0 < q ^ 2 - 1 := by nlinarith
  have : q ^ 14 - q ^ 12 + q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1
      = (q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 8 + 1) := by ring
  rw [this]; positivity

/-- **Confinement keeps one chirality of each.** For every unit `q > 1` of an ordered
commutative ring, the condition `χ ≥ 0` rejects the ruled `μ` and the ruled `τ` and keeps
both mirrors, and holds with equality on `e`. -/
theorem confinement_chirality (q : Fˣ) (hq : 1 < (q : F)) :
    chi q wordE = 0 ∧
    chi q wordMu < 0 ∧ 0 < chi q (mirror wordMu) ∧
    chi q wordTau < 0 ∧ 0 < chi q (mirror wordTau) := by
  have hq5 : 0 < (q : F) ^ 5 := by have : (0 : F) < q := by linarith
                                   positivity
  have hq7 : 0 < (q : F) ^ 7 := by have : (0 : F) < q := by linarith
                                   positivity
  refine ⟨chi_e q, ?_, ?_, ?_, ?_⟩
  · have := chi_mu q; have := numMu_pos (q : F) hq
    exact neg_of_mul_neg_right (by linarith) hq5.le
  · have := chi_muBar q; have := numMu_pos (q : F) hq
    exact pos_of_mul_pos_right (by linarith) hq5.le
  · have := chi_tau q; have := numTau_pos (q : F) hq
    exact neg_of_mul_neg_right (by linarith) hq7.le
  · have := chi_tauBar q; have := numTau_pos (q : F) hq
    exact pos_of_mul_pos_right (by linarith) hq7.le

end Signs

end QOU.BringsSurface.LeptonConfinementChirality
