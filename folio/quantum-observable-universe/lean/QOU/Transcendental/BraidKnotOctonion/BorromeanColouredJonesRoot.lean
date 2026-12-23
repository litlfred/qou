import QOU.Transcendental.BraidKnotOctonion.FigureEightBraidVolume
import HeckeTemperleyLieb.BorromeanKashaevPoint

/-!
# The coloured Jones polynomials of the Borromean rings at `ζ_N`

At `A = e^{πi/2N}` the normalised `N`-coloured Jones polynomial `borJones A N` of the Borromean rings is the positive sum
`borromeanKashaev N`.

Archimedean step: T3 `borJones_quarterRoot`

-- Ref: [habiro2000] §7
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset QOU.HeckeTemperleyLieb.TLRect

/-- **`J_N(B₃; ζ_N) = ⟨B₃⟩_N`**: the normalised coloured Jones polynomial of the Borromean rings at `A = e^{πi/2N}` is the
positive sum of `BorromeanVolume`. -/
theorem borJones_quarterRoot {N : ℕ} (hN : 0 < N) : borJones (quarterRoot N) N = (borromeanKashaev N : ℂ) := by
  have hNC : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have hpi := Real.pi_pos
  have hA : ((quarterRoot N : ℂˣ) : ℂ) ^ (2 * N) = -1 := by
    rw [quarterRoot, Units.val_mk0, ← Complex.exp_nat_mul, ← Complex.exp_pi_mul_I]
    congr 1; push_cast; field_simp
  -- `{k}² = -(2 sin (πk/N))²`
  let w : ℕ → ℝ := fun k => (2 * Real.sin (π * k / N)) ^ 2
  have hb : ∀ k : ℕ, brA (quarterRoot N) k ^ 2 = -(w k : ℂ) := fun k => by
    have e1 : ((quarterRoot N : ℂˣ) : ℂ) ^ (2 * k) = Complex.exp ((π * k / N : ℝ) * Complex.I) := by
      rw [quarterRoot, Units.val_mk0, ← Complex.exp_nat_mul]; congr 1; push_cast; field_simp
    have e2 : (((quarterRoot N)⁻¹ : ℂˣ) : ℂ) ^ (2 * k) = Complex.exp (-((π * k / N : ℝ) * Complex.I)) := by
      rw [Units.val_inv_eq_inv_val, inv_pow, e1, Complex.exp_neg]
    have e3 : brA (quarterRoot N) k = 2 * Complex.sin ((π * k / N : ℝ) : ℂ) * Complex.I := by
      rw [brA, e1, e2, Complex.exp_mul_I, ← neg_mul, Complex.exp_mul_I, Complex.cos_neg, Complex.sin_neg]; ring
    rw [e3, mul_pow, Complex.I_sq, ← Complex.ofReal_sin]; simp only [w]; push_cast; ring
  have hw : ∀ k, kashaevProd N k = ∏ j ∈ range k, w (j + 1) := fun k => by
    rw [kashaevProd, range_eq_Ico, prod_Ico_add' w 0 k 1]
    refine prod_congr (by ext; simp [Nat.lt_succ_iff]) fun j _ => ?_
    simp only [w]
    rw [show 2 * π * j / N = 2 * (π * j / N) by ring, Real.cos_two_mul, mul_pow, Real.sin_sq]; ring
  have hF : ∀ k, brFact (quarterRoot N) k ^ 2 = (-1) ^ k * (kashaevProd N k : ℂ) := fun k => by
    rw [brFact, ← prod_pow, hw, Complex.ofReal_prod, pow_mul_prod_range]
    exact prod_congr rfl fun j _ => by rw [hb]; ring
  have hwpos : ∀ j : ℕ, 0 < j → j < N → 0 < w j := fun j h0 h1 => by
    have : (j : ℝ) < N := by exact_mod_cast h1
    have h0' : (0 : ℝ) < j := by exact_mod_cast h0
    have := Real.sin_pos_of_pos_of_lt_pi (x := π * j / N) (by positivity) (by rw [div_lt_iff₀ hNR]; nlinarith)
    simp only [w]; positivity
  have hkpos : ∀ k < N, 0 < kashaevProd N k := fun k hk => by
    rw [hw]; exact prod_pos fun j hj => hwpos _ (by omega) (by have := mem_range.1 hj; omega)
  have hFne : ∀ k < N, brFact (quarterRoot N) k ≠ 0 := fun k hk h => by
    have := hF k
    rw [h, zero_pow two_ne_zero] at this
    have h2 : (kashaevProd N k : ℂ) ≠ 0 := by exact_mod_cast (hkpos k hk).ne'
    exact mul_ne_zero (pow_ne_zero _ (by norm_num)) h2 this.symm
  -- the denominator
  have hper : ∀ k, w (N + k) = w k := fun k => by
    simp only [w]
    rw [show π * ((N + k : ℕ) : ℝ) / N = π * k / N + π by push_cast; field_simp; ring, Real.sin_add_pi]; ring
  have hsym : ∀ k ≤ N, w (N - k) = w k := fun k hk => by
    simp only [w]
    rw [show π * ((N - k : ℕ) : ℝ) / N = π - π * k / N by push_cast [Nat.cast_sub hk]; field_simp, Real.sin_pi_sub]
  have hden : ∀ i < N, N ≤ 2 * i + 1 → borromeanDen N i = kashaevProd N (N - 1 - i) * kashaevProd N (2 * i + 1 - N) := by
    intro i hi h2
    have hs : (Icc (i + 1) (2 * i + 1)).erase N = Ico (i + 1) N ∪ Ico (N + 1) (2 * i + 2) := by
      ext x; simp only [mem_erase, mem_Icc, mem_union, mem_Ico]; omega
    have hd : Disjoint (Ico (i + 1) N) (Ico (N + 1) (2 * i + 2)) :=
      disjoint_left.2 fun x hx hy => by simp only [mem_Ico] at hx hy; omega
    rw [borromeanDen, hs]
    change ∏ j ∈ _, w j = _
    rw [prod_union hd, hw, hw]
    congr 1
    · rw [prod_Ico_eq_prod_range, ← prod_range_reflect, show N - (i + 1) = N - 1 - i by omega]
      refine prod_congr rfl fun j hj => ?_
      have := mem_range.1 hj
      rw [← hsym (j + 1) (by omega)]; congr 1; omega
    · rw [prod_Ico_eq_prod_range, show 2 * i + 2 - (N + 1) = 2 * i + 1 - N by omega]
      exact prod_congr rfl fun j _ => by rw [add_assoc, hper, add_comm]
  -- the summands
  have hlow : ∀ i, i < N → i ∉ Icc (N / 2) (N - 1) → borTerm (quarterRoot N) N i = 0 := fun i hi h => by
    rw [mem_Icc] at h
    exact borTerm_root_low hA (by omega) (isRegular_of_ne_zero (hFne _ (by omega)))
  have hhigh : ∀ i ∈ Icc (N / 2) (N - 1), borTerm (quarterRoot N) N i = (borromeanTerm N i : ℂ) := fun i hi => by
    rw [mem_Icc] at hi
    have h2 : N ≤ 2 * i + 1 := by omega
    have h := borTerm_root_high hA (by omega : i < N) h2
    rw [mul_pow, hF, hF, show (6 : ℕ) = 2 * 3 from rfl, pow_mul, hF] at h
    have p1 : (kashaevProd N (N - 1 - i) : ℂ) ≠ 0 := by exact_mod_cast (hkpos _ (by omega)).ne'
    have p2 : (kashaevProd N (2 * i + 1 - N) : ℂ) ≠ 0 := by exact_mod_cast (hkpos _ (by omega)).ne'
    have hs : (-1 : ℂ) ^ (N - 1 - i) * (-1) ^ (2 * i + 1 - N) = (-1) ^ i := by rw [← pow_add]; congr 1; omega
    have hs2 : ((-1 : ℂ) ^ i) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow]
    rw [borromeanTerm, hden i (by omega) h2]
    push_cast
    rw [eq_div_iff (mul_ne_zero p1 p2)]
    generalize borTerm (quarterRoot N) N i = t at *
    generalize (kashaevProd N (N - 1 - i) : ℂ) = x at *
    generalize (kashaevProd N (2 * i + 1 - N) : ℂ) = y at *
    generalize (kashaevProd N i : ℂ) = z at *
    have h' : (-1 : ℂ) ^ i * (t * (x * y)) = (-1) ^ i * (((-1) ^ i) ^ 2 * z ^ 3) := by
      rw [← hs] at h ⊢; linear_combination h
    rw [hs2, one_mul] at h'
    exact mul_left_cancel₀ (pow_ne_zero _ (by norm_num)) h'
  rw [borJones_eq_sum, borromeanKashaev, Complex.ofReal_sum, ← sum_congr rfl hhigh]
  refine (sum_subset (fun i hi => ?_) fun i hi h => hlow i (mem_range.1 hi) h).symm
  rw [mem_Icc] at hi; exact mem_range.2 (by omega)

end QOU.Knot.FigureEightVolume
