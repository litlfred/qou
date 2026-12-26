import QOU.Core.HyperbolicVolume.Coordinates
import QOU.Core.HyperbolicVolume.SL2
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# `SL₂(ℂ)` acting on Hermitian `2 × 2` matrices, `X ↦ g X g*`

`(a, w, c) ∈ ℝ × ℂ × ℝ` is the Hermitian matrix `[[a, w], [w̄, c]]`, and the entries of
`g X g*` are written out from the entries of `g`. The action is real-linear, multiplicative,
multiplies the Lorentz form by `|det g|²` (so `SL2` preserves it, `Q_hermAct_SL`), keeps the
causal cone (`causal_hermAct`), and preserves the orientation `det4` (`det4_hermAct_SL`): each
generator does, by an explicit polynomial identity, and every element is a product of
generators.
-/

namespace QOU.HyperbolicVolume

open scoped ComplexConjugate
open Complex

section Herm

variable (g : Mat2 ℂ) (X : ℝ × ℂ × ℝ)

/-- Entry `(0,0)` of `g X g*`. -/
def A00 : ℂ :=
  X.1 * (e00 g * conj (e00 g)) + e01 g * conj (e00 g) * conj X.2.1 +
    e00 g * conj (e01 g) * X.2.1 + X.2.2 * (e01 g * conj (e01 g))

/-- Entry `(0,1)` of `g X g*`. -/
def A01 : ℂ :=
  X.1 * (e00 g * conj (e10 g)) + e01 g * conj (e10 g) * conj X.2.1 +
    e00 g * conj (e11 g) * X.2.1 + X.2.2 * (e01 g * conj (e11 g))

/-- Entry `(1,1)` of `g X g*`. -/
def A11 : ℂ :=
  X.1 * (e10 g * conj (e10 g)) + e11 g * conj (e10 g) * conj X.2.1 +
    e10 g * conj (e11 g) * X.2.1 + X.2.2 * (e11 g * conj (e11 g))

theorem conj_A00 : conj (A00 g X) = A00 g X := by
  simp only [A00, map_add, map_mul, conj_conj, conj_ofReal]; ring

theorem conj_A11 : conj (A11 g X) = A11 g X := by
  simp only [A11, map_add, map_mul, conj_conj, conj_ofReal]; ring

theorem re_A00 : ((A00 g X).re : ℂ) = A00 g X := Complex.conj_eq_iff_re.1 (conj_A00 g X)

theorem re_A11 : ((A11 g X).re : ℂ) = A11 g X := Complex.conj_eq_iff_re.1 (conj_A11 g X)

/-- `X ↦ g X g*`. -/
def hermAct : ℝ × ℂ × ℝ := ((A00 g X).re, A01 g X, (A11 g X).re)

end Herm

theorem Q_ofReal (X : ℝ × ℂ × ℝ) : (Q X : ℂ) = X.1 * X.2.2 - X.2.1 * conj X.2.1 := by
  rw [Q, Complex.mul_conj]; push_cast; ring

/-- **`det (g X g*) = |det g|² det X`.** -/
theorem Q_hermAct (g : Mat2 ℂ) (X : ℝ × ℂ × ℝ) :
    (Q (hermAct g X) : ℂ) = (detE g * conj (detE g)) * Q X := by
  rw [Q_ofReal, Q_ofReal, detE]
  simp only [hermAct, re_A00, re_A11]
  simp only [A00, A01, A11, map_add, map_mul, map_sub, conj_conj, conj_ofReal]
  ring

theorem Q_hermAct_SL (g : SL2) (X : ℝ × ℂ × ℝ) : Q (hermAct (ent g) X) = Q X := by
  have h := Q_hermAct (ent g) X
  rw [detE_ent, map_one, mul_one, one_mul] at h
  exact_mod_cast h

theorem hermAct_add (g : Mat2 ℂ) (X Y : ℝ × ℂ × ℝ) :
    hermAct g (X + Y) = hermAct g X + hermAct g Y := by
  simp only [hermAct, A00, A01, A11, Prod.fst_add, Prod.snd_add, Prod.mk_add_mk, ofReal_add,
    map_add]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;>
    first | (rw [← Complex.add_re]; congr 1; ring) | ring

theorem hermAct_smul (g : Mat2 ℂ) (s : ℝ) (X : ℝ × ℂ × ℝ) :
    hermAct g (s • X) = s • hermAct g X := by
  simp only [hermAct, A00, A01, A11, Prod.smul_fst, Prod.smul_snd, Prod.smul_mk, smul_eq_mul,
    ofReal_mul, Complex.real_smul, map_mul, conj_ofReal]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only
  · rw [← Complex.re_ofReal_mul]; congr 1; ring
  · ring
  · rw [← Complex.re_ofReal_mul]; congr 1; ring

theorem hermAct_zero (g : Mat2 ℂ) : hermAct g 0 = 0 := by
  have := hermAct_smul g 0 0
  rwa [zero_smul, zero_smul] at this

theorem hermAct_fsum (g : Mat2 ℂ) {ι : Type*} (s : Finset ι) (c : ι → ℝ)
    (X : ι → ℝ × ℂ × ℝ) : hermAct g (∑ i ∈ s, c i • X i) = ∑ i ∈ s, c i • hermAct g (X i) := by
  induction s using Finset.cons_induction with
  | empty => simp [hermAct_zero]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, hermAct_add, hermAct_smul, ih]

theorem hermAct_finset_sum (g : Mat2 ℂ) {ι : Type*} (s : Finset ι)
    (X : ι → ℝ × ℂ × ℝ) : hermAct g (∑ i ∈ s, X i) = ∑ i ∈ s, hermAct g (X i) := by
  induction s using Finset.cons_induction with
  | empty => simp [hermAct_zero]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, hermAct_add, ih]

theorem hermAct_sum (g : Mat2 ℂ) (μ : Fin 4 → ℝ) (Y : Fin 4 → ℝ × ℂ × ℝ) :
    hermAct g (∑ i, μ i • Y i) = ∑ i, μ i • hermAct g (Y i) := hermAct_fsum g _ μ Y

/-- **`(g h) X (g h)* = g (h X h*) g*`.** -/
theorem hermAct_mul (g h : Mat2 ℂ) (X : ℝ × ℂ × ℝ) :
    hermAct (g * h) X = hermAct g (hermAct h X) := by
  have hfst : ((hermAct h X).1 : ℂ) = A00 h X := re_A00 h X
  have hsnd : (hermAct h X).2.1 = A01 h X := rfl
  have hthd : ((hermAct h X).2.2 : ℂ) = A11 h X := re_A11 h X
  have e00' : A00 (g * h) X = A00 g (hermAct h X) := by
    rw [A00.eq_1 g (hermAct h X), hfst, hsnd, hthd]
    simp only [A00, A01, A11, e00_mul, e01_mul, e10_mul, e11_mul, map_add, map_mul, conj_conj,
      conj_ofReal]
    ring
  have e01' : A01 (g * h) X = A01 g (hermAct h X) := by
    rw [A01.eq_1 g (hermAct h X), hfst, hsnd, hthd]
    simp only [A00, A01, A11, e00_mul, e01_mul, e10_mul, e11_mul, map_add, map_mul, conj_conj,
      conj_ofReal]
    ring
  have e11' : A11 (g * h) X = A11 g (hermAct h X) := by
    rw [A11.eq_1 g (hermAct h X), hfst, hsnd, hthd]
    simp only [A00, A01, A11, e00_mul, e01_mul, e10_mul, e11_mul, map_add, map_mul, conj_conj,
      conj_ofReal]
    ring
  simp only [hermAct] at e00' e01' e11' ⊢
  rw [e00', e01', e11']

theorem hermAct_one (X : ℝ × ℂ × ℝ) : hermAct 1 X = X := by
  obtain ⟨a, w, c⟩ := X
  simp [hermAct, A00, A01, A11]

/-- The `(1,1)` entry after the action: `a · c' = |aγ + δ w̄|² + |δ|² (a c − |w|²)`. -/
theorem A11_identity (g : Mat2 ℂ) (X : ℝ × ℂ × ℝ) :
    X.1 * (hermAct g X).2.2
      = Complex.normSq (X.1 * e10 g + e11 g * conj X.2.1) + Complex.normSq (e11 g) * Q X := by
  apply Complex.ofReal_injective
  have h := Q_ofReal X
  simp only [hermAct, ofReal_mul, re_A11, ofReal_add, Complex.normSq_eq_conj_mul_self, h]
  simp only [A11, map_add, map_mul, conj_conj, conj_ofReal]
  ring

/-- The same for the `(0,0)` entry. -/
theorem A00_identity (g : Mat2 ℂ) (X : ℝ × ℂ × ℝ) :
    X.1 * (hermAct g X).1
      = Complex.normSq (X.1 * e00 g + e01 g * conj X.2.1) + Complex.normSq (e01 g) * Q X := by
  apply Complex.ofReal_injective
  have h := Q_ofReal X
  simp only [hermAct, ofReal_mul, re_A00, ofReal_add, Complex.normSq_eq_conj_mul_self, h]
  simp only [A00, map_add, map_mul, conj_conj, conj_ofReal]
  ring

theorem hermAct_inv_mul (g : SL2) (X : ℝ × ℂ × ℝ) :
    hermAct (ent g⁻¹) (hermAct (ent g) X) = X := by
  rw [← hermAct_mul, ent_inv_mul, hermAct_one]

theorem hermAct_ne_zero (g : SL2) {X : ℝ × ℂ × ℝ} (hX : X ≠ 0) : hermAct (ent g) X ≠ 0 := by
  intro h; apply hX
  rw [← hermAct_inv_mul g X, h, hermAct_zero]

/-- The action keeps the future cone: timelike stays timelike with `c > 0`. -/
theorem hermAct_c_pos (g : SL2) {X : ℝ × ℂ × ℝ} (hQ : 0 < Q X) (ha : 0 < X.1) :
    0 < (hermAct (ent g) X).2.2 := by
  have hid := A11_identity (ent g) X
  by_cases h11 : e11 (ent g) = 0
  · have h10 : e10 (ent g) ≠ 0 := by
      intro h; have := det_SL g; rw [h11, h] at this; simp at this
    rw [h11, zero_mul, add_zero, Complex.normSq_zero, zero_mul, add_zero] at hid
    have : 0 < Complex.normSq ((X.1 : ℂ) * e10 (ent g)) :=
      Complex.normSq_pos.2 (mul_ne_zero (by exact_mod_cast ha.ne') h10)
    nlinarith
  · have : 0 < Complex.normSq (e11 (ent g)) := Complex.normSq_pos.2 h11
    nlinarith [Complex.normSq_nonneg ((X.1 : ℂ) * e10 (ent g) + e11 (ent g) * conj X.2.1)]

theorem causal_hermAct (g : SL2) {X : ℝ × ℂ × ℝ} (hX : Causal X) :
    Causal (hermAct (ent g) X) := by
  refine ⟨by rw [Q_hermAct_SL]; exact hX.1, ?_, ?_⟩
  all_goals
    rcases hX.2.1.lt_or_eq with ha | ha
    · first
        | (have hid := A00_identity (ent g) X
           nlinarith [Complex.normSq_nonneg ((X.1 : ℂ) * e00 (ent g) + e01 (ent g) * conj X.2.1),
             Complex.normSq_nonneg (e01 (ent g)), hX.1])
        | (have hid := A11_identity (ent g) X
           nlinarith [Complex.normSq_nonneg ((X.1 : ℂ) * e10 (ent g) + e11 (ent g) * conj X.2.1),
             Complex.normSq_nonneg (e11 (ent g)), hX.1])
    · have hw : X.2.1 = 0 := by
        have hq := hX.1
        rw [Q, ← ha, zero_mul, zero_sub, neg_nonneg] at hq
        exact Complex.normSq_eq_zero.1 (le_antisymm hq (Complex.normSq_nonneg _))
      obtain ⟨a, w, c⟩ := X
      simp only at ha hw
      subst ha hw
      simp only [hermAct, A00, A11, ofReal_zero, zero_mul, zero_add, map_zero, mul_zero,
        add_zero]
      rw [Complex.re_ofReal_mul, Complex.mul_conj, Complex.ofReal_re]
      exact mul_nonneg hX.2.2 (Complex.normSq_nonneg _)

theorem Bf_hermAct (g : SL2) (X Y : ℝ × ℂ × ℝ) :
    Bf (hermAct (ent g) X) (hermAct (ent g) Y) = Bf X Y := by
  rw [Bf_polar, Bf_polar, ← hermAct_add, Q_hermAct_SL, Q_hermAct_SL, Q_hermAct_SL]

theorem hermAct_eq_smul {g : Mat2 ℂ} {X Y : ℝ × ℂ × ℝ} {r : ℝ}
    (h0 : A00 g X = r * Y.1) (h1 : A01 g X = r * Y.2.1) (h2 : A11 g X = r * Y.2.2) :
    hermAct g X = r • Y := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show (A00 g X).re = r * Y.1
    rw [h0, ← ofReal_mul, ofReal_re]
  · show A01 g X = r • Y.2.1
    rw [h1, Complex.real_smul]
  · show (A11 g X).re = r * Y.2.2
    rw [h2, ← ofReal_mul, ofReal_re]

/-! ### Orientation -/

/-- The action by `[[1, b], [0, 1]]` keeps every four-vector determinant. -/
theorem d4_hermAct_Tm (b : ℂ) (A B C D : ℝ × ℂ × ℝ) :
    d4 (hermAct (ent (Tm b)) A) (hermAct (ent (Tm b)) B) (hermAct (ent (Tm b)) C)
      (hermAct (ent (Tm b)) D) = d4 A B C D := by
  simp only [d4, hermAct, A00, A01, A11, Tm, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE,
    Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.conj_re,
    Complex.conj_im, Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
    Complex.zero_re, Complex.zero_im, map_zero, map_one]
  ring

/-- The action by `[[0, −1], [1, 0]]` keeps every four-vector determinant. -/
theorem d4_hermAct_Jm (A B C D : ℝ × ℂ × ℝ) :
    d4 (hermAct (ent Jm) A) (hermAct (ent Jm) B) (hermAct (ent Jm) C) (hermAct (ent Jm) D)
      = d4 A B C D := by
  simp only [d4, hermAct, A00, A01, A11, Jm, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE,
    Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.conj_re,
    Complex.conj_im, Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
    Complex.zero_re, Complex.zero_im, Complex.neg_re, Complex.neg_im, map_zero, map_one, map_neg]
  ring

/-- The action by `[[a, 0], [0, d]]` scales four-vector determinants by
`|a|² |d|² |a d̄|²`. -/
theorem d4_hermAct_diag (a d : ℂ) (A B C D : ℝ × ℂ × ℝ) :
    d4 (hermAct (ofE a 0 0 d) A) (hermAct (ofE a 0 0 d) B) (hermAct (ofE a 0 0 d) C)
      (hermAct (ofE a 0 0 d) D)
      = Complex.normSq a * Complex.normSq d * Complex.normSq (a * conj d) * d4 A B C D := by
  simp only [d4, hermAct, A00, A01, A11, e00_ofE, e01_ofE, e10_ofE, e11_ofE,
    Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.conj_re,
    Complex.conj_im, Complex.ofReal_re, Complex.ofReal_im, Complex.zero_re, Complex.zero_im,
    map_zero, Complex.normSq_apply]
  ring

/-- The action by `[[λ, 0], [0, λ⁻¹]]` keeps every four-vector determinant. -/
theorem d4_hermAct_Dm (l : ℂ) (hl : l ≠ 0) (A B C D : ℝ × ℂ × ℝ) :
    d4 (hermAct (ent (Dm l hl)) A) (hermAct (ent (Dm l hl)) B) (hermAct (ent (Dm l hl)) C)
      (hermAct (ent (Dm l hl)) D) = d4 A B C D := by
  rw [ent_Dm, d4_hermAct_diag, Complex.normSq_mul, Complex.normSq_conj, ← Complex.normSq_mul,
    mul_inv_cancel₀ hl, Complex.normSq_one, one_mul, one_mul]

/-- The elements whose action keeps every four-vector determinant. -/
def KeepsOr (g : SL2) : Prop :=
  ∀ A B C D : ℝ × ℂ × ℝ, d4 (hermAct (ent g) A) (hermAct (ent g) B) (hermAct (ent g) C)
    (hermAct (ent g) D) = d4 A B C D

theorem KeepsOr.mul {g h : SL2} (hg : KeepsOr g) (hh : KeepsOr h) : KeepsOr (g * h) := by
  intro A B C D
  simp only [ent_mul, hermAct_mul]
  rw [hg, hh]

/-- **Every element of `SL₂(ℂ)` keeps the orientation of four vectors.** -/
theorem keepsOr (g : SL2) : KeepsOr g := by
  by_cases hγ : e10 (ent g) = 0
  · have hα : e00 (ent g) ≠ 0 := by
      intro h; have := det_SL g; rw [h, hγ] at this; simp at this
    rw [factor_upper g hγ hα]
    exact KeepsOr.mul (d4_hermAct_Dm _ hα) (d4_hermAct_Tm _)
  · rw [factor_lower g hγ]
    exact KeepsOr.mul (d4_hermAct_Tm _)
      (KeepsOr.mul d4_hermAct_Jm (KeepsOr.mul (d4_hermAct_Dm _ hγ) (d4_hermAct_Tm _)))

/-- **`det4 (g X g*) = det4 X`** for `g ∈ SL₂(ℂ)`. -/
theorem det4_hermAct_SL (g : SL2) (X : Fin 4 → ℝ × ℂ × ℝ) :
    det4 (fun i => hermAct (ent g) (X i)) = det4 X :=
  keepsOr g _ _ _ _

end QOU.HyperbolicVolume
