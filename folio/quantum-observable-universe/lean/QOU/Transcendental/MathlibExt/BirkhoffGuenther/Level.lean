import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.NormConjMapLe

/-!
# One difference of slopes can be reduced over the convergent Laurent series

Archimedean step: T2 levelRed
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

variable {μ : ι → ℤ} {a : ι → ι → R}

variable [DecidableEq ι]

/-- **One level can be reduced**, for convergent Laurent series and `|1/q| < 1`. -/
theorem levelRed [CompleteSpace R] {q : Rˣ} (hq : ‖(↑q⁻¹ : R)‖ < 1) (ha : ∀ i j,
    μ i ≠ μ j → a i j = 0)
    {a' : ι → ι → R} (h1 : blockMul a a' = blockOne) (h2 : blockMul a' a = blockOne) :
    LevelRed (convShift q) μ (diagPart μ a) (window R μ) := by
  have hT : ∀ X, conjMap a a' (conjMap a' a X) = X := fun X => by
    change blockMul a (blockMul (blockMul a' (blockMul X a)) a') = X
    rw [blockMul_assoc a', ← blockMul_assoc a, h1, blockOne_mul, blockMul_assoc, h1, mul_blockOne]
  have hT' : ∀ X, conjMap a' a (conjMap a a' X) = X := fun X => by
    change blockMul a' (blockMul (blockMul a (blockMul X a')) a) = X
    rw [blockMul_assoc a, ← blockMul_assoc a', h2, blockOne_mul, blockMul_assoc, h2, mul_blockOne]
  have hc : 0 ≤ Fintype.card ι * ‖a‖ * (Fintype.card ι * ‖a'‖) := by positivity
  refine ⟨fun i j h => ?_, fun d hd W => ?_, fun d hd X V h0 hV h => ?_⟩
  · refine Subtype.ext ?_
    change single (μ i) (a i j) = 0
    rw [ha i j h, single_eq_zero]
  · obtain ⟨D, rfl⟩ := Int.eq_ofNat_of_zero_le hd.le
    set w : ℤ → ι → ι → R :=
        fun m i j => if μ j - μ i = D then (W i j : HahnSeries ℤ R).coeff (m + μ i) else 0
      with hw
    have hwc : Convergent w := convergent_pi fun i j => by
      by_cases h : μ j - μ i = D
      · simp only [hw, if_pos h]; exact convergent_shift (W i j).2 _
      · simp only [hw, if_neg h]; exact ⟨⟨0, fun _ _ => rfl⟩, 0, 1, one_pos, fun n => by simp⟩
    obtain ⟨X, hX, hXe⟩ := convergent_exists hq (by omega : 0 < D) (conjMap a a') (conjMap a' a) hc
      (norm_conjMap_le a a') hT (convergent_map hwc (T := fun x => blockMul x a')
        (by funext i j; simp [blockMul]) (c := Fintype.card ι * ‖a'‖) (by positivity)
        fun x => (norm_blockMul_le _ _).trans (le_of_eq (by ring)))
    have hXe' : ∀ m : ℤ, (m < 0 ∨ (D : ℤ) ≤ m) → ∀ i j,
        ((q ^ (m - D) : Rˣ) : R) * blockMul (X (m - D)) a i j - blockMul a (X m) i j = w m i j :=
            fun m hm i j => by
      have h := congrArg (fun x => blockMul x a) (hXe m hm)
      beta_reduce at h
      rw [blockMul_assoc, h2, mul_blockOne] at h
      rw [← h]
      have e : ∀ x y : ι → ι → R, blockMul (x - y) a i j = blockMul x a i j - blockMul y a i j :=
        fun x y => blockMul_sub_left x y a i j
      rw [e]
      congr 1
      · simp only [blockMul, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]
      · change _ = blockMul (blockMul a (blockMul (X m) a')) a i j
        rw [blockMul_assoc, blockMul_assoc, h2, mul_blockOne]
    let Y : ι → ι → convLaurent R := fun i j =>
      if μ j - μ i = D then ofConvergent (fun n => X n i j) (convergent_apply hX i j) else 0
    have hY : ∀ i j, μ j - μ i = D → ∀ n, (Y i j : HahnSeries ℤ R).coeff n = X n i j :=
        fun i j h n => by
      simp only [Y, if_pos h]; rfl
    refine ⟨Y, fun i j => if μ j - μ i = D then W i j -
      (blockMul (fun i j => convShift q (Y i j)) (diagPart μ a) i j - blockMul
          (diagPart μ a) Y i j) else 0,
      fun i j h => ⟨if_neg h, if_neg h⟩, fun i j => ?_, fun i j h => by simp only [if_pos h]; ring⟩
    by_cases h : μ j - μ i = D
    · simp only [if_pos h]
      intro m hm
      obtain ⟨n, rfl⟩ : ∃ n, m = n + μ i := ⟨m - μ i, by omega⟩
      rw [AddSubgroupClass.coe_sub, AddSubgroupClass.coe_sub, coeff_sub, coeff_sub,
          coeff_shift_mul q ha _ _ _ _ h, coeff_diag_mul]
      have h3 := hXe' n (by omega) i j
      simp only [hw, if_pos h] at h3
      have e1 : blockMul (fun i j => (Y i j : HahnSeries ℤ R).coeff (n - D)) a i j = blockMul
          (X (n - D)) a i j := by
        refine Finset.sum_congr rfl fun l _ => ?_
        by_cases c : μ l = μ j
        · simp only [hY i l (by omega)]
        · rw [ha l j c, mul_zero, mul_zero]
      have e2 : blockMul a (fun i j => (Y i j : HahnSeries ℤ R).coeff n) i j = blockMul a
          (X n) i j := by
        refine Finset.sum_congr rfl fun l _ => ?_
        by_cases c : μ i = μ l
        · simp only [hY l j (by omega)]
        · rw [ha i l c, zero_mul, zero_mul]
      rw [e1, e2, h3, sub_self]
    · simp only [if_neg h]; exact (window R μ i j).zero_mem
  · obtain ⟨D, rfl⟩ := Int.eq_ofNat_of_zero_le hd.le
    set x : ℤ → ι → ι → R := fun n i j => (X i j : HahnSeries ℤ R).coeff n with hx
    have hx0 : ∀ n i j, μ j - μ i ≠ D → x n i j = 0 := fun n i j h => by
      simp only [hx, (h0 i j h).1]; rfl
    have hX : x = 0 := by
      refine convergent_unique hq (by omega : 0 < D) (conjMap a a') (conjMap a' a) hc
          (norm_conjMap_le a a') hT'
        (convergent_pi fun i j => (X i j).2) fun m hm => ?_
      have key : ((q ^ (m - D) : Rˣ) : R) • blockMul (x (m - D)) a = blockMul a (x m) := by
        funext i j
        by_cases c : μ j - μ i = D
        · have h3 := congrArg (fun f : convLaurent R => (f : HahnSeries ℤ R).coeff (m + μ i))
            (h i j c)
          beta_reduce at h3
          rw [AddSubgroupClass.coe_sub, Subring.coe_neg, coeff_sub, coeff_neg,
              coeff_shift_mul q ha _ _ _ _ c, coeff_diag_mul,
            hV i j (m + μ i) (by omega), neg_zero, sub_eq_zero] at h3
          exact h3
        · have z1 : blockMul (x (m - D)) a i j = 0 := Finset.sum_eq_zero fun l _ => by
            by_cases e : μ l = μ j
            · rw [hx0 _ i l (by omega), zero_mul]
            · rw [ha l j e, mul_zero]
          have z2 : blockMul a (x m) i j = 0 := Finset.sum_eq_zero fun l _ => by
            by_cases e : μ i = μ l
            · rw [hx0 _ l j (by omega), mul_zero]
            · rw [ha i l e, zero_mul]
          rw [Pi.smul_apply, Pi.smul_apply, z1, z2, smul_zero]
      change _ = blockMul a (blockMul (x m) a')
      rw [← blockMul_assoc, ← key]
      have : blockMul (blockMul (x (m - D)) a) a' = x (m - D) :=
          by rw [blockMul_assoc, h1, mul_blockOne]
      conv_lhs => rw [← this]
      funext i j
      change _ * blockMul (blockMul (x (m - D)) a) a' i j = ∑ l, _ * blockMul (x (m - D)) a i l *
          a' l j
      rw [blockMul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => (mul_assoc _ _ _).symm
    have hX0 : X = 0 := by
      funext i j
      refine Subtype.ext (HahnSeries.ext (funext fun n => ?_))
      exact congrFun (congrFun (congrFun hX n) i) j
    refine ⟨hX0, ?_⟩
    funext i j
    by_cases c : μ j - μ i = D
    · have h3 := h i j c
      rw [hX0] at h3
      simp only [Pi.zero_apply, map_zero] at h3
      have z : ∀ F : ι → ι → convLaurent R, blockMul (fun _ _ => 0) F i j = 0 :=
          fun F => by simp [blockMul]
      have z' : blockMul (diagPart μ a) 0 i j = 0 := by simp [blockMul]
      rw [z, z', sub_zero] at h3
      exact neg_eq_zero.1 h3.symm
    · exact (h0 i j c).2

end MathlibExt.BirkhoffGuenther
