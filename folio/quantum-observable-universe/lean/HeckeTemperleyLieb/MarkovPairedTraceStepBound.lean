import MathlibExt.PairedTraceStepBound
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Star.Pi
import Mathlib.Algebra.Star.Prod
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Tactic.FinCases

/-!
# The paired-trace step bound for the Markov trace of `H₃(q)`

`MathlibExt.PairedTraceStepBound` proves, for any positive tracial functional on a star algebra,
that a Hecke letter changes `τ (x * star x)` by a factor between `p'²` and `p²`.  This file applies
it to the convention-D Markov trace `tr_M` of `H₃(q)` (Markov parameter `z = q³/(q² + 1)`).

## The model

Everything is over an ordered commutative ring `K` with `q, r, k, b ∈ K` such that

* `q * r = 1` (`r` is `q⁻¹`),
* `k * (q + r) = 1` (`k` is `1/[2]_q`),
* `b * b = (q² + 1 + r²) · k²` (the off-diagonal entry of the orthogonal form).

`A = K × M₂(K) × K` carries the three Wedderburn blocks `(3)`, `(2,1)`, `(1³)` of `H₃(q)`, with
the star given blockwise by transpose (the Hecke star `T_w* = T_{w⁻¹}` in the orthogonal form).
The generators are

* `σ₀ = (q, [[q, 0], [0, −r]], −r)`,
* `σ₁ = (q, [[−r²k, b], [b, q − r + r²k]], −r)`.

They satisfy `σᵢ² = 1 + (q − q⁻¹) σᵢ` (`heckeLetter_σ₀`, `heckeLetter_σ₁`) and the braid relation
(`braid`).  For weights `y ≥ 0` the block trace `tauW y` is positive and tracial.  With the
convention-D weights `y₍₃₎ = (q² + r²) k²`, `y₍₂,₁₎ = k²`, `y₍₁³₎ = 0` it takes the values of
`H3.TRM` on the normal-form basis `[γ, σ₀, σ₁, L₊, L₋, e⁻]`: `1, z, z, z², z², h z² + z`
with `z = q² k = q³/(q² + 1)` and `h = q − r` (`trM_values`).

## Result

`trM_word_le` / `le_trM_word`: for `q ≥ 1`, a word of length `ℓ` in `σ₀^{±1}, σ₁^{±1}` changes
`tr_M (x x*)` by a factor in `[q^{−2ℓ}, q^{2ℓ}]`.  `trM_coxeter_le`: the Coxeter element `σ₁σ₀`
changes it by at most `q⁴`.  No numerical value enters this file.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Hecke.MarkovPairedTrace

open Matrix PairedTraceStepBound

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [StarRing K]
  [TrivialStar K]

/-- The block model of `H₃(q)`: blocks `(3)`, `(2,1)`, `(1³)`. -/
abbrev H3Blocks (K : Type*) [CommRing K] := K × Matrix (Fin 2) (Fin 2) K × K

/-- The generator `σ₀` in the block model. -/
def σ₀ (q r : K) : H3Blocks K := (q, !![q, 0; 0, -r], -r)

/-- The generator `σ₁` in the block model (orthogonal form on `(2,1)`). -/
def σ₁ (q r k b : K) : H3Blocks K := (q, !![-(r * r * k), b; b, q - r + r * r * k], -r)

/-- The weighted block trace `y₍₃₎ a + y₍₂,₁₎ tr M + y₍₁³₎ c`. -/
def tauW (y3 y21 y111 : K) : H3Blocks K →ₗ[K] K where
  toFun x := y3 * x.1 + y21 * x.2.1.trace + y111 * x.2.2
  map_add' x y := by simp only [Prod.fst_add, Prod.snd_add, trace_add]; ring
  map_smul' c x := by
    simp only [Prod.smul_fst, Prod.smul_snd, trace_smul, smul_eq_mul, RingHom.id_apply]; ring

lemma tauW_apply (y3 y21 y111 : K) (x : H3Blocks K) :
    tauW y3 y21 y111 x = y3 * x.1 + y21 * x.2.1.trace + y111 * x.2.2 := rfl

/-- The block trace is tracial. -/
lemma tauW_comm (y3 y21 y111 : K) (a c : H3Blocks K) :
    tauW y3 y21 y111 (a * c) = tauW y3 y21 y111 (c * a) := by
  simp only [tauW_apply, Prod.fst_mul, Prod.snd_mul, trace_mul_comm a.2.1, mul_comm a.1,
    mul_comm a.2.2]

/-- The block trace is positive on paired elements when the weights are nonnegative. -/
lemma tauW_paired_nonneg (y3 y21 y111 : K) (h3 : 0 ≤ y3) (h21 : 0 ≤ y21) (h111 : 0 ≤ y111)
    (x : H3Blocks K) : 0 ≤ paired (tauW y3 y21 y111) x := by
  simp only [paired, tauW_apply, Prod.fst_mul, Prod.snd_mul, Prod.fst_star, Prod.snd_star,
    star_trivial, Matrix.star_eq_conjTranspose, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Fin.sum_univ_two, Matrix.conjTranspose_apply]
  nlinarith [mul_nonneg h21 (mul_self_nonneg (x.2.1 0 0)), mul_nonneg h21 (mul_self_nonneg (x.2.1 0 1)),
    mul_nonneg h21 (mul_self_nonneg (x.2.1 1 0)), mul_nonneg h21 (mul_self_nonneg (x.2.1 1 1)),
    mul_nonneg h3 (mul_self_nonneg x.1), mul_nonneg h111 (mul_self_nonneg x.2.2)]

section relations

variable {q r k b : K} (hqr : q * r = 1) (hk : k * (q + r) = 1)
  (hb : b * b = (q * q + 1 + r * r) * k * k)
include hqr

lemma heckeLetter_σ₀ : HeckeLetter q r (σ₀ q r) where
  self_adjoint := by
    refine Prod.ext (star_trivial _) (Prod.ext ?_ (star_trivial _))
    ext i j; fin_cases i <;> fin_cases j <;> simp [σ₀, Matrix.star_eq_conjTranspose]
  quadratic := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [σ₀, Prod.fst_mul, Prod.fst_add, Prod.fst_one, Prod.smul_fst, smul_eq_mul]
      linear_combination hqr
    · ext i j; fin_cases i <;> fin_cases j <;>
        simp [σ₀, Matrix.mul_apply, Fin.sum_univ_two] <;> linear_combination hqr
    · simp only [σ₀, Prod.snd_mul, Prod.snd_add, Prod.snd_one, Prod.smul_snd, smul_eq_mul]
      linear_combination hqr

include hk hb

lemma heckeLetter_σ₁ : HeckeLetter q r (σ₁ q r k b) where
  self_adjoint := by
    refine Prod.ext (star_trivial _) (Prod.ext ?_ (star_trivial _))
    ext i j; fin_cases i <;> fin_cases j <;> simp [σ₁, Matrix.star_eq_conjTranspose]
  quadratic := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [σ₁, Prod.fst_mul, Prod.fst_add, Prod.fst_one, Prod.smul_fst, smul_eq_mul]
      linear_combination hqr
    · ext i j; fin_cases i <;> fin_cases j <;> simp [σ₁, Matrix.mul_apply, Fin.sum_univ_two] <;>
        first | ring1 | linear_combination hb + (k * q + k * r ^ 3 + 1) * hk + (-k * (k * r ^ 2 + k - r)) * hqr
    · simp only [σ₁, Prod.snd_mul, Prod.snd_add, Prod.snd_one, Prod.smul_snd, smul_eq_mul]
      linear_combination hqr

/-- The braid relation `σ₀σ₁σ₀ = σ₁σ₀σ₁` holds in the block model. -/
theorem braid : σ₀ q r * σ₁ q r k b * σ₀ q r = σ₁ q r k b * σ₀ q r * σ₁ q r k b := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp only [σ₀, σ₁, Prod.fst_mul]; try ring
  · ext i j; fin_cases i <;> fin_cases j <;> simp [σ₀, σ₁, Matrix.mul_apply, Fin.sum_univ_two] <;>
      first | ring1 | linear_combination (b * r ^ 2) * hk |
        linear_combination r * hb + (-r * (-k * q + q * r - 1)) * hk + (-r * (k ^ 2 * r ^ 2 + k ^ 2 - k * r + 1)) * hqr |
        linear_combination (-q) * hb + (-k * q ^ 2 + k * q * r + k * r ^ 4 - k * r ^ 2 - k - q + r) * hk + (-k ^ 2 * r ^ 3 - k ^ 2 * r + 2 * k * r ^ 2 + k + q - r) * hqr
  · simp only [σ₀, σ₁, Prod.snd_mul]; try ring

/-- The convention-D Markov trace in the block model. -/
def trM (q r k : K) : H3Blocks K →ₗ[K] K := tauW ((q * q + r * r) * k * k) (k * k) 0

/-- `tr_M` takes the values of `H3.TRM` on the normal-form basis `[γ, σ₀, σ₁, L₊, L₋, e⁻]`, with
`z = q² k` and `h = q − r`. -/
theorem trM_values :
    trM q r k 1 = 1 ∧
    trM q r k (σ₀ q r) = q * q * k ∧
    trM q r k (σ₁ q r k b) = q * q * k ∧
    trM q r k (σ₁ q r k b * σ₀ q r) = (q * q * k) ^ 2 ∧
    trM q r k (σ₀ q r * σ₁ q r k b) = (q * q * k) ^ 2 ∧
    trM q r k (σ₀ q r * σ₁ q r k b * σ₀ q r) = (q - r) * (q * q * k) ^ 2 + q * q * k := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [trM, tauW_apply, σ₀, σ₁, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 |
      linear_combination (k * q + k * r + 1) * hk + (-2 * k ^ 2) * hqr |
      linear_combination (k * (q ^ 2 - q * r + 1)) * hk + (k * (2 * k * r - 1)) * hqr |
      linear_combination (k * r * (-k * r + q * r - 1)) * hk + (-k * r * (k * r - 1)) * hqr |
      linear_combination (-k ^ 2 * q * r ^ 2 + k ^ 2 * r ^ 3 + k * q ^ 3 * r + q ^ 2 * r - q * r ^ 2 - q + r) * hk + (k * r ^ 2 + q - r) * hqr

omit hqr hk hb in
lemma trM_comm (a c : H3Blocks K) : trM q r k (a * c) = trM q r k (c * a) := tauW_comm _ _ _ a c

omit hqr hk hb in
lemma y3_nonneg (q r k : K) : 0 ≤ (q * q + r * r) * k * k := by
  rw [mul_assoc]
  exact mul_nonneg (add_nonneg (mul_self_nonneg q) (mul_self_nonneg r)) (mul_self_nonneg k)

omit hqr hk hb in
lemma trM_paired_nonneg (x : H3Blocks K) : 0 ≤ paired (trM q r k) x :=
  tauW_paired_nonneg _ _ _ (y3_nonneg q r k)
    (mul_self_nonneg k) le_rfl x

/-- The four letters `σ₀, σ₁, σ₀⁻¹ = σ₀ − (q − r), σ₁⁻¹ = σ₁ − (q − r)`. -/
def letters (q r k b : K) : List (H3Blocks K) :=
  [σ₀ q r, σ₁ q r k b, σ₀ q r - (q - r) • 1, σ₁ q r k b - (q - r) • 1]

lemma letters_hecke (s : H3Blocks K) (hs : s ∈ letters q r k b) :
    ∃ p p' : K, ((p = q ∧ p' = r) ∨ (p = r ∧ p' = q)) ∧ HeckeLetter p p' s := by
  simp only [letters, List.mem_cons, List.not_mem_nil, or_false] at hs
  rcases hs with rfl | rfl | rfl | rfl
  · exact ⟨q, r, Or.inl ⟨rfl, rfl⟩, heckeLetter_σ₀ hqr⟩
  · exact ⟨q, r, Or.inl ⟨rfl, rfl⟩, heckeLetter_σ₁ hqr hk hb⟩
  · exact ⟨r, q, Or.inr ⟨rfl, rfl⟩, heckeLetter_inv (heckeLetter_σ₀ hqr)⟩
  · exact ⟨r, q, Or.inr ⟨rfl, rfl⟩, heckeLetter_inv (heckeLetter_σ₁ hqr hk hb)⟩

/-- **Upper bound for `tr_M`.** A word of length `ℓ` in `σ₀^{±1}, σ₁^{±1}` multiplies
`tr_M (x x*)` by at most `q^{2ℓ}`. -/
theorem trM_word_le (hq : 1 ≤ q) (hr : 0 < r) (w : List (H3Blocks K))
    (hw : ∀ s ∈ w, s ∈ letters q r k b) (x : H3Blocks K) :
    paired (trM q r k) (w.prod * x) ≤ (q * q) ^ w.length * paired (trM q r k) x :=
  paired_list_prod_le (trM q r k) trM_comm trM_paired_nonneg hq hr hqr w
    (fun s hs => letters_hecke hqr hk hb s (hw s hs)) x

/-- **Lower bound for `tr_M`.** The same word multiplies `tr_M (x x*)` by at least `q^{−2ℓ}`. -/
theorem le_trM_word (hq : 1 ≤ q) (hr : 0 < r) (w : List (H3Blocks K))
    (hw : ∀ s ∈ w, s ∈ letters q r k b) (x : H3Blocks K) :
    (r * r) ^ w.length * paired (trM q r k) x ≤ paired (trM q r k) (w.prod * x) :=
  le_paired_list_prod (trM q r k) trM_comm trM_paired_nonneg hq hr hqr w
    (fun s hs => letters_hecke hqr hk hb s (hw s hs)) x

/-- **The Coxeter element.** One step of `C = σ₁σ₀` multiplies `tr_M (x x*)` by at most `q⁴`. -/
theorem trM_coxeter_le (hq : 1 ≤ q) (hr : 0 < r) (x : H3Blocks K) :
    paired (trM q r k) (σ₁ q r k b * σ₀ q r * x) ≤ (q * q) ^ 2 * paired (trM q r k) x := by
  have h := trM_word_le hqr hk hb hq hr [σ₁ q r k b, σ₀ q r]
    (by intro s hs; simp only [List.mem_cons, List.not_mem_nil, or_false] at hs
        rcases hs with rfl | rfl <;> simp [letters]) x
  simpa [List.prod_cons, mul_assoc] using h

end relations

end QOU.Hecke.MarkovPairedTrace
