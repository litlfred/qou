/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.HeckeStarRing
import HeckeTemperleyLieb.HeckeMurphy
import HeckeTemperleyLieb.PermLength
import HeckeTemperleyLieb.TwMul

/-!
# Weighted Young sums and the sandwich `A T_w B`

Let `f : Fin (n + 1) → ℕ` be monotone; its fibres are intervals, the blocks of a composition. The weighted
sum of the Young subgroup of `f` is `youngSum t f = ∑ t^{ℓ(w)} T_w` over the permutations `w` that
preserve `f`. In the Hecke algebra with `T² = (q - 1) T + q`, the weight `t = 1` gives the symmetriser
`a_n` of Aiston and Morton on every block, and `t = -q⁻¹` the antisymmetriser `b_n`.

* `youngSum_eq_mul`, `youngSum_eq_mul_left` (Aiston-Morton, Corollary 4.2): `youngSum t f` is a
  multiple of `1 + t σ_i` on both sides when `i`, `i + 1` are in one block.
* `sandwich_reduce`: the element `A T_w B` for two Young sums is a multiple of `A T_v B` with `v`
  increasing on the blocks of `f` and `v⁻¹` increasing on the blocks of `g`.
* `sandwich_eq_zero` (Aiston-Morton, Lemma 4.4): if `w` sends two elements of a block of `f` to one block
  of `g`, then `A T_w B = 0`. The proof doesn't divide by `1 + q`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot.HeckeMurphy QOU.BraidKnot.HeckeStarRing QOU.Hecke.TwBasis Equiv Finset
open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem)
open QOU.Hecke.IwahoriHecke (σ)

variable (K : Type*) [CommRing K] (q : K) {n : ℕ}

/-- The length of a permutation. -/
noncomputable abbrev len (w : Perm (Fin (n + 1))) : ℕ := (permCoxeterSystem n).length w

theorem len_inv (w : Perm (Fin (n + 1))) : len w⁻¹ = len w := (permCoxeterSystem n).length_inv w

theorem len_mul_sw {w : Perm (Fin (n + 1))} {i : Fin n} (h : w i.castSucc < w i.succ) :
    len (w * sw i) = len w + 1 := (QOU.Hecke.Inversions.length_mul_swap_eq_succ_iff w i).mpr h

theorem sw_inv (i : Fin n) : (sw i)⁻¹ = sw i := Equiv.swap_inv _ _

theorem len_sw_mul {w : Perm (Fin (n + 1))} {i : Fin n} (h : w⁻¹ i.castSucc < w⁻¹ i.succ) :
    len (sw i * w) = len w + 1 := by
  rw [← len_inv, mul_inv_rev, sw_inv, len_mul_sw h, len_inv]

theorem Tw_mul_σ {w : Perm (Fin (n + 1))} {i : Fin n} (h : w⁻¹ i.castSucc < w⁻¹ i.succ) :
    Tw K q n w * σ K q n i = Tw K q n (sw i * w) := by
  refine Tw_mul_σ_of_length_add K q n i w ?_
  have h1 : (permCoxeterSystem n).length (sw i) = 1 := by
    rw [← simple_eq_sw]; exact (permCoxeterSystem n).length_simple i
  rw [h1, add_comm 1]
  exact len_sw_mul h

/-- The permutations that preserve the blocks of `f`. -/
def blockPerms (f : Fin (n + 1) → ℕ) : Finset (Perm (Fin (n + 1))) := {w | ∀ l, f (w l) = f l}

theorem mem_blockPerms {f : Fin (n + 1) → ℕ} {w : Perm (Fin (n + 1))} :
    w ∈ blockPerms f ↔ ∀ l, f (w l) = f l := by simp [blockPerms]

theorem inv_mem_blockPerms {f : Fin (n + 1) → ℕ} {w : Perm (Fin (n + 1))} (h : w ∈ blockPerms f) :
    w⁻¹ ∈ blockPerms f := by
  rw [mem_blockPerms] at h ⊢
  intro l
  rw [← h (w⁻¹ l), Perm.inv_def, Equiv.apply_symm_apply]

theorem comp_sw {f : Fin (n + 1) → ℕ} {i : Fin n} (h : f i.castSucc = f i.succ) (l : Fin (n + 1)) :
    f (sw i l) = f l := by
  rcases eq_or_ne l i.castSucc with rfl | h1
  · rw [Equiv.swap_apply_left, h]
  rcases eq_or_ne l i.succ with rfl | h2
  · rw [Equiv.swap_apply_right, h]
  · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]

/-- The weighted Young sum `∑ t^{ℓ(w)} T_w` over the permutations that preserve the blocks of `f`. -/
noncomputable def youngSum (t : K) (f : Fin (n + 1) → ℕ) : QOU.Hecke.IwahoriHecke K q n :=
  ∑ w ∈ blockPerms f, t ^ len w • Tw K q n w

theorem hstar_youngSum (t : K) (f : Fin (n + 1) → ℕ) :
    hstar K q n (youngSum K q t f) = youngSum K q t f := by
  rw [youngSum, hstar_sum]
  refine Finset.sum_nbij' (·⁻¹) (·⁻¹) (fun w hw => inv_mem_blockPerms hw)
    (fun w hw => inv_mem_blockPerms hw) (fun w _ => inv_inv w) (fun w _ => inv_inv w) fun w _ => ?_
  rw [hstar_smul, hstar_Tw, len_inv]

theorem youngSum_eq_mul (t : K) {f : Fin (n + 1) → ℕ} {i : Fin n} (h : f i.castSucc = f i.succ) :
    ∃ a, youngSum K q t f = a * (1 + t • σ K q n i) := by
  refine ⟨∑ w ∈ (blockPerms f).filter fun w => w⁻¹ i.castSucc < w⁻¹ i.succ, t ^ len w • Tw K q n w, ?_⟩
  have hmem : ∀ w ∈ blockPerms f, sw i * w ∈ blockPerms f := fun w hw => by
    rw [mem_blockPerms] at hw ⊢
    intro l
    rw [Perm.mul_apply, comp_sw h, hw]
  have hval : ∀ w : Perm (Fin (n + 1)), (sw i * w)⁻¹ i.castSucc = w⁻¹ i.succ ∧
      (sw i * w)⁻¹ i.succ = w⁻¹ i.castSucc := fun w => by
    rw [mul_inv_rev, sw_inv]
    exact ⟨mul_sw_castSucc _ i, mul_sw_succ _ i⟩
  rw [youngSum, ← Finset.sum_filter_add_sum_filter_not _ (fun w => w⁻¹ i.castSucc < w⁻¹ i.succ),
    mul_add, mul_one, Finset.sum_mul]
  congr 1
  refine Finset.sum_nbij' (sw i * ·) (sw i * ·) ?_ ?_ ?_ ?_ ?_
  · intro w hw
    rw [mem_filter] at hw ⊢
    refine ⟨hmem w hw.1, ?_⟩
    rw [(hval w).1, (hval w).2]
    exact lt_of_le_of_ne (not_lt.mp hw.2) fun he =>
      (Fin.castSucc_lt_succ (i := i)).ne' (w⁻¹.injective he)
  · intro w hw
    rw [mem_filter] at hw ⊢
    refine ⟨hmem w hw.1, ?_⟩
    rw [(hval w).1, (hval w).2]
    exact not_lt.mpr hw.2.le
  · intro w _
    exact (mul_assoc _ _ _).symm.trans (by rw [Equiv.swap_mul_self, one_mul])
  · intro w _
    exact (mul_assoc _ _ _).symm.trans (by rw [Equiv.swap_mul_self, one_mul])
  · intro w hw
    rw [mem_filter] at hw
    have h1 : (sw i * w)⁻¹ i.castSucc < (sw i * w)⁻¹ i.succ := by
      rw [(hval w).1, (hval w).2]
      exact lt_of_le_of_ne (not_lt.mp hw.2) fun he =>
        (Fin.castSucc_lt_succ (i := i)).ne' (w⁻¹.injective he)
    have h2 : sw i * (sw i * w) = w := by rw [← mul_assoc, Equiv.swap_mul_self, one_mul]
    have h3 := len_sw_mul h1
    rw [h2] at h3
    rw [smul_mul_smul_comm, Tw_mul_σ K q h1, h2, ← pow_succ, ← h3]

theorem youngSum_eq_mul_left (t : K) {f : Fin (n + 1) → ℕ} {i : Fin n} (h : f i.castSucc = f i.succ) :
    ∃ a, youngSum K q t f = (1 + t • σ K q n i) * a := by
  obtain ⟨a, ha⟩ := youngSum_eq_mul K q t h
  refine ⟨hstar K q n a, ?_⟩
  rw [← hstar_youngSum, ha, hstar_mul, hstar_add, hstar_one, hstar_smul, hstar_σ]

/-! ## The sandwich -/

/-- `w` separates `f` from `g`: no two elements of a block of `f` are sent to one block of `g`. -/
def Separates (f g : Fin (n + 1) → ℕ) (w : Perm (Fin (n + 1))) : Prop :=
  ∀ i j, f i = f j → g (w i) = g (w j) → i = j

/-- `w` is increasing on the blocks of `f`, and `w⁻¹` on the blocks of `g`. -/
def Reduced (f g : Fin (n + 1) → ℕ) (w : Perm (Fin (n + 1))) : Prop :=
  (∀ i : Fin n, f i.castSucc = f i.succ → w i.castSucc < w i.succ) ∧
    ∀ i : Fin n, g i.castSucc = g i.succ → w⁻¹ i.castSucc < w⁻¹ i.succ

/-- Weights `t`, `t'` with eigenvalues `χ`, `χ'` and `(1 + t σ_i) (1 + t' σ_i) = 0`. -/
structure IsPair (n : ℕ) (t t' χ χ' : K) : Prop where
  right : ∀ i, (1 + t • σ K q n i) * σ K q n i = χ • (1 + t • σ K q n i)
  left : ∀ i, σ K q n i * (1 + t' • σ K q n i) = χ' • (1 + t' • σ K q n i)
  mul : ∀ i, (1 + t • σ K q n i) * (1 + t' • σ K q n i) = 0

variable {K q}
variable {t t' χ χ' : K} {f g : Fin (n + 1) → ℕ}

theorem IsPair.youngSum_mul (H : IsPair K q n t t' χ χ') {i : Fin n} (h : f i.castSucc = f i.succ) :
    youngSum K q t f * σ K q n i = χ • youngSum K q t f := by
  obtain ⟨a, ha⟩ := youngSum_eq_mul K q t h
  rw [ha, mul_assoc, H.right, mul_smul_comm]

theorem IsPair.mul_youngSum (H : IsPair K q n t t' χ χ') {i : Fin n} (h : g i.castSucc = g i.succ) :
    σ K q n i * youngSum K q t' g = χ' • youngSum K q t' g := by
  obtain ⟨a, ha⟩ := youngSum_eq_mul_left K q t' h
  rw [ha, ← mul_assoc, H.left, smul_mul_assoc]

/-- The sandwich `A T_w B` is a multiple of `A T_v B` for some reduced `v`. -/
theorem sandwich_reduce (H : IsPair K q n t t' χ χ') (f g : Fin (n + 1) → ℕ) (w : Perm (Fin (n + 1))) :
    ∃ v, Reduced f g v ∧ (Separates f g w ↔ Separates f g v) ∧
      ∃ c : K, youngSum K q t f * Tw K q n w * youngSum K q t' g
        = c • (youngSum K q t f * Tw K q n v * youngSum K q t' g) := by
  induction hL : len w using Nat.strong_induction_on generalizing w with
  | _ L ih =>
  subst hL
  by_cases h1 : ∃ i : Fin n, f i.castSucc = f i.succ ∧ ¬ w i.castSucc < w i.succ
  · obtain ⟨i, hf, hd⟩ := h1
    have hv : (w * sw i) i.castSucc < (w * sw i) i.succ := by
      rw [mul_sw_castSucc, mul_sw_succ]
      exact lt_of_le_of_ne (not_lt.mp hd) fun he => (Fin.castSucc_lt_succ (i := i)).ne' (w.injective he)
    have hb := mul_sw_sw w i
    have hl := len_mul_sw hv
    rw [hb] at hl
    obtain ⟨v, hr, hs, c, hc⟩ := ih _ (by omega) (w * sw i) rfl
    refine ⟨v, hr, Iff.trans ⟨fun h a b hab hg => ?_, fun h a b hab hg => ?_⟩ hs, χ * c, ?_⟩
    · exact (sw i).injective (h _ _ (by rw [comp_sw hf, comp_sw hf, hab]) hg)
    · have := h (sw i a) (sw i b) (by rw [comp_sw hf, comp_sw hf, hab])
        (by simpa [Perm.mul_apply] using hg)
      exact (sw i).injective this
    · have hT := σ_mul_Tw_of_lt K q n i _ hv
      rw [hb] at hT
      rw [← hT, ← mul_assoc, H.youngSum_mul hf, smul_mul_assoc, smul_mul_assoc, hc, smul_smul]
  by_cases h2 : ∃ i : Fin n, g i.castSucc = g i.succ ∧ ¬ w⁻¹ i.castSucc < w⁻¹ i.succ
  · obtain ⟨i, hg, hd⟩ := h2
    have hv : (sw i * w)⁻¹ i.castSucc < (sw i * w)⁻¹ i.succ := by
      rw [mul_inv_rev, sw_inv, mul_sw_castSucc, mul_sw_succ]
      exact lt_of_le_of_ne (not_lt.mp hd) fun he => (Fin.castSucc_lt_succ (i := i)).ne' (w⁻¹.injective he)
    have hb : sw i * (sw i * w) = w := by rw [← mul_assoc, Equiv.swap_mul_self, one_mul]
    have hl := len_sw_mul hv
    rw [hb] at hl
    obtain ⟨v, hr, hs, c, hc⟩ := ih _ (by omega) (sw i * w) rfl
    refine ⟨v, hr, Iff.trans ⟨fun h a b hab hg' => ?_, fun h a b hab hg' => ?_⟩ hs, χ' * c, ?_⟩
    · exact h _ _ hab (by simpa only [Perm.mul_apply, comp_sw hg] using hg')
    · exact h _ _ hab (by simpa only [Perm.mul_apply, comp_sw hg] using hg')
    · have hT := Tw_mul_σ K q hv
      rw [hb] at hT
      rw [← hT, ← mul_assoc, mul_assoc _ (σ K q n i), H.mul_youngSum hg, mul_smul_comm, hc, smul_smul]
  push_neg at h1 h2
  exact ⟨w, ⟨h1, h2⟩, Iff.rfl, 1, (one_smul _ _).symm⟩

/-- A permutation that is increasing at each step inside the blocks of a monotone `f` is increasing on
the blocks. -/
theorem lt_of_block (hf : Monotone f) {w : Perm (Fin (n + 1))}
    (h : ∀ i : Fin n, f i.castSucc = f i.succ → w i.castSucc < w i.succ) {a b : Fin (n + 1)}
    (hab : a < b) (hfab : f a = f b) : w a < w b := by
  induction b using Fin.induction with
  | zero => exact absurd hab (Fin.not_lt_zero a)
  | succ b ih =>
    have h1 : a ≤ b.castSucc := Fin.le_castSucc_iff.mpr hab
    have h2 : f a = f b.castSucc :=
      le_antisymm (hf h1) (hfab ▸ hf (Fin.castSucc_lt_succ (i := b)).le)
    have h3 := h b (h2.symm.trans hfab)
    rcases h1.eq_or_lt with h4 | h4
    · rwa [h4]
    · exact (ih h4 h2).trans h3

/-- **Aiston-Morton, Lemma 4.4.** If `w` does not separate `f` from `g`, then `A T_w B = 0`. -/
theorem sandwich_eq_zero (H : IsPair K q n t t' χ χ') (hf : Monotone f) (hg : Monotone g)
    {w : Perm (Fin (n + 1))} (h : ¬ Separates f g w) :
    youngSum K q t f * Tw K q n w * youngSum K q t' g = 0 := by
  obtain ⟨v, ⟨h1, h2⟩, hs, c, hc⟩ := sandwich_reduce H f g w
  rw [hs] at h
  rw [hc]
  suffices h0 : youngSum K q t f * Tw K q n v * youngSum K q t' g = 0 by rw [h0, smul_zero]
  obtain ⟨a, b, hab, hfab, hgab⟩ : ∃ a b, a < b ∧ f a = f b ∧ g (v a) = g (v b) := by
    unfold Separates at h
    push_neg at h
    obtain ⟨a, b, h3, h4, h5⟩ := h
    rcases lt_or_gt_of_ne h5 with h6 | h6
    · exact ⟨a, b, h6, h3, h4⟩
    · exact ⟨b, a, h6, h3.symm, h4.symm⟩
  -- `a` and `a + 1` are sent to `v a` and `v a + 1`
  obtain ⟨i, rfl⟩ : ∃ i : Fin n, a = i.castSucc :=
    ⟨a.castPred (Fin.ne_last_of_lt hab), (Fin.castSucc_castPred a _).symm⟩
  have hb : i.succ ≤ b := Fin.castSucc_lt_iff_succ_le.mp hab
  have hfi : f i.castSucc = f i.succ :=
    le_antisymm (hf (Fin.castSucc_lt_succ (i := i)).le) (hfab ▸ hf hb)
  have hv1 := h1 i hfi
  have hvb : v i.succ ≤ v b := by
    rcases hb.eq_or_lt with h3 | h3
    · rw [h3]
    · exact (lt_of_block hf h1 h3 (hfi.symm.trans hfab)).le
  have hgi : g (v i.castSucc) = g (v i.succ) :=
    le_antisymm (hg hv1.le) (hgab ▸ hg hvb)
  obtain ⟨j, hj⟩ : ∃ j : Fin n, v i.castSucc = j.castSucc :=
    ⟨(v i.castSucc).castPred (Fin.ne_last_of_lt hv1), (Fin.castSucc_castPred _ _).symm⟩
  rw [hj] at hv1 hgi
  have hj1 : j.succ ≤ v i.succ := Fin.castSucc_lt_iff_succ_le.mp hv1
  have hgj : g j.castSucc = g j.succ :=
    le_antisymm (hg (Fin.castSucc_lt_succ (i := j)).le) (hgi ▸ hg hj1)
  have hj2 : v i.succ = j.succ := by
    refine le_antisymm (not_lt.mp fun h3 => ?_) hj1
    have h4 := h2 j hgj
    have h5 := lt_of_block (w := v⁻¹) hg h2 h3 (hgj.symm.trans hgi)
    rw [← hj, Perm.inv_def, Equiv.symm_apply_apply] at h4
    rw [Perm.inv_def, Equiv.symm_apply_apply] at h5
    exact absurd h5 (not_lt.mpr (Fin.castSucc_lt_iff_succ_le.mp h4))
  have hcomm : σ K q n i * Tw K q n v = Tw K q n v * σ K q n j := by
    rw [σ_mul_Tw_of_lt K q n i v (h1 i hfi), Tw_mul_σ K q (h2 j hgj)]
    congr 1
    rw [Equiv.mul_swap_eq_swap_mul, hj, hj2]
  obtain ⟨x, hx⟩ := youngSum_eq_mul K q t hfi
  obtain ⟨y, hy⟩ := youngSum_eq_mul_left K q t' hgj
  have hcomm' : (1 + t • σ K q n i) * Tw K q n v = Tw K q n v * (1 + t • σ K q n j) := by
    rw [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, hcomm]
  rw [hx, hy, mul_assoc x, hcomm', mul_assoc, mul_assoc, ← mul_assoc (1 + t • σ K q n j), H.mul,
    zero_mul, mul_zero, mul_zero]

end QOU.BraidKnot.AistonMorton
