import HeckeTemperleyLieb.HeckeDim3Indep
import Mathlib.Tactic.Module

/-!
# QOU.Confinement.He4NormalForm — when the helium-4 normal form has no negative coefficient

The demand of an element of `H_3(q)` is the total of its negative coefficients in the basis
`1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀`. `rem:nuclear-operator-regimes` records a construction of the
nuclei in `H_3(q)`. A nucleon is `(σ₀σ₁⁻¹)³` times three quark crossings, where a crossing is
`σ`, `σ - h/2` or `σ - h`, and `h = q - q⁻¹`. The nucleons are joined by binding operators. For
helium-4 the nucleons are `p, p, n, n` and the recorded operators are `(σ₀σ₁)²σ₀, L₊, L₊`, with
`L₊ = σ₀σ₁`.

Put `h = 2t`. Over every ordered commutative ring (`he4_demand`):

* if `0 ≤ t` and `10 t² ≤ 1`, all six coefficients are non-negative, so the demand is
  zero;
* if `0 < t` and `1 ≤ 6 t²`, the coefficient of `σ₁σ₀` is negative;
* if `L₊` is used at all three steps, then the coefficient of `σ₀` is
  negative for `0 < t` and `28 t² ≤ 1`.

So the closure is a theorem about the recorded operators and small `h`. It is not a property of `L₊`
alone, and it does not hold for every `q`.

*Proof.* Right multiplication by `σ_i - k t` acts on the coefficients, which are polynomials in `t`
with integer coefficients. The computation is done on lists of integers (`prod_eq_comb`). Then
`le_ev` and `ev_le` bound a polynomial on an interval by a Horner scheme with integer rounding.
-/

set_option autoImplicit false

namespace QOU.Confinement.He4NormalForm

/-! ### Integer polynomials as lists -/

section Lists

variable {R : Type*} [CommRing R]

/-- The value of the polynomial with coefficient list `P`. -/
def ev : List ℤ → R → R
  | [], _ => 0
  | c :: P, s => c + s * ev P s

/-- The sum of two polynomials. -/
def add : List ℤ → List ℤ → List ℤ
  | [], Q => Q
  | P, [] => P
  | a :: P, b :: Q => (a + b) :: add P Q

/-- The product with `k t`. -/
def mulT (k : ℤ) (P : List ℤ) : List ℤ := 0 :: P.map (k * ·)

theorem ev_add (P Q : List ℤ) (s : R) : ev (add P Q) s = ev P s + ev Q s := by
  induction P generalizing Q with
  | nil => simp [add, ev]
  | cons a P ih =>
    cases Q with
    | nil => simp [add, ev]
    | cons b Q => simp only [add, ev, ih, Int.cast_add]; ring

theorem ev_map (k : ℤ) (P : List ℤ) (s : R) : ev (P.map (k * ·)) s = k * ev P s := by
  induction P with
  | nil => simp [ev]
  | cons a P ih => simp only [List.map_cons, ev, ih, Int.cast_mul]; ring

theorem ev_mulT (k : ℤ) (P : List ℤ) (s : R) : ev (mulT k P) s = k * s * ev P s := by
  rw [mulT, ev, ev_map]; push_cast; ring

/-- The coefficients of even and of odd degree. -/
def split : List ℤ → List ℤ × List ℤ
  | [] => ([], [])
  | c :: P => (c :: (split P).2, (split P).1)

theorem ev_split (P : List ℤ) (t : R) :
    ev P t = ev (split P).1 (t ^ 2) + t * ev (split P).2 (t ^ 2) := by
  induction P with
  | nil => simp [split, ev]
  | cons c P ih => simp only [split, ev]; rw [ih]; ring

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- A lower bound for a polynomial on `[0, 1/M]`. -/
def lower (M : ℤ) : List ℤ → ℤ
  | [] => 0
  | c :: P => c + min 0 (lower M P / M)

theorem le_ev {M : ℤ} (hM : 0 < M) {s : R} (h0 : 0 ≤ s) (h1 : M * s ≤ 1) (P : List ℤ) :
    (lower M P : R) ≤ ev P s := by
  induction P with
  | nil => simp [lower, ev]
  | cons c P ih =>
    have h2 : ((min 0 (lower M P / M) : ℤ) : R) ≤ s * ev P s := by
      rcases le_total 0 (lower M P) with hb | hb
      · have h3 : min 0 (lower M P / M) = 0 := min_eq_left (Int.ediv_nonneg hb hM.le)
        rw [h3, Int.cast_zero]
        exact mul_nonneg h0 ((Int.cast_nonneg hb).trans ih)
      · have h3 : lower M P / M ≤ 0 := Int.ediv_nonpos_of_nonpos_of_neg hb hM
        rw [min_eq_right h3]
        have h4 : M * (lower M P / M) ≤ lower M P := Int.mul_ediv_self_le hM.ne'
        have h5 : (M : R) * ((lower M P / M : ℤ) : R) ≤ (lower M P : R) := by exact_mod_cast h4
        have h6 : ((lower M P / M : ℤ) : R) ≤ 0 := by exact_mod_cast h3
        nlinarith [mul_le_mul_of_nonneg_left (h5.trans ih) h0,
          mul_nonneg (sub_nonneg.2 h1) (neg_nonneg.2 h6)]
    simp only [lower, ev, Int.cast_add]
    exact add_le_add le_rfl h2

/-- An upper bound for a polynomial on `[1/M, ∞)`, valid when all its values are at most zero. -/
def upper (M : ℤ) : List ℤ → ℤ
  | [] => 0
  | c :: P => c + -(-upper M P / M)

/-- All partial bounds are at most zero. -/
def upperOk (M : ℤ) : List ℤ → Bool
  | [] => true
  | _ :: P => decide (upper M P ≤ 0) && upperOk M P

theorem ev_le {M : ℤ} (hM : 0 < M) {s : R} (h0 : 0 ≤ s) (h1 : 1 ≤ M * s) (P : List ℤ)
    (hP : upperOk M P = true) : ev P s ≤ (upper M P : R) := by
  induction P with
  | nil => simp [upper, ev]
  | cons c P ih =>
    rw [upperOk, Bool.and_eq_true, decide_eq_true_eq] at hP
    have h3 : 0 ≤ -upper M P / M := Int.ediv_nonneg (neg_nonneg.2 hP.1) hM.le
    have h4 : M * (-upper M P / M) ≤ -upper M P := Int.mul_ediv_self_le hM.ne'
    have h5 : (M : R) * ((-upper M P / M : ℤ) : R) ≤ -(upper M P : R) := by exact_mod_cast h4
    have h6 : (0 : R) ≤ ((-upper M P / M : ℤ) : R) := by exact_mod_cast h3
    have h7 : s * ev P s ≤ ((-(-upper M P / M) : ℤ) : R) := by
      rw [Int.cast_neg]
      nlinarith [mul_le_mul_of_nonneg_left (ih hP.2) h0, mul_le_mul_of_nonneg_left h5 h0,
        mul_nonneg (sub_nonneg.2 h1) h6]
    simp only [upper, ev, Int.cast_add]
    exact add_le_add le_rfl h7

end Lists

/-! ### Words in the Hecke algebra -/

/-- Six coefficient lists, for `1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀`. -/
structure Vec where
  /-- The coefficient of `1`. -/
  c0 : List ℤ
  /-- The coefficient of `σ₀`. -/
  c1 : List ℤ
  /-- The coefficient of `σ₁`. -/
  c2 : List ℤ
  /-- The coefficient of `σ₀σ₁`. -/
  c3 : List ℤ
  /-- The coefficient of `σ₁σ₀`. -/
  c4 : List ℤ
  /-- The coefficient of `σ₀σ₁σ₀`. -/
  c5 : List ℤ

/-- Right multiplication by `σ₀ - k t` (`false`) or by `σ₁ - k t` (`true`). -/
def Vec.step (v : Vec) : Bool × ℤ → Vec
  | (false, k) => ⟨add v.c1 (mulT (-k) v.c0), add v.c0 (mulT (2 - k) v.c1),
      add v.c4 (mulT (-k) v.c2), add v.c5 (mulT (-k) v.c3),
      add v.c2 (mulT (2 - k) v.c4), add v.c3 (mulT (2 - k) v.c5)⟩
  | (true, k) => ⟨add v.c2 (mulT (-k) v.c0), add v.c3 (mulT (-k) v.c1),
      add v.c0 (mulT (2 - k) v.c2), add v.c1 (mulT (2 - k) v.c3),
      add v.c5 (mulT (-k) v.c4), add v.c4 (mulT (2 - k) v.c5)⟩

/-- The normal form of a word of factors. -/
def normalForm (w : List (Bool × ℤ)) : Vec := w.foldl Vec.step ⟨[1], [], [], [], [], []⟩

section Hecke

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E] (t : R) (a b : E)

/-- The element with the given coefficients. -/
def comb (v : Vec) : E :=
  ev v.c0 t • (1 : E) + ev v.c1 t • a + ev v.c2 t • b + ev v.c3 t • (a * b) + ev v.c4 t • (b * a) +
    ev v.c5 t • (a * b * a)

/-- The factor `σ - k t`. -/
def factor (f : Bool × ℤ) : E := cond f.1 b a - ((f.2 : R) * t) • (1 : E)

variable {t a b}

theorem comb_mul_factor (ha : a * a = (2 * t) • a + 1) (hb : b * b = (2 * t) • b + 1)
    (hab : a * b * a = b * a * b) (v : Vec) (f : Bool × ℤ) :
    comb t a b v * factor t a b f = comb t a b (v.step f) := by
  obtain ⟨i, k⟩ := f
  have h1 : b * a * a = (2 * t) • (b * a) + b := by
    rw [mul_assoc, ha, mul_add, mul_one, mul_smul_comm]
  have h2 : a * b * a * a = (2 * t) • (a * b * a) + a * b := by
    rw [mul_assoc (a * b), ha, mul_add, mul_one, mul_smul_comm]
  have h3 : a * b * b = (2 * t) • (a * b) + a := by
    rw [mul_assoc, hb, mul_add, mul_one, mul_smul_comm]
  have h4 : a * b * a * b = (2 * t) • (a * b * a) + b * a := by
    rw [hab, mul_assoc (b * a), hb, mul_add, mul_one, mul_smul_comm]
  cases i
  · simp only [comb, factor, Vec.step, cond_false, mul_sub, add_mul, smul_mul_assoc, one_mul,
      ha, h1, h2, mul_smul_comm, mul_one, ev_add, ev_mulT]
    push_cast
    module
  · simp only [comb, factor, Vec.step, cond_true, mul_sub, add_mul, smul_mul_assoc, one_mul,
      hb, h3, h4, ← hab, mul_smul_comm, mul_one, ev_add, ev_mulT]
    push_cast
    module

/-- **A word of factors is the combination given by its normal form.** -/
theorem prod_eq_comb (ha : a * a = (2 * t) • a + 1) (hb : b * b = (2 * t) • b + 1)
    (hab : a * b * a = b * a * b) (w : List (Bool × ℤ)) :
    (w.map (factor t a b)).prod = comb t a b (normalForm w) := by
  have h : ∀ v : Vec, comb t a b v * (w.map (factor t a b)).prod =
      comb t a b (w.foldl Vec.step v) := by
    induction w with
    | nil => intro v; simp
    | cons f w ih =>
      intro v
      rw [List.map_cons, List.prod_cons, ← mul_assoc, comb_mul_factor ha hb hab, ih]
      rfl
  have h0 := h ⟨[1], [], [], [], [], []⟩
  simpa [comb, ev, normalForm] using h0

end Hecke

/-! ### The nuclei -/

/-- `(σ₀σ₁⁻¹)³`, with `σ₁⁻¹ = σ₁ - h`. -/
def confine : List (Bool × ℤ) :=
  [(false, 0), (true, 2), (false, 0), (true, 2), (false, 0), (true, 2)]

/-- The proton `uud`: crossings `uu, ud, ud`. -/
def proton : List (Bool × ℤ) := confine ++ [(false, 0), (false, 1), (true, 1)]

/-- The neutron `udd`: crossings `ud, ud, dd`. -/
def neutron : List (Bool × ℤ) := confine ++ [(false, 1), (false, 1), (true, 2)]

/-- `L₊ = σ₀σ₁`. -/
def lPlus : List (Bool × ℤ) := [(false, 0), (true, 0)]

/-- The five-crossing operator `(σ₀σ₁)²σ₀`. -/
def fiveCrossing : List (Bool × ℤ) := lPlus ++ lPlus ++ [(false, 0)]

/-- Helium-4 with the recorded operators. -/
def he4 : List (Bool × ℤ) :=
  proton ++ fiveCrossing ++ proton ++ lPlus ++ neutron ++ lPlus ++ neutron

/-- Helium-4 with `L₊` at every step. -/
def he4LPlus : List (Bool × ℤ) :=
  proton ++ lPlus ++ proton ++ lPlus ++ neutron ++ lPlus ++ neutron

section Signs

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {t : R}

theorem ev_nonneg {M : ℤ} (hM : 0 < M) (h0 : 0 ≤ t) (h1 : M * t ^ 2 ≤ 1) {P : List ℤ}
    (hP : 0 ≤ lower M (split P).1 ∧ 0 ≤ lower M (split P).2) : 0 ≤ ev P t := by
  rw [ev_split]
  have hs := sq_nonneg t
  exact add_nonneg ((Int.cast_nonneg hP.1).trans (le_ev hM hs h1 _))
    (mul_nonneg h0 ((Int.cast_nonneg hP.2).trans (le_ev hM hs h1 _)))

theorem he4_coeffs_nonneg (h0 : 0 ≤ t) (h1 : 10 * t ^ 2 ≤ 1) :
    0 ≤ ev (normalForm he4).c0 t ∧ 0 ≤ ev (normalForm he4).c1 t ∧ 0 ≤ ev (normalForm he4).c2 t ∧
    0 ≤ ev (normalForm he4).c3 t ∧ 0 ≤ ev (normalForm he4).c4 t ∧ 0 ≤ ev (normalForm he4).c5 t := by
  have h1' : ((10 : ℤ) : R) * t ^ 2 ≤ 1 := by exact_mod_cast h1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    exact ev_nonneg (by norm_num) h0 h1' (by decide +kernel)

theorem he4_coeff_neg (h0 : 0 < t) (h1 : 1 ≤ 6 * t ^ 2) : ev (normalForm he4).c4 t < 0 := by
  have h1' : 1 ≤ ((6 : ℤ) : R) * t ^ 2 := by exact_mod_cast h1
  have hs := sq_nonneg t
  rw [ev_split]
  have e1 := ev_le (by norm_num) hs h1' (split (normalForm he4).c4).1 (by decide +kernel)
  have e2 := ev_le (by norm_num) hs h1' (split (normalForm he4).c4).2 (by decide +kernel)
  have u1 : upper 6 (split (normalForm he4).c4).1 ≤ 0 := by decide +kernel
  have u2 : upper 6 (split (normalForm he4).c4).2 < 0 := by decide +kernel
  exact add_neg_of_nonpos_of_neg (e1.trans (Int.cast_nonpos.2 u1))
    (mul_neg_of_pos_of_neg h0 (e2.trans_lt (Int.cast_lt_zero.2 u2)))

theorem he4LPlus_coeff_neg (h0 : 0 < t) (h1 : 28 * t ^ 2 ≤ 1) :
    ev (normalForm he4LPlus).c1 t < 0 := by
  have h1' : ((28 : ℤ) : R) * t ^ 2 ≤ 1 := by exact_mod_cast h1
  have hs : 0 < t ^ 2 := pow_pos h0 2
  have key : ∀ P : List ℤ, 0 ≤ lower 28 ((split P).1.map (-1 * ·)) → (split P).2.head? = some 0 →
      0 < lower 28 ((split P).2.tail.map (-1 * ·)) → ev P t < 0 := by
    intro P hP1 hP2 hP3
    have e1 := (Int.cast_nonneg hP1).trans (le_ev (by norm_num) hs.le h1' _)
    have e2 := (Int.cast_pos.2 hP3).trans_le (le_ev (by norm_num) hs.le h1' _)
    rw [ev_map, Int.cast_neg, Int.cast_one, neg_one_mul] at e1 e2
    rw [ev_split, ← List.cons_head?_tail (Option.mem_def.2 hP2), ev, Int.cast_zero, zero_add]
    exact add_neg_of_nonpos_of_neg (neg_nonneg.1 e1)
      (mul_neg_of_pos_of_neg h0 (mul_neg_of_pos_of_neg hs (neg_pos.1 e2)))
  exact key _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

end Signs

/-! ### The statement in `H_3(q)` -/

section Demand

open QOU.SchurWeyl

variable {R : Type*} [CommRing R] [LinearOrder R] {q qi t : R}

variable (q qi t) in
/-- The element of `H_3(q)` given by a word of factors. -/
noncomputable def element (w : List (Bool × ℤ)) : Hecke R q qi 2 :=
  (w.map (factor t (Hecke.σ R q qi 2 0) (Hecke.σ R q qi 2 1))).prod

/-- An element of `H_3(q)` has zero demand if it is a combination of the six words with
non-negative coefficients. -/
def IsDemandClosed (x : Hecke R q qi 2) : Prop :=
  ∃ c : Fin 6 → R, (∀ i, 0 ≤ c i) ∧ x = ∑ i, c i • sixFamily q qi i

/-- The coefficients of a word of factors. -/
def coeffs (t : R) (v : Vec) : Fin 6 → R :=
  ![ev v.c0 t, ev v.c1 t, ev v.c2 t, ev v.c3 t, ev v.c4 t, ev v.c5 t]

omit [LinearOrder R] in
theorem element_eq (hq : q * qi = 1) (ht : q - qi = 2 * t) (w : List (Bool × ℤ)) :
    element q qi t w = ∑ i, coeffs t (normalForm w) i • sixFamily q qi i := by
  have h2 : ∀ i, Hecke.σ R q qi 2 i * Hecke.σ R q qi 2 i =
      (2 * t) • Hecke.σ R q qi 2 i + 1 := by
    intro i
    rw [← ht]
    simpa [hq] using Hecke.σ_quadratic R q qi 2 i
  rw [element, prod_eq_comb (h2 0) (h2 1) HeckeDim3.braid3]
  simp [comb, coeffs, sixFamily, Fin.sum_univ_six]

theorem coeffs_nonneg (v : Vec) : (∀ i, 0 ≤ coeffs t v i) ↔ 0 ≤ ev v.c0 t ∧ 0 ≤ ev v.c1 t ∧
    0 ≤ ev v.c2 t ∧ 0 ≤ ev v.c3 t ∧ 0 ≤ ev v.c4 t ∧ 0 ≤ ev v.c5 t := by
  simp [coeffs, Fin.forall_fin_succ]

/-- The coefficients are unique, so the demand is zero exactly when none of them is negative. -/
theorem isDemandClosed_iff (hq : q * qi = 1) (ht : q - qi = 2 * t) (w : List (Bool × ℤ)) :
    IsDemandClosed (element q qi t w) ↔ ∀ i, 0 ≤ coeffs t (normalForm w) i := by
  rw [element_eq hq ht]
  refine ⟨fun ⟨c, hc, h⟩ i => ?_, fun h => ⟨_, h, rfl⟩⟩
  have h0 := Fintype.linearIndependent_iff.1 (sixFamily_indep hq)
    (coeffs t (normalForm w) - c) (by
      simp only [Pi.sub_apply, sub_smul, Finset.sum_sub_distrib]
      exact sub_eq_zero.2 h) i
  rw [sub_eq_zero.1 (show _ - c i = 0 from h0)]
  exact hc i

variable [IsStrictOrderedRing R]

-- Ref: [leitner2026]
/-- **Helium-4 has zero demand for small `h`, and not for all `h`.** Let `q` be a unit in an ordered
commutative ring, with `q - q⁻¹ = 2t`. Then in `H_3(q)`:

1. with the recorded operators, helium-4 has zero demand if `0 ≤ t` and `10 t² ≤ 1`;
2. it does not have zero demand if `0 < t` and `1 ≤ 6 t²`;
3. with `L₊` at every step it does not have zero demand if `0 < t` and `28 t² ≤ 1`. -/
theorem he4_demand (hq : q * qi = 1) (ht : q - qi = 2 * t) :
    (0 ≤ t → 10 * t ^ 2 ≤ 1 → IsDemandClosed (element q qi t he4)) ∧
    (0 < t → 1 ≤ 6 * t ^ 2 → ¬ IsDemandClosed (element q qi t he4)) ∧
    (0 < t → 28 * t ^ 2 ≤ 1 → ¬ IsDemandClosed (element q qi t he4LPlus)) := by
  simp only [isDemandClosed_iff hq ht, coeffs_nonneg]
  exact ⟨he4_coeffs_nonneg, fun h0 h1 h => (he4_coeff_neg h0 h1).not_ge h.2.2.2.2.1,
    fun h0 h1 h => (he4LPlus_coeff_neg h0 h1).not_ge h.2.1⟩

end Demand

end QOU.Confinement.He4NormalForm
