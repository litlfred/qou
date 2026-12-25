/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import HeckeTemperleyLieb.AistonMorton.Idempotent
import HeckeTemperleyLieb.TauDualBasis

/-!
# The symmetrising trace of a Young symmetriser is one

`τ` is the trace on the Hecke algebra with `τ(T_w) = 1` for `w = 1` and `0` otherwise.

* `len_mul_of_block`: `ℓ(w v) = ℓ(w) + ℓ(v)` when `w` is increasing on the blocks of `f` and `v` preserves
  them.
* `tau_eLam`: `τ(e_λ) = 1`, over every commutative ring in which `q` is invertible. So `e_λ` is not zero in a
  nontrivial ring.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot QOU.BraidKnot.HeckeMurphy QOU.Hecke.TwBasis Equiv Finset
open QOU.Hecke.IwahoriHecke (σ)

variable {n : ℕ}

theorem exists_descent {w : Perm (Fin (n + 1))} (hw : w ≠ 1) :
    ∃ i : Fin n, w i.succ < w i.castSucc := by
  by_contra hc
  push_neg at hc
  have h1 : StrictMono w := Fin.strictMono_iff_lt_succ.mpr fun i =>
    lt_of_le_of_ne (hc i) fun h => (Fin.castSucc_lt_succ (i := i)).ne (w.injective h)
  refine hw (Equiv.ext fun x => Fin.ext ?_)
  have h2 := strictMono_eq_id (m := n + 1)
    (φ := fun a => if ha : a < n + 1 then ((w ⟨a, ha⟩ : Fin (n + 1)) : ℕ) else 0)
    (fun a b hab hb => by
      beta_reduce
      rw [dif_pos hb, dif_pos (hab.trans hb)]
      exact h1 (Fin.mk_lt_mk.mpr hab))
    (fun a ha => by beta_reduce; rw [dif_pos ha]; exact (w ⟨a, ha⟩).isLt) x.isLt
  beta_reduce at h2
  rwa [dif_pos x.isLt] at h2

theorem len_one : len (1 : Perm (Fin (n + 1))) = 0 := (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem n).length_one

theorem descent_step {w : Perm (Fin (n + 1))} {i : Fin n} (h : w i.succ < w i.castSucc) :
    (w * sw i) i.castSucc < (w * sw i) i.succ ∧ len w = len (w * sw i) + 1 := by
  have h1 : (w * sw i) i.castSucc < (w * sw i) i.succ := by rw [mul_sw_castSucc, mul_sw_succ]; exact h
  have h2 := len_mul_sw h1
  rw [mul_sw_sw] at h2
  exact ⟨h1, h2⟩

theorem len_mul_of_block {f : Fin (n + 1) → ℕ} (hf : Monotone f) {w : Perm (Fin (n + 1))}
    (hw : ∀ i : Fin n, f i.castSucc = f i.succ → w i.castSucc < w i.succ) {v : Perm (Fin (n + 1))}
    (hv : v ∈ blockPerms f) : len (w * v) = len w + len v := by
  induction hL : len v using Nat.strong_induction_on generalizing v with
  | _ L ih =>
  subst hL
  by_cases h1 : v = 1
  · rw [h1, mul_one, len_one, add_zero]
  obtain ⟨i, hi⟩ := exists_descent h1
  obtain ⟨h2, h3⟩ := descent_step hi
  have hfi : f i.castSucc = f i.succ := by
    refine le_antisymm (hf (Fin.castSucc_lt_succ (i := i)).le) ?_
    rw [← mem_blockPerms.mp hv i.succ, ← mem_blockPerms.mp hv i.castSucc]
    exact hf hi.le
  have hv' : v * sw i ∈ blockPerms f := mem_blockPerms.mpr fun l => by
    rw [Perm.mul_apply, mem_blockPerms.mp hv, comp_sw hfi]
  have h4 := ih _ (by omega) hv' rfl
  have h5 : (w * (v * sw i)) i.castSucc < (w * (v * sw i)) i.succ := by
    rw [Perm.mul_apply, Perm.mul_apply]
    exact lt_of_block hf hw h2 ((mem_blockPerms.mp hv' _).trans (hfi.trans (mem_blockPerms.mp hv' _).symm))
  have h6 := len_mul_sw h5
  rw [← mul_assoc w v, mul_sw_sw] at h6
  rw [h6, mul_assoc, h4, h3]
  ring

variable (K : Type*) [CommRing K] (q : K) [Invertible q] {lam : YoungDiagram}

/-- The inverse of `T_w` is orthogonal to the longer basis elements. -/
theorem exists_inverse_Tw (w : Perm (Fin (n + 1))) : ∃ u : QOU.Hecke.IwahoriHecke K q n,
    u * Tw K q n w = 1 ∧ Tw K q n w * u = 1 ∧
      ∀ b, len w < len b → tau K q n (u * Tw K q n b) = 0 := by
  induction hL : len w using Nat.strong_induction_on generalizing w with
  | _ L ih =>
  subst hL
  by_cases h1 : w = 1
  · refine ⟨1, by rw [h1, Tw_one, mul_one], by rw [h1, Tw_one, mul_one], fun b hb => ?_⟩
    rw [one_mul, tau_Tw, if_neg]
    rintro rfl
    rw [len_one] at hb
    omega
  obtain ⟨i, hi⟩ := exists_descent h1
  obtain ⟨h2, h3⟩ := descent_step hi
  obtain ⟨u, hu1, hu2, hu3⟩ := ih _ (by omega) (w * sw i) rfl
  have hT := σ_mul_Tw_of_lt K q n i _ h2
  rw [mul_sw_sw] at hT
  refine ⟨u * QOU.Hecke.IwahoriHecke.σInv K q n i, ?_, ?_, fun b hb => ?_⟩
  · rw [← hT, mul_assoc, ← mul_assoc (QOU.Hecke.IwahoriHecke.σInv K q n i),
      QOU.Hecke.IwahoriHecke.σInv_mul_σ, one_mul, hu1]
  · rw [← hT, mul_assoc, ← mul_assoc (Tw K q n (w * sw i)), hu2, one_mul,
      QOU.Hecke.IwahoriHecke.σ_mul_σInv]
  · have hb1 : len (w * sw i) < len b := by omega
    have hb2 : len (w * sw i) < len (b * sw i) := by
      by_cases h4 : b i.castSucc < b i.succ
      · rw [len_mul_sw h4]; omega
      · have h5 := (descent_step (lt_of_le_of_ne (not_lt.mp h4)
          fun h => (Fin.castSucc_lt_succ (i := i)).ne' (b.injective h))).2
        omega
    have h6 : tau K q n (u * (σ K q n i * Tw K q n b)) = 0 := by
      by_cases h4 : b i.castSucc < b i.succ
      · rw [σ_mul_Tw_of_lt K q n i b h4]
        exact hu3 _ hb2
      · rw [σ_mul_Tw_of_not_lt K q n i b h4, mul_add, mul_smul_comm, mul_smul_comm, map_add, map_smul,
          map_smul, hu3 _ hb1, hu3 _ hb2, smul_zero, smul_zero, add_zero]
    rw [QOU.Hecke.IwahoriHecke.σInv, mul_assoc, smul_mul_assoc, sub_mul, smul_mul_assoc, one_mul,
      mul_smul_comm, mul_sub, mul_smul_comm, map_smul, map_sub, map_smul, h6, hu3 _ hb1, smul_zero,
      sub_zero, smul_zero]

theorem reduced_piLam (h : Specht.nOf lam = n + 1) :
    Reduced (rowF h) (rowF (nOf_transpose h)) (piLam h) := by
  letI : Invertible (1 : ℤ) := invertibleOne
  obtain ⟨v, hr, hv, -⟩ := sandwich_reduce (isPair ℤ 1) (rowF h) (rowF (nOf_transpose h)) (piLam h)
  have h1 := eq_transPerm h (nOf_transpose h) (YoungDiagram.transpose_transpose lam)
    (hv.mp (separates_transPerm h _ _)) hr
  rw [h1] at hr
  exact hr

/-- **The symmetrising trace of `e_λ` is `1`.** -/
theorem tau_eLam (h : Specht.nOf lam = n + 1) : tau K q n (eLam K q h) = 1 := by
  set w := piLam h with hw
  obtain ⟨hr1, hr2⟩ := reduced_piLam h
  have hs : Separates (rowF h) (rowF (nOf_transpose h)) w := separates_transPerm h _ _
  obtain ⟨u, hu1, hu2, hu3⟩ := exists_inverse_Tw K q w
  have hinv : Ring.inverse (Tw K q n w) = u := Ring.inverse_unit ⟨_, u, hu2, hu1⟩
  have hlen : ∀ v ∈ blockPerms (rowF h), ∀ c ∈ blockPerms (rowF (nOf_transpose h)),
      len (w * v) = len w + len v ∧ len (c * (w * v)) = len c + len (w * v) := by
    intro v hv c hc
    refine ⟨len_mul_of_block (rowF_mono h) hr1 hv, ?_⟩
    have h1 := len_mul_of_block (rowF_mono (nOf_transpose h)) (w := (w * v)⁻¹) (fun i hi => ?_)
      (inv_mem_blockPerms hc)
    · rw [← mul_inv_rev, len_inv, len_inv, len_inv] at h1
      rw [h1, add_comm]
    · rw [mul_inv_rev, Perm.mul_apply, Perm.mul_apply]
      have h2 := hr2 i hi
      have hv' := mem_blockPerms.mp (inv_mem_blockPerms hv)
      refine lt_of_le_of_ne ?_ fun h3 => ?_
      · by_contra h3
        push_neg at h3
        have h4 := rowF_mono h h3.le
        have h5 := rowF_mono h h2.le
        rw [hv', hv'] at h4
        have h6 := hs _ _ (le_antisymm h5 h4) (by
          rw [Perm.inv_def, Equiv.apply_symm_apply, Perm.inv_def, Equiv.apply_symm_apply]; exact hi)
        exact h2.ne h6
      · exact h2.ne (v⁻¹.injective h3)
  have hterm : ∀ v ∈ blockPerms (rowF h), ∀ c ∈ blockPerms (rowF (nOf_transpose h)),
      tau K q n (u * (Tw K q n v * Tw K q n w * Tw K q n c)) = if v = 1 ∧ c = 1 then 1 else 0 := by
    intro v hv c hc
    obtain ⟨h1, h2⟩ := hlen v hv c hc
    rw [Tw_mul_Tw K q n v w h1, Tw_mul_Tw K q n _ c h2]
    split_ifs with h3
    · rw [h3.1, h3.2, one_mul, mul_one, hu1, tau_one]
    · refine hu3 _ ?_
      rw [h2, h1]
      have h4 : ∀ x : Perm (Fin (n + 1)), x ≠ 1 → 0 < len x := fun x hx => by
        obtain ⟨i, hi⟩ := exists_descent hx
        rw [(descent_step hi).2]; omega
      by_cases h5 : v = 1
      · have := h4 c fun h6 => h3 ⟨h5, h6⟩
        omega
      · have := h4 v h5
        omega
  have h1v : (1 : Perm (Fin (n + 1))) ∈ blockPerms (rowF h) := mem_blockPerms.mpr fun _ => rfl
  have h1c : (1 : Perm (Fin (n + 1))) ∈ blockPerms (rowF (nOf_transpose h)) := mem_blockPerms.mpr fun _ => rfl
  rw [eLam, hinv, tau_mul_comm, rowSum, colSum, youngSum, youngSum, Finset.sum_mul, Finset.sum_mul_sum,
    Finset.mul_sum, map_sum, Finset.sum_eq_single 1 (fun v hv hv1 => ?_) (fun hn => absurd h1v hn)]
  · rw [Finset.mul_sum, map_sum, Finset.sum_eq_single 1 (fun c hc hc1 => ?_) (fun hn => absurd h1c hn)]
    · rw [one_pow, one_smul, len_one, pow_zero, one_smul, hterm 1 h1v 1 h1c, if_pos ⟨rfl, rfl⟩]
    · rw [one_pow, one_smul, mul_smul_comm, mul_smul_comm, map_smul, hterm 1 h1v c hc,
        if_neg fun h => hc1 h.2, smul_zero]
  · rw [Finset.mul_sum, map_sum]
    refine Finset.sum_eq_zero fun c hc => ?_
    rw [one_pow, one_smul, mul_smul_comm, mul_smul_comm, map_smul, hterm v hv c hc,
      if_neg fun h => hv1 h.1, smul_zero]

end QOU.BraidKnot.AistonMorton
