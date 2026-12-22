import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ClusterLimit
import MathlibExt.KZHolonomy.BlockStrands
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReFixed
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReMem

/-!
# Two motions of blocks of strands

`(m+1)(k+1)` strands in `m+1` blocks of `k+1`, numbered block by block (`finProdFinEquiv`); block
`bk x`, position `ps x`.

* `outerMover j`: the blocks `j` and `j+1` exchange places by a half-turn, each block moving rigidly.
* `innerMover a i`: the strands `i` and `i+1` of block `a` exchange places by a half-turn, the
  other blocks standing still.

For small clusters both motions stay in the star-shaped region on which the flat section is defined
(`outer_mem_region`, `inner_mem_region`).
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {m k : ℕ}

/-- The offset of a strand in its cluster: its position. -/
def off (x : Fin ((m + 1) * (k + 1))) : ℝ := (ps x : ℕ)

theorem isClustering_block : IsClustering (bk (m := m) (k := k)) off where
  mono := bk_mono
  lt x y hb h := by
    unfold off
    exact_mod_cast Fin.lt_def.1 (ps_lt hb h)

theorem genPath_injective (j : Fin m) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    Function.Injective (genPath j t) :=
  kzRegion_subset_injective _ (by simpa using genPath_comp_mem j 1 (by simp) ht)

/-- Two blocks exchange places. -/
noncomputable def outerMover (j : Fin m) : Mover (bk (m := m) (k := k)) off where
  perm := outerPerm (adjSwap j)
  z := genPath j
  z' := genPath' j
  w := fun _ x => (off x : ℂ)
  w' := fun _ _ => 0
  hz := hasDerivAt_genPath j
  hw := fun t => hasDerivAt_const t _
  cz' := continuous_genPath' j
  cw' := continuous_const
  z_zero := fun x => by rw [genPath_zero]; rfl
  w_zero := fun x => rfl
  z_one := fun x => by rw [genPath_one, bk_outerPerm]; rfl
  w_one := fun x => by simp only [off, ps_outerPerm]
  z_sep := fun t ht x y h => (genPath_injective j ht).ne h
  w_sep := fun t _ x y hb h => by
    simp only [off, Complex.ofReal_natCast, ne_eq, Nat.cast_inj]
    exact fun e => h (ext_bk_ps hb (Fin.ext e))

/-- Two neighbouring strands of block `a` exchange places. -/
noncomputable def innerMover (a : Fin (m + 1)) (i : Fin k) : Mover (bk (m := m) (k := k)) off where
  perm := innerPermAt a (adjSwap i)
  z := fun _ p => ((p : ℕ) : ℂ)
  z' := fun _ _ => 0
  w := fun t x => if bk x = a then genPath i t (ps x) else (off x : ℂ)
  w' := fun t x => if bk x = a then genPath' i t (ps x) else 0
  hz := fun t => hasDerivAt_const t _
  hw := fun t => hasDerivAt_pi.2 fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true]; exact hasDerivAt_pi.1 (hasDerivAt_genPath i t) (ps x)
    · simp only [h, if_false]; exact hasDerivAt_const t _
  cz' := continuous_const
  cw' := continuous_pi fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true]; exact continuous_pi_iff.1 (continuous_genPath' i) (ps x)
    · simp only [h, if_false]; exact continuous_const
  z_zero := fun x => rfl
  w_zero := fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true, genPath_zero, off, Complex.ofReal_natCast]; rfl
    · simp only [h, if_false]
  z_one := fun x => by rw [bk_innerPermAt]
  w_one := fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true, genPath_one, off, ps_innerPermAt, Complex.ofReal_natCast]; rfl
    · simp only [h, if_false, off, ps_innerPermAt]
  z_sep := fun t _ x y h e => h (Fin.ext (by exact_mod_cast e))
  w_sep := fun t ht x y hb h => by
    have hp : ps x ≠ ps y := fun e => h (ext_bk_ps hb e)
    by_cases ha : bk y = a
    · simp only [hb, ha, if_true]; exact (genPath_injective i ht).ne hp
    · simp only [hb, ha, if_false, off, Complex.ofReal_natCast, ne_eq, Nat.cast_inj]
      exact fun e => hp (Fin.ext e)

/-- A criterion for a cluster configuration to lie in the region. -/
theorem mem_region_of_clusters {N n : ℕ} {b : Fin N → Fin n} (hb : Monotone b) {Z : Fin n → ℂ}
    {W : Fin N → ℂ} {e R : ℝ} (he : 0 < e) (heR : e * R < 1)
    (hW : ∀ x y, |(W y - W x).re| ≤ R)
    (h1 : ∀ x y, b x = b y → x < y → GoodDiff (W y - W x))
    (h2 : ∀ x y, b x < b y → 1 ≤ |(Z (b y) - Z (b x)).re| ∨
      0 < (Z (b y) - Z (b x)).im ∧ (W y - W x).im = 0) :
    (fun x => Z (b x) + (e : ℂ) * W x) ∈ kzRegion N := by
  intro x y hxy
  have hre : ((Z (b y) + (e : ℂ) * W y) - (Z (b x) + (e : ℂ) * W x)).re =
      (Z (b y) - Z (b x)).re + e * (W y - W x).re := by simp; ring
  have him : ((Z (b y) + (e : ℂ) * W y) - (Z (b x) + (e : ℂ) * W x)).im =
      (Z (b y) - Z (b x)).im + e * (W y - W x).im := by simp; ring
  unfold GoodDiff
  rw [hre, him]
  rcases eq_or_lt_of_le (hb hxy.le) with h | h
  · rw [h, sub_self, Complex.zero_re, Complex.zero_im, zero_add, zero_add]
    exact (h1 x y h hxy).imp (mul_ne_zero he.ne') (mul_pos he)
  · rcases h2 x y h with h | ⟨h, h'⟩
    · left
      intro h0
      have h3 : |e * (W y - W x).re| < 1 := by
        rw [abs_mul, abs_of_pos he]
        exact (mul_le_mul_of_nonneg_left (hW x y) he.le).trans_lt heR
      rw [eq_neg_of_add_eq_zero_left h0, abs_neg] at h
      exact absurd h3 (not_lt.2 h)
    · right; rwa [h', mul_zero, add_zero]

/-- Along a half-turn two points are apart by at least `1` in real part, or the right one is
above the left one. -/
theorem genPath_sep (j : Fin m) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {a b : Fin (m + 1)} (hab : a < b) :
    1 ≤ |(genPath j t b - genPath j t a).re| ∨ 0 < (genPath j t b - genPath j t a).im := by
  have hv : (a : ℕ) < b := hab
  have hcs : ((j.castSucc : Fin (m+1)) : ℕ) = j := rfl
  have hsu : ((j.succ : Fin (m+1)) : ℕ) = j + 1 := rfl
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ j).ne
  by_cases ha : a = j.castSucc ∨ a = j.succ <;> by_cases hb : b = j.castSucc ∨ b = j.succ
  · have ha' : a = j.castSucc := by
      rcases ha with h | h
      · exact h
      · rcases hb with h' | h' <;> · rw [h, h'] at hv; omega
    have hb' : b = j.succ := by
      rcases hb with h' | h'
      · rw [ha', h'] at hv; omega
      · exact h'
    subst ha' hb'
    have hdiff : genPath j t j.succ - genPath j t j.castSucc = eArc t := by
      simp only [genPath, if_neg hne.symm, if_true]; ring
    rw [hdiff, eArc_re, eArc_im]
    rcases eq_or_lt_of_le ht.1 with rfl | h0
    · left; simp
    rcases eq_or_lt_of_le ht.2 with rfl | h1
    · left; simp
    · right
      exact Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos h0)
        (by nlinarith [Real.pi_pos])
  · left
    push_neg at hb
    have h1 := genPath_re_mem j t a ha
    have h2 := genPath_re_fixed j t b hb.1 hb.2
    have h3 : (j : ℕ) + 2 ≤ b := by
      have hb1 : (b : ℕ) ≠ j + 1 := fun h => hb.2 (Fin.ext h)
      rcases ha with rfl | rfl <;> omega
    have h4 : ((j : ℕ) : ℝ) + 2 ≤ (b : ℕ) := by exact_mod_cast h3
    rw [Complex.sub_re, h2]
    exact le_abs.2 (Or.inl (by linarith [h1.2]))
  · left
    push_neg at ha
    have h1 := genPath_re_mem j t b hb
    have h2 := genPath_re_fixed j t a ha.1 ha.2
    have h3 : (a : ℕ) + 1 ≤ j := by
      have hb1 : (a : ℕ) ≠ j := fun h => ha.1 (Fin.ext h)
      rcases hb with rfl | rfl <;> omega
    have h4 : ((a : ℕ) : ℝ) + 1 ≤ (j : ℕ) := by exact_mod_cast h3
    rw [Complex.sub_re, h2]
    exact le_abs.2 (Or.inl (by linarith [h1.1]))
  · left
    push_neg at ha hb
    rw [Complex.sub_re, genPath_re_fixed j t a ha.1 ha.2, genPath_re_fixed j t b hb.1 hb.2]
    have h4 : ((a : ℕ) : ℝ) + 1 ≤ (b : ℕ) := by exact_mod_cast hv
    exact le_abs.2 (Or.inl (by linarith))

theorem genPath_re_bounds (i : Fin k) (t : ℝ) (s : Fin (k + 1)) :
    0 ≤ (genPath i t s).re ∧ (genPath i t s).re ≤ k := by
  by_cases h : s = i.castSucc ∨ s = i.succ
  · have h1 := genPath_re_mem i t s h
    have h2 : ((i : ℕ) : ℝ) + 1 ≤ k := by exact_mod_cast i.2
    exact ⟨(Nat.cast_nonneg _).trans h1.1, h1.2.trans h2⟩
  · push_neg at h
    rw [genPath_re_fixed i t s h.1 h.2]
    exact ⟨Nat.cast_nonneg _, by exact_mod_cast Nat.lt_succ_iff.1 s.2⟩

theorem eventually_small (R : ℝ) : ∀ᶠ e : ℝ in 𝓝[>] 0, 0 < e ∧ e * R < 1 := by
  have h : Tendsto (fun e : ℝ => e * R) (𝓝 0) (𝓝 0) :=
    (continuous_id.mul continuous_const).tendsto' 0 0 (by simp)
  filter_upwards [self_mem_nhdsWithin,
    nhdsWithin_le_nhds (h.eventually (gt_mem_nhds zero_lt_one))] with e h1 h2
  exact ⟨h1, h2⟩

theorem outer_mem_region (j : Fin m) : ∀ᶠ e : ℝ in 𝓝[>] 0, ∀ t ∈ Icc (0 : ℝ) 1,
    (outerMover (k := k) j).path e t ∈ kzRegion ((m + 1) * (k + 1)) := by
  filter_upwards [eventually_small (k : ℝ)] with e he t ht
  refine mem_region_of_clusters (Z := genPath j t) bk_mono he.1 he.2 (fun x y => ?_)
    (fun x y hb hxy => Or.inl ?_) fun x y hb => ?_
  · have h1 : ((ps x : ℕ) : ℝ) ≤ k := by exact_mod_cast Nat.lt_succ_iff.1 (ps x).2
    have h2 : ((ps y : ℕ) : ℝ) ≤ k := by exact_mod_cast Nat.lt_succ_iff.1 (ps y).2
    have h3 : (0 : ℝ) ≤ (ps x : ℕ) := Nat.cast_nonneg _
    have h4 : (0 : ℝ) ≤ (ps y : ℕ) := Nat.cast_nonneg _
    simp only [outerMover, off, Complex.sub_re, Complex.ofReal_re]
    exact abs_le.2 ⟨by linarith, by linarith⟩
  · simp only [outerMover, off, Complex.sub_re, Complex.ofReal_re]
    have : ((ps x : ℕ) : ℝ) < (ps y : ℕ) := by exact_mod_cast Fin.lt_def.1 (ps_lt hb hxy)
    linarith
  · refine (genPath_sep j ht hb).imp_right fun h => ⟨h, ?_⟩
    simp only [outerMover, Complex.sub_im, Complex.ofReal_im, sub_self]

theorem inner_mem_region (a : Fin (m + 1)) (i : Fin k) : ∀ᶠ e : ℝ in 𝓝[>] 0,
    ∀ t ∈ Icc (0 : ℝ) 1, (innerMover a i).path e t ∈ kzRegion ((m + 1) * (k + 1)) := by
  filter_upwards [eventually_small (k : ℝ)] with e he t ht
  have hre : ∀ x : Fin ((m + 1) * (k + 1)), 0 ≤ ((innerMover a i).w t x).re ∧
      ((innerMover a i).w t x).re ≤ k := fun x => by
    by_cases h : bk x = a
    · simp only [innerMover, h, if_true]; exact genPath_re_bounds i t _
    · simp only [innerMover, h, if_false, off, Complex.ofReal_re]
      exact ⟨Nat.cast_nonneg _, by exact_mod_cast Nat.lt_succ_iff.1 (ps x).2⟩
  refine mem_region_of_clusters (Z := fun p => ((p : ℕ) : ℂ)) bk_mono he.1 he.2 (fun x y => ?_)
    (fun x y hb hxy => ?_) fun x y hb => Or.inl ?_
  · rw [Complex.sub_re]
    exact abs_le.2 ⟨by linarith [(hre x).2, (hre y).1], by linarith [(hre x).1, (hre y).2]⟩
  · have hp := ps_lt hb hxy
    by_cases ha : bk y = a
    · simp only [innerMover, hb, ha, if_true]
      have := genPath_comp_mem i 1 (by simp) ht (ps x) (ps y) hp
      simpa using this
    · left
      simp only [innerMover, hb, ha, if_false, off, Complex.sub_re, Complex.ofReal_re]
      have : ((ps x : ℕ) : ℝ) < (ps y : ℕ) := by exact_mod_cast Fin.lt_def.1 hp
      linarith
  · have h4 : ((bk x : ℕ) : ℝ) + 1 ≤ (bk y : ℕ) := by exact_mod_cast Fin.lt_def.1 hb
    simp only [Complex.sub_re, Complex.natCast_re]
    exact le_abs.2 (Or.inl (by linarith))

end KZHolonomy.Cabling
