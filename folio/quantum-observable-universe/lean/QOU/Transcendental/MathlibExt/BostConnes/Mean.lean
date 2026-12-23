import QOU.Transcendental.MathlibExt.BostConnes.KMSStates

/-!
# The mean value of a periodic function

`meanP` is the functional on the periodic functions with value one on the constant function and zero on the
other waves. It is invariant under translation (`meanP_trans`), so the residue classes modulo `N` have the mean
`1/N` (`meanP_class`).
-/

set_option autoImplicit false

namespace BostConnes

open Per
open scoped ComplexOrder

/-- The mean value. -/
noncomputable def meanP : Per →ₗ[ℂ] ℂ := waveBasis.constr ℂ fun γ => if γ = 0 then 1 else 0

theorem meanP_wave (γ : QmodZ) : meanP (wave γ) = if γ = 0 then 1 else 0 := by
  rw [← waveBasis_apply, meanP, Module.Basis.constr_basis]

/-- `h (x + j)`. -/
def trans (j : ℤ) : Per →ₗ[ℂ] Per where
  toFun h := ⟨fun x => h (x + j), by
    obtain ⟨N, hN, H⟩ := h.2
    exact ⟨N, hN, fun x => by
      show h (x + N + j) = h (x + j)
      rw [add_right_comm]; exact H _⟩⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem trans_apply (j : ℤ) (h : Per) (x : ℤ) : trans j h x = h (x + j) := rfl

theorem meanP_trans (j : ℤ) (h : Per) : meanP (trans j h) = meanP h := by
  have h1 : meanP.comp (trans j) = meanP := waveBasis.ext fun γ => by
    rw [waveBasis_apply]
    have h2 : trans j (wave γ) = (rt γ ^ j) • wave γ := Per.ext' fun x => by
      rw [trans_apply, wave_apply, zpow_add₀ (rt_ne_zero γ), mul_comm]; rfl
    show meanP (trans j (wave γ)) = _
    rw [h2, map_smul, meanP_wave]
    split_ifs with h
    · rw [h, rt_zero, one_zpow, one_smul]
    · rw [smul_zero]
  exact DFunLike.congr_fun h1 h

/-- The residue class of `m` modulo `N`. -/
noncomputable def cls (N : ℕ) (hN : 0 < N) (m : ℤ) : Per := trans (-m) (ind N hN)

theorem cls_apply {N : ℕ} (hN : 0 < N) (m x : ℤ) : cls N hN m x = if (N : ℤ) ∣ x - m then 1 else 0 := rfl

theorem meanP_class {N : ℕ} (hN : 0 < N) (m : ℤ) : meanP (cls N hN m) = (N : ℂ)⁻¹ := by
  have h1 : ∑ j ∈ Finset.range N, cls N hN j = (1 : Per) := Per.ext' fun x => by
    have h2 : (∑ j ∈ Finset.range N, cls N hN j) x = ∑ j ∈ Finset.range N, cls N hN j x := map_sum (ev x) _ _
    rw [h2]
    have hN' : (0 : ℤ) < N := by exact_mod_cast hN
    have h3 := Int.emod_nonneg x hN'.ne'
    have h4 := Int.emod_lt_of_pos x hN'
    rw [Finset.sum_eq_single (x % N).toNat]
    · rw [cls_apply, Int.toNat_of_nonneg h3, if_pos (Int.modEq_iff_dvd.1 (Int.mod_modEq x N))]; rfl
    · intro j hj hne
      rw [cls_apply, if_neg fun h => hne ?_]
      have h5 : (j : ℤ) % N = j := Int.emod_eq_of_lt (by positivity) (by exact_mod_cast Finset.mem_range.1 hj)
      have h6 : (j : ℤ) % N = x % N := Int.modEq_iff_dvd.2 h
      omega
    · intro h
      exact absurd (Finset.mem_range.2 (by omega)) h
  have h2 : ∀ j : ℤ, meanP (cls N hN j) = meanP (ind N hN) := fun j => meanP_trans _ _
  have h3 := congrArg meanP h1
  rw [map_sum] at h3
  simp only [h2] at h3
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← wave_zero, meanP_wave, if_pos rfl] at h3
  rw [h2]
  exact eq_inv_of_mul_eq_one_right h3

/-- The mean value is a state. -/
theorem isState_meanP : IsState meanP where
  one := by rw [← wave_zero, meanP_wave, if_pos rfl]
  nonneg h hh := by
    obtain ⟨N, hN, H⟩ := h.2
    have h1 : h = ∑ j ∈ Finset.range N, h j • cls N hN j := Per.ext' fun x => by
      have h2 : (∑ j ∈ Finset.range N, h j • cls N hN j) x = ∑ j ∈ Finset.range N, h j * cls N hN j x :=
        map_sum (ev x) _ _
      rw [h2]
      have hN' : (0 : ℤ) < N := by exact_mod_cast hN
      have h3 := Int.emod_nonneg x hN'.ne'
      have h4 := Int.emod_lt_of_pos x hN'
      rw [Finset.sum_eq_single (x % N).toNat]
      · rw [cls_apply, Int.toNat_of_nonneg h3, if_pos (Int.modEq_iff_dvd.1 (Int.mod_modEq x N)), mul_one]
        conv_lhs => rw [← Int.emod_add_mul_ediv x N, mul_comm]
        exact H.int_mul _ _
      · intro j hj hne
        rw [cls_apply, if_neg fun h => hne ?_, mul_zero]
        have h5 : (j : ℤ) % N = j := Int.emod_eq_of_lt (by positivity) (by exact_mod_cast Finset.mem_range.1 hj)
        have h6 : (j : ℤ) % N = x % N := Int.modEq_iff_dvd.2 h
        omega
      · intro h
        exact absurd (Finset.mem_range.2 (by omega)) h
    rw [h1, map_sum]
    refine Finset.sum_nonneg fun j _ => ?_
    rw [map_smul, meanP_class]
    exact mul_nonneg (hh _) (inv_nonneg.2 (Nat.cast_nonneg _))

theorem meanP_cj' (h : Per) : meanP (cj' h) = starRingEnd ℂ (meanP h) := by
  rw [← waveBasis.linearCombination_repr h, Finsupp.linearCombination_apply, Finsupp.sum]
  induction (waveBasis.repr h).support using Finset.cons_induction with
  | empty => rw [Finset.sum_empty, cj'_zero, map_zero, map_zero]
  | cons a s ha ih =>
    rw [Finset.sum_cons, cj'_add, map_add, map_add, map_add, ih, cj'_smul, waveBasis_apply, cj'_wave, map_smul, map_smul,
      meanP_wave, meanP_wave, smul_eq_mul, smul_eq_mul, map_mul]
    congr 2
    simp only [neg_eq_zero]
    split_ifs <;> simp

/-- A nonnegative function that is at least `d` on a residue class modulo `N` has mean at least `d/N`. -/
theorem le_meanP {h : Per} (hh : ∀ x, 0 ≤ h x) {N : ℕ} (hN : 0 < N) {m : ℤ} {d : ℝ}
    (hd : ∀ x, (N : ℤ) ∣ x - m → (d : ℂ) ≤ h x) : ((d / N : ℝ) : ℂ) ≤ meanP h := by
  have h1 := isState_meanP.nonneg (h - (d : ℂ) • cls N hN m) fun x => by
    show 0 ≤ h x - (d : ℂ) * cls N hN m x
    rw [cls_apply]
    split_ifs with h
    · rw [mul_one, sub_nonneg]; exact hd x h
    · rw [mul_zero, sub_zero]; exact hh x
  rw [map_sub, map_smul, meanP_class, sub_nonneg] at h1
  refine le_trans (le_of_eq ?_) h1
  push_cast
  rfl

/-- The same for the real part of a function with real part at least `-ε`. -/
theorem le_re_meanP {h : Per} {ε : ℝ} (hh : ∀ x, -ε ≤ (h x).re) {N : ℕ} (hN : 0 < N) {m : ℤ} {d : ℝ}
    (hd : ∀ x, (N : ℤ) ∣ x - m → d ≤ (h x).re) : (d + ε) / N - ε ≤ (meanP h).re := by
  let k : Per := (2⁻¹ : ℂ) • (h + cj' h) + (ε : ℂ) • 1
  have hk : ∀ x, k x = (((h x).re + ε : ℝ) : ℂ) := fun x => by
    show (2⁻¹ : ℂ) * (h x + starRingEnd ℂ (h x)) + ε * 1 = _
    rw [Complex.add_conj]; push_cast; ring
  have hm : meanP k = (((meanP h).re + ε : ℝ) : ℂ) := by
    rw [map_add, map_smul, map_smul, map_add, meanP_cj', Complex.add_conj, isState_meanP.one, smul_eq_mul, smul_eq_mul]
    push_cast; ring
  have h1 := le_meanP (h := k) (fun x => by rw [hk]; exact_mod_cast (by linarith [hh x])) hN (m := m) (d := d + ε)
    fun x hx => by rw [hk]; exact_mod_cast (by linarith [hd x hx])
  rw [hm] at h1
  have h2 : (d + ε) / N ≤ (meanP h).re + ε := by exact_mod_cast h1
  linarith

/-- Every value of a periodic function on a residue class is taken at a positive number of the class. -/
theorem exists_pos_class (h : Per) {N : ℕ} (hN : 0 < N) (z : ℤ) :
    ∃ k : ℕ+, (N : ℤ) ∣ ((k : ℕ) : ℤ) - z ∧ h (k : ℕ) = h z := by
  obtain ⟨M, hM, H⟩ := h.2
  have hNM : (1 : ℤ) ≤ (N : ℤ) * M := by exact_mod_cast Nat.mul_pos hN hM
  have h1 : (0 : ℤ) < z + ((|z| + 1) * N) * M := by
    have h2 : (|z| + 1) * 1 ≤ (|z| + 1) * ((N : ℤ) * M) := mul_le_mul_of_nonneg_left hNM (by positivity)
    linarith [neg_abs_le z]
  refine ⟨⟨(z + ((|z| + 1) * N) * M).toNat, by omega⟩, ?_, ?_⟩
  · show (N : ℤ) ∣ (((z + ((|z| + 1) * N) * M).toNat : ℕ) : ℤ) - z
    rw [Int.toNat_of_nonneg h1.le]
    exact ⟨(|z| + 1) * M, by ring⟩
  · show h (((z + ((|z| + 1) * N) * M).toNat : ℕ) : ℤ) = h z
    rw [Int.toNat_of_nonneg h1.le]
    exact H.int_mul _ z

/-- **A nonnegative uniform limit of periodic functions with mean zero vanishes.** -/
theorem eq_zero_of_mean {g : ℕ+ → ℝ} (hg : ∀ k, 0 ≤ g k) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ ε > 0, ∃ h : Per, (∀ k : ℕ+, |g k - (h (k : ℕ)).re| < ε) ∧ (meanP h).re ≤ C * ε) (m : ℕ+) :
    g m = 0 := by
  by_contra hne
  have hd0 : 0 < g m := lt_of_le_of_ne (hg m) (Ne.symm hne)
  set d := g m with hd
  obtain ⟨v, hv, -⟩ := h (d / 4) (by positivity)
  obtain ⟨N, hN, hper⟩ := v.2
  have hcls : ∀ k : ℕ+, (N : ℤ) ∣ ((k : ℕ) : ℤ) - (m : ℕ) → d / 2 ≤ g k := fun k hk => by
    obtain ⟨j, hj⟩ := hk
    have h1 : v (k : ℕ) = v (m : ℕ) := by
      have h2 : ((k : ℕ) : ℤ) = (m : ℕ) + j * N := by linarith
      rw [h2]; exact hper.int_mul _ _
    have h3 := abs_lt.1 (hv k)
    have h4 := abs_lt.1 (hv m)
    rw [h1] at h3
    linarith [h3.1, h4.2]
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
  set ε : ℝ := d / (8 * N * (C + 2)) with hε
  have hε0 : 0 < ε := by positivity
  obtain ⟨w, hw, h6⟩ := h ε hε0
  have h5 : ((d / 2 - ε) + ε) / N - ε ≤ (meanP w).re := by
    refine le_re_meanP (fun z => ?_) hN (m := ((m : ℕ) : ℤ)) fun z hz => ?_
    · obtain ⟨k, -, h7⟩ := exists_pos_class w hN z
      rw [← h7]
      linarith [(abs_lt.1 (hw k)).2, hg k]
    · obtain ⟨k, hk, h7⟩ := exists_pos_class w hN z
      rw [← h7]
      linarith [(abs_lt.1 (hw k)).2, hcls k (by have := dvd_add hk hz; rwa [sub_add_sub_cancel] at this)]
  rw [sub_add_cancel] at h5
  have h8 : d / 2 / N ≤ (C + 1) * ε := by linarith
  have h9 : (C + 2) * ε = d / (8 * N) := by
    rw [hε]; field_simp
  have h10 : d / 2 / N = 4 * (d / (8 * N)) := by field_simp; norm_num
  have h11 : 0 < d / (8 * N) := by positivity
  linarith

end BostConnes
