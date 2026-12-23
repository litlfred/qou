import MathlibExt.QuantumCasimir.PreModule
import MathlibExt.QuantumWeightReducibility

/-!
# The quantum Serre elements lie in the radical of Lusztig's form

Let `i ≠ j`, `a_{ij} ≤ 0`, `n = 1 − a_{ij}`, and let `q_i² − 1` be regular. The Serre element

  `s_{ij} = ∑_r (−1)^r [n choose r]_{q_i} · i^{n−r} j i^r`

satisfies `L_k s_{ij} = 0` for every `k` (`lD_serreW`), so it is in the radical of the form
(`form_serreW`).

*Proof.* For `k ≠ i, j` nothing is removed. For `k = j` the sum is `∑_r (−1)^r [n choose r] q_i^{(n−1) r}`
up to a power of `q_i`, which is `0` for `n ≥ 1` by the `q`-Pascal rule. For `k = i` the coefficient of
`i^{m} j i^{r}`, `m + r = n − 1`, is the difference of `[n choose r] [n − r]` and `[n choose r+1] [r+1]`, up to a
power of `q_i`. ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Prop. 1.4.3
-/

namespace QuantumWeight

open WordForm

section Binomial

variable {A : Type*} [CommRing A] (q : Aˣ)

/-- `∑_r (−1)^r [n choose r] q^{(n−1) r}`, with the exponent written for `n + 1`. -/
lemma alt_sum_qBinom (n : ℕ) :
    ∑ r ∈ Finset.range (n + 2), (-1) ^ r * qBinom q (n + 1) r * (q : A) ^ (n * r) = 0 := by
  have hp : ∀ n r, r ≤ n → qBinom q (n + 1) (r + 1)
      = ((q⁻¹ : Aˣ) : A) ^ (r + 1) * qBinom q n (r + 1) + (q : A) ^ (n - r) * qBinom q n r := by
    intro n r h
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [Nat.add_sub_cancel_left]; exact qBinom_pascal' q r m
  have hqq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  induction n with
  | zero => simp [Finset.sum_range_succ, qBinom]
  | succ n ih =>
    have e1 : ∀ r ∈ Finset.range (n + 2), (-1) ^ (r + 1) * qBinom q (n + 2) (r + 1)
          * (q : A) ^ ((n + 1) * (r + 1))
        = (-1) ^ (r + 1) * qBinom q (n + 1) (r + 1) * (q : A) ^ (n * (r + 1))
          - (q : A) ^ (2 * (n + 1)) * ((-1) ^ r * qBinom q (n + 1) r * (q : A) ^ (n * r)) := by
      intro r hr
      have hr' : r ≤ n + 1 := by rw [Finset.mem_range] at hr; omega
      rw [hp (n + 1) r hr']
      have h1 : (q : A) ^ ((n + 1) * (r + 1)) * ((q⁻¹ : Aˣ) : A) ^ (r + 1)
          = (q : A) ^ (n * (r + 1)) := by
        rw [show (n + 1) * (r + 1) = n * (r + 1) + (r + 1) by ring, pow_add, mul_assoc, ← mul_pow,
          hqq, one_pow, mul_one]
      have h2 : (q : A) ^ ((n + 1) * (r + 1)) * (q : A) ^ (n + 1 - r)
          = (q : A) ^ (2 * (n + 1)) * (q : A) ^ (n * r) := by
        rw [← pow_add, ← pow_add]; congr 1
        obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le hr'
        rw [hm, Nat.add_sub_cancel_left, show n = r + m - 1 by omega]
        rcases Nat.eq_zero_or_pos (r + m) with h0 | h0
        · omega
        · obtain ⟨l, hl⟩ : ∃ l, r + m = l + 1 := ⟨r + m - 1, by omega⟩
          rw [hl, Nat.add_sub_cancel]
          have : m = l + 1 - r := by omega
          zify [show r ≤ l + 1 by omega] at this ⊢
          rw [this]; ring
      linear_combination ((-1) ^ (r + 1) * qBinom q (n + 1) (r + 1)) * h1
        + ((-1) ^ (r + 1) * qBinom q (n + 1) r) * h2
    rw [Finset.sum_range_succ', Finset.sum_congr rfl e1, Finset.sum_sub_distrib, ← Finset.mul_sum, ih,
      mul_zero, sub_zero]
    have e2 := ih
    rw [Finset.sum_range_succ'] at e2
    rw [Finset.sum_range_succ, qBinom_eq_zero (q := q) (show n + 1 < n + 1 + 1 by omega)]
    simp only [qBinom_zero, mul_zero, zero_mul, add_zero, pow_zero, mul_one] at e2 ⊢
    exact e2

end Binomial

variable {I : Type*} [DecidableEq I] {A : Type*} [CommRing A]

/-- `i^m j i^r`. -/
noncomputable def sW (A : Type*) [CommRing A] (i j : I) (m r : ℕ) : List I →₀ A :=
  wd A (List.replicate m i ++ j :: List.replicate r i)

lemma sW_succ (i j : I) (m r : ℕ) : sW A i j (m + 1) r = cons i (sW A i j m r) := by
  rw [sW, sW, cons_wd]; rfl

/-- `1 + x + ⋯ + x^{m−1}`. -/
def gs (x : A) : ℕ → A
  | 0 => 0
  | m + 1 => 1 + x * gs x m

lemma gs_mul (x : A) (m : ℕ) : (x - 1) * gs x m = x ^ m - 1 := by
  induction m with
  | zero => simp [gs]
  | succ m ih => rw [gs, pow_succ']; linear_combination x * ih

lemma lD_replicate (χ : I → I → Aˣ) (i : I) (r : ℕ) :
    lD χ i (wd A (List.replicate r i)) = gs (χ i i : A) r • wd A (List.replicate (r - 1) i) := by
  induction r with
  | zero => simp [lW, gs]
  | succ r ih =>
    rw [List.replicate_succ, ← cons_wd, lD_cons, if_pos rfl, ih, map_smul, cons_wd, smul_smul, gs,
      add_smul, one_smul, Nat.add_sub_cancel]
    rcases r with _ | r
    · simp [gs]
    · rw [← List.replicate_succ, Nat.add_sub_cancel]

/-- `L_i (i^m j i^r)` for `i ≠ j`. -/
lemma lD_sW_left (χ : I → I → Aˣ) {i j : I} (hij : i ≠ j) (m r : ℕ) :
    lD χ i (sW A i j m r) = gs (χ i i : A) m • sW A i j (m - 1) r
      + ((χ i i : A) ^ m * (χ i j : A) * gs (χ i i : A) r) • sW A i j m (r - 1) := by
  induction m with
  | zero =>
    rw [sW, List.replicate_zero, List.nil_append, ← cons_wd, lD_cons, if_neg hij, lD_replicate,
      map_smul, cons_wd, smul_smul]
    simp [gs, sW]
  | succ m ih =>
    rw [sW_succ, lD_cons, if_pos rfl, ih, map_add, map_smul, map_smul, ← sW_succ, ← sW_succ, gs,
      Nat.add_sub_cancel]
    rcases m with _ | m
    · simp only [gs, pow_succ, pow_zero]; module
    · rw [Nat.add_sub_cancel, pow_succ (χ i i : A) (m + 1)]; module

/-- `L_j (i^m j i^r) = χ_{ji}^m i^{m+r}` for `i ≠ j`. -/
lemma lD_sW_mid (χ : I → I → Aˣ) {i j : I} (hij : i ≠ j) (m r : ℕ) :
    lD χ j (sW A i j m r) = (χ j i : A) ^ m • wd A (List.replicate (m + r) i) := by
  induction m with
  | zero =>
    rw [sW, List.replicate_zero, List.nil_append, ← cons_wd, lD_cons, if_pos rfl, lD_wd,
      lW_eq_zero χ (fun h => hij (List.eq_of_mem_replicate h).symm)]
    simp
  | succ m ih =>
    rw [sW_succ, lD_cons, if_neg (Ne.symm hij), ih, map_smul, cons_wd, zero_add, smul_smul,
      ← pow_succ', show m + 1 + r = (m + r) + 1 by ring, List.replicate_succ]

variable (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ)

/-- The quantum Serre element. -/
noncomputable def serreW (i j : I) : List I →₀ A :=
  ∑ r ∈ Finset.range ((1 - a i j).toNat + 1),
    ((-1) ^ r * qBinom (q ^ d i) (1 - a i j).toNat r) • sW A i j ((1 - a i j).toNat - r) r

variable {a d} (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2)
include hs ha

/-- **`L_k s_{ij} = 0` for every `k`.** -/
theorem lD_serreW {i j : I} (hij : i ≠ j) (hoff : a i j ≤ 0)
    (hδ : IsUnit (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A))) (k : I) :
    lD (bichar q a d) k (serreW q a d i j) = 0 := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, a i j = -n := ⟨(-a i j).toNat, by omega⟩
  have hn' : (1 - a i j).toNat = n + 1 := by omega
  set p := q ^ d i with hp
  set c : ℕ → A := fun r => (-1) ^ r * qBinom p (n + 1) r with hc
  have hpp : (p : A) * ((p⁻¹ : Aˣ) : A) = 1 := p.mul_inv
  have hii : (bichar q a d i i : A) = (p : A) ^ 2 := by
    rw [bichar, ha, ← hp, ← Units.val_pow_eq_pow_val]; rfl
  have hijv : (bichar q a d i j : A) = ((p⁻¹ : Aˣ) : A) ^ n := by
    rw [bichar, hn, ← hp, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  rw [serreW, map_sum, hn']
  simp only [map_smul]
  by_cases hki : k = i
  · subst hki
    simp only [lD_sW_left _ hij, smul_add, Finset.sum_add_distrib, hii, hijv]
    rw [Finset.sum_range_succ, Finset.sum_range_succ' _ (n + 1)]
    simp only [Nat.sub_self, gs, zero_smul, smul_zero, add_zero, mul_zero]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun r hr => ?_
    obtain ⟨m, rfl⟩ : ∃ m, n = r + m := Nat.exists_eq_add_of_le (by
      rw [Finset.mem_range] at hr; omega)
    rw [show r + m + 1 - r = m + 1 by omega, show r + m + 1 - (r + 1) = m by omega,
      Nat.add_sub_cancel, Nat.add_sub_cancel, smul_smul, smul_smul, ← add_smul]
    have key : c r * gs ((p : A) ^ 2) (m + 1)
        + c (r + 1) * (((p : A) ^ 2) ^ m * ((p⁻¹ : Aˣ) : A) ^ (r + m)
          * gs ((p : A) ^ 2) (r + 1)) = 0 := by
      have h1 := qBinom_ratio p (r + m + 1) r (m + 1) (by ring)
      have g1 := gs_mul ((p : A) ^ 2) (m + 1)
      have g2 := gs_mul ((p : A) ^ 2) (r + 1)
      have hu : IsUnit ((p : A) ^ 2 - 1) := by
        have : (p : A) ^ 2 - 1 = p * ((p : A) - ((p⁻¹ : Aˣ) : A)) := by
          rw [mul_sub, hpp]; ring
        rw [this]; exact p.isUnit.mul hδ
      refine hu.mul_right_eq_zero.mp ?_
      have e1 : ((p : A) ^ 2) ^ (m + 1) - 1 = (p : A) ^ (m + 1) *
          ((p : A) ^ (m + 1) - ((p⁻¹ : Aˣ) : A) ^ (m + 1)) := by
        rw [mul_sub, ← mul_pow, hpp, one_pow]; ring
      have e2 : ((p : A) ^ 2) ^ (r + 1) - 1 = (p : A) ^ (r + 1) *
          ((p : A) ^ (r + 1) - ((p⁻¹ : Aˣ) : A) ^ (r + 1)) := by
        rw [mul_sub, ← mul_pow, hpp, one_pow]; ring
      have e3 : ((p : A) ^ 2) ^ m * ((p⁻¹ : Aˣ) : A) ^ (r + m) * (p : A) ^ (r + 1)
          = (p : A) ^ (m + 1) := by
        have : ((p⁻¹ : Aˣ) : A) ^ (r + m) * (p : A) ^ (r + m) = 1 := by
          rw [← mul_pow, mul_comm, hpp, one_pow]
        rw [← pow_mul]
        calc (p : A) ^ (2 * m) * ((p⁻¹ : Aˣ) : A) ^ (r + m) * (p : A) ^ (r + 1)
            = ((p⁻¹ : Aˣ) : A) ^ (r + m) * (p : A) ^ (r + m) * (p : A) ^ (m + 1) := by ring
          _ = _ := by rw [this, one_mul]
      rw [e1] at g1
      rw [e2] at g2
      rw [show r + (m + 1) = r + m + 1 by ring] at h1
      simp only [hc]
      linear_combination ((-1) ^ r * qBinom p (r + m + 1) r) * g1
        + ((-1) ^ (r + 1) * qBinom p (r + m + 1) (r + 1) * (((p : A) ^ 2) ^ m
          * ((p⁻¹ : Aˣ) : A) ^ (r + m))) * g2
        + ((-1) ^ (r + 1) * qBinom p (r + m + 1) (r + 1)
          * ((p : A) ^ (r + 1) - ((p⁻¹ : Aˣ) : A) ^ (r + 1))) * e3
        - ((-1) ^ r * (p : A) ^ (m + 1)) * h1
    rw [show (-1) ^ r * qBinom p (r + m + 1) r = c r from rfl,
      show (-1) ^ (r + 1) * qBinom p (r + m + 1) (r + 1) = c (r + 1) from rfl, key, zero_smul]
  by_cases hkj : k = j
  · subst hkj
    simp only [lD_sW_mid _ hij, smul_smul]
    have hji : (bichar q a d k i : A) = ((p⁻¹ : Aˣ) : A) ^ n := by
      rw [bichar_symm q hs, hijv]
    have e1 : ∀ r ∈ Finset.range (n + 1 + 1), ((-1) ^ r * qBinom p (n + 1) r
          * (bichar q a d k i : A) ^ (n + 1 - r)) • wd A (List.replicate (n + 1 - r + r) i)
        = (((p⁻¹ : Aˣ) : A) ^ (n * (n + 1)) * ((-1) ^ r * qBinom p (n + 1) r
          * (p : A) ^ (n * r))) • wd A (List.replicate (n + 1) i) := by
      intro r hr
      obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (show r ≤ n + 1 by
        rw [Finset.mem_range] at hr; omega)
      rw [Nat.sub_add_cancel (by omega), hji, ← pow_mul]
      congr 1
      have h1 : ((p⁻¹ : Aˣ) : A) ^ (n * (n + 1)) * (p : A) ^ (n * r)
          = ((p⁻¹ : Aˣ) : A) ^ (n * (n + 1 - r)) := by
        rw [show n * (n + 1) = n * (n + 1 - r) + n * r by
          rw [← Nat.mul_add, Nat.sub_add_cancel (by omega)], pow_add, mul_assoc, ← mul_pow,
          mul_comm _ (p : A), hpp, one_pow, mul_one]
      linear_combination -((-1) ^ r * qBinom p (n + 1) r) * h1
    rw [Finset.sum_congr rfl e1, ← Finset.sum_smul, ← Finset.mul_sum, alt_sum_qBinom, mul_zero,
      zero_smul]
  · refine Finset.sum_eq_zero fun r _ => ?_
    rw [sW, lD_wd, lW_eq_zero _ (by
      simp only [List.mem_append, List.mem_cons, List.mem_replicate, not_or]
      exact ⟨fun h => hki h.2, hkj, fun h => hki h.2⟩), smul_zero]

/-- **The Serre elements are in the radical of the form.** -/
theorem form_serreW {i j : I} (hij : i ≠ j) (hoff : a i j ≤ 0)
    (hδ : IsUnit (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A))) (z : List I →₀ A) :
    form (bichar q a d) (serreW q a d i j) z = 0 := by
  have hχ := bichar_symm q hs
  suffices h : form (bichar q a d) (serreW q a d i j) = 0 from LinearMap.congr_fun h z
  refine hom_ext fun w => ?_
  cases w with
  | nil =>
    rw [form_nil_symm, serreW, map_sum, LinearMap.zero_apply]
    refine Finset.sum_eq_zero fun r _ => ?_
    rw [map_smul]
    have h1 : eps (sW A i j ((1 - a i j).toNat - r) r) = 0 := by
      rcases h2 : (1 - a i j).toNat - r with _ | m
      · rw [sW, List.replicate_zero, List.nil_append, ← cons_wd, eps_cons]
      · rw [sW_succ, eps_cons]
    rw [h1, smul_zero]
  | cons k w =>
    rw [← cons_wd, form_cons_right _ hχ, lD_serreW q hs ha hij hoff hδ, map_zero,
      LinearMap.zero_apply, LinearMap.zero_apply]

end QuantumWeight
