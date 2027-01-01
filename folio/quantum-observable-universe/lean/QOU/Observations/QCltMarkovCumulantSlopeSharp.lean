import QOU.Observations.QCltMarkovCumulantsAllOrders

/-!
# Sharp affinity threshold for the cumulants of the centred generator sum

Setting as in `QCltMarkovCumulantsAllOrders`: `T : MarkovTower δ ε`, `X_i = e_i − ε`,
`S_n = Σ_{i<n} X_i`, `mom T n k = τ_n(S_n^k)` and `kap` the classical cumulant.

## Main results

* `M_eq_zero_of_count_one`: **a word in which some index occurs exactly once has joint
  moment `0`.** Rotate the single letter `X_c` to the end, sort the rest into the letters
  below and above `c` (they commute), rotate the upper block to the end, and factor the
  trace across the strand gap (`tau_split`): the factor `τ(Lo · X_c)` is `0` by the Markov
  property.
* `cum_eq_zero_of_count_one`: hence its joint cumulant is `0` (induction on the first-letter
  recursion: every split puts the single letter into a shorter cumulant or into a moment).
* `cum_eq_zero_of_wide`: a word with nonzero cumulant has gapless support (`cum_M_eq_zero`)
  and uses each index of its support at least twice; so a word of length `r` with nonzero
  cumulant spans at most `⌊r/2⌋` consecutive indices.
* `kap_succ_sub_sharp`, `kap_affine_sharp`: **for every `r` and every `n` with
  `⌊r/2⌋ ≤ n + 1`, `κ_r(S_{n+1}) − κ_r(S_n)` is independent of `n`; so `κ_r(S_n)` is affine
  in `n` for `n ≥ ⌊r/2⌋ − 1`.** This improves `kap_affine` (threshold `r − 1`).
* `kap_four_not_affine`, `kap_five_not_affine`, `kap_six_not_affine`: at the Jones
  parameter (`ε ≠ 0`, i.e. `δε = 1`) and in characteristic `0`, `κ₄` and `κ₅` are not
  affine on `{0, 1, 2}` and `κ₆` is not affine on `{1, 2, 3}`, unless `δ² = 1` (and, for
  `κ₅`, `δ² = 2`). The second differences are `−2(δ² − 1)/δ²`, `−10(δ² − 1)(δ² − 2)/δ³` and
  `12(δ² − 1)/δ²`. So the threshold `⌊r/2⌋ − 1` is attained for `r = 4, 5, 6`. The level-2
  sixth moment `mom_two_six` is the necklace expansion of `mom6_succ` one level down.

For `ε = 0` every moment `τ_n(S_n^k)`, `k ≥ 1`, vanishes (not formalised here), so only the
Jones branch is of interest.

## Not proved here

That the threshold is attained for every `r`, i.e. that the cumulant sum `W_r(⌊r/2⌋)` of the
words filling a window of `⌊r/2⌋` indices is nonzero. The probe
`computations/qclt/tl_cumulant_sharp_threshold_probe.py` checks it exactly in
`ℤ[δ, δ⁻¹]` for `r ≤ 21`, where `W_{2k}(k) = (−1)^{k−1} k T_{2k−1} 2^{1−k} (δ² − 1)/δ²`
with `T_{2k−1}` the tangent numbers (a conjecture beyond `k = 10`).

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovCumulantSlopeSharp

open Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovShift QOU.Observations.QCltMarkovGapFactor
open QOU.Observations.QCltMarkovCumulants QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-! ## Splits preserve letter counts -/

theorem count_splits {ι : Type*} [DecidableEq ι] (x : ι) : ∀ (l : List ι)
    (p : List ι × List ι), p ∈ splits l → p.1.count x + p.2.count x = l.count x
  | [], p, h => by simp [splits_nil] at h; subst h; simp
  | b :: l, p, h => by
    rw [splits_cons] at h
    simp only [List.mem_append, List.mem_map] at h
    rcases h with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
    · have := count_splits x l q hq
      simp only [List.count_cons]; omega
    · have := count_splits x l q hq
      simp only [List.count_cons]; omega

/-! ## A single letter kills the joint moment -/

theorem M_append_comm (N : ℕ) (a b : List (Fin N)) : M T N (a ++ b) = M T N (b ++ a) := by
  unfold M
  rw [List.map_append, List.prod_append, T.tr_comm, ← List.prod_append, ← List.map_append]

theorem M_append (N : ℕ) (a b : List (Fin N)) :
    M T N (a ++ b) = T.τ N ((a.map (X (δ := δ) ε)).prod * (b.map (X (δ := δ) ε)).prod) := by
  unfold M; rw [List.map_append, List.prod_append]

/-- `τ(X_{lo} · X_c) = 0` when every letter of `lo` is below `c`. -/
theorem M_lo_c (N : ℕ) (lo : List (Fin N)) (c : Fin N) (hlo : ∀ x ∈ lo, x.val < c.val) :
    M T N (lo ++ [c]) = 0 := by
  rcases Nat.eq_zero_or_pos c.val with h0 | hpos
  · have : lo = [] := List.eq_nil_iff_forall_not_mem.mpr (fun x hx => by
      have := hlo x hx; omega)
    subst this
    simp [M, tau_X T]
  · have hcN := c.isLt
    obtain ⟨n, m, rfl, hc⟩ : ∃ n m, N = n + m + 1 ∧ c.val = n + 1 :=
      ⟨c.val - 1, N - c.val, by omega, by omega⟩
    rw [M_append, tau_split T n m lo [c] (fun x hx => by have := hlo x hx; omega)
      (fun x hx => by simp at hx; subst hx; omega)]
    simp [tau_X T]

/-- `τ(X_{lo} · X_c · X_{hi}) = 0` when `lo` is below `c` and `hi` above it. -/
theorem M_lo_c_hi (N : ℕ) (lo hi : List (Fin N)) (c : Fin N) (hlo : ∀ x ∈ lo, x.val < c.val)
    (hhi : ∀ x ∈ hi, c.val < x.val) : M T N ((lo ++ [c]) ++ hi) = 0 := by
  have hcN := c.isLt
  obtain ⟨n, m, rfl, hc⟩ : ∃ n m, N = n + m + 1 ∧ c.val = n :=
    ⟨c.val, N - c.val - 1, by omega, rfl⟩
  rw [M_append, tau_split T n m (lo ++ [c]) hi
    (fun x hx => by
      rw [List.mem_append, List.mem_singleton] at hx
      rcases hx with hx | rfl
      · have := hlo x hx; omega
      · omega)
    (fun x hx => by have := hhi x hx; omega)]
  have := M_lo_c T _ lo c hlo
  unfold M at this
  rw [this, zero_mul]

/-- **A word in which some index occurs exactly once has joint moment `0`.** -/
theorem M_eq_zero_of_count_one (N : ℕ) (l : List (Fin N)) (c : Fin N) (h : l.count c = 1) :
    M T N l = 0 := by
  obtain ⟨a, b, rfl⟩ := List.append_of_mem (List.count_pos_iff.mp (by omega : 0 < l.count c))
  have hab : (b ++ a).count c = 0 := by
    simp only [List.count_append, List.count_cons_self] at h ⊢; omega
  have hw : ∀ x ∈ b ++ a, x ≠ c := fun x hx hxc => by
    subst hxc; exact absurd (List.count_pos_iff.mpr hx) (by omega)
  set w := b ++ a
  set p : Fin N → Bool := fun x => decide (x.val < c.val)
  have hcomm : ∀ x ∈ w, ∀ y ∈ w, p x = true → p y = false →
      Commute (X (δ := δ) ε x) (X (δ := δ) ε y) := by
    intro x _ y hy hpx hpy
    simp only [p, decide_eq_true_eq, decide_eq_false_iff_not] at hpx hpy
    have : y.val ≠ c.val := fun hv => hw y hy (Fin.ext hv)
    exact commute_X x y (by omega)
  have hrot : M T N (a ++ c :: b) = M T N (w ++ [c]) := by
    rw [M_append_comm, M_append_comm T N w]; simp [w]
  set lo := w.filter p
  set hi := w.filter (fun x => !p x)
  have hlo : ∀ x ∈ lo, x.val < c.val := fun x hx => by
    simpa [lo, p] using (List.mem_filter.mp hx).2
  have hhi : ∀ x ∈ hi, c.val < x.val := fun x hx => by
    have h1 := List.mem_filter.mp hx
    have h2 : ¬ x.val < c.val := by simpa [p] using h1.2
    have : x.val ≠ c.val := fun hv => hw x h1.1 (Fin.ext hv)
    omega
  have key := M_lo_c_hi T N lo hi c hlo hhi
  rw [hrot, M_append]
  rw [M_append] at key
  rw [prod_map_filter (X (δ := δ) ε) p w hcomm]
  set L := (lo.map (X (δ := δ) ε)).prod
  set H := (hi.map (X (δ := δ) ε)).prod
  set C := ([c].map (X (δ := δ) ε)).prod
  have hLH : Commute L H := by
    refine Commute.list_prod_left _ _ (fun z hz => Commute.list_prod_right _ _ (fun z' hz' => ?_))
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hz
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz'
    have := hlo x hx; have := hhi y hy
    exact commute_X x y (by omega)
  rw [List.map_append, List.prod_append] at key
  rw [hLH.eq, mul_assoc, T.tr_comm]
  exact key

/-- **A word in which some index occurs exactly once has joint cumulant `0`.** -/
theorem cum_eq_zero_of_count_one (N : ℕ) : ∀ (k : ℕ) (l : List (Fin N)), l.length < k →
    ∀ c : Fin N, l.count c = 1 → cum (M T N) l = 0
  | 0, _, h, _, _ => absurd h (Nat.not_lt_zero _)
  | k + 1, [], _, c, h => by simp at h
  | k + 1, a :: l, hlen, c, h => by
    rw [cum_cons, M_eq_zero_of_count_one T N _ c h, zero_sub, neg_eq_zero]
    refine List.sum_eq_zero (fun z hz => ?_)
    obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hz
    have hlt := length_lt_of_mem_splitsT hq
    have hcnt := count_splits c l q (List.mem_cons_of_mem _ hq)
    have h' : (a :: l).count c = (a :: q.1).count c + q.2.count c := by
      simp only [List.count_cons] at h ⊢; omega
    rcases Nat.eq_zero_or_pos (q.2.count c) with h2 | h2
    · rw [cum_eq_zero_of_count_one N k (a :: q.1) (by simp at hlen ⊢; omega) c (by omega),
        zero_mul]
    · rw [M_eq_zero_of_count_one T N q.2 c (by omega), mul_zero]

/-- **Width bound.** If a word contains `x` and `y` with `2 (y − x + 1) > |l|`, its joint
cumulant is `0`: either it skips an index between `x` and `y`, or some index of `[x, y]`
occurs exactly once, since there is no room for every one to occur twice. -/
theorem cum_eq_zero_of_wide (N : ℕ) (l : List (Fin N)) (x y : Fin N) (hx : x ∈ l)
    (hy : y ∈ l) (hxy : x.val ≤ y.val) (hw : l.length < 2 * (y.val - x.val + 1)) :
    cum (M T N) l = 0 := by
  by_contra hne
  have hge : ∀ j ∈ Finset.Icc x.val y.val, 2 ≤ (l.map Fin.val).count j := by
    intro j hj
    rw [Finset.mem_Icc] at hj
    have hjN : j < N := lt_of_le_of_lt hj.2 y.isLt
    have hcj : (l.map Fin.val).count j = l.count ⟨j, hjN⟩ :=
      List.count_map_of_injective _ _ Fin.val_injective ⟨j, hjN⟩
    rw [hcj]
    by_contra hlt
    push_neg at hlt
    rcases Nat.lt_or_ge (l.count ⟨j, hjN⟩) 1 with h0 | h1
    · have hnot : ∀ z ∈ l, z.val ≠ j := fun z hz hzj => by
        have : z = ⟨j, hjN⟩ := Fin.ext hzj
        subst this; have := List.count_pos_iff.mpr hz; omega
      have hjx : x.val < j := lt_of_le_of_ne hj.1 (fun h => hnot x hx h)
      have hjy : j < y.val := lt_of_le_of_ne hj.2 (fun h => hnot y hy h.symm)
      exact hne (cum_M_eq_zero T N l j hnot ⟨x, hx, hjx⟩ ⟨y, hy, hjy⟩)
    · exact hne (cum_eq_zero_of_count_one T N _ l (Nat.lt_succ_self _) ⟨j, hjN⟩
      (by omega))
  have hsum : ∑ j ∈ Finset.Icc x.val y.val, (l.map Fin.val).count j ≤ l.length := by
    have hsub : Finset.Icc x.val y.val ⊆ (l.map Fin.val).toFinset := fun j hj => by
      have := hge j hj
      exact List.mem_toFinset.mpr (List.count_pos_iff.mp (by omega))
    calc ∑ j ∈ Finset.Icc x.val y.val, (l.map Fin.val).count j
        ≤ ∑ j ∈ (l.map Fin.val).toFinset, (l.map Fin.val).count j :=
          Finset.sum_le_sum_of_subset hsub
      _ = (l.map Fin.val).length := List.sum_toFinset_count_eq_length _
      _ = l.length := List.length_map _
  have hlow : 2 * (y.val - x.val + 1) ≤ ∑ j ∈ Finset.Icc x.val y.val, (l.map Fin.val).count j := by
    have := Finset.card_nsmul_le_sum (Finset.Icc x.val y.val) _ 2 hge
    rw [Nat.card_Icc, smul_eq_mul] at this
    omega
  omega

/-! ## The new-word sum is constant from `n = ⌊r/2⌋ − 1` on -/

/-- **Translation invariance of the new-word sum in a window of width `m + 1`**, valid as
soon as `r ≤ 2m + 3`, i.e. `m + 1 ≥ ⌊r/2⌋`. -/
theorem D_shift_half (n m r : ℕ) (hr : r ≤ 2 * m + 3) : D T r (n + (m + 1)) = D T r m := by
  unfold D
  rw [wsum_reindex (shIdx (m := m + 1) n) (shIdx_injective n (m + 1)) r _
    (fun l hl ⟨x, hx, hxr⟩ => ?_)]
  · refine wsum_congr r (fun l _ => ?_)
    have hlast : (Fin.last (n + (m + 1))) = shIdx n (Fin.last m) :=
      Fin.ext (by simp only [shIdx, Fin.val_last]; omega)
    have hmem : shIdx n (Fin.last m) ∈ l.map (shIdx n) ↔ Fin.last m ∈ l :=
      List.mem_map_of_injective (shIdx_injective n (m + 1))
    simp only [hlast]
    by_cases h : Fin.last m ∈ l
    · rw [if_pos (hmem.mpr h), if_pos h, cum_map,
        show (fun u => M T (n + (m + 1) + 1) (u.map (shIdx n))) = M T (m + 1) from
          funext (M_sh T n (m + 1))]
    · rw [if_neg (mt hmem.mp h), if_neg h]
  · split_ifs with hlast
    · have hxv : x.val ≤ n := by
        by_contra h
        exact hxr ⟨⟨x.val - (n + 1), by have := x.isLt; omega⟩,
          Fin.ext (by simp only [shIdx]; omega)⟩
      exact cum_eq_zero_of_wide T _ l x (Fin.last _) hx hlast
        (by rw [Fin.val_last]; omega) (by rw [hl, Fin.val_last]; omega)
    · rfl

theorem D_const_half (r m n : ℕ) (hr : r ≤ 2 * m + 3) (h : m ≤ n) : D T r n = D T r m := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  cases k with
  | zero => rfl
  | succ k => rw [show m + (k + 1) = k + (m + 1) by omega]; exact D_shift_half T k m r hr

/-- **Sharp increment law.** For every `r` and every `n` with `⌊r/2⌋ ≤ n + 1`,
`κ_r(S_{n+1}) − κ_r(S_n) = κ_r(S_{m+1}) − κ_r(S_m)` with `m = ⌊r/2⌋ − 1`. -/
theorem kap_succ_sub_sharp (r n : ℕ) (h : r / 2 ≤ n + 1) :
    kap (mom T (n + 1)) r - kap (mom T n) r
      = kap (mom T (r / 2 - 1 + 1)) r - kap (mom T (r / 2 - 1)) r := by
  rw [← Kap_eq_kap, ← Kap_eq_kap, ← Kap_eq_kap, ← Kap_eq_kap, Kap_split T n,
    Kap_split T (r / 2 - 1), D_const_half T r (r / 2 - 1) n (by omega) (by omega)]
  ring

/-- **Every cumulant of `S_n` is affine in `n` for `n ≥ ⌊r/2⌋ − 1`.** -/
theorem kap_affine_sharp (r : ℕ) :
    ∃ c d : K, ∀ n : ℕ, r / 2 ≤ n + 1 → kap (mom T n) r = n * c + d := by
  set m := r / 2 - 1
  set c := kap (mom T (m + 1)) r - kap (mom T m) r
  refine ⟨c, kap (mom T m) r - (m : K) * c, fun n hn => ?_⟩
  induction n, (show m ≤ n by omega) using Nat.le_induction with
  | base => ring
  | succ n hn' ih =>
    have := kap_succ_sub_sharp T r n (by omega)
    rw [ih (by omega)] at this
    push_cast
    linear_combination this

/-! ## The threshold is attained for `r = 4, 5` -/

theorem mom_level_zero (k : ℕ) : mom T 0 (k + 1) = 0 := by
  simp [mom, S]

include T in
theorem delta_mul_eps [IsDomain K] (hε : ε ≠ 0) : δ * ε = 1 := by
  have h := eps_mul_delta_eps_sub_one T
  rcases mul_eq_zero.mp h with h | h
  · exact absurd h hε
  · exact sub_eq_zero.mp h

/-- The second difference of `κ₄` at `n = 0` is `−2(1 − ε²)`, i.e. `−2(δ² − 1)/δ²`. -/
theorem kap_four_second_diff [IsDomain K] (hε : ε ≠ 0) :
    kap (mom T 2) 4 - 2 * kap (mom T 1) 4 + kap (mom T 0) 4 = -2 * (1 - ε ^ 2) := by
  have hde := delta_mul_eps T hε
  have h2 : mom T 2 4 = _ := mom_four T 1
  have h1 : mom T 1 4 = _ := mom_four T 0
  have h0 : mom T 0 4 = 0 := mom_level_zero T 3
  simp only [kap_four, mom_one, mom_two, mom_three, h2, h1, h0]
  push_cast
  linear_combination (-2 * (δ * ε - ε ^ 2 + 1)) * hde

/-- The second difference of `κ₅` at `n = 0` is `−10δ(1 − ε²)(1 − 2ε²)`, i.e.
`−10(δ² − 1)(δ² − 2)/δ³`. -/
theorem kap_five_second_diff [IsDomain K] (hε : ε ≠ 0) :
    kap (mom T 2) 5 - 2 * kap (mom T 1) 5 + kap (mom T 0) 5
      = -10 * δ * (1 - ε ^ 2) * (1 - 2 * ε ^ 2) := by
  have hde := delta_mul_eps T hε
  have hs := kappa5_succ T 0
  have h1 := kappa5_one T
  have h0 : kappa5 T 0 = 0 := by
    simp only [kappa5, mom_level_zero T 4, mom_level_zero T 3, mom_level_zero T 2,
      mom_level_zero T 1, mom_level_zero T 0]
    ring
  rw [kap_mom_five, kap_mom_five, kap_mom_five, h0]
  simp only [Nat.zero_add] at hs
  simp only [pq] at h1
  simp only [slope5] at hs
  linear_combination hs - h1 +
    (-5 * (2 * δ ^ 2 * ε - 5 * δ * ε ^ 2 + 2 * δ - ε ^ 3)) * hde

include T in
theorem eps_sq_ne_one [IsDomain K] (hε : ε ≠ 0) (hδ : δ ^ 2 ≠ 1) : 1 - ε ^ 2 ≠ 0 := by
  have hde := delta_mul_eps T hε
  intro h
  apply hδ
  linear_combination δ ^ 2 * h + (δ * ε + 1) * hde

/-- **`κ₄` is not affine on `{0, 1, 2}`** at the Jones parameter, unless `δ² = 1`. -/
theorem kap_four_not_affine [IsDomain K] [CharZero K] (hε : ε ≠ 0) (hδ : δ ^ 2 ≠ 1) :
    ¬ ∃ c d : K, ∀ n : ℕ, n ≤ 2 → kap (mom T n) 4 = n * c + d := by
  rintro ⟨c, d, h⟩
  have h2 := kap_four_second_diff T hε
  rw [h 2 (by omega), h 1 (by omega), h 0 (by omega)] at h2
  push_cast at h2
  have : (2 : K) * (1 - ε ^ 2) = 0 := by linear_combination h2
  rcases mul_eq_zero.mp this with h | h
  · exact two_ne_zero h
  · exact eps_sq_ne_one T hε hδ h

/-- **`κ₅` is not affine on `{0, 1, 2}`** at the Jones parameter, unless `δ² ∈ {1, 2}`. -/
theorem kap_five_not_affine [IsDomain K] [CharZero K] (hε : ε ≠ 0) (hδ : δ ^ 2 ≠ 1)
    (hδ2 : δ ^ 2 ≠ 2) :
    ¬ ∃ c d : K, ∀ n : ℕ, n ≤ 2 → kap (mom T n) 5 = n * c + d := by
  rintro ⟨c, d, h⟩
  have hde := delta_mul_eps T hε
  have h2 := kap_five_second_diff T hε
  rw [h 2 (by omega), h 1 (by omega), h 0 (by omega)] at h2
  push_cast at h2
  have hd : δ ≠ 0 := by rintro rfl; simp at hde
  have h3 : 1 - 2 * ε ^ 2 ≠ 0 := by
    intro h; apply hδ2; linear_combination δ ^ 2 * h + (2 * δ * ε + 2) * hde
  have : (10 : K) * δ * (1 - ε ^ 2) * (1 - 2 * ε ^ 2) = 0 := by linear_combination h2
  have h10 : (10 : K) ≠ 0 := by norm_num
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero h10 hd) (eps_sq_ne_one T hε hδ)) h3 this

/-- The sixth moment at level `2`, by the necklace expansion of `mom6_succ` one level down. -/
theorem mom_two_six :
    mom T 2 6 = mom T 1 6 + 6 * ((pq δ ε 2).2 * mom T 1 4) + 6 * (ε * (δ * 0 + (1 - ε * δ) *
        mom T 1 3) - ε ^ 2 * mom T 1 4) + 6 * ((pq δ ε 3).2 * mom T 1 3) + 3 * (ε * (δ *
        (mom T 0 4 + (δ * ε - ε ^ 2) * mom T 0 2) + 2 * (1 - ε * δ) * (mom T 0 3 + (δ * ε -
        ε ^ 2) * mom T 0 1) + ((δ - 2 * ε) * (1 - ε * δ) + (δ * ε - ε ^ 2) * δ) * mom T 1 2) -
        ε ^ 2 * mom T 1 4) + 6 * ((pq δ ε 1).1 * (pq δ ε 2).1 * (ε * (δ * (mom T 0 3 + (δ * ε -
        ε ^ 2) * mom T 0 1) + (1 - ε * δ) * mom T 1 2) - ε ^ 2 * mom T 1 3) + (pq δ ε 1).2 *
        (pq δ ε 2).2 * mom T 1 3) + 6 * ((pq δ ε 2).1 * (pq δ ε 1).1 * (ε * (δ * (mom T 0 3 + (δ *
        ε - ε ^ 2) * mom T 0 1) + (1 - ε * δ) * mom T 1 2) - ε ^ 2 * mom T 1 3) + (pq δ ε 2).2 *
        (pq δ ε 1).2 * mom T 1 3) + 6 * ((pq δ ε 4).2 * mom T 1 2) + 2 * (ε * (δ ^ 2 * mom T 0 3 +
        2 * δ * (1 - ε * δ) * mom T 0 2) - ε ^ 2 * (2 * (δ * (mom T 0 3 + (δ * ε - ε ^ 2) *
        mom T 0 1) + (1 - ε * δ) * mom T 1 2) + (δ * mom T 0 3 + 2 * (1 - ε * δ) * mom T 0 2)) +
        2 * ε ^ 3 * mom T 1 3) + 6 * ((pq δ ε 1).1 * (pq δ ε 3).1 * (ε * (δ * mom T 0 2 + (1 - ε *
        δ) * mom T 1 1) - ε ^ 2 * mom T 1 2) + (pq δ ε 1).2 * (pq δ ε 3).2 * mom T 1 2) + 3 *
        ((pq δ ε 2).1 * (pq δ ε 2).1 * (ε * (δ * mom T 0 2 + (1 - ε * δ) * mom T 1 1) - ε ^ 2 *
        mom T 1 2) + (pq δ ε 2).2 * (pq δ ε 2).2 * mom T 1 2) + (pq δ ε 6).2 := by
  have f1 := F1 T (δ := δ) (ε := ε) 0 1
  have f2 := F1 T (δ := δ) (ε := ε) 0 2
  have f3 := F1 T (δ := δ) (ε := ε) 0 3
  have f22 := F22 T (δ := δ) (ε := ε) 0
  have g := G3 T (δ := δ) (ε := ε) 0
  have j11 := jm1 T (δ := δ) (ε := ε) 0 1
  have j21 := jm2 T (δ := δ) (ε := ε) 0 1
  have j3 : T.τ 1 (S (δ := δ) ε 1 ^ 3 * incl δ 0 (S ε 0)) = 0 := by simp [S]
  simp only [pow_one, Nat.reduceAdd] at f1 f2 f3 f22 g j11 j21 j3
  rw [j11] at f1
  rw [j21] at f2
  rw [j3] at f3
  rw [mom, S_succ 1]
  set s := incl δ 1 (S (δ := δ) ε 1) with hs
  set t := X (δ := δ) ε (Fin.last 1) with ht
  rw [cyc6 (T.τ 2) (T.tr_comm 2) s t]
  have hm : ∀ a b, T.τ 1 (S (δ := δ) ε 1 ^ a * S (δ := δ) ε 1 ^ b) = mom T 1 (a + b) := by
    intro a b; rw [mom, pow_add]
  have r1 : T.τ 2 (s * s * s * s * s * s) = mom T 1 6 := by
    simp only [hs, ← map_mul, T.tr_incl, mom]; congr 1; simp only [pow_succ, pow_zero, one_mul]
  have r2 : T.τ 2 (s * s * s * s * s * t) = 0 := by
    simp only [hs, ← map_mul]; exact tau_incl_mul_top T _ _
  have r3 : T.τ 2 (s * s * s * s * t * t) = (pq δ ε 2).2 * mom T 1 4 := by
    rw [show s * s * s * s * t * t = incl δ 1 (S (δ := δ) ε 1 ^ 4) * t ^ 2 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r4 : T.τ 2 (s * s * s * t * s * t) = (ε * (δ * 0 + (1 - ε * δ) * mom T 1 3) - ε ^ 2 *
      mom T 1 4) := by
    rw [show s * s * s * t * s * t = incl δ 1 (S (δ := δ) ε 1 ^ 3) * t * s * t by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], f3]
  have r5 : T.τ 2 (s * s * s * t * t * t) = (pq δ ε 3).2 * mom T 1 3 := by
    rw [show s * s * s * t * t * t = incl δ 1 (S (δ := δ) ε 1 ^ 3) * t ^ 3 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r6 : T.τ 2 (s * s * t * s * s * t) = (ε * (δ * (mom T 0 4 + (δ * ε - ε ^ 2) * mom T 0 2) +
      2 * (1 - ε * δ) * (mom T 0 3 + (δ * ε - ε ^ 2) * mom T 0 1) + ((δ - 2 * ε) * (1 - ε * δ) +
      (δ * ε - ε ^ 2) * δ) * mom T 1 2) - ε ^ 2 * mom T 1 4) := by
    rw [show s * s * t * s * s * t = incl δ 1 (S (δ := δ) ε 1 ^ 2) * t *
        incl δ 1 (S (δ := δ) ε 1 ^ 2) * t by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], f22]
  have r7 : T.τ 2 (s * s * t * s * t * t) = (pq δ ε 1).1 * (pq δ ε 2).1 * (ε * (δ * (mom T 0 3 +
      (δ * ε - ε ^ 2) * mom T 0 1) + (1 - ε * δ) * mom T 1 2) - ε ^ 2 * mom T 1 3) +
      (pq δ ε 1).2 * (pq δ ε 2).2 * mom T 1 3 := by
    rw [show s * s * t * s * t * t = incl δ 1 (S (δ := δ) ε 1 ^ 2) * t ^ 1 *
        incl δ 1 (S (δ := δ) ε 1 ^ 1) * t ^ 2 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f2]
  have r8 : T.τ 2 (s * s * t * t * s * t) = (pq δ ε 2).1 * (pq δ ε 1).1 * (ε * (δ * (mom T 0 3 +
      (δ * ε - ε ^ 2) * mom T 0 1) + (1 - ε * δ) * mom T 1 2) - ε ^ 2 * mom T 1 3) +
      (pq δ ε 2).2 * (pq δ ε 1).2 * mom T 1 3 := by
    rw [show s * s * t * t * s * t = incl δ 1 (S (δ := δ) ε 1 ^ 2) * t ^ 2 *
        incl δ 1 (S (δ := δ) ε 1 ^ 1) * t ^ 1 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f2]
  have r9 : T.τ 2 (s * s * t * t * t * t) = (pq δ ε 4).2 * mom T 1 2 := by
    rw [show s * s * t * t * t * t = incl δ 1 (S (δ := δ) ε 1 ^ 2) * t ^ 4 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r10 : T.τ 2 (s * t * s * t * s * t) = (ε * (δ ^ 2 * mom T 0 3 + 2 * δ * (1 - ε * δ) *
      mom T 0 2) - ε ^ 2 * (2 * (δ * (mom T 0 3 + (δ * ε - ε ^ 2) * mom T 0 1) + (1 - ε * δ) *
      mom T 1 2) + (δ * mom T 0 3 + 2 * (1 - ε * δ) * mom T 0 2)) + 2 * ε ^ 3 * mom T 1 3) := g
  have r11 : T.τ 2 (s * t * s * t * t * t) = (pq δ ε 1).1 * (pq δ ε 3).1 * (ε * (δ * mom T 0 2 +
      (1 - ε * δ) * mom T 1 1) - ε ^ 2 * mom T 1 2) + (pq δ ε 1).2 * (pq δ ε 3).2 * mom T 1 2 := by
    rw [show s * t * s * t * t * t = incl δ 1 (S (δ := δ) ε 1 ^ 1) * t ^ 1 *
        incl δ 1 (S (δ := δ) ε 1 ^ 1) * t ^ 3 by
      simp only [hs, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f1]
  have r12 : T.τ 2 (s * t * t * s * t * t) = (pq δ ε 2).1 * (pq δ ε 2).1 * (ε * (δ * mom T 0 2 +
      (1 - ε * δ) * mom T 1 1) - ε ^ 2 * mom T 1 2) + (pq δ ε 2).2 * (pq δ ε 2).2 * mom T 1 2 := by
    rw [show s * t * t * s * t * t = incl δ 1 (S (δ := δ) ε 1 ^ 1) * t ^ 2 *
        incl δ 1 (S (δ := δ) ε 1 ^ 1) * t ^ 2 by
      simp only [hs, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f1]
  have r13 : T.τ 2 (s * t * t * t * t * t) = 0 := by
    rw [show s * t * t * t * t * t = incl δ 1 (S (δ := δ) ε 1) * t ^ 5 by
      simp only [hs, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, tau_S, mul_zero]
  have r14 : T.τ 2 (t * t * t * t * t * t) = (pq δ ε 6).2 := by
    rw [show t * t * t * t * t * t = incl δ 1 1 * t ^ 6 by
      simp only [map_one, pow_succ, pow_zero, one_mul], tau_block1, tau_one, mul_one]
  rw [r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14]
  ring

/-- The second difference of `κ₆` at `n = 1` is `12(1 − ε²)`, i.e. `12(δ² − 1)/δ²`. -/
theorem kap_six_second_diff [IsDomain K] (hε : ε ≠ 0) :
    kap (mom T 3) 6 - 2 * kap (mom T 2) 6 + kap (mom T 1) 6 = 12 * (1 - ε ^ 2) := by
  have hde := delta_mul_eps T hε
  have hs : kappa6 T 3 = kappa6 T 2 + slope6 δ ε := by
    linear_combination kappa6_succ T 0
  have h6 := mom_two_six T
  have h5 := mom5_succ T 0
  have h4 : mom T 2 4 = _ := mom_four T 1
  simp only [Nat.zero_add] at h5
  rw [kap_mom_six, kap_mom_six, kap_mom_six, hs]
  simp only [kappa6, slope6, mom_one, mom_two, mom_three, h4, h5, h6, mom_level_one,
    mom_level_zero T 0, mom_level_zero T 1, mom_level_zero T 2, mom_level_zero T 3]
  simp only [pq]
  push_cast
  linear_combination (-19 * δ ^ 2 * ε ^ 2 + δ * (81 * ε ^ 3 + 12 * ε) - 62 * ε ^ 4
    - 12 * ε ^ 2 + 12) * hde

/-- **`κ₆` is not affine on `{1, 2, 3}`** at the Jones parameter, unless `δ² = 1`. -/
theorem kap_six_not_affine [IsDomain K] [CharZero K] (hε : ε ≠ 0) (hδ : δ ^ 2 ≠ 1) :
    ¬ ∃ c d : K, ∀ n : ℕ, 1 ≤ n → n ≤ 3 → kap (mom T n) 6 = n * c + d := by
  rintro ⟨c, d, h⟩
  have h2 := kap_six_second_diff T hε
  rw [h 3 (by omega) (by omega), h 2 (by omega) (by omega), h 1 (by omega) (by omega)] at h2
  push_cast at h2
  have : (12 : K) * (1 - ε ^ 2) = 0 := by linear_combination -h2
  exact mul_ne_zero (by norm_num) (eps_sq_ne_one T hε hδ) this

end QOU.Observations.QCltMarkovCumulantSlopeSharp
