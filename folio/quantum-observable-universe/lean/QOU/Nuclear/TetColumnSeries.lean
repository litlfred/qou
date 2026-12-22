import Mathlib.RingTheory.Ideal.Quotient.Operations
import QOU.Nuclear.TetColumnSum
import QOU.Nuclear.TetIndexTriality

/-!
# QOU.QBeta.TetColumnSeries: the columns of the tetrahedron index as power series

Bean `qou-s5qs`. For `e ≥ 0` the Laurent series `F(m, e)` of `TetIndexTriality.lean` has no negative
powers (`Fc_low_nonneg`), so it is a power series `Fp m e`. `col_Fp` shows that these series satisfy,
modulo `q^K`, the hypotheses of `TetColumnSum.Col`.
-/

namespace QOU.QBeta.TetColumnSum
open Finset PowerSeries QOU.QBeta.TetIndexDegree QOU.QBeta.TetIndexTriality

/-- The degree bound for `F`: `[q^j] F(m, e) = 0` for `2j < em + deg2 m e`. -/
theorem Fc_low {m e j : ℤ} (h : 2 * j < e * m + deg2 m e) : Fc m e j = 0 := by
  have a := tet_degree_bound_proved m e (2 * j - e * m) (by linarith)
  rw [tetCoeff_eq, show 2 * j - e * m + e * m = 2 * j by ring, if_pos (even_two_mul j),
    Int.mul_ediv_cancel_left _ two_ne_zero] at a
  exact a

/-- For `e ≥ 0`, `F(m, e)` has no negative powers; for `m ≥ 0` it starts at `q^m` or later, at
`q^{em}` or later, and, if `e, m ≥ 1`, at `q^{e+m}` or later. -/
theorem Fc_low_nonneg {m e j : ℤ} (he : 0 ≤ e) (h : j < 0 ∨ (0 ≤ m ∧ (j < m ∨ j < e * m ∨
    (1 ≤ e ∧ 0 < m ∧ j < e + m)))) : Fc m e j = 0 := by
  apply Fc_low
  rcases deg2_cases m e with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ <;> rw [c]
  · rcases h with h | ⟨h0, h⟩
    · linarith
    · obtain rfl : m = 0 := le_antisymm a h0
      rcases h with h | h | ⟨-, h, -⟩ <;> [skip; skip; exact absurd h (lt_irrefl _)] <;> simp at h ⊢ <;> omega
  · obtain rfl : e = 0 := le_antisymm a he
    rcases h with h | ⟨h0, h⟩
    · linarith
    · rcases h with h | h | ⟨h, -⟩ <;> [skip; skip; omega] <;> simp at h b ⊢ <;> omega
  · have h1 : 0 ≤ m * (m - 1) := by
      rcases eq_or_lt_of_le a with r | r
      · rw [← r]; simp
      · exact mul_nonneg a (by omega)
    have h2 : 0 ≤ e * m := mul_nonneg he a
    rcases h with h | ⟨h0, h | h | ⟨h3, h4, h⟩⟩
    · nlinarith
    · nlinarith
    · nlinarith
    · nlinarith [mul_nonneg (show 0 ≤ e - 1 by omega) (show 0 ≤ m - 1 by omega)]

/-- `F(m, e)` for `e ≥ 0`, a power series. -/
noncomputable def Fp (m : ℤ) (e : ℕ) : PowerSeries ℤ := PowerSeries.mk fun j => Fc m e j

theorem cz_Fp (m : ℤ) (e : ℕ) (j : ℤ) : cz (Fp m e) j = Fc m e j := by
  unfold cz
  split_ifs with h
  · rw [Fp, coeff_mk, Int.toNat_of_nonneg h]
  · exact (Fc_low_nonneg (Int.natCast_nonneg e) (Or.inl (not_le.1 h))).symm

theorem coeff_X_pow_mul_Fp (a : ℕ) (m : ℤ) (e j : ℕ) :
    coeff j (X ^ a * Fp m e) = Fc m e ((j : ℤ) - a) := by
  rw [coeff_X_pow_mul', Fp]
  split_ifs with h
  · rw [coeff_mk, Nat.cast_sub h]
  · exact (Fc_low_nonneg (Int.natCast_nonneg e) (Or.inl (by omega))).symm

theorem Fp_rec2 (m : ℤ) (e : ℕ) :
    Fp m (e + 1) = X ^ (e + 1) * Fp (m - 1) (e + 1) + Fp m e := by
  ext j
  rw [map_add, coeff_X_pow_mul_Fp, Fp, Fp, coeff_mk, coeff_mk, Fc_rec2 m]
  push_cast; ring_nf

theorem Fp_rec1 (c e : ℕ) :
    Fp (-c - 1) e = Fp (-c) e + X ^ (c + 1) * Fp (-c - 1) (e + 1) := by
  ext j
  rw [map_add, coeff_X_pow_mul_Fp, Fp, Fp, coeff_mk, coeff_mk, Fc_rec1 (-c - 1)]
  push_cast; ring_nf

theorem dvd_Fp {m : ℤ} {e a K : ℕ} (h : ∀ j : ℕ, j < K → Fc m e ((j : ℤ) - a) = 0) :
    X ^ K ∣ X ^ a * Fp m e := by
  rw [X_pow_dvd_iff]
  intro j hj
  rw [coeff_X_pow_mul_Fp, h j hj]

theorem dvd_Fp_sub {m : ℤ} {e K : ℕ} (h : m ≤ -K) : X ^ K ∣ Fp m e - iqp e := by
  rw [X_pow_dvd_iff]
  intro j hj
  rw [map_sub, Fp, coeff_mk, Fc_sum m e j (cutF m j + 1) (by omega), sum_range_succ', sum_eq_zero,
    sub_eq_zero]
  · simp [tm, E, tri, cz, iqp_zero]
  · intro n _
    unfold tm
    rw [if_pos (by positivity), cz_neg, mul_zero]
    have h0 : (0 : ℤ) ≤ tri n := by have := two_tri n; nlinarith [Int.natCast_nonneg n]
    unfold E
    simp only [tri]
    push_cast
    nlinarith

/-- `1/(1 - q^{n+1})`. -/
noncomputable def lam (n : ℕ) : PowerSeries ℤ := invOfUnit (1 - X ^ (n + 1)) 1

theorem lam_mul (n : ℕ) : lam n * (1 - X ^ (n + 1)) = 1 := by
  rw [mul_comm]; exact mul_invOfUnit _ _ (by simp)

/-- `ℤ⟦q⟧` modulo `q^K`. -/
abbrev Tr (K : ℕ) := PowerSeries ℤ ⧸ Ideal.span {(X : PowerSeries ℤ) ^ K}

/-- The projection. -/
noncomputable abbrev pr (K : ℕ) : PowerSeries ℤ →+* Tr K := Ideal.Quotient.mk _

theorem pr_eq_iff {K : ℕ} {a b : PowerSeries ℤ} : pr K a = pr K b ↔ X ^ K ∣ a - b := by
  rw [Ideal.Quotient.eq, Ideal.mem_span_singleton]

theorem pr_eq_zero {K : ℕ} {a : PowerSeries ℤ} (h : X ^ K ∣ a) : pr K a = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton.2 h)

/-- The tetrahedron columns satisfy the hypotheses of `Col`. -/
theorem col_Fp {K : ℕ} (hK : 1 ≤ K) :
    Col K (pr K X) (fun n => pr K (iqp n)) (fun n => pr K (lam n))
      (fun m e => pr K (Fp m e)) where
  K_pos := hK
  nil := by rw [← map_pow]; exact pr_eq_zero dvd_rfl
  κ_zero := by rw [iqp_zero, map_one]
  κ_succ n := by
    rw [iqp_pred n]; simp only [map_mul, map_sub, map_one, map_pow]
  l_mul n := by
    have := congrArg (pr K) (lam_mul n)
    simpa only [map_mul, map_sub, map_one, map_pow] using this
  rec2 m e := by
    have := congrArg (pr K) (Fp_rec2 m e)
    simpa only [map_mul, map_add, map_pow] using this
  rec1 c e := by
    have := congrArg (pr K) (Fp_rec1 c e)
    simpa only [map_mul, map_add, map_pow] using this
  top m e h := by
    apply pr_eq_zero
    simpa using dvd_Fp (a := 0) (m := m) (e := e) (K := K) fun j hj =>
      Fc_low_nonneg (Int.natCast_nonneg e) (Or.inr ⟨by omega, Or.inl (by omega)⟩)
  top' e := by
    rw [← map_pow, ← map_mul]
    apply pr_eq_zero
    apply dvd_Fp
    intro j hj
    rcases Nat.lt_or_ge j (e + 1) with h | h
    · exact Fc_low_nonneg (Int.natCast_nonneg _) (Or.inl (by push_cast; omega))
    · exact Fc_low_nonneg (Int.natCast_nonneg _)
        (Or.inr ⟨by omega, Or.inl (by push_cast; omega)⟩)
  bot m e h := pr_eq_iff.2 (dvd_Fp_sub h)
  far m h := by
    apply pr_eq_zero
    simpa using dvd_Fp (a := 0) (m := m) (e := K) (K := K) fun j hj =>
      Fc_low_nonneg (Int.natCast_nonneg K) (Or.inr ⟨by omega, Or.inr (Or.inl (by
        push_cast; nlinarith))⟩)

end QOU.QBeta.TetColumnSum
