/-
  5₂ INNER SUM — the exact cyclic recurrence that carries the phase cancellation.

  Ohtsuki's sum O_N = N²ζ Σ_{i+j<N} ζ^{−ij}/((ζ;ζ)_i (ζ;ζ)_j²) is first summed over j.
  Completing the j-range to all of 0..N−1 gives

      F(y) = Σ_{j<N} y^j / (ζ;ζ)_j²,        y^N = 1,

  and `ohtsukiSum_eq_innerF`: O_N = N²ζ Σ_i (F(ζ^{−i}) − T_i)/(ζ;ζ)_i with an explicit tail T_i.

  THE RECURRENCE (`innerF_rec`, sorry-free, purely algebraic): on y^N = 1,

      (1 − y)·F(y) − 2F(ζy) + F(ζ²y) = −1/N².

  Proof: (1 − σ)² with σ: y ↦ ζy multiplies y^j by (1 − ζ^j)², which turns
  1/(ζ;ζ)_j² into 1/(ζ;ζ)_{j−1}²; the only boundary term is 1/(ζ;ζ)_{N−1}² = 1/N²
  (`qPochZ_endpoint`, from ∏_{j<N}(1 − ζ^j) = N).

  WHY IT MATTERS. Along y = ζ^{−i} the recurrence is a 2×2 transfer matrix whose
  characteristic roots factor exactly: (1 − y)λ² − 2λ + 1 = (1 − (1−√y)λ)(1 − (1+√y)λ),
  |λ±| = 1/(2 sin(πi/2N)), 1/(2 cos(πi/2N)). So F grows like the horn product at
  level 2N, 1/∏_{k≤i} 2 sin(πk/2N), with no cancellation left to find. Numerically
  (`computations/probes/five_two_horn_split/inner_recurrence.py`)

      max_i |F(ζ^{−i})| · ∏_{k≤i} 2 sin(πk/2N) = 1.014, 1.047, 1.003, 1.002   (N = 30, 60, 120, 240).

  `norm_ohtsukiSum_le_of_innerF` turns that horn law into a bound on O_N whose
  exponential rate is max_a (2Λ(πa/2) + Λ(πa))/π = 0.45876 (saddle 4 sin(πa/2) sin(πa) = 1,
  a = 0.2389), against 0.48460 from `norm_ohtsukiSum_le` and the true Vol(5₂)/2π = 0.45011.

  WHAT IS STILL OPEN. The horn law for F is a hypothesis of
  `norm_ohtsukiSum_le_of_innerF`, not yet a theorem. Proving it is a transfer-matrix
  estimate along the recurrence plus an a priori bound on the boundary value F(1),
  which numerically has |F(1)| → 1 but needs its own argument.

  -- Ref: [ohtsuki2016] T. Ohtsuki, Quantum Topol. 7 (2016), eq. (7)
-/
import QOU.Transcendental.MassTheory.FiveTwoHornSplit
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct
import QOU.Core.GeometricPochhammerSucc

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem zetaN_pow_N {N : ℕ} (hN : N ≠ 0) : zetaN N ^ N = 1 :=
  (Complex.isPrimitiveRoot_exp N hN).pow_eq_one

theorem qPochZ_endpoint {N : ℕ} (hN : N ≠ 0) : qPochZ N (N - 1) = N := by
  unfold qPochZ
  rw [show Finset.Icc 1 (N - 1) = Finset.Ico 1 N by ext j; simp; omega]
  exact MathlibExt.prod_one_sub_zeta_pow hN (Complex.isPrimitiveRoot_exp N hN)

theorem qPochZ_ne_zero {N j : ℕ} (hj : j < N) : qPochZ N j ≠ 0 := by
  intro h
  have := norm_qPochZ hj
  rw [h, norm_zero] at this
  exact (sinProd_pos hj).ne' this.symm

/-- The inner (j-)sum of Ohtsuki's 5₂ sum, completed to the full range:
`F(y) = Σ_{j<N} y^j / (ζ;ζ)_j²`. -/
noncomputable def innerF (N : ℕ) (y : ℂ) : ℂ :=
  ∑ j ∈ Finset.range N, y ^ j / qPochZ N j ^ 2

/-- **The cyclic recurrence.** On `y^N = 1`,
`(1 − y)F(y) − 2F(ζy) + F(ζ²y) = −1/N²`. -/
theorem innerF_rec {N : ℕ} (hN : N ≠ 0) {y : ℂ} (hy : y ^ N = 1) :
    (1 - y) * innerF N y - 2 * innerF N (zetaN N * y) + innerF N (zetaN N ^ 2 * y)
      = -1 / (N : ℂ) ^ 2 := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  set z := zetaN (M + 1)
  set c : ℕ → ℂ := fun j => 1 / qPochZ (M + 1) j ^ 2 with hc
  have hshift : ∀ j, j < M → c (j + 1) * (1 - z ^ (j + 1)) ^ 2 = c j := by
    intro j hj
    have h1 := qPochZ_ne_zero (N := M + 1) (j := j) (by omega)
    have h2 := qPochZ_ne_zero (N := M + 1) (j := j + 1) (by omega)
    have h3 : (1 - z ^ (j + 1)) ≠ 0 := by
      intro h0; apply h2; rw [show qPochZ (M + 1) (j + 1) = qPochZ (M + 1) j * (1 - z ^ (j + 1)) from QOU.Core.geomPoch_sub_succ z j, h0, mul_zero]
    simp only [hc]
    rw [show qPochZ (M + 1) (j + 1) = qPochZ (M + 1) j * (1 - z ^ (j + 1)) from QOU.Core.geomPoch_sub_succ z j]; field_simp
    all_goals exact div_self (pow_ne_zero 2 h3)
  have hF : ∀ w : ℂ, innerF (M + 1) w = ∑ j ∈ Finset.range (M + 1), c j * w ^ j := by
    intro w; unfold innerF; refine Finset.sum_congr rfl (fun j _ => ?_); simp only [hc]; ring
  have hend : c M = 1 / ((M + 1 : ℕ) : ℂ) ^ 2 := by
    have he := qPochZ_endpoint (N := M + 1) (by omega)
    rw [Nat.add_sub_cancel] at he
    simp only [hc]; rw [he]
  -- combine termwise
  have hterm : ∀ j, (1 - y) * (c j * y ^ j) - 2 * (c j * (z * y) ^ j) + c j * (z ^ 2 * y) ^ j
      = c j * (1 - z ^ j) ^ 2 * y ^ j - y * (c j * y ^ j) := by
    intro j; rw [mul_pow, mul_pow, ← pow_mul, mul_comm 2 j, pow_mul]; ring
  rw [hF, hF, hF, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  rw [Finset.sum_congr rfl (fun j _ => hterm j), Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [Finset.sum_range_succ' (fun j => c j * (1 - z ^ j) ^ 2 * y ^ j)]
  simp only [pow_zero, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
    mul_zero, zero_mul, add_zero]
  rw [Finset.sum_range_succ (fun j => c j * y ^ j)]
  have hs : ∑ j ∈ Finset.range M, c (j + 1) * (1 - z ^ (j + 1)) ^ 2 * y ^ (j + 1)
      = y * ∑ j ∈ Finset.range M, c j * y ^ j := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun j hj => ?_)
    rw [hshift j (Finset.mem_range.mp hj)]; ring
  rw [hs, hend]
  have hyM : y * y ^ M = 1 := by rw [← pow_succ']; exact hy
  linear_combination (-1 / ((M + 1 : ℕ) : ℂ) ^ 2) * hyM

/-- The part of the completed inner sum that Ohtsuki's sum leaves out (`j ≥ N − i`). -/
noncomputable def innerTail (N i : ℕ) : ℂ :=
  ∑ j ∈ Finset.Ico (N - i) N, ((zetaN N)⁻¹ ^ i) ^ j / qPochZ N j ^ 2

/-- **Ohtsuki's sum through the completed inner sum.**
`O_N = N² ζ Σ_{i<N} (F(ζ^{−i}) − T_i) / (ζ;ζ)_i`. -/
theorem ohtsukiSum_eq_innerF (N : ℕ) :
    ohtsukiSum N = ∑ i ∈ Finset.range N, (N : ℂ) ^ 2 * zetaN N
      * (innerF N ((zetaN N)⁻¹ ^ i) - innerTail N i) / qPochZ N i := by
  unfold ohtsukiSum
  rw [Finset.sum_filter, Finset.sum_product]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  have hiN := Finset.mem_range.mp hi
  have hsplit : innerF N ((zetaN N)⁻¹ ^ i) - innerTail N i
      = ∑ j ∈ Finset.range (N - i), ((zetaN N)⁻¹ ^ i) ^ j / qPochZ N j ^ 2 := by
    unfold innerF innerTail
    rw [← Finset.sum_range_add_sum_Ico _ (show N - i ≤ N by omega)]; ring
  rw [hsplit, Finset.mul_sum, Finset.sum_div]
  rw [← Finset.sum_range_add_sum_Ico _ (show N - i ≤ N by omega)]
  have hzero : ∑ j ∈ Finset.Ico (N - i) N, (if i + j < N then ohtsukiTerm N i j else 0) = 0 :=
    Finset.sum_eq_zero (fun j hj => by
      have := (Finset.mem_Ico.mp hj).1; rw [if_neg (by omega)])
  rw [hzero, add_zero]
  refine Finset.sum_congr rfl (fun j hj => ?_)
  have hj := Finset.mem_range.mp hj
  rw [if_pos (by omega)]
  unfold ohtsukiTerm
  have h1 := qPochZ_ne_zero hiN
  have h2 := qPochZ_ne_zero (show j < N by omega)
  rw [← pow_mul]; field_simp

/-- **Conditional sharp bound.** If the completed inner sum obeys the horn law
`|F(ζ^{−i})| ≤ K / ∏_{k≤i} 2 sin(πk/2N)` (numerically `K → 1`), then
`|O_N| ≤ N² Σ_i (K / (σ_i S_i) + |T_i| / S_i)`, with `σ_i = sinProd (2N) i`. -/
theorem norm_ohtsukiSum_le_of_innerF {N : ℕ} {K : ℝ}
    (hF : ∀ i < N, ‖innerF N ((zetaN N)⁻¹ ^ i)‖ ≤ K / sinProd (2 * N) i) :
    ‖ohtsukiSum N‖ ≤ ∑ i ∈ Finset.range N, (N : ℝ) ^ 2
      * (K / sinProd (2 * N) i + ‖innerTail N i‖) / sinProd N i := by
  rw [ohtsukiSum_eq_innerF]
  refine le_trans (norm_sum_le _ _) (Finset.sum_le_sum (fun i hi => ?_))
  have hiN := Finset.mem_range.mp hi
  have hS := sinProd_pos hiN
  have hz : ‖zetaN N‖ = 1 := by
    rw [zetaN_eq, norm_pow, norm_hornUnit, one_pow]
  rw [norm_div, norm_mul, norm_mul, hz, norm_qPochZ hiN, mul_one, norm_pow, Complex.norm_natCast]
  apply div_le_div_of_nonneg_right _ hS.le
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact le_trans (norm_sub_le _ _) (by linarith [hF i hiN])

end QOU.Knot.FiveTwoHorn
