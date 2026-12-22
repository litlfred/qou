import QOU.MathlibExt.HasseWeil.CoprimeForms
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic

/-!
# The degree of `Frob - 1` counts points

The numerator of `x(Frob - 1)` has degree `2 q + 1` and its denominator is `(t ^ q - t) ^ 2`.
Cancelling `(t - a) ^ (2 - n a)` for each `a` in `F`, where `n a` is the number of points of the
curve above `a`, leaves a coprime pair of degree `1 + ∑ n a` (`count_reduce`). The argument is about
polynomials only.
-/

set_option autoImplicit false

open Polynomial

namespace WeierstrassCurve.Manin

variable {F : Type*} [Field F]

theorem natDegree_eq_of_sum_prod {M M' : F[X]} {m : ℕ} (h : M * M' ≠ 0)
    (hs : (M + M').natDegree ≤ m) (hp : (M * M').natDegree = 2 * m) : M.natDegree = m := by
  have h1 := left_ne_zero_of_mul h
  have h2 := right_ne_zero_of_mul h
  rw [natDegree_mul h1 h2] at hp
  rcases lt_trichotomy M.natDegree M'.natDegree with hl | hl | hl
  · rw [natDegree_add_eq_right_of_natDegree_lt hl] at hs; omega
  · omega
  · rw [natDegree_add_eq_left_of_natDegree_lt hl] at hs; omega

theorem isCoprime_X_sub_C {p : F[X]} {a : F} (h : p.eval a ≠ 0) :
    IsCoprime p (Polynomial.X - C a) := by
  refine ((irreducible_X_sub_C a).coprime_iff_not_dvd.2 ?_).symm
  rw [dvd_iff_isRoot]; exact h

theorem formB_natDegree (W : WeierstrassCurve F) {q : ℕ} (hq : 1 ≤ q) :
    (formB W (Polynomial.X ^ q) 1).natDegree ≤ 2 * q + 1 := by
  have hX : ∀ (a : F) {n : ℕ}, n ≤ 2 * q + 1 → (C a * Polynomial.X ^ n).natDegree ≤ 2 * q + 1 :=
    fun a n h => (natDegree_C_mul_X_pow_le a n).trans h
  have e : formB W (Polynomial.X ^ q) 1 = C 2 * Polynomial.X ^ (2 * q + 1)
      + C 2 * Polynomial.X ^ (q + 2) + C W.b₂ * Polynomial.X ^ (q + 1)
      + C W.b₄ * Polynomial.X ^ q + C W.b₄ * Polynomial.X ^ 1 + C W.b₆ * Polynomial.X ^ 0 := by
    simp only [formB, map_ofNat]; ring
  rw [e]
  refine natDegree_add_le_of_degree_le (natDegree_add_le_of_degree_le
    (natDegree_add_le_of_degree_le (natDegree_add_le_of_degree_le
      (natDegree_add_le_of_degree_le ?_ ?_) ?_) ?_) ?_) ?_ <;> exact hX _ (by omega)

theorem formC_natDegree (W : WeierstrassCurve F) {q : ℕ} (hq : 2 ≤ q) :
    (formC W (Polynomial.X ^ q) 1).natDegree = 2 * q + 2 := by
  have hd : IsDeg (Polynomial.X ^ q : F[X]) 1 q :=
    ⟨natDegree_X_pow_le q, by simp, Or.inl (by simp)⟩
  obtain ⟨-, -, h1, h2⟩ := coeff_forms W hd
  refine natDegree_eq_of_le_of_coeff_ne_zero h1 (h2.resolve_left ?_)
  rw [not_not]
  apply coeff_eq_zero_of_natDegree_lt
  rw [formA, mul_one]
  have : (Polynomial.X ^ q - Polynomial.X : F[X]).natDegree ≤ q :=
    natDegree_sub_le_of_le (n := q) (natDegree_X_pow_le q) (natDegree_X_le.trans (by omega))
      |>.trans (by simp)
  exact lt_of_le_of_lt (natDegree_pow_le_of_le 2 this) (by omega)

variable [Fintype F]

theorem X_pow_card_sub_X_eq_prod [DecidableEq F] :
    (Polynomial.X ^ Fintype.card F - Polynomial.X : F[X]) = ∏ a : F, (Polynomial.X - C a) := by
  have hq := Fintype.one_lt_card (α := F)
  have hm : (Polynomial.X ^ Fintype.card F - Polynomial.X : F[X]).Monic :=
    monic_X_pow_sub (by rw [degree_X]; exact_mod_cast hq)
  have hdvd : ∏ a : F, (Polynomial.X - C a) ∣ (Polynomial.X ^ Fintype.card F - Polynomial.X : F[X]) := by
    refine Finset.prod_dvd_of_coprime
      (fun a _ b _ hab => pairwise_coprime_X_sub_C Function.injective_id hab) fun a _ => ?_
    rw [dvd_iff_isRoot]; simp [FiniteField.pow_card]
  refine (eq_of_monic_of_dvd_of_natDegree_le (monic_prod_of_monic _ _ fun a _ => monic_X_sub_C a)
    hm hdvd ?_)
  rw [FiniteField.X_pow_card_sub_X_natDegree_eq F hq]
  rw [natDegree_prod_of_monic (Finset.univ : Finset F) (fun a : F => Polynomial.X - C a)
    fun a _ => monic_X_sub_C a]
  simp

/-- Cancelling the common factor of the numerator and the denominator of `x(Frob - 1)`. -/
theorem count_reduce [DecidableEq F] (W : WeierstrassCurve F) (hW : W.Δ ≠ 0) (M M' : F[X]) (n : F → ℕ)
    (hsum : M + M' = formB W (Polynomial.X ^ Fintype.card F) 1)
    (hmul : M * M' = (Polynomial.X ^ Fintype.card F - Polynomial.X) ^ 2
      * formC W (Polynomial.X ^ Fintype.card F) 1)
    (hn : ∀ a : F, (4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ = 0 ∧ n a = 1) ∨
      (4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ ≠ 0 ∧ n a = 2 ∧ M.eval a ≠ 0) ∨
      (4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ ≠ 0 ∧ n a = 0 ∧ M.eval a = 0)) :
    ∃ X' Z' : F[X], IsCoprime X' Z' ∧
      M * Z' = X' * (Polynomial.X ^ Fintype.card F - Polynomial.X) ^ 2 ∧
      IsDeg X' Z' (1 + ∑ a, n a) := by
  have hq := Fintype.one_lt_card (α := F)
  set q := Fintype.card F with hqdef
  set D : F[X] := Polynomial.X ^ q - Polynomial.X with hDdef
  have hD : D = ∏ a : F, (Polynomial.X - C a) := X_pow_card_sub_X_eq_prod
  have hDm : D.Monic := hD ▸ monic_prod_of_monic _ _ fun a _ => monic_X_sub_C a
  have hDd : D.natDegree = q := FiniteField.X_pow_card_sub_X_natDegree_eq F hq
  have hn2 : ∀ a, n a ≤ 2 := fun a => by rcases hn a with h | h | h <;> omega
  have evB : ∀ a : F, (formB W (Polynomial.X ^ q) 1).eval a
      = 4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ := fun a => by
    simp [formB, hqdef, FiniteField.pow_card]; ring
  have evC : ∀ a : F, (formC W (Polynomial.X ^ q) 1).eval a
      = a ^ 4 - W.b₄ * a ^ 2 - 2 * W.b₆ * a - W.b₈ := fun a => by
    simp [formC, hqdef, FiniteField.pow_card]; ring
  have hD0 : ∀ a : F, D.eval a = 0 := fun a => by simp [hDdef, hqdef, FiniteField.pow_card]
  have ev1 : ∀ a, M.eval a + M'.eval a = 4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ :=
    fun a => by rw [← evB, ← hsum, eval_add]
  have ev2 : ∀ a, M.eval a * M'.eval a = 0 := fun a => by
    rw [← eval_mul, hmul]; simp [hD0]
  have hMd : M.natDegree = 2 * q + 1 := by
    have hC := formC_natDegree W hq
    have hC0 : formC W (Polynomial.X ^ q) 1 ≠ 0 := by
      intro h; rw [h, natDegree_zero] at hC; omega
    refine natDegree_eq_of_sum_prod (M' := M') ?_ ?_ ?_
    · rw [hmul]; exact mul_ne_zero (pow_ne_zero 2 hDm.ne_zero) hC0
    · rw [hsum]; exact formB_natDegree W hq.le
    · rw [hmul, natDegree_mul (pow_ne_zero 2 hDm.ne_zero) hC0, natDegree_pow, hDd, hC]; ring
  set G : F[X] := ∏ a : F, (Polynomial.X - C a) ^ (2 - n a) with hG
  set Z' : F[X] := ∏ a : F, (Polynomial.X - C a) ^ n a with hZ'
  have hGZ : G * Z' = D ^ 2 := by
    rw [hD, ← Finset.prod_pow, hG, hZ', ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun a _ => by rw [← pow_add, Nat.sub_add_cancel (hn2 a)]
  have hGm : G.Monic := monic_prod_of_monic _ _ fun a _ => (monic_X_sub_C a).pow _
  have hZm : Z'.Monic := monic_prod_of_monic _ _ fun a _ => (monic_X_sub_C a).pow _
  have hGd : G.natDegree = ∑ a, (2 - n a) := by
    rw [hG, natDegree_prod_of_monic _ _ fun a _ => (monic_X_sub_C a).pow _]; simp
  have hZd : Z'.natDegree = ∑ a, n a := by
    rw [hZ', natDegree_prod_of_monic _ _ fun a _ => (monic_X_sub_C a).pow _]; simp
  have hGM : G ∣ M := by
    refine Finset.prod_dvd_of_coprime
      (fun a _ b _ hab => (pairwise_coprime_X_sub_C Function.injective_id hab).pow) fun a _ => ?_
    rcases hn a with ⟨h0, h1⟩ | ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩
    · rw [h1, pow_one, dvd_iff_isRoot]
      have e1 := ev1 a
      rw [h0] at e1
      rcases mul_eq_zero.1 (ev2 a) with h | h
      · exact h
      · rw [h, add_zero] at e1; exact e1
    · rw [h1]; simp
    · rw [h1]
      have hM' : M'.eval a ≠ 0 := by
        have e1 := ev1 a
        rw [h2, zero_add] at e1; rwa [e1]
      refine IsCoprime.dvd_of_dvd_mul_right (isCoprime_X_sub_C hM').symm.pow_left ?_
      rw [hmul]
      exact Dvd.dvd.mul_right (pow_dvd_pow_of_dvd (dvd_iff_isRoot.2 (hD0 a)) 2) _
  obtain ⟨X', hX'⟩ := hGM
  have hM0 : M ≠ 0 := by rintro h; rw [h, natDegree_zero] at hMd; omega
  have hX0 : X' ≠ 0 := by rintro rfl; exact hM0 (by rw [hX', mul_zero])
  have hXd : X'.natDegree = 1 + ∑ a, n a := by
    have h1 : M.natDegree = G.natDegree + X'.natDegree := by rw [hX', natDegree_mul hGm.ne_zero hX0]
    have h2 : (G * Z').natDegree = G.natDegree + Z'.natDegree := by rw [hGm.natDegree_mul hZm]
    rw [hGZ, natDegree_pow, hDd] at h2
    omega
  refine ⟨X', Z', ?_, by rw [← hGZ, hX']; ring, ?_⟩
  · refine IsCoprime.prod_right fun a _ => ?_
    rcases hn a with ⟨h0, h1⟩ | ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩
    · rw [h1, pow_one]
      refine isCoprime_X_sub_C fun hev => ?_
      set l : F[X] := Polynomial.X - C a
      have hl0 : l ≠ 0 := X_sub_C_ne_zero a
      -- `(X - a) ^ 2 ∣ M` and `(X - a) ∣ M'`
      have hGa : l ∣ G := by
        have : l ^ (2 - n a) ∣ G :=
          Finset.dvd_prod_of_mem (fun a : F => (Polynomial.X - C a) ^ (2 - n a)) (Finset.mem_univ a)
        rwa [h1, pow_one] at this
      have hMl : l ^ 2 ∣ M := by
        rw [hX', pow_two]; exact mul_dvd_mul hGa (dvd_iff_isRoot.2 hev)
      have hM'l : l ∣ M' := by
        rw [dvd_iff_isRoot]
        have : M.eval a = 0 := by
          have : l ∣ M := (dvd_pow_self l two_ne_zero).trans hMl
          exact dvd_iff_isRoot.1 this
        have e1 := ev1 a
        rwa [h0, this, zero_add] at e1
      set R : F[X] := ∏ b ∈ Finset.univ.erase a, (Polynomial.X - C b)
      have hDR : D = l * R := by
        rw [hD]; exact (Finset.mul_prod_erase _ _ (Finset.mem_univ a)).symm
      have hRa : R.eval a ≠ 0 := by
        rw [eval_prod, Finset.prod_ne_zero_iff]
        intro b hb
        simpa [sub_eq_zero] using (Finset.ne_of_mem_erase hb).symm
      have h3 : l ^ 2 * l ∣ l ^ 2 * (R ^ 2 * formC W (Polynomial.X ^ q) 1) := by
        have := mul_dvd_mul hMl hM'l
        rw [hmul, hDR] at this
        convert this using 1; ring
      have h4 := (mul_dvd_mul_iff_left (pow_ne_zero 2 hl0)).1 h3
      rw [dvd_iff_isRoot, IsRoot, eval_mul, eval_pow, evC] at h4
      have h5 := (mul_eq_zero.1 h4).resolve_left (pow_ne_zero 2 hRa)
      have h6 := disc_identity W a
      rw [h5, h0, mul_zero, mul_zero, add_zero] at h6
      exact hW h6.symm
    · refine (isCoprime_X_sub_C fun hev => h2 ?_).pow_right
      rw [hX', eval_mul, hev, mul_zero]
    · rw [h1, pow_zero]; exact isCoprime_one_right
  · refine ⟨hXd.le, by omega, Or.inl ?_⟩
    rw [← hXd]; exact leadingCoeff_ne_zero.2 hX0

end WeierstrassCurve.Manin
