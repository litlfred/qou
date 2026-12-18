import Mathlib.Tactic
import HeckeTemperleyLieb.IwahoriHeckeAlgebra

/-!
# Closed form for `χ_sym(β) · χ_alt(β)` (prop:chi-sym-alt-closed-form)

Over a commutative ring `R` with `q · qi = 1`, let `H` be the Iwahori–Hecke algebra
`HeckeAlgebra R (q²) M` of a symmetric Coxeter matrix `M` (Iwahori normalisation
`(T_i − q²)(T_i + 1) = 0`), and `σ_i = qi • T_i` the normalised generator, which satisfies
`σ_i² = H_A σ_i + 1` with `H_A = q − qi`. The two one-dimensional characters are the
algebra maps `χ_sym = indexRep` (`T_i ↦ q²`, so `σ_i ↦ q`) and `χ_alt = signRep`
(`T_i ↦ −1`, so `σ_i ↦ −qi`).

A word is a list of letters `(i, d)`, standing for the product `∏ (σ_i + d · 1)` in `H`.
This module proves, in `chi_sym_alt_closed_form`:

* the quadratic relation and the values `χ_sym(σ_i) = q`, `χ_alt(σ_i) = −qi`;
* **multiplicativity**: `χ_sym(β) χ_alt(β) = ∏ f(d)` over the letters, with
  `f(d) = d² − 1 + d H_A` (from `AlgHom.map_list_prod`, not by definition);
* **stationarity**: `4 f(d) = (2d + H_A)² − H_A² − 4`;
* the **closed form**: for any classification of the letters into `σ` (`d = 0`),
  `σ⁻¹` (`d = −H_A`), `ud` (`2d + H_A = 0`) and a remaining set `P`,
  `4^{n_ud} χ_sym(β) χ_alt(β) = (−1)^{n_σ + n_σ⁻¹ + n_ud} (4 + H_A²)^{n_ud} ∏_{P} f(d)`;
* the **colour-blind corollary**: if every letter of `P` also has `2d + H_A = 0`,
  `4^{n_ud + |P|} χ_sym(β) χ_alt(β) = (−1)^{#β} (4 + H_A²)^{n_ud + |P|}`.

The factor `4^{n_ud}` clears the denominator of `(1 + H_A²/4)^{n_ud}` (no fractions,
qou-lean-rules §7c). Where `2` is a unit, with inverse `i2` (`2 · i2 = 1`), the bundle also
proves the divided form `χ_sym(β) χ_alt(β) = (−1)^{…} (1 + H_A² i2²)^{n_ud} ∏_P f(d)`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.

NOT proved: that the word built by the compute code (`atom_braid_word_3A`) has the letter
counts `n_ud = 2A` and exactly one colour-weighted p-n letter, or the numerical value of
that letter's offset; those are statements about the code, recorded in the remark.
-/

namespace QOU.MassTheory.Backing.ChiSymAltClosedForm

open QOU.MathlibExt.IwahoriHecke

variable {R : Type*} [CommRing R] {B : Type*} (M : B → B → ℕ)

/-- The Hecke algebra in the normalisation used here: Iwahori parameter `q²`. -/
abbrev Hk (q : R) := HeckeAlgebra R (q ^ 2) M

/-- The normalised generator `σ_i = qi • T_i`. -/
noncomputable def sig (q qi : R) (i : B) : Hk M q := qi • T R (q ^ 2) M i

/-- The Hecke element of a word: `∏ (σ_i + d · 1)` over its letters, in order. -/
noncomputable def wordElt (q qi : R) (w : List (B × R)) : Hk M q :=
  (w.map fun x => sig M q qi x.1 + algebraMap R (Hk M q) x.2).prod

/-- `χ_sym`: the index character `T_i ↦ q²`. -/
noncomputable def chiSym (q : R) (hM : ∀ i j, M i j = M j i) : Hk M q →ₐ[R] R :=
  indexRep R (q ^ 2) M hM

/-- `χ_alt`: the sign character `T_i ↦ −1`. -/
noncomputable def chiAlt (q : R) (hM : ∀ i j, M i j = M j i) : Hk M q →ₐ[R] R :=
  signRep R (q ^ 2) M hM

/-- The per-letter product `f(d) = d² − 1 + d H_A`, `H_A = q − qi`. -/
def f (q qi d : R) : R := d ^ 2 - 1 + d * (q - qi)

variable {M}

theorem chiSym_sig (q qi : R) (hq : q * qi = 1) (hM : ∀ i j, M i j = M j i) (i : B) :
    chiSym M q hM (sig M q qi i) = q := by
  simp only [chiSym, sig, map_smul, indexRep_T, smul_eq_mul]
  linear_combination q * hq

theorem chiAlt_sig (q qi : R) (hM : ∀ i j, M i j = M j i) (i : B) :
    chiAlt M q hM (sig M q qi i) = -qi := by
  simp only [chiAlt, sig, map_smul, signRep_T, smul_eq_mul]
  ring

/-- The normalised quadratic relation `σ_i² = H_A σ_i + 1`. -/
theorem sig_sq (q qi : R) (hq : q * qi = 1) (i : B) :
    sig M q qi i * sig M q qi i =
      (q - qi) • sig M q qi i + (1 : Hk M q) := by
  have h := T_quadratic (R := R) (q := q ^ 2) (M := M) i
  set t := T R (q ^ 2) M i
  rw [Algebra.algebraMap_eq_smul_one] at h
  have ht : t * t = (q ^ 2 - 1) • t + (q ^ 2) • (1 : Hk M q) := by
    rw [← sub_eq_zero, ← h]
    simp only [sub_mul, mul_add, mul_one, smul_mul_assoc, one_mul, sub_smul, one_smul]
    abel
  have e1 : qi * qi * (q ^ 2 - 1) = (q - qi) * qi := by linear_combination (q * qi) * hq
  have e2 : qi * qi * q ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  simp only [sig, smul_mul_smul_comm]
  rw [show T R (q ^ 2) M i = t from rfl, ht, smul_add, smul_smul, smul_smul, e1, e2, one_smul, smul_smul]

/-- **Multiplicativity.** `χ_sym(β) χ_alt(β) = ∏ f(d)` over the letters of `β`. -/
theorem chi_prod_eq (q qi : R) (hq : q * qi = 1) (hM : ∀ i j, M i j = M j i)
    (w : List (B × R)) :
    chiSym M q hM (wordElt M q qi w) * chiAlt M q hM (wordElt M q qi w) =
      (w.map fun x => f q qi x.2).prod := by
  induction w with
  | nil => simp [wordElt]
  | cons x w ih =>
    simp only [wordElt, List.map_cons, List.prod_cons, map_mul, map_add, AlgHom.commutes,
      Algebra.algebraMap_self, RingHom.id_apply, chiSym_sig q qi hq, chiAlt_sig] at ih ⊢
    rw [← ih, f]
    linear_combination (-1 : R) * (chiSym M q hM (List.map (fun x => sig M q qi x.1 +
      algebraMap R (Hk M q) x.2) w).prod * chiAlt M q hM (List.map (fun x => sig M q qi x.1 +
      algebraMap R (Hk M q) x.2) w).prod) * hq

/-- **Stationarity**, division-free. -/
theorem four_mul_f (q qi d : R) :
    4 * f q qi d = (2 * d + (q - qi)) ^ 2 - (q - qi) ^ 2 - 4 := by
  unfold f; ring

/-- Letter classes: `0 = σ` (`d = 0`), `1 = σ⁻¹` (`d = −H_A`), `2 = ud` (`2d + H_A = 0`),
`3 = P` (no constraint). -/
def ClassOK (q qi : R) (cls : B × R → Fin 4) : Prop :=
  ∀ x, (cls x = 0 → x.2 = 0) ∧ (cls x = 1 → x.2 = -(q - qi)) ∧
    (cls x = 2 → 2 * x.2 + (q - qi) = 0)

/-- Count of letters in class `k`. -/
def cnt (cls : B × R → Fin 4) (k : Fin 4) (w : List (B × R)) : ℕ :=
  (w.filter fun x => cls x = k).length

/-- Product of `f(d)` over the letters of class `P`. -/
def pProd (q qi : R) (cls : B × R → Fin 4) (w : List (B × R)) : R :=
  ((w.filter fun x => cls x = 3).map fun x => f q qi x.2).prod

/-- The closed form on the product `∏ f(d)`. -/
theorem prod_f_closed (q qi : R) (cls : B × R → Fin 4) (hc : ClassOK q qi cls)
    (w : List (B × R)) :
    4 ^ cnt cls 2 w * (w.map fun x => f q qi x.2).prod =
      (-1) ^ (cnt cls 0 w + cnt cls 1 w + cnt cls 2 w) * (4 + (q - qi) ^ 2) ^ cnt cls 2 w *
        pProd q qi cls w := by
  induction w with
  | nil => simp [cnt, pProd]
  | cons x w ih =>
    obtain ⟨h0, h1, h2⟩ := hc x
    simp only [cnt, pProd, List.filter_cons, List.map_cons, List.prod_cons] at ih ⊢
    generalize hk : cls x = k at h0 h1 h2
    fin_cases k
    · have hd := h0 rfl
      have hf : f q qi x.2 = -1 := by rw [hd, f]; ring
      simp only [Fin.zero_eta, Fin.isValue, decide_true, if_true, List.length_cons,
        show ((0 : Fin 4) = 1) = False from by decide,
        show ((0 : Fin 4) = 2) = False from by decide,
        show ((0 : Fin 4) = 3) = False from by decide, decide_false,
        Bool.false_eq_true, if_false] at ih ⊢
      rw [pow_succ]
      linear_combination (-1 : R) * ih + (4 ^ (List.filter (fun x => decide (cls x = 2)) w).length *
        (List.map (fun x => f q qi x.2) w).prod) * hf
    · have hd := h1 rfl
      have hf : f q qi x.2 = -1 := by rw [hd, f]; ring
      simp only [Fin.mk_one, Fin.isValue, decide_true, if_true, List.length_cons,
        show ((1 : Fin 4) = 0) = False from by decide,
        show ((1 : Fin 4) = 2) = False from by decide,
        show ((1 : Fin 4) = 3) = False from by decide, decide_false,
        Bool.false_eq_true, if_false] at ih ⊢
      rw [show (List.filter (fun x => decide (cls x = 0)) w).length +
        ((List.filter (fun x => decide (cls x = 1)) w).length + 1) +
        (List.filter (fun x => decide (cls x = 2)) w).length =
        ((List.filter (fun x => decide (cls x = 0)) w).length +
        (List.filter (fun x => decide (cls x = 1)) w).length +
        (List.filter (fun x => decide (cls x = 2)) w).length) + 1 by ring, pow_succ]
      linear_combination (-1 : R) * ih + (4 ^ (List.filter (fun x => decide (cls x = 2)) w).length *
        (List.map (fun x => f q qi x.2) w).prod) * hf
    · have hd := h2 rfl
      simp only [Fin.reduceFinMk, Fin.isValue, decide_true, if_true, List.length_cons,
        show ((2 : Fin 4) = 0) = False from by decide,
        show ((2 : Fin 4) = 1) = False from by decide,
        show ((2 : Fin 4) = 3) = False from by decide, decide_false,
        Bool.false_eq_true, if_false] at ih ⊢
      rw [show (List.filter (fun x => decide (cls x = 0)) w).length +
        (List.filter (fun x => decide (cls x = 1)) w).length +
        ((List.filter (fun x => decide (cls x = 2)) w).length + 1) =
        ((List.filter (fun x => decide (cls x = 0)) w).length +
        (List.filter (fun x => decide (cls x = 1)) w).length +
        (List.filter (fun x => decide (cls x = 2)) w).length) + 1 by ring, pow_succ, pow_succ,
        pow_succ]
      have h4 : 4 * f q qi x.2 = -(4 + (q - qi) ^ 2) := by
        rw [four_mul_f, hd]; ring
      linear_combination (-(4 + (q - qi) ^ 2)) * ih +
        (4 ^ (List.filter (fun x => decide (cls x = 2)) w).length *
        (List.map (fun x => f q qi x.2) w).prod) * h4
    · simp only [Fin.reduceFinMk, Fin.isValue, decide_true, if_true,
        show ((3 : Fin 4) = 0) = False from by decide,
        show ((3 : Fin 4) = 1) = False from by decide,
        show ((3 : Fin 4) = 2) = False from by decide, decide_false,
        Bool.false_eq_true, if_false, List.map_cons, List.prod_cons] at ih ⊢
      linear_combination f q qi x.2 * ih

/-- The colour-blind case of the closed form: every letter of `P` also sits at the
midpoint `2d + H_A = 0`. -/
theorem prod_f_blind (q qi : R) (cls : B × R → Fin 4) (hc : ClassOK q qi cls)
    (w : List (B × R)) (hP : ∀ x ∈ w, cls x = 3 → 2 * x.2 + (q - qi) = 0) :
    4 ^ (cnt cls 2 w + cnt cls 3 w) * (w.map fun x => f q qi x.2).prod =
      (-1) ^ w.length * (4 + (q - qi) ^ 2) ^ (cnt cls 2 w + cnt cls 3 w) := by
  induction w with
  | nil => simp [cnt]
  | cons x w ih =>
    have ih := ih (fun y hy => hP y (List.mem_cons_of_mem x hy))
    have hx3 := hP x List.mem_cons_self
    obtain ⟨h0, h1, h2⟩ := hc x
    simp only [cnt, List.filter_cons, List.map_cons, List.prod_cons, List.length_cons] at ih ⊢
    generalize hk : cls x = k at h0 h1 h2 hx3
    have h4 : ∀ d : R, 2 * d + (q - qi) = 0 → 4 * f q qi d = -(4 + (q - qi) ^ 2) := by
      intro d hd; rw [four_mul_f, hd]; ring
    fin_cases k
    · have hf : f q qi x.2 = -1 := by rw [h0 rfl, f]; ring
      simp only [Fin.zero_eta, Fin.isValue,
        show ((0 : Fin 4) = 2) = False from by decide,
        show ((0 : Fin 4) = 3) = False from by decide, decide_false,
        Bool.false_eq_true, if_false] at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 2)) w).length = a at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 3)) w).length = b at ih ⊢
      generalize (List.map (fun x => f q qi x.2) w).prod = P at ih ⊢
      rw [pow_succ]
      linear_combination (-1 : R) * ih + 4 ^ (a + b) * P * hf
    · have hf : f q qi x.2 = -1 := by rw [h1 rfl, f]; ring
      simp only [Fin.mk_one, Fin.isValue,
        show ((1 : Fin 4) = 2) = False from by decide,
        show ((1 : Fin 4) = 3) = False from by decide, decide_false,
        Bool.false_eq_true, if_false] at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 2)) w).length = a at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 3)) w).length = b at ih ⊢
      generalize (List.map (fun x => f q qi x.2) w).prod = P at ih ⊢
      rw [pow_succ]
      linear_combination (-1 : R) * ih + 4 ^ (a + b) * P * hf
    · have hf := h4 _ (h2 rfl)
      simp only [Fin.reduceFinMk, Fin.isValue, decide_true, if_true, List.length_cons,
        show ((2 : Fin 4) = 3) = False from by decide, decide_false,
        Bool.false_eq_true, if_false] at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 2)) w).length = a at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 3)) w).length = b at ih ⊢
      generalize (List.map (fun x => f q qi x.2) w).prod = P at ih ⊢
      rw [show a + 1 + b = (a + b) + 1 by ring, pow_succ, pow_succ, pow_succ]
      linear_combination (-(4 + (q - qi) ^ 2)) * ih + 4 ^ (a + b) * P * hf
    · have hf := h4 _ (hx3 rfl)
      simp only [Fin.reduceFinMk, Fin.isValue, decide_true, if_true, List.length_cons,
        show ((3 : Fin 4) = 2) = False from by decide, decide_false,
        Bool.false_eq_true, if_false] at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 2)) w).length = a at ih ⊢
      generalize (List.filter (fun x => decide (cls x = 3)) w).length = b at ih ⊢
      generalize (List.map (fun x => f q qi x.2) w).prod = P at ih ⊢
      rw [show a + (b + 1) = (a + b) + 1 by ring, pow_succ, pow_succ, pow_succ]
      linear_combination (-(4 + (q - qi) ^ 2)) * ih + 4 ^ (a + b) * P * hf

/-- **The proposition, bundled.** Over a commutative ring with `q · qi = 1` and any
symmetric Coxeter matrix: the normalised quadratic relation and the character values;
multiplicativity `χ_sym(β) χ_alt(β) = ∏ f(d)`; stationarity; the closed form for any
letter classification; the colour-blind corollary; and, when `2` is a unit with inverse `i2`,
the closed form without the factor `4^{n_ud}`, with `(1 + H_A² i2²)^{n_ud}`. -/
theorem chi_sym_alt_closed_form (q qi : R) (hq : q * qi = 1) (hM : ∀ i j, M i j = M j i) :
    (∀ i, sig M q qi i * sig M q qi i = (q - qi) • sig M q qi i + 1) ∧
    (∀ i, chiSym M q hM (sig M q qi i) = q ∧ chiAlt M q hM (sig M q qi i) = -qi) ∧
    (∀ w : List (B × R), chiSym M q hM (wordElt M q qi w) * chiAlt M q hM (wordElt M q qi w) =
      (w.map fun x => f q qi x.2).prod) ∧
    (∀ d : R, 4 * f q qi d = (2 * d + (q - qi)) ^ 2 - (q - qi) ^ 2 - 4) ∧
    (∀ (cls : B × R → Fin 4), ClassOK q qi cls → ∀ w : List (B × R),
      4 ^ cnt cls 2 w * (chiSym M q hM (wordElt M q qi w) * chiAlt M q hM (wordElt M q qi w)) =
        (-1) ^ (cnt cls 0 w + cnt cls 1 w + cnt cls 2 w) *
          (4 + (q - qi) ^ 2) ^ cnt cls 2 w * pProd q qi cls w) ∧
    (∀ (cls : B × R → Fin 4), ClassOK q qi cls → ∀ w : List (B × R),
      (∀ x ∈ w, cls x = 3 → 2 * x.2 + (q - qi) = 0) →
      4 ^ (cnt cls 2 w + cnt cls 3 w) *
          (chiSym M q hM (wordElt M q qi w) * chiAlt M q hM (wordElt M q qi w)) =
        (-1) ^ w.length * (4 + (q - qi) ^ 2) ^ (cnt cls 2 w + cnt cls 3 w)) ∧
    (∀ i2 : R, 2 * i2 = 1 → ∀ (cls : B × R → Fin 4), ClassOK q qi cls → ∀ w : List (B × R),
      chiSym M q hM (wordElt M q qi w) * chiAlt M q hM (wordElt M q qi w) =
        (-1) ^ (cnt cls 0 w + cnt cls 1 w + cnt cls 2 w) *
          (1 + (q - qi) ^ 2 * i2 ^ 2) ^ cnt cls 2 w * pProd q qi cls w) := by
  refine ⟨fun i => sig_sq q qi hq i, fun i => ⟨chiSym_sig q qi hq hM i, chiAlt_sig q qi hM i⟩,
    chi_prod_eq q qi hq hM, four_mul_f q qi, ?_, ?_, ?_⟩
  · intro cls hc w
    rw [chi_prod_eq q qi hq hM]
    exact prod_f_closed q qi cls hc w
  · intro cls hc w hP
    rw [chi_prod_eq q qi hq hM]
    exact prod_f_blind q qi cls hc w hP
  · intro i2 h2 cls hc w
    rw [chi_prod_eq q qi hq hM]
    have e := prod_f_closed q qi cls hc w
    have h4 : (4 : R) * i2 ^ 2 = 1 := by linear_combination (2 * i2 + 1) * h2
    have key : 1 + (q - qi) ^ 2 * i2 ^ 2 = (4 + (q - qi) ^ 2) * i2 ^ 2 := by
      linear_combination -h4
    generalize (w.map fun x => f q qi x.2).prod = X at e ⊢
    generalize cnt cls 2 w = n at e ⊢
    generalize (-1 : R) ^ (cnt cls 0 w + cnt cls 1 w + n) = s at e ⊢
    calc X = (4 * i2 ^ 2) ^ n * X := by rw [h4, one_pow, one_mul]
      _ = (i2 ^ 2) ^ n * (4 ^ n * X) := by rw [mul_pow]; ring
      _ = (i2 ^ 2) ^ n * (s * (4 + (q - qi) ^ 2) ^ n * pProd q qi cls w) := by rw [e]
      _ = s * ((4 + (q - qi) ^ 2) * i2 ^ 2) ^ n * pProd q qi cls w := by rw [mul_pow]; ring
      _ = s * (1 + (q - qi) ^ 2 * i2 ^ 2) ^ n * pProd q qi cls w := by rw [key]

end QOU.MassTheory.Backing.ChiSymAltClosedForm
