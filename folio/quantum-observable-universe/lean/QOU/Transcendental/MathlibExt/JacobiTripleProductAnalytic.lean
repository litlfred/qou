import MathlibExt.JacobiTripleProduct
import QOU.Transcendental.MathlibExt.QEulerSeries
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# MathlibExt.JacobiTripleProductAnalytic — the Jacobi triple product over `ℂ`

`jacobiTripleProduct` proves the statement `MathlibExt.QPochhammerTheta.JacobiTripleProduct`:

  `Σ_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k = (qt;q)_∞ (t⁻¹;q)_∞ (q;q)_∞`, `t ≠ 0`, `0 < ‖q‖ < 1`.

The finite bilateral Rothe identity (`MathlibExt.JacobiTripleProduct.bilateral_rothe_gw_units`)
is the same statement at stage `N`, with the central `q`-binomials `[2N, N+k]` as weights. Each
weight tends to `1/(q;q)_∞` and all of them are bounded by one constant, because `(q;q)_n` and
its inverse are convergent sequences. Dominated convergence for series gives the limit.

Archimedean step: T2 jacobiTripleProduct

-- Ref: [andrews1976] Andrews, The Theory of Partitions (1976), Theorem 2.8
-- Ref: [garoufalidis-wheeler-modular] §2.1, eq. (46)
-/

set_option autoImplicit false
namespace MathlibExt.JacobiTripleProductAnalytic
open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

theorem qPochDiag_eq_cPoch (q : ℂ) (n : ℕ) : qPochDiag q n = cPoch q q n :=
  prod_congr rfl fun i _ => by ring

theorem tendsto_qPochDiag (hq : ‖q‖ < 1) :
    Tendsto (qPochDiag q) atTop (𝓝 (pochInf q q)) := by
  simpa only [← qPochDiag_eq_cPoch] using tendsto_cPoch hq q

theorem qPochDiag_ne_zero (hq : ‖q‖ < 1) (n : ℕ) : qPochDiag q n ≠ 0 :=
  prod_ne_zero_iff.mpr fun i _ => one_sub_pow_ne_zero hq i

theorem qBinom_eq (hq : ‖q‖ < 1) {m k : ℕ} (hk : k ≤ m) :
    qBinom q m k = qPochDiag q m * (qPochDiag q k)⁻¹ * (qPochDiag q (m - k))⁻¹ := by
  have h1 := qBinom_mul_qPochDiag_left q m k hk
  have h2 := qPochDiag_split q (Nat.sub_le m k)
  rw [Nat.sub_sub_self hk, ← h1] at h2
  have a := qPochDiag_ne_zero hq k
  have b := qPochDiag_ne_zero hq (m - k)
  rw [h2]; field_simp

/-- The central `q`-binomial `[2N, N+k]`, zero outside `|k| ≤ N`. -/
noncomputable def central (q : ℂ) (N : ℕ) (k : ℤ) : ℂ :=
  if k.natAbs ≤ N then qBinom q (2 * N) (k + N).toNat else 0

theorem exists_bound_central (hq : ‖q‖ < 1) : ∃ C : ℝ, ∀ N k, ‖central q N k‖ ≤ C := by
  have h1 := tendsto_qPochDiag hq
  have h2 := h1.inv₀ (pochInf_ne_zero hq hq)
  obtain ⟨A, hA⟩ := h1.norm.bddAbove_range
  obtain ⟨B, hB⟩ := h2.norm.bddAbove_range
  have hA' : ∀ n, ‖qPochDiag q n‖ ≤ A := fun n => hA ⟨n, rfl⟩
  have hB' : ∀ n, ‖(qPochDiag q n)⁻¹‖ ≤ B := fun n => hB ⟨n, rfl⟩
  have hA0 : 0 ≤ A := (norm_nonneg _).trans (hA' 0)
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hB' 0)
  refine ⟨A * B * B, fun N k => ?_⟩
  unfold central
  split_ifs with h
  · rw [qBinom_eq hq (by omega), norm_mul, norm_mul]
    exact mul_le_mul (mul_le_mul (hA' _) (hB' _) (norm_nonneg _) hA0) (hB' _) (norm_nonneg _)
      (mul_nonneg hA0 hB0)
  · simpa using mul_nonneg (mul_nonneg hA0 hB0) hB0

theorem tendsto_central (hq : ‖q‖ < 1) (k : ℤ) :
    Tendsto (fun N => central q N k) atTop (𝓝 (pochInf q q)⁻¹) := by
  have h1 := tendsto_qPochDiag hq
  have h0 := pochInf_ne_zero hq hq
  have h2 := h1.inv₀ h0
  have a1 : Tendsto (fun N : ℕ => 2 * N) atTop atTop :=
    tendsto_atTop_mono (fun N => by dsimp only [id]; omega) tendsto_id
  have a2 : Tendsto (fun N : ℕ => (k + N).toNat) atTop atTop :=
    tendsto_atTop_mono (f := fun N : ℕ => N - k.natAbs) (fun N => by dsimp only; omega)
      (tendsto_sub_atTop_nat _)
  have a3 : Tendsto (fun N : ℕ => 2 * N - (k + N).toNat) atTop atTop :=
    tendsto_atTop_mono (f := fun N : ℕ => N - k.natAbs) (fun N => by dsimp only; omega)
      (tendsto_sub_atTop_nat _)
  have h := ((h1.comp a1).mul (h2.comp a2)).mul (h2.comp a3)
  rw [mul_inv_cancel₀ h0, one_mul] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop k.natAbs] with N hN
  rw [central, if_pos hN, qBinom_eq hq (by omega)]
  rfl

/-- The finite bilateral Rothe identity, as a sum over `ℤ`. -/
theorem prod_eq_tsum {t : ℂ} (ht : t ≠ 0) (N : ℕ) :
    cPoch q (q * t) N * cPoch q t⁻¹ N = ∑' k : ℤ, jacobiThetaTerm t q k * central q N k := by
  have h := bilateral_rothe_gw_units q (Units.mk0 t ht) N
  simp only [Units.val_mk0, Units.val_inv_eq_inv_val, Units.val_zpow_eq_zpow_val] at h
  have hl : cPoch q (q * t) N * cPoch q t⁻¹ N =
      ∏ m ∈ range N, ((1 - q ^ (m + 1) * t) * (1 - q ^ m * t⁻¹)) := by
    rw [cPoch, cPoch, ← prod_mul_distrib]
    exact prod_congr rfl fun i _ => by ring
  rw [hl, h, tsum_eq_sum (s := (range (2 * N + 1)).map
    ⟨fun r : ℕ => (r : ℤ) - N, fun a b hab => by simpa using hab⟩), sum_map]
  · refine sum_congr rfl fun r hr => ?_
    have hr' : r ≤ 2 * N := by have := mem_range.mp hr; omega
    have e1 : ((r : ℤ) - N + N).toNat = r := by omega
    have e2 : (-1 : ℂ) ^ (r + N) = (-1) ^ ((r : ℤ) - N) := by
      rw [zpow_sub₀ (by norm_num), zpow_natCast, zpow_natCast, pow_add,
        eq_div_iff (pow_ne_zero _ (by norm_num)), mul_assoc, ← pow_add, ← two_mul, pow_mul]
      simp
    have e3 : q ^ triNat r N = q ^ tri ((r : ℤ) - N) := by
      rw [← zpow_natCast, triNat_cast_eq]; rfl
    simp only [Function.Embedding.coeFn_mk]
    rw [central, if_pos (by omega), e1, e2, e3, jacobiThetaTerm]; ring
  · intro k hk
    rw [central, if_neg, mul_zero]
    intro hle
    exact hk (mem_map.mpr ⟨(k + N).toNat, mem_range.mpr (by omega), by simp; omega⟩)

/-- **The Jacobi triple product**: `Σ_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k =
(qt;q)_∞ (t⁻¹;q)_∞ (q;q)_∞` for `t ≠ 0`, `0 < ‖q‖ < 1`. -/
theorem jacobiTripleProduct : MathlibExt.QPochhammerTheta.JacobiTripleProduct := by
  intro t q ht hq0 hq
  obtain ⟨C, hC⟩ := exists_bound_central hq
  have hs : Summable fun k => ‖jacobiThetaTerm t q k‖ * C :=
    (jacobiThetaTerm_summable ht hq0 hq).norm.mul_right C
  have h1 := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
    (f := fun N k => jacobiThetaTerm t q k * central q N k)
    (g := fun k => jacobiThetaTerm t q k * (pochInf q q)⁻¹) hs
    (fun k => (tendsto_central hq k).const_mul _)
    (Eventually.of_forall fun N k => by
      rw [norm_mul]; exact mul_le_mul_of_nonneg_left (hC N k) (norm_nonneg _))
  simp only [← prod_eq_tsum ht] at h1
  have h2 := (tendsto_cPoch hq (q * t)).mul (tendsto_cPoch hq t⁻¹)
  have h3 := tendsto_nhds_unique h2 h1
  rw [tsum_mul_right] at h3
  change _ = pochInf q (q * t) * pochInf q t⁻¹ * pochInf q q
  rw [h3, mul_assoc, inv_mul_cancel₀ (pochInf_ne_zero hq hq), mul_one]; rfl

end MathlibExt.JacobiTripleProductAnalytic
