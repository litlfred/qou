/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgeTarget
import BraidKnotOctonion.Topology.PL.Braiding.UnrollSimple

set_option autoImplicit false

/-!
# The data of the bridge from an angular closed braid to a generic braid

For a good angular closed braid `(M, σ, d, D)` this file builds, step by step, the objects that
`QOU/BraidsAndKnots/Braiding/BridgeExistsGen` joins by Δ-moves, and proves the inequalities
each move needs.

1. **Scale** directions and data by one `μ > 0` (`scaleDir`, `scaleDat`): the vertices do not
   change (`angVert_scale`), and the data now have first coordinates at most `1 / 4`.
2. **Insert** seven half-planes after the first one, at parameters `s ^ 7, …, s` on the first
   slab (`insR`, `insE`), with `s` the step (`BridgePath`) for the shear `κ` that separates the
   strands of column `0`.
3. **Order** the strands by the shear (`rk`, a bijection by `rankFin_injective`) and put the
   six inserted columns `1, …, 6` on targets on `Z = 0` (`tgt`): the standard starting values
   on column `6`, the standard end values on column `1`, the inverse closing radii on columns
   `2, …, 5`, all decreasing in the rank.
4. **Re-start** every pass at column `6` and **rename** the strands by the rank (`finU`); the
   result is the data of the braid `tgtBraid` (`finU_zero`, `finU_K`, `finU_corner`), and the
   re-started directions are those of that braid (`rotDir_tdirU`).

## What is a DEFINITION here

* `Bridge.scaleDir`, `Bridge.scaleDat` — the scaled braid.
* `Bridge.insS`, `Bridge.insR`, `Bridge.insE` — the step and the braid with seven half-planes
  inserted.
* `Bridge.rk`, `Bridge.tgt`, `Bridge.colT`, `Bridge.finU` — ranks, targets, moved data, final
  data.

## What is a THEOREM here

The inequalities and identities listed above; the main ones are `Bridge.angGood_colT`
(the moved braid is good, at every time of the straight path: `Bridge.angGood_path`) and the
identification `Bridge.finU_*` of the final data.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl)

variable {n : ℕ}

namespace Bridge

section assemble
variable {M : ℕ} {σ : Equiv.Perm (Fin n)} {d : ℕ → ℝ × ℝ} {D : Fin n → ℕ → ℝ × ℝ}

/-! ## 1. Scaling -/

/-- The scale. -/
noncomputable def scl (M : ℕ) (D : Fin n → ℕ → ℝ × ℝ) : ℝ :=
  (4 * (∑ p, ∑ k : Fin M, (D p k).1 + 1))⁻¹

/-- The scaled directions. -/
noncomputable def scaleDir (μ : ℝ) (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ × ℝ := μ • d k

/-- The scaled data. -/
noncomputable def scaleDat (μ : ℝ) (D : Fin n → ℕ → ℝ × ℝ) (p : Fin n) (k : ℕ) : ℝ × ℝ :=
  μ • D p k

lemma angVert_scale {μ : ℝ} (hμ : μ ≠ 0) : angVert (scaleDir μ d) (scaleDat μ D) = angVert d D := by
  funext p k
  unfold angVert scaleDir scaleDat
  have key : ∀ Y x : ℝ, (μ * Y)⁻¹ * (μ * x) = Y⁻¹ * x := fun Y x => by
    rw [mul_inv, mul_mul_mul_comm, inv_mul_cancel₀ hμ, one_mul]
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, key]

lemma sum_ge (hY : ∀ p k, k < M → 0 < (D p k).1) (p : Fin n) {k : ℕ} (hk : k < M) :
    (D p k).1 ≤ ∑ p, ∑ k : Fin M, (D p k).1 := by
  refine le_trans ?_ (Finset.single_le_sum (fun i _ => Finset.sum_nonneg
    (fun (j : Fin M) _ => (hY i j j.isLt).le)) (Finset.mem_univ p))
  exact Finset.single_le_sum (f := fun j : Fin M => (D p j).1) (fun (j : Fin M) _ => (hY p j j.isLt).le)
    (Finset.mem_univ (⟨k, hk⟩ : Fin M))

lemma scl_pos (hY : ∀ p k, k < M → 0 < (D p k).1) : 0 < scl M D := by
  unfold scl
  have : 0 ≤ ∑ p, ∑ k : Fin M, (D p k).1 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun (j : Fin M) _ => (hY i j j.isLt).le
  positivity

lemma scale_le (hY : ∀ p k, k < M → 0 < (D p k).1) (p : Fin n) {k : ℕ} (hk : k < M) :
    (scaleDat (scl M D) D p k).1 ≤ 1 / 4 := by
  have hs := sum_ge hY p hk
  set S := ∑ p, ∑ k : Fin M, (D p k).1
  have hS : 0 ≤ S := le_trans (hY p k hk).le hs
  show scl M D * (D p k).1 ≤ 1 / 4
  unfold scl
  rw [← div_eq_inv_mul, div_le_iff₀ (by positivity)]
  nlinarith

theorem AngGood.scale (h : AngGood M σ d D) {μ : ℝ} (hμ : 0 < μ) :
    AngGood M σ (scaleDir μ d) (scaleDat μ D) := by
  refine ⟨fun p k hk => ?_, fun k hk => ?_, ?_, ?_⟩
  · show 0 < (μ • D p k).1
    simp only [Prod.smul_fst, smul_eq_mul]; exact mul_pos hμ (h.Y p k hk)
  · have e : angDirNext M (scaleDir μ d) k = μ • angDirNext M d k := by
      unfold angDirNext scaleDir; split_ifs <;> rfl
    rw [e]
    show 0 < det2 (μ • d k) (μ • angDirNext M d k)
    rw [det2_smul_left, det2_smul_right]
    have := h.det k hk; positivity
  · intro k k' hk hk' α β α' β' hα hβ hα' hβ' he
    have e : ∀ j, angDirNext M (scaleDir μ d) j = μ • angDirNext M d j := fun j => by
      unfold angDirNext scaleDir; split_ifs <;> rfl
    rw [e, e] at he
    refine h.sec k k' hk hk' (α * μ) (β * μ) (α' * μ) (β' * μ) (by positivity) (by positivity)
      (by positivity) (by positivity) ?_
    have he' : α • (μ • d k) + β • (μ • angDirNext M d k) =
        α' • (μ • d k') + β' • (μ • angDirNext M d k') := he
    simpa only [smul_smul, mul_comm] using he'
  · intro k hk t ht p p' he
    have e : ∀ x, angDataNext M σ (scaleDat μ D) x k = μ • angDataNext M σ D x k := fun x => by
      unfold angDataNext scaleDat; split_ifs <;> rfl
    rw [e, e] at he
    refine h.slab k hk t ht p p' ?_
    have he' : (1 - t) • (μ • D p k) + t • (μ • angDataNext M σ D p k) =
        (1 - t) • (μ • D p' k) + t • (μ • angDataNext M σ D p' k) := he
    rw [smul_comm (1 - t), smul_comm t, ← smul_add, smul_comm (1 - t), smul_comm t,
      ← smul_add] at he'
    exact smul_right_injective _ hμ.ne' he'

/-! ## 2. Inserting seven half-planes -/

/-- The shear of column `0`. -/
noncomputable def kap (D : Fin n → ℕ → ℝ × ℝ) : ℝ := shear fun p => D p 0

/-- The gaps of column `0` under the shear. -/
noncomputable def gapA (D : Fin n → ℕ → ℝ × ℝ) (p q : Fin n) : ℝ :=
  ell (kap D) (D p 0) - ell (kap D) (D q 0)

/-- The gaps of column `1` under the shear. -/
noncomputable def gapB (D : Fin n → ℕ → ℝ × ℝ) (p q : Fin n) : ℝ :=
  ell (kap D) (D p 1) - ell (kap D) (D q 1)

/-- The step. -/
noncomputable def insS (D : Fin n → ℕ → ℝ × ℝ) : ℝ := step (gapA D) (gapB D)

/-- The data with seven half-planes inserted. -/
noncomputable def insR (D : Fin n → ℕ → ℝ × ℝ) : Fin n → ℕ → ℝ × ℝ := insIterDat (insS D) 7 D

/-- The directions with seven half-planes inserted. -/
noncomputable def insE (D : Fin n → ℕ → ℝ × ℝ) (d : ℕ → ℝ × ℝ) : ℕ → ℝ × ℝ :=
  insIter (insS D) 7 d

lemma col0_injective (h : AngGood M σ d D) (hM : 2 ≤ M) : Function.Injective fun p => D p 0 := by
  intro p q he
  refine h.slab 0 (by omega) 0 ⟨le_rfl, zero_le_one⟩ p q ?_
  simp only [sub_zero, one_smul, zero_smul, add_zero]
  exact he

lemma ell_injective (h : AngGood M σ d D) (hM : 2 ≤ M) :
    Function.Injective fun p => ell (kap D) (D p 0) :=
  ell_shear_injective (col0_injective h hM)

lemma gapA_ne (h : AngGood M σ d D) (hM : 2 ≤ M) : ∀ p q, p ≠ q → gapA D p q ≠ 0 := by
  intro p q hpq he
  exact hpq (ell_injective h hM (by simp only; unfold gapA at he; linarith))

lemma insS_mem (h : AngGood M σ d D) (hM : 2 ≤ M) : insS D ∈ Ioo (0 : ℝ) 1 :=
  ⟨step_pos (gapA_ne h hM), step_lt_one⟩

lemma insR_apply (p : Fin n) (k : ℕ) : insR D p k =
    if k = 0 then D p 0 else if k ≤ 7 then
      (1 - insS D ^ (7 + 1 - k)) • D p 0 + insS D ^ (7 + 1 - k) • D p 1
    else D p (k - 7) := insIter_apply _ _ 7 k

lemma insR_zero (p : Fin n) : insR D p 0 = D p 0 := by rw [insR_apply]; simp

/-- **The inserted columns order the strands as column `0` does.** -/
theorem insR_ord (h : AngGood M σ d D) (hM : 2 ≤ M) :
    ∀ k, k ≤ 7 → ∀ p q, ell (kap D) (insR D p 0) < ell (kap D) (insR D q 0) →
      ell (kap D) (insR D p k) < ell (kap D) (insR D q k) := by
  intro k hk p q hpq
  rw [insR_zero, insR_zero] at hpq
  rcases Nat.eq_zero_or_pos k with h0 | h0
  · subst h0; rw [insR_zero, insR_zero]; exact hpq
  rw [insR_apply, insR_apply, if_neg (by omega), if_pos hk, if_neg (by omega), if_pos hk,
    ell_comb, ell_comb]
  have hne : q ≠ p := by rintro rfl; exact lt_irrefl _ hpq
  have hs := insS_mem h hM
  have hl0 : 0 ≤ insS D ^ (7 + 1 - k) := pow_nonneg hs.1.le _
  have hl : insS D ^ (7 + 1 - k) ≤ insS D := pow_le_of_le_one hs.1.le hs.2.le (by omega)
  have := order_step (a := gapA D) (b := gapB D) (gapA_ne h hM) hne
    (by unfold gapA; linarith) hl0 hl
  unfold gapA gapB at this
  linarith

/-- **The data that do not move stay in `(0, 1 / 4]`.** -/
theorem insR_bounds (h : AngGood M σ d D) (hM : 2 ≤ M) (hle : ∀ p k, k < M → (D p k).1 ≤ 1 / 4)
    (p : Fin n) {k : ℕ} (hk : k < M + 7) (hc : ¬ (1 ≤ k ∧ k ≤ 6)) :
    0 < (insR D p k).1 ∧ (insR D p k).1 ≤ 1 / 4 := by
  rw [insR_apply]
  have hs := insS_mem h hM
  split_ifs with h0 h7
  · exact ⟨h.Y p 0 (by omega), hle p 0 (by omega)⟩
  · obtain rfl : k = 7 := by omega
    simp only [show 7 + 1 - 7 = 1 by rfl, pow_one, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    have a1 := h.Y p 0 (by omega); have a2 := h.Y p 1 (by omega)
    have b1 := hle p 0 (by omega); have b2 := hle p 1 (by omega)
    obtain ⟨s0, s1⟩ := hs
    constructor <;> nlinarith
  · exact ⟨h.Y p (k - 7) (by omega), hle p (k - 7) (by omega)⟩

/-! ## 3. Ranks and targets -/

/-- The rank of a strand under the shear, as a renaming. -/
noncomputable def rk (h : AngGood M σ d D) (hM : 2 ≤ M) : Equiv.Perm (Fin n) :=
  Equiv.ofBijective (rankFin fun p => ell (kap D) (D p 0))
    (rankFin_injective (ell_injective h hM)).bijective_of_finite

/-- The targets of the six inserted columns, for the strip end `m`. -/
noncomputable def tgt (m : ℝ) (τi : Equiv.Perm (Fin n)) (c : ℕ) (p : Fin n) : ℝ × ℝ :=
  if c = 1 ∨ c = 6 then (qq m 1 (-lvl (τi p)), 0) else ((rho m 1 (lvl (τi p)))⁻¹, 0)

lemma lvl_lt_half (q : Fin n) : lvl q < (4 * (n + 1) : ℝ) / 2 := by
  unfold lvl
  have : (q.val : ℝ) < n := by exact_mod_cast q.isLt
  linarith

lemma tgt_pos {m : ℝ} (hm : 4 * (n + 1) ≤ m) (τi : Equiv.Perm (Fin n)) (c : ℕ) (p : Fin n) :
    0 < (tgt m τi c p).1 := by
  have hl := lvl_lt_half (τi p)
  have hl1 := one_le_lvl (τi p)
  have hm0 : 0 < m := by linarith
  unfold tgt
  split_ifs
  · simp only [qq_one]
    have : 2 * m⁻¹ * lvl (τi p) < 1 := by
      rw [show 2 * m⁻¹ * lvl (τi p) = 2 * lvl (τi p) / m by ring, div_lt_one hm0]; linarith
    linarith
  · simp only; unfold rho tt; positivity

/-- **The targets order the strands as the shear does.** -/
theorem tgt_ord (h : AngGood M σ d D) (hM : 2 ≤ M) {m : ℝ} (hm : 4 * (n + 1) ≤ m) (c : ℕ)
    (p q : Fin n) (hpq : ell (kap D) (D p 0) < ell (kap D) (D q 0)) :
    (tgt m (rk h hM) c p).1 < (tgt m (rk h hM) c q).1 := by
  have hr := rank_lt_of_lt (f := fun p => ell (kap D) (D p 0)) hpq
  have hl : lvl (rk h hM q) < lvl (rk h hM p) := by
    unfold lvl
    have : ((rk h hM q).val : ℝ) < (rk h hM p).val := by exact_mod_cast hr
    linarith
  have hm0 : 0 < m := by linarith
  unfold tgt
  split_ifs
  · simp only [qq_one]
    have := mul_lt_mul_of_pos_left hl (show 0 < 2 * m⁻¹ by positivity)
    linarith
  · simp only
    unfold rho tt
    have h1 := one_le_lvl (rk h hM q)
    exact inv_strictAnti₀ (by positivity) (by linarith)

/-- The moved data. -/
noncomputable def colT (h : AngGood M σ d D) (hM : 2 ≤ M) (m : ℝ) : Fin n → ℕ → ℝ × ℝ :=
  colTgt (tgt m (rk h hM)) (insR D)

/-- **The straight path of the data keeps the braid good**, with any lifted directions. -/
theorem angGood_path (h : AngGood M σ d D) (hM : 2 ≤ M) {m : ℝ} (hm : 4 * (n + 1) ≤ m)
    (hR : AngGood (M + 7) σ (insE D d) (insR D)) {d' : ℕ → ℝ × ℝ} {lam θ : ℕ → ℝ} (hl : IsLift (M + 7) d' lam θ) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) :
    AngGood (M + 7) σ d' (datPath (insR D) (colT h hM m) t) := by
  refine ⟨datPath_pos (fun p k hk => hR.Y p k hk) (tgt_pos hm _) ht, hl.det_pos,
    hl.sectorsDisjoint, ?_⟩
  refine slabDistinct_datPath (by omega) hR.slab ?_ (insR_ord h hM) (fun k p => ?_)
    (fun k p q hpq => ?_) ht
  · simp only [insR_zero]; exact ell_injective h hM
  · unfold tgt; split_ifs <;> rfl
  · rw [insR_zero, insR_zero] at hpq; exact tgt_ord h hM hm k p q hpq

lemma datPath_one (D0 D1 : Fin n → ℕ → ℝ × ℝ) : datPath D0 D1 1 = D1 := by
  funext p k; simp [datPath]

lemma datPath_zero (D0 D1 : Fin n → ℕ → ℝ × ℝ) : datPath D0 D1 0 = D0 := by
  funext p k; simp [datPath]

lemma dirPath_zero {lam θ μ Θ : ℕ → ℝ} (k : ℕ) :
    dirPath lam θ μ Θ 0 k = lam k • peri (θ k) := by simp [dirPath]

lemma dirPath_one {lam θ μ Θ : ℕ → ℝ} (k : ℕ) :
    dirPath lam θ μ Θ 1 k = μ k • peri (Θ k) := by simp [dirPath]

/-! ## 4. Re-starting and renaming -/

/-- The final data: re-started at column `6`, renamed by the rank. -/
noncomputable def finU (h : AngGood M σ d D) (hM : 2 ≤ M) (m : ℝ) : Fin n → ℕ → ℝ × ℝ :=
  relV (rk h hM)⁻¹ (rotV (M + 7) 6 σ (colT h hM m))

/-- The permutation of the final braid. -/
noncomputable def finPerm (h : AngGood M σ d D) (hM : 2 ≤ M) : Equiv.Perm (Fin n) :=
  ((rk h hM)⁻¹)⁻¹ * σ * (rk h hM)⁻¹

lemma finPerm_apply (h : AngGood M σ d D) (hM : 2 ≤ M) (q : Fin n) :
    finPerm h hM q = rk h hM (σ ((rk h hM)⁻¹ q)) := by
  simp [finPerm, Equiv.Perm.mul_apply]

lemma finU_zero (h : AngGood M σ d D) (hM : 2 ≤ M) (m : ℝ) (q : Fin n) :
    finU h hM m q 0 = (qq m 1 (-lvl q), 0) := by
  unfold finU relV rotV colT colTgt
  rw [if_pos (by omega), if_pos (by omega)]
  unfold tgt; rw [if_pos (by omega)]
  simp

lemma finU_K (h : AngGood M σ d D) (hM : 2 ≤ M) (m : ℝ) (q : Fin n) :
    finU h hM m q (M + 2) = (qq m 1 (-lvl (finPerm h hM q)), 0) := by
  unfold finU relV rotV colT colTgt
  rw [if_neg (by omega), show M + 2 + 6 - (M + 7) = 1 by omega, if_pos (by omega)]
  unfold tgt; rw [if_pos (by omega), finPerm_apply]

lemma finU_corner (h : AngGood M σ d D) (hM : 2 ≤ M) (m : ℝ) (q : Fin n) {k : ℕ}
    (hk1 : M + 2 < k) (hk2 : k < M + 2 + 5) :
    finU h hM m q k = ((rho m 1 (lvl (finPerm h hM q)))⁻¹, 0) := by
  unfold finU relV rotV colT colTgt
  rw [if_neg (by omega), if_pos (by omega)]
  unfold tgt; rw [if_neg (by omega), finPerm_apply]

lemma finU_strip (h : AngGood M σ d D) (hM : 2 ≤ M) (m : ℝ) (q : Fin n) {j : ℕ}
    (hj0 : 0 < j) (hj : j < M + 2) :
    ∃ p c, c < M + 7 ∧ ¬ (1 ≤ c ∧ c ≤ 6) ∧ finU h hM m q j = insR D p c := by
  unfold finU relV rotV colT colTgt
  by_cases hc : j + 6 < M + 7
  · rw [if_pos hc, if_neg (by omega)]
    exact ⟨_, _, hc, by omega, rfl⟩
  · rw [if_neg hc, if_neg (by omega)]
    exact ⟨_, _, by omega, by omega, rfl⟩

lemma finU_pos (h : AngGood M σ d D) (hM : 2 ≤ M) {m : ℝ} (hm : 4 * (n + 1) ≤ m)
    (hR : AngGood (M + 7) σ (insE D d) (insR D)) (q : Fin n) {k : ℕ} (hk : k < M + 7) :
    0 < (finU h hM m q k).1 := by
  unfold finU relV rotV colT colTgt
  split_ifs
  · exact tgt_pos hm _ _ _
  · exact hR.Y _ _ (by omega)
  · exact tgt_pos hm _ _ _
  · exact hR.Y _ _ (by omega)

/-- The re-started directions are the directions of the final braid. -/
lemma rotDir_tdirU (hM : 2 ≤ M) (m : ℝ) {k : ℕ} (hk : k < M + 7) :
    rotDir (M + 7) 6 (tdirU (M + 2) m) k = dirX (M + 2) m k := by
  unfold rotDir tdirU
  split_ifs with h1 h2 h2
  · omega
  · rw [Nat.add_sub_cancel]
  · rw [show k + 6 - (M + 7) + (M + 2) - 1 = k by omega]
  · omega

end assemble

end Bridge

end QOU.MathlibExt.PL
