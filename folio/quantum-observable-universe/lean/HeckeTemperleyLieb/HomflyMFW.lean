import HeckeTemperleyLieb.OcneanuTracePolynomial
import Mathlib.Algebra.Polynomial.Laurent

/-!
# HOMFLY of a braid closure, and the Morton–Franks–Williams window

Bean `qou-e6db` (step 4), part B.  For a signed braid word `w` on `n + 1` strands with exponent
sum `e`, set

  `P(w) = v^e · Σ_{k ≤ n} c_k · D^{n−k} · v^{−k}`,   `D = z⁻¹ (v⁻¹ − v)`,

where `Σ_k c_k t^k = ptr n (ρ w)` is the Ocneanu trace of the Hecke image `ρ w` as a polynomial in
its Markov parameter `t` (`OcneanuTracePolynomial`), `z = q − qi`, and `ρ` sends `σ_i^{+1}` to
`σ_i` and `σ_i^{−1}` to `σ_i − z` (the inverse when `q · qi = 1`).  Formally this is
`D^n · v^e · tr_t(ρ w)` at `t = (D v)⁻¹`, written so that nothing is inverted except `z`.

## What is proved (ring-first: any `[CommRing K]`, `z · zinv = 1` only where it is used)

* `homfly_window` — **the MFW inequalities**: every exponent of `v` in `P(w)` lies in
  `[e − n, e + n]`, i.e. `e − (n+1) + 1 ≤ mindeg_v P ≤ maxdeg_v P ≤ e + (n+1) − 1`.  The proof is
  the degree count of Franks–Williams: `ptr` has degree `≤ n`, and `D^{n−k} v^{−k}` has
  `v`-degrees in `[−n, n − 2k]`.
* `homfly_skein` — the HOMFLY skein relation `v⁻¹ P(L₊) − v P(L₋) = z P(L₀)` at any crossing.
* `homfly_stab_pos`, `homfly_stab_neg` — invariance under positive and negative stabilisation
  (Markov move I), the second using `z · zinv = 1`.
* `BraidKnotOctonion.MFWFromHomfly.mfwWitness` — for `P(w) ≠ 0`, the `MFWWitness` of `QOU.Knot.MortonFranksWilliams` with its two
  inequalities **proved**, so the braid-index bound `spread + 2 ≤ 2 (n+1)` follows for actual
  braid words.

Conjugation invariance (Markov move II) holds because the trace is cyclic at every value of the
parameter; its polynomial form is not needed for the window and is not stated here.

-- Ref: [franks-williams1987] https://doi.org/10.1090/S0002-9947-1987-0896009-2 (Cor. 2.4)
-- Ref: [morton1988] https://doi.org/10.1017/S0305004100064057
-/

namespace QOU.SchurWeyl.HomflyMFW

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.OcneanuExpectationHecke QOU.SchurWeyl.OcneanuTraceAnyRing
open scoped Polynomial
open LaurentPolynomial

variable {K : Type*} [CommRing K]

/-! ## 1. A window on Laurent polynomials -/

/-- Every exponent of `p` lies in `[a, b]`. -/
def Win (a b : ℤ) (p : K[T;T⁻¹]) : Prop := ∀ i ∈ p.support, a ≤ i ∧ i ≤ b

theorem Win.zero (a b : ℤ) : Win a b (0 : K[T;T⁻¹]) := by simp [Win]

theorem Win.mono {a b a' b' : ℤ} {p : K[T;T⁻¹]} (h : Win a b p) (ha : a' ≤ a) (hb : b ≤ b') :
    Win a' b' p := fun i hi => ⟨ha.trans (h i hi).1, (h i hi).2.trans hb⟩

theorem Win.add {a b : ℤ} {p r : K[T;T⁻¹]} (hp : Win a b p) (hr : Win a b r) :
    Win a b (p + r) := by
  intro i hi
  rcases Finset.mem_union.mp (Finsupp.support_add hi) with h | h
  exacts [hp i h, hr i h]

theorem Win.neg {a b : ℤ} {p : K[T;T⁻¹]} (hp : Win a b p) : Win a b (-p) := by
  intro i hi; rw [Finsupp.support_neg] at hi; exact hp i hi

theorem Win.sub {a b : ℤ} {p r : K[T;T⁻¹]} (hp : Win a b p) (hr : Win a b r) :
    Win a b (p - r) := by
  rw [sub_eq_add_neg]; exact hp.add hr.neg

theorem Win.mul {a b c d : ℤ} {p r : K[T;T⁻¹]} (hp : Win a b p) (hr : Win c d r) :
    Win (a + c) (b + d) (p * r) := by
  classical
  intro i hi
  obtain ⟨x, hx, y, hy, rfl⟩ := Finset.mem_add.mp (AddMonoidAlgebra.support_mul p r hi)
  exact ⟨add_le_add (hp x hx).1 (hr y hy).1, add_le_add (hp x hx).2 (hr y hy).2⟩

theorem Win.T (k : ℤ) : Win k k (T k : K[T;T⁻¹]) := by
  intro i hi
  have := Finsupp.support_single_subset hi
  simp at this; omega

theorem Win.C (c : K) : Win 0 0 (C c : K[T;T⁻¹]) := by
  intro i hi
  rw [← single_eq_C] at hi
  have := Finsupp.support_single_subset hi
  simp at this; omega

theorem Win.sum {ι : Type*} (s : Finset ι) {a b : ℤ} (f : ι → K[T;T⁻¹])
    (h : ∀ i ∈ s, Win a b (f i)) : Win a b (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using Win.zero a b
  | insert j s hj ih =>
      rw [Finset.sum_insert hj]
      exact (h j (Finset.mem_insert_self j s)).add
        (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

theorem Win.pow {a b : ℤ} {p : K[T;T⁻¹]} (hp : Win a b p) :
    ∀ m : ℕ, Win (m * a) (m * b) (p ^ m)
  | 0 => by simpa using (Win.T (K := K) 0)
  | m + 1 => by
      rw [pow_succ]
      have := (Win.pow hp m).mul hp
      refine this.mono ?_ ?_ <;> push_cast <;> linarith

/-! ## 2. Homogenising the trace polynomial -/

variable (zinv : K)

/-- `D = zinv · (v⁻¹ − v)`, the value of the extra unlinked loop. -/
noncomputable def D : K[T;T⁻¹] := C zinv * (T (-1) - T 1)

theorem Win_D : Win (-1) 1 (D zinv) := by
  have h := (Win.C (K := K) zinv).mul ((Win.T (K := K) (-1)).mono le_rfl (by norm_num : (-1:ℤ) ≤ 1)
    |>.sub ((Win.T (K := K) 1).mono (by norm_num : (-1:ℤ) ≤ 1) le_rfl))
  simpa [D] using h

/-- `Hom n p = Σ_{k ≤ n} p_k · D^{n−k} · v^{−k}`. -/
noncomputable def Hom (n : ℕ) (p : K[X]) : K[T;T⁻¹] :=
  ∑ k ∈ Finset.range (n + 1), C (p.coeff k) * D zinv ^ (n - k) * T (-(k : ℤ))

theorem Hom_add (n : ℕ) (p r : K[X]) : Hom zinv n (p + r) = Hom zinv n p + Hom zinv n r := by
  simp only [Hom, Polynomial.coeff_add, map_add, add_mul, Finset.sum_add_distrib]

theorem Hom_smul (n : ℕ) (c : K) (p : K[X]) : Hom zinv n (c • p) = C c * Hom zinv n p := by
  simp only [Hom, Polynomial.coeff_smul, smul_eq_mul, map_mul, Finset.mul_sum, mul_assoc]

theorem Win_Hom (n : ℕ) (p : K[X]) : Win (-(n : ℤ)) n (Hom zinv n p) := by
  refine Win.sum _ _ fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  have h := ((Win.C (K := K) (p.coeff k)).mul ((Win_D zinv).pow (n - k))).mul
    (Win.T (K := K) (-(k : ℤ)))
  refine h.mono ?_ ?_ <;> push_cast [Nat.cast_sub hk'] <;> linarith

/-- Raising the level of a polynomial of degree `≤ n` multiplies by `D`. -/
theorem Hom_succ (n : ℕ) (p : K[X]) (hp : p.natDegree ≤ n) :
    Hom zinv (n + 1) p = D zinv * Hom zinv n p := by
  rw [Hom, Finset.sum_range_succ, Polynomial.coeff_eq_zero_of_natDegree_lt (by omega), map_zero, zero_mul,
    zero_mul, add_zero, Hom, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [show n + 1 - k = n - k + 1 by omega, pow_succ]; ring

/-- Multiplying by the Markov parameter multiplies by `v⁻¹`. -/
theorem Hom_X_mul (n : ℕ) (p : K[X]) :
    Hom zinv (n + 1) (Polynomial.X * p) = T (-1) * Hom zinv n p := by
  rw [Hom, Finset.sum_range_succ', Hom, Finset.mul_sum]
  simp only [Polynomial.coeff_X_mul, Polynomial.coeff_X_mul_zero, map_zero, zero_mul, add_zero]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [show n + 1 - (k + 1) = n - k by omega,
    show (-((k + 1 : ℕ) : ℤ)) = -1 + -(k : ℤ) by push_cast; ring, T_add]; ring

/-! ## 3. Braid words and their Hecke images -/

variable (q qi : K)

/-- A signed letter `(i, true) = σ_i`, `(i, false) = σ_i⁻¹`. -/
abbrev Letter (n : ℕ) := Fin n × Bool

/-- `ρ(σ_i) = σ_i`, `ρ(σ_i⁻¹) = σ_i − (q − qi)`. -/
noncomputable def letterImage (n : ℕ) : Letter n → Hecke K q qi n
  | (i, true) => σ K q qi n i
  | (i, false) => σ K q qi n i - (q - qi) • 1

noncomputable def wordImage (n : ℕ) (w : List (Letter n)) : Hecke K q qi n :=
  (w.map (letterImage q qi n)).prod

/-- Exponent sum (writhe) of a word. -/
def expSum {n : ℕ} (w : List (Letter n)) : ℤ := (w.map fun l => if l.2 then (1 : ℤ) else -1).sum

/-- Push a word up one level (`σ_i ↦ σ_i`). -/
def lift {n : ℕ} (w : List (Letter n)) : List (Letter (n + 1)) := w.map fun l => (l.1.castSucc, l.2)

theorem wordImage_lift (n : ℕ) (w : List (Letter n)) :
    wordImage q qi (n + 1) (lift w) = heckeIncl K q qi n (wordImage q qi n w) := by
  induction w with
  | nil => simp [wordImage, lift]
  | cons l w ih =>
      obtain ⟨i, b⟩ := l
      simp only [wordImage, lift, List.map_cons, List.prod_cons, map_mul] at ih ⊢
      rw [← ih]; congr 1
      cases b <;> simp [letterImage, heckeIncl_σ, map_sub, map_smul]

theorem expSum_lift {n : ℕ} (w : List (Letter n)) : expSum (lift w) = expSum w := by
  simp [expSum, lift, Function.comp_def]

theorem expSum_append {n : ℕ} (u w : List (Letter n)) : expSum (u ++ w) = expSum u + expSum w := by
  simp [expSum]

/-! ## 4. HOMFLY of a braid word -/

/-- **HOMFLY of the closure of a braid word on `n + 1` strands.** -/
noncomputable def homfly (n : ℕ) (w : List (Letter n)) : K[T;T⁻¹] :=
  T (expSum w) * Hom zinv n (ptr q qi n (wordImage q qi n w))

/-- **The Morton–Franks–Williams window.** -/
theorem homfly_window (n : ℕ) (w : List (Letter n)) :
    Win (expSum w - n) (expSum w + n) (homfly zinv q qi n w) := by
  have := (Win.T (K := K) (expSum w)).mul (Win_Hom zinv n (ptr q qi n (wordImage q qi n w)))
  simpa [homfly, sub_eq_add_neg] using this

/-- `ptr` on `ι x · σ` and on `ι x`. -/
theorem ptr_incl_mul_top (n : ℕ) (x : Hecke K q qi n) :
    ptr q qi (n + 1) (heckeIncl K q qi n x * top q qi n) = Polynomial.X * ptr q qi n x := by
  simp only [ptr, LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
    LinearMap.mulLeft_apply, LinearMap.sub_apply, condExp_incl_mul_top, zero_smul, one_smul,
    sub_zero, map_zero, zero_add]

theorem ptr_incl (n : ℕ) (x : Hecke K q qi n) :
    ptr q qi (n + 1) (heckeIncl K q qi n x) = ptr q qi n x := by
  simp only [ptr, LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
    LinearMap.mulLeft_apply, LinearMap.sub_apply, condExp_incl, sub_self, map_zero, mul_zero,
    add_zero]

/-- **Markov move I, positive.** -/
theorem homfly_stab_pos (n : ℕ) (w : List (Letter n)) :
    homfly zinv q qi (n + 1) (lift w ++ [(Fin.last n, true)]) = homfly zinv q qi n w := by
  have hw : wordImage q qi (n + 1) (lift w ++ [(Fin.last n, true)])
      = heckeIncl K q qi n (wordImage q qi n w) * top q qi n := by
    rw [wordImage, List.map_append, List.prod_append, ← wordImage, wordImage_lift]
    simp [letterImage, top]
  rw [homfly, hw, ptr_incl_mul_top, Hom_X_mul, expSum_append, expSum_lift, homfly]
  simp only [expSum, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, if_true, add_zero]
  rw [T_add, mul_assoc, ← mul_assoc (T 1), ← T_add]; norm_num

/-- **Markov move I, negative** (uses `z · zinv = 1`). -/
theorem homfly_stab_neg (hz : (q - qi) * zinv = 1) (n : ℕ) (w : List (Letter n)) :
    homfly zinv q qi (n + 1) (lift w ++ [(Fin.last n, false)]) = homfly zinv q qi n w := by
  have hw : wordImage q qi (n + 1) (lift w ++ [(Fin.last n, false)])
      = heckeIncl K q qi n (wordImage q qi n w) * top q qi n
        - (q - qi) • heckeIncl K q qi n (wordImage q qi n w) := by
    rw [wordImage, List.map_append, List.prod_append, ← wordImage, wordImage_lift]
    simp [letterImage, top, mul_sub]
  have hdeg := natDegree_ptr_le q qi n (wordImage q qi n w)
  rw [homfly, hw, map_sub, map_smul, ptr_incl_mul_top, ptr_incl, sub_eq_add_neg, Hom_add,
    ← neg_smul, Hom_smul, Hom_X_mul, Hom_succ zinv n _ hdeg, expSum_append, expSum_lift, homfly]
  simp only [expSum, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Bool.false_eq_true,
    if_false, add_zero]
  have hCD : C (-(q - qi)) * D zinv = T 1 - T (-1) := by
    rw [D, ← mul_assoc, ← map_mul, neg_mul, hz, map_neg, map_one]; ring
  rw [← mul_assoc (C _), hCD, ← add_mul, show T (-1) + (T 1 - T (-1)) = (T 1 : K[T;T⁻¹]) by ring,
    ← mul_assoc, ← T_add]; norm_num

/-- **The HOMFLY skein relation** `v⁻¹ P(L₊) − v P(L₋) = z P(L₀)`. -/
theorem homfly_skein (n : ℕ) (u w : List (Letter n)) (i : Fin n) :
    T (-1) * homfly zinv q qi n (u ++ (i, true) :: w)
        - T 1 * homfly zinv q qi n (u ++ (i, false) :: w)
      = C (q - qi) * homfly zinv q qi n (u ++ w) := by
  have hplus : wordImage q qi n (u ++ (i, true) :: w)
      = wordImage q qi n u * σ K q qi n i * wordImage q qi n w := by
    simp [wordImage, List.prod_append, letterImage, mul_assoc]
  have hminus : wordImage q qi n (u ++ (i, false) :: w)
      = wordImage q qi n u * σ K q qi n i * wordImage q qi n w
        - (q - qi) • (wordImage q qi n u * wordImage q qi n w) := by
    simp [wordImage, List.prod_append, letterImage, mul_assoc, sub_mul, mul_sub]
  have h0 : wordImage q qi n (u ++ w) = wordImage q qi n u * wordImage q qi n w := by
    simp [wordImage, List.prod_append]
  have hep : expSum (u ++ (i, true) :: w) = (expSum u + expSum w) + 1 := by
    simp [expSum]; ring
  have hem : expSum (u ++ (i, false) :: w) = (expSum u + expSum w) - 1 := by
    simp [expSum]; ring
  rw [homfly, homfly, homfly, hplus, hminus, h0, hep, hem, expSum_append, map_sub, map_smul,
    sub_eq_add_neg (ptr q qi n _), Hom_add, ← neg_smul, Hom_smul, map_neg, T_add, T_sub]
  have h1 : (T (-1) : K[T;T⁻¹]) * T 1 = 1 := by rw [← T_add]; simp
  linear_combination (C (q - qi) * T (expSum u + expSum w)
    * Hom zinv n (ptr q qi n (wordImage q qi n u * wordImage q qi n w))) * h1

end QOU.SchurWeyl.HomflyMFW
