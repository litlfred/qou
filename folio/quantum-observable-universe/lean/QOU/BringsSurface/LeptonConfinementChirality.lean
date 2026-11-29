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
4. over an ordered field with `1 < q`: `χ(μ) < 0 < χ(μ̄)` and `χ(τ̄) < 0 < χ(τ)`.

So the condition `χ ≥ 0` keeps exactly one chirality of each of `μ` and `τ`.
It keeps the ruled `τ` but the mirror of the ruled `μ`, and it holds with
equality on `e`. The numerical anchor `q₀` plays no role: item 4 holds for every
`q > 1`. Nothing here assumes or tests an identification with physical leptons.

Words use the convention of `LinkAnnulusGenerationIndex`: letters `±1`, `±2`
stand for `σ₀^{±1}`, `σ₁^{±1}`.
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

namespace QOU.BringsSurface.LeptonConfinementChirality

/-- A 2×2 matrix, kept as four entries so that identities close by `ring`. -/
@[ext] structure M2 (K : Type*) where
  a : K
  b : K
  c : K
  d : K

variable {K : Type*} [Field K]

namespace M2

def mul (m n : M2 K) : M2 K :=
  ⟨m.a * n.a + m.b * n.c, m.a * n.b + m.b * n.d,
   m.c * n.a + m.d * n.c, m.c * n.b + m.d * n.d⟩

def one : M2 K := ⟨1, 0, 0, 1⟩

def smul (s : K) (m : M2 K) : M2 K := ⟨s * m.a, s * m.b, s * m.c, s * m.d⟩

/-- Conjugation by `diag(1, -1)`. -/
def conjD (m : M2 K) : M2 K := ⟨m.a, -m.b, -m.c, m.d⟩

def tr (m : M2 K) : K := m.a + m.d

theorem conjD_mul (m n : M2 K) : conjD (mul m n) = mul (conjD m) (conjD n) := by
  ext <;> simp [conjD, mul] <;> ring

theorem smul_mul_smul (s t : K) (m n : M2 K) :
    mul (smul s m) (smul t n) = smul (s * t) (mul m n) := by
  ext <;> simp [smul, mul] <;> ring

theorem tr_conjD (m : M2 K) : tr (conjD m) = tr m := rfl

theorem tr_smul (s : K) (m : M2 K) : tr (smul s m) = s * tr m := by
  simp [tr, smul]; ring

end M2

open M2

/-- The images of `σ₀`, `σ₁` and their inverses in the two-dimensional block. -/
def s0 (q : K) : M2 K := ⟨q, 1, 0, -q⁻¹⟩
def s0i (q : K) : M2 K := ⟨q⁻¹, 1, 0, -q⟩
def s1 (q : K) : M2 K := ⟨-q⁻¹, 0, 1, q⟩
def s1i (q : K) : M2 K := ⟨-q, 0, 1, q⁻¹⟩

section Relations

variable (q : K) (hq : q ≠ 0)
include hq

theorem s0_mul_s0i : mul (s0 q) (s0i q) = one := by
  ext <;> simp [mul, s0, s0i, one] <;> field_simp

theorem s1_mul_s1i : mul (s1 q) (s1i q) = one := by
  ext <;> simp [mul, s1, s1i, one] <;> field_simp

/-- Hecke relation `σ² = (q - q⁻¹)σ + 1`, for `σ₀`. -/
theorem s0_hecke :
    mul (s0 q) (s0 q) = ⟨(q - q⁻¹) * q + 1, (q - q⁻¹), 0, (q - q⁻¹) * (-q⁻¹) + 1⟩ := by
  ext <;> simp [mul, s0] <;> field_simp <;> try ring

/-- Hecke relation `σ² = (q - q⁻¹)σ + 1`, for `σ₁`. -/
theorem s1_hecke :
    mul (s1 q) (s1 q) = ⟨(q - q⁻¹) * (-q⁻¹) + 1, 0, (q - q⁻¹), (q - q⁻¹) * q + 1⟩ := by
  ext <;> simp [mul, s1] <;> field_simp <;> try ring

end Relations

theorem braid (q : K) (hq : q ≠ 0) :
    mul (mul (s0 q) (s1 q)) (s0 q) = mul (mul (s1 q) (s0 q)) (s1 q) := by
  ext <;> simp [mul, s0, s1] <;> field_simp <;> try ring

/-- A braid word: `1, -1, 2, -2` for `σ₀, σ₀⁻¹, σ₁, σ₁⁻¹`. -/
abbrev Word := List Int

def gen (q : K) : Int → M2 K
  | 1 => s0 q
  | -1 => s0i q
  | 2 => s1 q
  | -2 => s1i q
  | _ => one

def eval (q : K) : Word → M2 K
  | [] => one
  | g :: w => mul (gen q g) (eval q w)

/-- The (2,1) character: trace of the two-dimensional block. -/
def chi (q : K) (w : Word) : K := tr (eval q w)

def mirror (w : Word) : Word := w.map (fun g => -g)

def IsLetter (g : Int) : Prop := g = 1 ∨ g = -1 ∨ g = 2 ∨ g = -2

theorem gen_neg (q : K) (g : Int) (hg : IsLetter g) :
    gen q (-g) = smul (-1) (conjD (gen (-q⁻¹) g)) := by
  rcases hg with rfl | rfl | rfl | rfl <;>
    (ext <;> simp [gen, s0, s0i, s1, s1i, smul, conjD])

theorem eval_mirror (q : K) (w : Word) (hw : ∀ g ∈ w, IsLetter g) :
    eval q (mirror w) = smul ((-1) ^ w.length) (conjD (eval (-q⁻¹) w)) := by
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
theorem chi_mirror (q : K) (w : Word) (hw : ∀ g ∈ w, IsLetter g) :
    chi q (mirror w) = (-1) ^ w.length * chi (-q⁻¹) w := by
  rw [chi, eval_mirror q w hw, tr_smul, tr_conjD, chi]

/-! ## The ruled lepton words -/

def wordE : Word := [1, 2, 1]
def wordMu : Word := [1, 1, 1, 1, -2]
def wordTau : Word := [1, 1, -2, 1, -2]

theorem chi_e (q : K) (hq : q ≠ 0) : chi q wordE = 0 := by
  simp [chi, eval, wordE, gen, mul, s0, s1, one, tr]; field_simp; ring

theorem chi_mu (q : K) (hq : q ≠ 0) :
    chi q wordMu = -(q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1) / q ^ 5 := by
  simp [chi, eval, wordMu, gen, mul, s0, s1i, one, tr]; field_simp; ring

theorem chi_muBar (q : K) (hq : q ≠ 0) :
    chi q (mirror wordMu) = (q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1) / q ^ 5 := by
  simp [chi, eval, mirror, wordMu, gen, mul, s0i, s1, one, tr]; field_simp; ring

theorem chi_tau (q : K) (hq : q ≠ 0) :
    chi q wordTau = (q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 - 1) / q ^ 5 := by
  simp [chi, eval, wordTau, gen, mul, s0, s1i, one, tr]; field_simp; ring

theorem chi_tauBar (q : K) (hq : q ≠ 0) :
    chi q (mirror wordTau) =
      -(q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 - 1) / q ^ 5 := by
  simp [chi, eval, mirror, wordTau, gen, mul, s0i, s1, one, tr]; field_simp; ring

/-! ## Signs for `q > 1` -/

section Signs

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `q¹⁰ - q⁸ + q⁶ - q⁴ + q² - 1 = (q² - 1)(q⁴ + q² + 1)(q⁴ - q² + 1)`, positive for `q > 1`. -/
theorem numMu_pos (q : F) (hq : 1 < q) : 0 < q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1 := by
  have h1 : 0 < q ^ 2 - 1 := by nlinarith
  have h2 : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  have h3 : 0 < q ^ 4 - q ^ 2 + 1 := by nlinarith [sq_nonneg (q ^ 2 - 1)]
  have : q ^ 10 - q ^ 8 + q ^ 6 - q ^ 4 + q ^ 2 - 1
      = (q ^ 2 - 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - q ^ 2 + 1) := by ring
  rw [this]; positivity

/-- `q¹⁰ - 2q⁸ + 2q⁶ - 2q⁴ + 2q² - 1 = (q² - 1)(q⁸ - q⁶ + q⁴ - q² + 1)`, positive for `q > 1`. -/
theorem numTau_pos (q : F) (hq : 1 < q) :
    0 < q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 - 1 := by
  have h1 : 0 < q ^ 2 - 1 := by nlinarith
  have h2 : 0 < q ^ 8 - q ^ 6 + q ^ 4 - q ^ 2 + 1 := by
    have : q ^ 8 - q ^ 6 + q ^ 4 - q ^ 2 + 1 = q ^ 6 * (q ^ 2 - 1) + q ^ 2 * (q ^ 2 - 1) + 1 := by
      ring
    rw [this]; positivity
  have : q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 + 2 * q ^ 2 - 1
      = (q ^ 2 - 1) * (q ^ 8 - q ^ 6 + q ^ 4 - q ^ 2 + 1) := by ring
  rw [this]; positivity

/-- **Confinement keeps one chirality of each.** For every `q > 1`, the condition
`χ ≥ 0` rejects the ruled `μ` and keeps its mirror, keeps the ruled `τ` and rejects
its mirror, and holds with equality on `e`. -/
theorem confinement_chirality (q : F) (hq : 1 < q) :
    chi q wordE = 0 ∧
    chi q wordMu < 0 ∧ 0 < chi q (mirror wordMu) ∧
    0 < chi q wordTau ∧ chi q (mirror wordTau) < 0 := by
  have hq0 : q ≠ 0 := by positivity
  have hq5 : 0 < q ^ 5 := by positivity
  refine ⟨chi_e q hq0, ?_, ?_, ?_, ?_⟩
  · rw [chi_mu q hq0, neg_div]; linarith [div_pos (numMu_pos q hq) hq5]
  · rw [chi_muBar q hq0]; exact div_pos (numMu_pos q hq) hq5
  · rw [chi_tau q hq0]; exact div_pos (numTau_pos q hq) hq5
  · rw [chi_tauBar q hq0, neg_div]; linarith [div_pos (numTau_pos q hq) hq5]

end Signs

end QOU.BringsSurface.LeptonConfinementChirality

