/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-!
# Markov traces on three strands, computed in the normal-form basis

Let `A` be an algebra over a commutative ring `R`, and let `s₀, s₁ ∈ A` satisfy the Hecke relations
`sᵢ² = h sᵢ + 1` and `s₀ s₁ s₀ = s₁ s₀ s₁`. Every product of `s₀^{±1}, s₁^{±1}` is an `R`-combination of
the six normal-form words

  `b = (1, s₀, s₁, s₀s₁, s₁s₀, s₀s₁s₀)`,

and left multiplication by `s₀` and by `s₁` acts on the coefficient vectors by the explicit maps
`leftS0` and `leftS1` (`mul_nf_s0`, `mul_nf_s1`), which are read off from the two relations.

A trace `τ : A → R` (additive, `R`-homogeneous, `τ(xy) = τ(yx)`) with `τ 1 = a₀`, `τ s₀ = τ s₁ = a₁`,
`τ (s₀ s₁) = a₂` is then determined on all of the span of the words:

  `τ (nf v) = a₀ v₀ + a₁ (v₁ + v₂) + a₂ (v₃ + v₄) + (h a₂ + a₁) v₅` (`trace_nf`),

because `τ(s₁s₀) = τ(s₀s₁)` by cyclicity and `τ(s₀s₁s₀) = τ(s₁s₀s₀) = h τ(s₁s₀) + τ(s₁)`.

For the Iwahori–Hecke algebra `H₃ = Hecke R q qi 2` with `q qi = 1` (so `h = q − qi`), the rank-`d`
Ocneanu–Turaev trace `ocneanuRankTrace R hqi d 2` of
`HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower` has, by its normalisation, tower and Markov
theorems, the values `a₀ = D³`, `a₁ = q^{2d−1} D²`, `a₂ = q^{2(2d−1)} D` with `D = qDimPoly q d`
(`ocneanuRankTrace_three_values`); the loop-normalised trace `normalizedOcneanuTrace` has
`a₀ = 1`, `a₁ = z`, `a₂ = z²` with `z = q^{2d−1} dinv` (`normalizedOcneanuTrace_three_values`).
So on three strands both traces are computed by `trace_nf` from the relations alone.

No `sorry`, no axiom beyond the standard three, no `Field`, no matrices.

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials,
   Ann. of Math. 126 (1987), 335–388.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.OcneanuTraceThreeStrand

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

section Abstract

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The element of `A` with coefficient vector `v` on the normal-form words
`(1, s₀, s₁, s₀s₁, s₁s₀, s₀s₁s₀)`. -/
def nf (s0 s1 : A) (v : Fin 6 → R) : A :=
  v 0 • (1 : A) + v 1 • s0 + v 2 • s1 + v 3 • (s0 * s1) + v 4 • (s1 * s0) + v 5 • (s0 * s1 * s0)

/-- The `i`-th normal-form word. -/
def word (s0 s1 : A) : Fin 6 → A
  | 0 => 1
  | 1 => s0
  | 2 => s1
  | 3 => s0 * s1
  | 4 => s1 * s0
  | 5 => s0 * s1 * s0

/-- The reversed word `bᵢ*` (`T_w ↦ T_{w⁻¹}` on the normal-form words). -/
def wordRev (s0 s1 : A) : Fin 6 → A
  | 0 => 1
  | 1 => s0
  | 2 => s1
  | 3 => s1 * s0
  | 4 => s0 * s1
  | 5 => s0 * s1 * s0

/-- The coordinate vector `eᵢ`. -/
def unitVec (i : Fin 6) : Fin 6 → R := fun j => if j = i then 1 else 0

/-- Left multiplication by `s₀` on coefficient vectors. -/
def leftS0 (h : R) (v : Fin 6 → R) : Fin 6 → R
  | 0 => v 1
  | 1 => v 0 + h * v 1
  | 2 => v 3
  | 3 => v 2 + h * v 3
  | 4 => v 5
  | 5 => v 4 + h * v 5

/-- Left multiplication by `s₁` on coefficient vectors. -/
def leftS1 (h : R) (v : Fin 6 → R) : Fin 6 → R
  | 0 => v 2
  | 1 => v 4
  | 2 => v 0 + h * v 2
  | 3 => v 5
  | 4 => v 1 + h * v 4
  | 5 => v 3 + h * v 5

/-- The trace of `nf v` in terms of `a₀ = τ 1`, `a₁ = τ s₀ = τ s₁`, `a₂ = τ (s₀ s₁)`. -/
def traceNF (a0 a1 a2 h : R) (v : Fin 6 → R) : R :=
  a0 * v 0 + a1 * (v 1 + v 2) + a2 * (v 3 + v 4) + (h * a2 + a1) * v 5

variable {s0 s1 : A} {h : R}

theorem word_eq_nf (s0 s1 : A) (i : Fin 6) : word s0 s1 i = nf s0 s1 (unitVec (R := R) i) := by
  fin_cases i <;> simp [word, nf, unitVec]

theorem wordRev_eq_word (s0 s1 : A) (i : Fin 6) :
    wordRev s0 s1 i = word s0 s1 (Equiv.swap (3 : Fin 6) 4 i) := by
  fin_cases i <;> rfl

theorem one_eq_nf (s0 s1 : A) : (1 : A) = nf s0 s1 (unitVec (R := R) 0) := word_eq_nf s0 s1 0

/-- **Left multiplication by `s₀`** in the normal-form coordinates. -/
theorem mul_nf_s0 (hq0 : s0 * s0 = h • s0 + 1) (v : Fin 6 → R) :
    s0 * nf s0 s1 v = nf s0 s1 (leftS0 h v) := by
  have e3 : s0 * (s0 * s1) = h • (s0 * s1) + s1 := by
    rw [← mul_assoc, hq0, add_mul, one_mul, smul_mul_assoc]
  have e5 : s0 * (s0 * s1 * s0) = h • (s0 * s1 * s0) + s1 * s0 := by
    rw [← mul_assoc, ← mul_assoc, hq0, add_mul, add_mul, one_mul, smul_mul_assoc, smul_mul_assoc]
  simp only [nf, leftS0, mul_add, mul_smul_comm, mul_one, hq0, e3, e5, ← mul_assoc, add_smul,
    smul_add, smul_smul]
  simp only [mul_assoc]
  module

/-- **Left multiplication by `s₁`** in the normal-form coordinates (uses the braid relation). -/
theorem mul_nf_s1 (hq1 : s1 * s1 = h • s1 + 1) (hbr : s0 * s1 * s0 = s1 * s0 * s1)
    (v : Fin 6 → R) :
    s1 * nf s0 s1 v = nf s0 s1 (leftS1 h v) := by
  have e3 : s1 * (s0 * s1) = s0 * s1 * s0 := by rw [hbr, mul_assoc]
  have e4 : s1 * (s1 * s0) = h • (s1 * s0) + s0 := by
    rw [← mul_assoc, hq1, add_mul, one_mul, smul_mul_assoc]
  have e5 : s1 * (s0 * s1 * s0) = h • (s0 * s1 * s0) + s0 * s1 := by
    rw [hbr, ← mul_assoc, ← mul_assoc, hq1, add_mul, add_mul, one_mul, smul_mul_assoc,
      smul_mul_assoc, ← hbr]
  simp only [nf, leftS1, mul_add, mul_smul_comm, mul_one, hq1, e3, e4, e5, add_smul,
    smul_add, smul_smul]
  module

/-- Left multiplication by `s₀ − h` (the inverse of `s₀` when `sᵢ² = h sᵢ + 1`). -/
theorem mul_nf_s0inv (hq0 : s0 * s0 = h • s0 + 1) (v : Fin 6 → R) :
    (s0 - h • (1 : A)) * nf s0 s1 v = nf s0 s1 (leftS0 h v - h • v) := by
  rw [sub_mul, mul_nf_s0 hq0, smul_mul_assoc, one_mul]
  simp only [nf, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_smul, smul_add, smul_smul]
  abel

/-- Left multiplication by `s₁ − h`. -/
theorem mul_nf_s1inv (hq1 : s1 * s1 = h • s1 + 1) (hbr : s0 * s1 * s0 = s1 * s0 * s1)
    (v : Fin 6 → R) :
    (s1 - h • (1 : A)) * nf s0 s1 v = nf s0 s1 (leftS1 h v - h • v) := by
  rw [sub_mul, mul_nf_s1 hq1 hbr, smul_mul_assoc, one_mul]
  simp only [nf, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_smul, smul_add, smul_smul]
  abel

/-- Left multiplication by the `i`-th normal-form word on coefficient vectors. -/
def wordAct (h : R) : Fin 6 → (Fin 6 → R) → Fin 6 → R
  | 0 => id
  | 1 => leftS0 h
  | 2 => leftS1 h
  | 3 => fun v => leftS0 h (leftS1 h v)
  | 4 => fun v => leftS1 h (leftS0 h v)
  | 5 => fun v => leftS0 h (leftS1 h (leftS0 h v))

/-- **Left multiplication by a normal-form word** in the normal-form coordinates. -/
theorem word_mul_nf (hq0 : s0 * s0 = h • s0 + 1) (hq1 : s1 * s1 = h • s1 + 1)
    (hbr : s0 * s1 * s0 = s1 * s0 * s1) (i : Fin 6) (v : Fin 6 → R) :
    word s0 s1 i * nf s0 s1 v = nf s0 s1 (wordAct h i v) := by
  fin_cases i
  · simp [word, wordAct]
  · exact mul_nf_s0 hq0 v
  · exact mul_nf_s1 hq1 hbr v
  · simp only [word, wordAct, mul_assoc, mul_nf_s1 hq1 hbr, mul_nf_s0 hq0]
  · simp only [word, wordAct, mul_assoc, mul_nf_s0 hq0, mul_nf_s1 hq1 hbr]
  · simp only [word, wordAct, mul_assoc, mul_nf_s0 hq0, mul_nf_s1 hq1 hbr]

/-- **The trace on the normal-form span.** A trace `τ` (additive, `R`-homogeneous, cyclic) with
`τ 1 = a₀`, `τ s₀ = τ s₁ = a₁`, `τ (s₀ s₁) = a₂` satisfies `τ (nf v) = traceNF a₀ a₁ a₂ h v`. -/
theorem trace_nf (hq0 : s0 * s0 = h • s0 + 1) (τ : A → R)
    (hadd : ∀ x y, τ (x + y) = τ x + τ y) (hsmul : ∀ (c : R) x, τ (c • x) = c * τ x)
    (hcyc : ∀ x y, τ (x * y) = τ (y * x)) {a0 a1 a2 : R}
    (h1 : τ 1 = a0) (hs0 : τ s0 = a1) (hs1 : τ s1 = a1) (hs01 : τ (s0 * s1) = a2)
    (v : Fin 6 → R) :
    τ (nf s0 s1 v) = traceNF a0 a1 a2 h v := by
  have hs10 : τ (s1 * s0) = a2 := by rw [hcyc, hs01]
  have hs010 : τ (s0 * s1 * s0) = h * a2 + a1 := by
    rw [hcyc, ← mul_assoc, hq0, add_mul, one_mul, smul_mul_assoc, hadd, hsmul, hs01, hs1]
  simp only [nf, hadd, hsmul, h1, hs0, hs1, hs01, hs10, hs010, traceNF]
  ring

end Abstract

/-! ## The Ocneanu–Turaev traces on `H₃ = Hecke R q qi 2` -/

section Hecke3

variable (R : Type*) [CommRing R] {q qi : R}

/-- The two generators of `H₃` satisfy `sᵢ² = (q − qi) sᵢ + 1` when `q qi = 1`. -/
theorem hecke3_quadratic (hqi : q * qi = 1) (i : Fin 2) :
    Hecke.σ R q qi 2 i * Hecke.σ R q qi 2 i = (q - qi) • Hecke.σ R q qi 2 i + 1 := by
  rw [Hecke.σ_quadratic, hqi, one_smul]

/-- The braid relation of `H₃`. -/
theorem hecke3_braid :
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0 =
      Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 :=
  Hecke.σ_braid R q qi 2 0 (by norm_num)

/-- **Values of the rank-`d` Ocneanu–Turaev trace on three strands**, from its normalisation, tower
and positive Markov theorems: with `D = qDimPoly q d` and `w = q^{2d−1}`,
`τ 1 = D³`, `τ s₀ = τ s₁ = w D²`, `τ (s₀ s₁) = w² D`. -/
theorem ocneanuRankTrace_three_values (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) :
    ocneanuRankTrace R hqi d 2 1 = qDimPoly q d ^ 3 ∧
    ocneanuRankTrace R hqi d 2 (Hecke.σ R q qi 2 0) = q ^ (2 * d - 1) * qDimPoly q d ^ 2 ∧
    ocneanuRankTrace R hqi d 2 (Hecke.σ R q qi 2 1) = q ^ (2 * d - 1) * qDimPoly q d ^ 2 ∧
    ocneanuRankTrace R hqi d 2 (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) =
      (q ^ (2 * d - 1)) ^ 2 * qDimPoly q d := by
  -- `τ₁(σ₀) = w τ₀(1) = w D` on two strands.
  have t1 : ocneanuRankTrace R hqi d 1 (Hecke.σ R q qi 1 0) = q ^ (2 * d - 1) * qDimPoly q d := by
    have hm := ocneanuRankTrace_markov_pos R hqi hd 0 1
    rw [map_one, one_mul, ocneanuRankTrace_one, pow_one] at hm
    exact hm
  have e0 : Hecke.σ R q qi 2 0 = heckeEmbed R q qi 1 (Hecke.σ R q qi 1 0) := by
    rw [heckeEmbed_σ]; rfl
  refine ⟨by rw [ocneanuRankTrace_one], ?_, ?_, ?_⟩
  · rw [e0, ocneanuRankTrace_embed, t1]; ring
  · have hm := ocneanuRankTrace_markov_pos R hqi hd 1 1
    rw [map_one, one_mul, ocneanuRankTrace_one] at hm
    rw [show Hecke.σ R q qi 2 1 = Hecke.σ R q qi (1 + 1) (Fin.last 1) from rfl, hm]
  · have hm := ocneanuRankTrace_markov_pos R hqi hd 1 (Hecke.σ R q qi 1 0)
    rw [t1] at hm
    rw [e0, show Hecke.σ R q qi 2 1 = Hecke.σ R q qi (1 + 1) (Fin.last 1) from rfl, hm]
    ring

/-- **Values of the loop-normalised Ocneanu trace on three strands**: with `z = q^{2d−1} dinv`,
`τ 1 = 1`, `τ s₀ = τ s₁ = z`, `τ (s₀ s₁) = z²`. -/
theorem normalizedOcneanuTrace_three_values (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) {dinv : R}
    (hdinv : qDimPoly q d * dinv = 1) :
    normalizedOcneanuTrace R hqi d dinv 2 1 = 1 ∧
    normalizedOcneanuTrace R hqi d dinv 2 (Hecke.σ R q qi 2 0) = q ^ (2 * d - 1) * dinv ∧
    normalizedOcneanuTrace R hqi d dinv 2 (Hecke.σ R q qi 2 1) = q ^ (2 * d - 1) * dinv ∧
    normalizedOcneanuTrace R hqi d dinv 2 (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) =
      (q ^ (2 * d - 1) * dinv) ^ 2 := by
  obtain ⟨r1, r0, r1', r01⟩ := ocneanuRankTrace_three_values R hqi hd
  have hn : ∀ x, normalizedOcneanuTrace R hqi d dinv 2 x = dinv ^ 3 * ocneanuRankTrace R hqi d 2 x :=
    fun x => rfl
  set D := qDimPoly q d
  set w := q ^ (2 * d - 1)
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hn, r1]; linear_combination ((D * dinv) ^ 2 + D * dinv + 1) * hdinv
  · rw [hn, r0]; linear_combination w * dinv * (D * dinv + 1) * hdinv
  · rw [hn, r1']; linear_combination w * dinv * (D * dinv + 1) * hdinv
  · rw [hn, r01]; linear_combination w ^ 2 * dinv ^ 2 * hdinv

end Hecke3

end HeckeTemperleyLieb.OcneanuTraceThreeStrand
