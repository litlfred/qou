import MathlibExt.Electrical.ElectricalWords
import MathlibExt.Electrical.ElectricalSymplectic
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The cells of the electrical group are disjoint (Lam–Pylyavskyy, Proposition 4.2)

Let `x₀, …, x_{m-1}` be a path for an alternating form `ω`, and let `uᵢ(a) = exp(a eᵢ)` be the
one-parameter groups of the electrical generators, over a commutative ring. For reduced words `l`,
`l'` of permutations `w`, `w'` and parameters `a`, `a'` that are not zero divisors,
`ψ_l(a) = ψ_{l'}(a')` implies `w = w'`, and `a = a'` when `l = l'` (`eq_of_evalWord_eq`,
`evalWord_injective`). No order is needed here.

Proof. In the total ring of fractions the parameters are invertible. Extend the path by one vector
`x_{-1}` and let `F_j` be the span of the first `j` vectors. Then `uᵢ(a)` moves only one step of the
flag `F`, so the flags `F` and `ψ_l(a) F` are in relative position `w` (`HasPosition`), as for
reduced words in a group with a BN-pair. The relative position is unique. If two products over the
same word agree, cancellation of the first factor shows that `uᵢ(a₁ - a₁')` does not change the
position, which forces `a₁ = a₁'` (`HasPosition.eq_zero`).

With the covering and the independence of the reduced word from
`MathlibExt.Electrical.ElectricalWords`, this is the algebraic part of Proposition 4.2
(`proposition_4_2`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 4.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Equiv ExpBraid
open scoped nonZeroDivisors

variable {K : Type*} [CommRing K] {m : ℕ}

/-! ## Relative position -/

/-- `T` has position `w`: for every `j` there is a vector `f j` in `F_j`, with invertible last
coordinate, such that the last nonzero coordinate of `T (f j)` is the coordinate `w j`, and is
invertible. -/
def HasPosition (T : Module.End K (Fin m → K)) (w : Perm (Fin m)) : Prop :=
  ∃ f : Fin m → Fin m → K, ∀ j, (∀ k, j < k → f j k = 0) ∧ IsUnit (f j j) ∧
    (∀ k, w j < k → T (f j) k = 0) ∧ IsUnit (T (f j) (w j))

theorem hasPosition_one : HasPosition (1 : Module.End K (Fin m → K)) 1 :=
  ⟨fun j => Pi.single j 1, fun j => by
    refine ⟨fun k hk => ?_, ?_, fun k hk => ?_, ?_⟩
    · exact Pi.single_eq_of_ne hk.ne' _
    · simp
    · exact Pi.single_eq_of_ne hk.ne' _
    · simp⟩

/-- A vector supported on the first `j` coordinates is a combination of `f 0, …, f (j-1)`, if each
`f i` is supported on the coordinates up to `i` with an invertible last coordinate. -/
theorem exists_sum_eq {f : Fin m → Fin m → K} (hf : ∀ j, (∀ k, j < k → f j k = 0) ∧ IsUnit (f j j))
    (j : ℕ) : ∀ v : Fin m → K, (∀ k : Fin m, j ≤ (k : ℕ) → v k = 0) →
      ∃ c : Fin m → K, (∀ i : Fin m, j ≤ (i : ℕ) → c i = 0) ∧ v = ∑ i, c i • f i := by
  induction j with
  | zero => exact fun v hv => ⟨0, fun _ _ => rfl, by
      rw [show v = 0 from funext fun k => hv k (Nat.zero_le _)]; simp⟩
  | succ j ih =>
    intro v hv
    by_cases hj : j < m
    · obtain ⟨u, hu⟩ := (hf ⟨j, hj⟩).2.exists_right_inv
      obtain ⟨c, hc, h⟩ := ih (v - (v ⟨j, hj⟩ * u) • f ⟨j, hj⟩) fun k hk => by
        rcases hk.eq_or_lt with h | h
        · obtain rfl : (⟨j, hj⟩ : Fin m) = k := Fin.ext h
          simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
          linear_combination -v ⟨j, hj⟩ * hu
        · simp only [Pi.sub_apply, Pi.smul_apply, hv k h, (hf ⟨j, hj⟩).1 k h, smul_zero, sub_zero]
      refine ⟨c + Pi.single ⟨j, hj⟩ (v ⟨j, hj⟩ * u), fun i hi => ?_, ?_⟩
      · rw [Pi.add_apply, hc i (by omega), Pi.single_eq_of_ne (fun h => by
          rw [h] at hi; simp only at hi; omega), add_zero]
      · simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib, ← h]
        rw [Finset.sum_eq_single ⟨j, hj⟩ (fun i _ hi => by rw [Pi.single_eq_of_ne hi, zero_smul])
          fun h => absurd (Finset.mem_univ _) h, Pi.single_eq_same, sub_add_cancel]
    · obtain ⟨c, hc, h⟩ := ih v fun k hk => absurd k.2 (by omega)
      exact ⟨c, fun i hi => hc i (by omega), h⟩

/-- The position is unique. -/
theorem HasPosition.unique [Nontrivial K] {T : Module.End K (Fin m → K)} {w w' : Perm (Fin m)}
    (h : HasPosition T w) (h' : HasPosition T w') : w = w' := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨f', hf'⟩ := h'
  have key : ∀ j, w⁻¹ (w' j) ≤ j := by
    intro j
    obtain ⟨c, hc, hs⟩ := exists_sum_eq (fun j => ⟨(hf j).1, (hf j).2.1⟩) (j + 1) (f' j)
      fun k hk => (hf' j).1 k (Fin.lt_def.mpr (by omega))
    have hT : ∀ k, T (f' j) k = ∑ i, c i * T (f i) k := fun k => by
      rw [hs, map_sum, Finset.sum_apply]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul]
    have hS : {i | c i ≠ 0}.Nonempty := by
      by_contra hS
      have h0 : ∀ i, c i = 0 := fun i => by
        by_contra hi
        exact hS ⟨i, hi⟩
      have := (hf' j).2.2.2.ne_zero
      rw [hT] at this
      exact this (Finset.sum_eq_zero fun i _ => by rw [h0, zero_mul])
    obtain ⟨i, hci, hmax⟩ := Set.exists_max_image {i | c i ≠ 0} w (Set.toFinite _) hS
    rw [Set.mem_setOf_eq] at hci
    have hlead : T (f' j) (w i) = c i * T (f i) (w i) := by
      rw [hT, Finset.sum_eq_single i _ fun h => absurd (Finset.mem_univ _) h]
      intro i' _ hne
      by_cases h0 : c i' = 0
      · rw [h0, zero_mul]
      · have := hmax i' h0
        rw [(hf i').2.2.1 (w i) (lt_of_le_of_ne this fun h => hne (w.injective h)), mul_zero]
    have h1 : w i ≤ w' j := by
      by_contra hlt
      rw [(hf' j).2.2.1 _ (not_le.mp hlt)] at hlead
      exact hci ((hf i).2.2.2.mul_left_eq_zero.mp hlead.symm)
    have h2 : w' j ≤ w i := by
      by_contra hlt
      refine (hf' j).2.2.2.ne_zero ?_
      rw [hT]
      refine Finset.sum_eq_zero fun i' _ => ?_
      by_cases h0 : c i' = 0
      · rw [h0, zero_mul]
      · have := hmax i' h0
        rw [(hf i').2.2.1 _ (this.trans_lt (not_le.mp hlt)), mul_zero]
    rw [show w' j = w i from le_antisymm h2 h1, Perm.inv_def, Equiv.symm_apply_apply]
    by_contra hlt
    exact hci (hc i (Fin.lt_def.mp (not_le.mp hlt)))
  have h1 : ∀ n (j : Fin m), (j : ℕ) = n → w⁻¹ (w' j) = j := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro j hj
      by_contra hne
      have hlt := lt_of_le_of_ne (key j) hne
      have := ih _ (hj ▸ Fin.lt_def.mp hlt) (w⁻¹ (w' j)) rfl
      exact hne (w'.injective ((w⁻¹).injective this))
  exact Equiv.ext fun j => by
    have := congrArg w (h1 j j rfl)
    rwa [Perm.inv_def, Equiv.apply_symm_apply, eq_comm] at this

/-- If `T v` vanishes above the coordinate `q`, the `f i` with `w i > q` do not occur in `v`. -/
theorem coeff_eq_zero {T : Module.End K (Fin m → K)} {w : Perm (Fin m)} {f : Fin m → Fin m → K}
    (hf : ∀ j, (∀ k, w j < k → T (f j) k = 0) ∧ IsUnit (T (f j) (w j))) {v c : Fin m → K}
    (hv : v = ∑ i, c i • f i) {q : Fin m} (h0 : ∀ k, q < k → T v k = 0) :
    ∀ i, q < w i → c i = 0 := by
  by_contra hne
  push_neg at hne
  obtain ⟨j, hj⟩ := hne
  obtain ⟨j', ⟨hj1, hj2⟩, hmax⟩ := Set.exists_max_image {j | q < w j ∧ c j ≠ 0} w
    (Set.toFinite _) ⟨j, hj⟩
  have h1 := h0 _ hj1
  rw [hv, map_sum, Finset.sum_apply,
    Finset.sum_eq_single j' _ fun h => absurd (Finset.mem_univ _) h, map_smul, Pi.smul_apply,
    smul_eq_mul] at h1
  · exact hj2 ((hf j').2.mul_left_eq_zero.mp h1)
  · intro k _ hk
    rw [map_smul, Pi.smul_apply, smul_eq_mul]
    by_cases hck : c k = 0
    · rw [hck, zero_mul]
    · rw [(hf k).1, mul_zero]
      by_cases hki : q < w k
      · exact lt_of_le_of_ne (hmax k ⟨hki, hck⟩) fun h => hk (w.injective h)
      · exact (not_lt.mp hki).trans_lt hj1

/-- For `v` in `F_j`, the last nonzero coordinate of `T v` is not `q` if `j < w⁻¹ q`. -/
theorem HasPosition.apply_eq_zero {T : Module.End K (Fin m → K)} {w : Perm (Fin m)}
    (h : HasPosition T w) {v : Fin m → K} {j q : Fin m} (hv : ∀ k, j < k → v k = 0)
    (hq : j < w⁻¹ q) (h0 : ∀ k, q < k → T v k = 0) : T v q = 0 := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨c, hc, hs⟩ := exists_sum_eq (fun j => ⟨(hf j).1, (hf j).2.1⟩) (j + 1) v
    fun k hk => hv k (Fin.lt_def.mpr (by omega))
  have h1 := coeff_eq_zero (fun j => (hf j).2.2) hs h0
  rw [hs, map_sum, Finset.sum_apply]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [map_smul, Pi.smul_apply, smul_eq_mul]
  rcases lt_trichotomy q (w i) with h | h | h
  · rw [h1 i h, zero_mul]
  · rw [h, Perm.inv_def, Equiv.symm_apply_apply] at hq
    rw [hc i (Fin.lt_def.mp hq), zero_mul]
  · rw [(hf i).2.2.1 q h, mul_zero]

/-- For `v` in `F_j` with invertible last coordinate, if `T v` vanishes above the coordinate `w j`,
then its coordinate `w j` is invertible. -/
theorem HasPosition.isUnit_apply {T : Module.End K (Fin m → K)} {w : Perm (Fin m)}
    (h : HasPosition T w) {v : Fin m → K} {j : Fin m} (hv : ∀ k, j < k → v k = 0)
    (hj : IsUnit (v j)) (h0 : ∀ k, w j < k → T v k = 0) : IsUnit (T v (w j)) := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨c, hc, hs⟩ := exists_sum_eq (fun j => ⟨(hf j).1, (hf j).2.1⟩) (j + 1) v
    fun k hk => hv k (Fin.lt_def.mpr (by omega))
  have h1 := coeff_eq_zero (fun j => (hf j).2.2) hs h0
  have h2 : v j = c j * f j j := by
    conv_lhs => rw [hs, Finset.sum_apply]
    refine Finset.sum_eq_single j (fun k _ hk => ?_) fun h => absurd (Finset.mem_univ _) h
    rw [Pi.smul_apply, smul_eq_mul]
    rcases lt_or_gt_of_ne hk with h | h
    · rw [(hf k).1 j h, mul_zero]
    · rw [hc k (Fin.lt_def.mp h), zero_mul]
  have h3 : T v (w j) = c j * T (f j) (w j) := by
    conv_lhs => rw [hs, map_sum, Finset.sum_apply]
    refine (Finset.sum_eq_single j (fun k _ hk => ?_) fun h => absurd (Finset.mem_univ _) h).trans
      (by rw [map_smul, Pi.smul_apply, smul_eq_mul])
    rw [map_smul, Pi.smul_apply, smul_eq_mul]
    rcases lt_or_gt_of_ne (fun h => hk (w.injective h)) with h | h
    · rw [(hf k).2.2.1 _ h, mul_zero]
    · rw [h1 k h, zero_mul]
  rw [h3]
  rw [h2] at hj
  exact (isUnit_of_mul_isUnit_left hj).mul (hf j).2.2.2

/-! ## The operators on the extended path -/

/-- The vectors `x₀, …, x_{m-1}` in the path `x_{-1}, x₀, …, x_{m-1}` of standard basis vectors. -/
def stdPath (K : Type*) [CommRing K] (m : ℕ) (i : Fin m) : Fin (m + 1) → K := Pi.single i.succ 1

theorem isPath_stdPath : IsPath (pathForm K (m + 1)) (stdPath K m) where
  next i j hij := (isPath_single (m + 1)).next i.succ j.succ (by simpa using hij)
  far i j hij := (isPath_single (m + 1)).far i.succ j.succ (by simpa using hij)

/-- `uᵢ(a)` on the extended path. -/
def stdExp (K : Type*) [CommRing K] (m : ℕ) (i : Fin m) (a : K) : Module.End K (Fin (m + 1) → K) :=
  expGen (pathForm_isAlt (m + 1)) (stdPath K m) i a

theorem pathForm_stdPath (i : Fin m) (v : Fin (m + 1) → K) :
    pathForm K (m + 1) (stdPath K m i) v = pad v (i + 2) - v i.castSucc := by
  rw [← (pathForm_isAlt (m + 1)).neg_eq, stdPath, pathForm_single, if_neg (by simp)]
  have : pad v (i : ℕ) = v i.castSucc := by
    simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, dif_pos (Nat.lt_succ_of_lt i.2)]; rfl
  simp only [Fin.val_succ, Nat.add_sub_cancel, this]
  ring

theorem stdExp_apply (i : Fin m) (a : K) (v : Fin (m + 1) → K) :
    stdExp K m i a v = v + (a * (-1) ^ (i : ℕ) * (pad v (i + 2) - v i.castSucc)) •
      (Pi.single i.succ 1 : Fin (m + 1) → K) := by
  rw [stdExp, expGen_eq]
  simp only [gen, LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply, ExpBraid.trans_apply,
    pathForm_stdPath, smul_smul]
  rfl

theorem stdExp_apply_of_ne (i : Fin m) (a : K) (v : Fin (m + 1) → K) {k : Fin (m + 1)}
    (hk : k ≠ i.succ) : stdExp K m i a v k = v k := by
  rw [stdExp_apply, Pi.add_apply, Pi.smul_apply, Pi.single_eq_of_ne hk, smul_zero, add_zero]

theorem stdExp_apply_succ (i : Fin m) (a : K) (v : Fin (m + 1) → K) :
    stdExp K m i a v i.succ
      = v i.succ + a * (-1) ^ (i : ℕ) * (pad v (i + 2) - v i.castSucc) := by
  rw [stdExp_apply, Pi.add_apply, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]

/-- Multiplication by `uᵢ(a)`, with `a` invertible, takes position `w` to position `sᵢ w` when
`w` has an ascent at `i`. -/
theorem HasPosition.stdExp_mul {T : Module.End K (Fin (m + 1) → K)} {w : Perm (Fin (m + 1))}
    (h : HasPosition T w) {i : Fin m} (hi : Ascent w i) {a : K} (ha : IsUnit a) :
    HasPosition (stdExp K m i a * T) (adj i * w) := by
  obtain ⟨f, hf⟩ := h
  set j₀ := w⁻¹ i.castSucc with hj₀
  set j₁ := w⁻¹ i.succ with hj₁
  have e₀ : w j₀ = i.castSucc := Equiv.apply_symm_apply _ _
  have e₁ : w j₁ = i.succ := Equiv.apply_symm_apply _ _
  have hlt : j₀ < j₁ := hi
  have hs : IsUnit (a * (-1) ^ (i : ℕ) : K) := ha.mul ((isUnit_one.neg).pow _)
  have hpad : ∀ v : Fin (m + 1) → K, (∀ k, i.succ < k → v k = 0) → pad v (i + 2) = 0 := by
    intro v hv
    by_cases hm : (i : ℕ) + 2 < m + 1
    · simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, dif_pos hm]
      exact hv _ (Fin.lt_def.mpr (by simp))
    · exact pad_of_le v (not_lt.mp hm)
  have hcs := Fin.castSucc_lt_succ (i := i)
  -- `T (f j₀)` has last coordinate `i`, `T (f j₁)` has last coordinate `i + 1`
  obtain ⟨p1, p2, p3, p4⟩ := hf j₀
  obtain ⟨q1, q2, q3, q4⟩ := hf j₁
  rw [e₀] at p3 p4
  rw [e₁] at q3 q4
  obtain ⟨c, hc⟩ := p4.exists_right_inv
  obtain ⟨s, hs'⟩ := hs.exists_right_inv
  -- the combination of `f j₁` and `f j₀` whose image loses the coordinate `i + 1`
  let r : K := (T (f j₁) i.castSucc - s * T (f j₁) i.succ) * c
  let g : Fin (m + 1) → K := f j₁ - r • f j₀
  have hTg : ∀ k, T g k = T (f j₁) k - r * T (f j₀) k := fun k => by
    simp only [g, map_sub, map_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  have hg0 : T g i.castSucc = s * T (f j₁) i.succ := by
    rw [hTg]; simp only [r]
    linear_combination (-(T (f j₁) i.castSucc - s * T (f j₁) i.succ)) * hc
  have hg1 : T g i.succ = T (f j₁) i.succ := by rw [hTg, p3 _ hcs, mul_zero, sub_zero]
  have hg2 : ∀ k, i.succ < k → T g k = 0 := fun k hk => by
    rw [hTg, q3 k hk, p3 k (hcs.trans hk), mul_zero, sub_zero]
  refine ⟨fun j => if j = j₁ then g else f j, fun j => ?_⟩
  by_cases hj : j = j₁
  · subst hj
    simp only [if_true, Module.End.mul_apply, Perm.mul_apply, e₁, adj_succ]
    refine ⟨fun k hk => ?_, ?_, fun k hk => ?_, ?_⟩
    · simp only [g, Pi.sub_apply, Pi.smul_apply, q1 k hk, p1 k (hlt.trans hk), smul_zero, sub_zero]
    · simp only [g, Pi.sub_apply, Pi.smul_apply, p1 _ hlt, smul_zero, sub_zero]; exact q2
    · by_cases hk' : k = i.succ
      · subst hk'
        rw [stdExp_apply_succ, hpad _ hg2, hg0, hg1]
        linear_combination (-T (f j₁) i.succ) * hs'
      · rw [stdExp_apply_of_ne _ _ _ hk']
        refine hg2 k (lt_of_le_of_ne ?_ (Ne.symm hk'))
        exact Fin.le_def.mpr (by have := Fin.lt_def.mp hk; simp at this ⊢; omega)
    · rw [stdExp_apply_of_ne _ _ _ hcs.ne, hg0]
      exact (isUnit_iff_exists_inv'.mpr ⟨_, hs'⟩).mul q4
  · simp only [if_neg hj]
    obtain ⟨h1, h2, h3, h4⟩ := hf j
    refine ⟨h1, h2, ?_⟩
    simp only [Module.End.mul_apply, Perm.mul_apply]
    by_cases hj' : j = j₀
    · subst hj'
      rw [e₀, adj_castSucc]
      constructor
      · intro k hk
        rw [stdExp_apply_of_ne _ _ _ hk.ne', p3 k (hcs.trans hk)]
      · rw [stdExp_apply_succ, p3 _ hcs, hpad _ fun k hk => p3 k (hcs.trans hk), zero_add, zero_sub]
        exact hs.mul p4.neg
    · have n0 : w j ≠ i.castSucc := fun h => hj' (by rw [hj₀, ← h, Perm.inv_def, Equiv.symm_apply_apply])
      have n1 : w j ≠ i.succ := fun h => hj (by rw [hj₁, ← h, Perm.inv_def, Equiv.symm_apply_apply])
      rw [adj_of_ne _ _ (fun h => n0 (Fin.ext h)) fun h => n1 (Fin.ext h)]
      refine ⟨fun k hk => ?_, by rwa [stdExp_apply_of_ne _ _ _ n1]⟩
      by_cases hk' : k = i.succ
      · subst hk'
        have hlt' : w j < i.castSucc := lt_of_le_of_ne (Fin.le_def.mpr (by
          have := Fin.lt_def.mp hk; simp at this ⊢; omega)) n0
        rw [stdExp_apply_succ, h3 _ hk, h3 _ hlt', hpad _ fun k hk' => h3 k (hk.trans hk')]
        ring
      · rw [stdExp_apply_of_ne _ _ _ hk']; exact h3 k hk

/-- The first parameter from the product: if `v` is in `F_j` with `w j = i` and invertible last
coordinate, and `uᵢ(a) G v` vanishes above the coordinate `i + 1`, then its coordinate `i` is
invertible and its coordinate `i + 1` is `∓ a` times the coordinate `i`. -/
theorem HasPosition.param_eq {G : Module.End K (Fin (m + 1) → K)} {w : Perm (Fin (m + 1))}
    (hG : HasPosition G w) {i : Fin m} (hi : Ascent w i) (a : K) {v : Fin (m + 1) → K}
    (hv : ∀ k, w⁻¹ i.castSucc < k → v k = 0) (hv1 : IsUnit (v (w⁻¹ i.castSucc)))
    (h0 : ∀ k, i.succ < k → stdExp K m i a (G v) k = 0) :
    IsUnit (stdExp K m i a (G v) i.castSucc) ∧ stdExp K m i a (G v) i.succ
      = -(a * (-1) ^ (i : ℕ) * stdExp K m i a (G v) i.castSucc) := by
  have hcs := Fin.castSucc_lt_succ (i := i)
  have e₀ : w (w⁻¹ i.castSucc) = i.castSucc := Equiv.apply_symm_apply _ _
  have h1 : ∀ k, i.succ < k → G v k = 0 := fun k hk => by
    rw [← h0 k hk, stdExp_apply_of_ne _ _ _ hk.ne']
  have h2 : G v i.succ = 0 := hG.apply_eq_zero hv hi h1
  have h3 := hG.isUnit_apply hv hv1 fun k hk => by
    rw [e₀] at hk
    rcases (Fin.le_def.mpr (by have := Fin.lt_def.mp hk; simp at this ⊢; omega) :
      i.succ ≤ k).eq_or_lt with h | h
    · rw [← h, h2]
    · exact h1 k h
  rw [e₀] at h3
  have hpad : pad (G v) (i + 2) = 0 := by
    by_cases hm : (i : ℕ) + 2 < m + 1
    · simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, dif_pos hm]
      exact h1 _ (Fin.lt_def.mpr (by simp))
    · exact pad_of_le _ (not_lt.mp hm)
  rw [stdExp_apply_of_ne _ _ _ hcs.ne, stdExp_apply_succ, h2, hpad]
  exact ⟨h3, by ring⟩

/-- `uᵢ(d) G` and `G` cannot have the same position unless `d = 0`. -/
theorem HasPosition.eq_zero {G : Module.End K (Fin (m + 1) → K)} {w : Perm (Fin (m + 1))}
    (hG : HasPosition G w) {i : Fin m} (hi : Ascent w i) {d : K}
    (h : HasPosition (stdExp K m i d * G) w) : d = 0 := by
  obtain ⟨f, hf⟩ := hG
  have e₀ : w (w⁻¹ i.castSucc) = i.castSucc := Equiv.apply_symm_apply _ _
  obtain ⟨p1, p2, p3, -⟩ := hf (w⁻¹ i.castSucc)
  rw [e₀] at p3
  have h0 : ∀ k, i.succ < k → stdExp K m i d (G (f (w⁻¹ i.castSucc))) k = 0 := fun k hk => by
    rw [stdExp_apply_of_ne _ _ _ hk.ne', p3 k ((Fin.castSucc_lt_succ (i := i)).trans hk)]
  obtain ⟨h1, h2⟩ := HasPosition.param_eq ⟨f, hf⟩ hi d p1 p2 h0
  rw [show stdExp K m i d (G (f (w⁻¹ i.castSucc))) i.succ = 0 from h.apply_eq_zero p1 hi h0,
    eq_comm, neg_eq_zero, h1.mul_left_eq_zero, ((isUnit_one.neg).pow _).mul_left_eq_zero] at h2
  exact h2

theorem IsReduced.hasPosition {l : List (Fin m)} {w} (h : IsReduced l w) :
    ∀ a : Fin l.length → K, (∀ k, IsUnit (a k)) → HasPosition (evalWord (stdExp K m) l a) w := by
  induction h with
  | nil => exact fun _ _ => hasPosition_one
  | cons _ hi ih => exact fun a ha => (ih _ fun k => ha _).stdExp_mul hi (ha _)

/-! ## Any path -/

section Path

variable {V : Type*} [AddCommGroup V] [Module K V] {ω : LinearMap.BilinForm K V} {x : Fin m → V}

/-- A vector that continues the path to the left: `ω(y, x₀) = 1` and `ω(y, xᵢ) = 0` for `i > 0`. -/
def IsLeftEnd (ω : LinearMap.BilinForm K V) (x : Fin m → V) (y : V) : Prop :=
  ∀ i, ω y (x i) = if (i : ℕ) = 0 then 1 else 0

/-- The linear map that takes the extended standard path to `y, x₀, …, x_{m-1}`. -/
def fromStd (x : Fin m → V) (y : V) : (Fin (m + 1) → K) →ₗ[K] V :=
  Fintype.linearCombination K (Fin.cons y x : Fin (m + 1) → V)

theorem fromStd_apply (y : V) (v : Fin (m + 1) → K) :
    fromStd x y v = v 0 • y + ∑ i, v i.succ • x i := by
  rw [fromStd, Fintype.linearCombination_apply, Fin.sum_univ_succ]; rfl

theorem form_fromStd (hω : ω.IsAlt) (hx : IsPath ω x) {y : V} (hy : IsLeftEnd ω x y) (i : Fin m)
    (v : Fin (m + 1) → K) : ω (x i) (fromStd x y v) = pathForm K (m + 1) (stdPath K m i) v := by
  have h : (ω (x i)).comp (fromStd x y) = pathForm K (m + 1) (stdPath K m i) := by
    refine LinearMap.pi_ext' fun j => LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, LinearMap.single_apply]
    have hxx : fromStd x y (Pi.single j (1 : K)) = (Fin.cons y x : Fin (m + 1) → V) j := by
      rw [fromStd, Fintype.linearCombination_apply_single, one_smul]
    rw [hxx, ← hω.neg_eq, ← (pathForm_isAlt (k := K) (m + 1)).neg_eq _ (stdPath K m i)]
    congr 1
    refine Fin.cases ?_ (fun j => ?_) j
    · rw [Fin.cons_zero, hy i]
      split_ifs with h0
      · exact ((isPath_single (k := K) (m + 1)).next 0 i.succ (by simp [h0])).symm
      · exact ((isPath_single (k := K) (m + 1)).far 0 i.succ (by simp; omega)).symm
    · rw [Fin.cons_succ]
      have hs := isPath_stdPath (K := K) (m := m)
      change _ = pathForm K (m + 1) (stdPath K m j) (stdPath K m i)
      rcases lt_trichotomy (i : ℕ) j with h | h | h
      · rw [← hω.neg_eq, ← (pathForm_isAlt (k := K) (m + 1)).neg_eq _ (stdPath K m j)]
        congr 1
        rcases (Nat.succ_le_of_lt h).eq_or_lt with h' | h'
        · rw [hx.next i j h', hs.next i j h']
        · rw [hx.far i j h', hs.far i j h']
      · obtain rfl := Fin.ext h
        rw [hω, pathForm_isAlt]
      · rcases (Nat.succ_le_of_lt h).eq_or_lt with h' | h'
        · rw [hx.next j i h', hs.next j i h']
        · rw [hx.far j i h', hs.far j i h']
  exact LinearMap.congr_fun h v

/-- A path with a left end consists of independent vectors. -/
theorem IsLeftEnd.linearIndependent (hω : ω.IsAlt) (hx : IsPath ω x) {y : V} (hy : IsLeftEnd ω x y) :
    LinearIndependent K x := by
  refine Fintype.linearIndependent_iff.mpr fun c hc => ?_
  let v : Fin (m + 1) → K := Fin.cons 0 c
  have hv : fromStd x y v = 0 := by
    rw [fromStd_apply]; simpa [v] using hc
  have h2 : ∀ i : Fin m, pad v (i + 2) = v i.castSucc := fun i => by
    have h := form_fromStd hω hx hy i v
    rw [hv, map_zero, pathForm_stdPath] at h
    exact (sub_eq_zero.mp h.symm)
  have key : ∀ k, pad v k = 0 ∧ pad v (k + 1) = 0 := by
    intro k
    induction k with
    | zero =>
      refine ⟨by simp [pad, v], ?_⟩
      by_cases hm : 0 < m
      · have h := congrArg (ω y) hc
        rw [map_sum, map_zero, Finset.sum_eq_single ⟨0, hm⟩] at h
        · rw [map_smul, hy, if_pos rfl, smul_eq_mul, mul_one] at h
          simp only [pad, LinearMap.coe_mk, AddHom.coe_mk]
          rw [dif_pos (by omega)]
          exact h
        · intro i _ hi
          rw [map_smul, hy, if_neg fun h => hi (Fin.ext h), smul_zero]
        · exact fun h => absurd (Finset.mem_univ _) h
      · exact pad_of_le _ (by omega)
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      by_cases hk : k < m
      · rw [h2 ⟨k, hk⟩, ← ih.1]
        simp only [pad, LinearMap.coe_mk, AddHom.coe_mk]
        rw [dif_pos (by omega)]; rfl
      · exact pad_of_le _ (by omega)
  intro i
  have h := (key (i + 1)).1
  simp only [pad, LinearMap.coe_mk, AddHom.coe_mk] at h
  rw [dif_pos (Nat.succ_lt_succ i.2)] at h
  exact h

theorem fromStd_stdPath (y : V) (i : Fin m) : fromStd x y (stdPath K m i) = x i := by
  rw [fromStd, stdPath, Fintype.linearCombination_apply_single, one_smul, Fin.cons_succ]

theorem fromStd_evalWord (hω : ω.IsAlt) (hx : IsPath ω x) {y : V} (hy : IsLeftEnd ω x y)
    (l : List (Fin m)) : ∀ (a : Fin l.length → K) (v : Fin (m + 1) → K),
      fromStd x y (evalWord (stdExp K m) l a v) = evalWord (expGen hω x) l a (fromStd x y v) := by
  induction l with
  | nil => exact fun _ _ => rfl
  | cons i l ih =>
    intro a v
    rw [evalWord, evalWord, Module.End.mul_apply, Module.End.mul_apply, ← ih]
    simp only [stdExp, expGen_eq, gen, LinearMap.add_apply, Module.End.one_apply,
      LinearMap.smul_apply, ExpBraid.trans_apply, map_add, map_smul, fromStd_stdPath,
      form_fromStd hω hx hy]

/-- The first coordinate is fixed. -/
theorem evalWord_stdExp_zero (l : List (Fin m)) : ∀ (a : Fin l.length → K) (v : Fin (m + 1) → K),
    evalWord (stdExp K m) l a v 0 = v 0 := by
  induction l with
  | nil => exact fun _ _ => rfl
  | cons i l ih =>
    intro a v
    rw [evalWord, Module.End.mul_apply, stdExp_apply_of_ne _ _ _ (Fin.succ_ne_zero i).symm, ih]

/-- Products in the group of `ω` agree only if the products on the extended path agree. -/
theorem evalWord_stdExp_eq (hω : ω.IsAlt) (hx : IsPath ω x) {y : V}
    (hy : IsLeftEnd ω x y) {l l' : List (Fin m)} {a : Fin l.length → K} {a' : Fin l'.length → K}
    (h : evalWord (expGen hω x) l a = evalWord (expGen hω x) l' a') :
    evalWord (stdExp K m) l a = evalWord (stdExp K m) l' a' := by
  refine LinearMap.ext fun v => ?_
  have h1 : fromStd x y (evalWord (stdExp K m) l a v - evalWord (stdExp K m) l' a' v) = 0 := by
    rw [map_sub, fromStd_evalWord hω hx hy, fromStd_evalWord hω hx hy, h, sub_self]
  rw [fromStd_apply, Pi.sub_apply, evalWord_stdExp_zero, evalWord_stdExp_zero, sub_self, zero_smul,
    zero_add] at h1
  have h2 := Fintype.linearIndependent_iff.mp (hy.linearIndependent hω hx) _ h1
  funext k
  refine Fin.cases ?_ (fun k => ?_) k
  · rw [evalWord_stdExp_zero, evalWord_stdExp_zero]
  · exact sub_eq_zero.mp (h2 k)

omit [CommRing K] in
theorem fin_cons_eta (l : List (Fin m)) (i : Fin m) {a a' : Fin (i :: l).length → K}
    (h0 : a ⟨0, Nat.succ_pos _⟩ = a' ⟨0, Nat.succ_pos _⟩)
    (h1 : (fun k : Fin l.length => a k.succ) = fun k => a' k.succ) : a = a' :=
  funext fun k => Fin.cases h0 (fun k => congrFun h1 k) k

theorem expGen_neg_mul (hω : ω.IsAlt) (hx : IsPath ω x) (i : Fin m) (a : K) (g : Module.End K V) :
    expGen hω x i (-a) * (expGen hω x i a * g) = g := by
  rw [← mul_assoc, (symplectic_theorem_4_1 hω hx).1, neg_add_cancel, expGen_eq, zero_smul, add_zero,
    one_mul]

/-! ### Invertible parameters, on the extended path -/

theorem stdExp_neg_mul (i : Fin m) (a : K) (g : Module.End K (Fin (m + 1) → K)) :
    stdExp K m i (-a) * (stdExp K m i a * g) = g := expGen_neg_mul _ isPath_stdPath i a g

theorem evalWord_stdExp_injective {l : List (Fin m)} {w} (hl : IsReduced l w) :
    ∀ {a a' : Fin l.length → K}, (∀ k, IsUnit (a k)) → (∀ k, IsUnit (a' k)) →
      evalWord (stdExp K m) l a = evalWord (stdExp K m) l a' → a = a' := by
  induction hl with
  | nil => exact fun _ _ _ => funext fun k => k.elim0
  | @cons i l w hl hi ih =>
    intro a a' ha ha' h
    simp only [evalWord] at h
    have hG := hl.hasPosition (fun k => a k.succ) fun k => ha _
    have hG' := hl.hasPosition (fun k => a' k.succ) fun k => ha' _
    have h1 := congrArg (stdExp K m i (-(a' ⟨0, Nat.succ_pos _⟩)) * ·) h
    simp only [stdExp_neg_mul] at h1
    rw [← mul_assoc] at h1
    have hadd : ∀ b c : K, stdExp K m i b * stdExp K m i c = stdExp K m i (b + c) :=
      (symplectic_theorem_4_1 _ isPath_stdPath).1 i
    rw [hadd] at h1
    have h0 := hG.eq_zero hi (h1 ▸ hG')
    refine fin_cons_eta l i (by linear_combination h0) (ih (fun k => ha _) (fun k => ha' _) ?_)
    rw [← h1, h0, stdExp, expGen_eq, zero_smul, add_zero, one_mul]

/-- Extension of scalars. -/
theorem map_evalWord_stdExp {L : Type*} [CommRing L] (ρ : K →+* L) (l : List (Fin m)) :
    ∀ (a : Fin l.length → K) (v : Fin (m + 1) → K),
      ρ ∘ evalWord (stdExp K m) l a v = evalWord (stdExp L m) l (ρ ∘ a) (ρ ∘ v) := by
  induction l with
  | nil => exact fun _ _ => rfl
  | cons i l ih =>
    intro a v
    have h1 := ih (fun k => a k.succ) v
    funext k
    rw [evalWord, evalWord, Module.End.mul_apply, Module.End.mul_apply, Function.comp_apply]
    change _ = stdExp L m i _ (evalWord (stdExp L m) l (ρ ∘ fun k => a k.succ) (ρ ∘ v)) k
    rw [← h1]
    generalize evalWord (stdExp K m) l (fun k => a k.succ) v = u
    by_cases hk : k = i.succ
    · subst hk
      have hp : pad (ρ ∘ u) (i + 2) = ρ (pad u (i + 2)) := by
        by_cases hm : (i : ℕ) + 2 < m + 1 <;> simp [pad, hm]
      rw [stdExp_apply_succ, stdExp_apply_succ, hp]
      simp only [map_add, map_mul, map_sub, map_pow, map_neg, map_one, Function.comp_apply]
    · rw [stdExp_apply_of_ne _ _ _ hk, stdExp_apply_of_ne _ _ _ hk]; rfl

theorem map_evalWord_eq {L : Type*} [CommRing L] (ρ : K →+* L) {l l' : List (Fin m)}
    {a : Fin l.length → K} {a' : Fin l'.length → K}
    (h : evalWord (stdExp K m) l a = evalWord (stdExp K m) l' a') :
    evalWord (stdExp L m) l (ρ ∘ a) = evalWord (stdExp L m) l' (ρ ∘ a') := by
  refine LinearMap.pi_ext' fun j => LinearMap.ext_ring ?_
  have h1 : (Pi.single j 1 : Fin (m + 1) → L) = ρ ∘ Pi.single j 1 := by
    funext k
    by_cases hk : k = j
    · subst hk; simp
    · simp [hk]
  simp only [LinearMap.comp_apply, LinearMap.single_apply]
  rw [h1, ← map_evalWord_stdExp, ← map_evalWord_stdExp, h]

/-! ### Parameters that are not zero divisors -/

/-- **The cells are disjoint**, over every commutative ring: products over reduced words of `w` and
`w'`, with parameters that are not zero divisors, agree only if `w = w'`. -/
theorem eq_of_evalWord_eq [Nontrivial K] (hω : ω.IsAlt) (hx : IsPath ω x)
    {y : V} (hy : IsLeftEnd ω x y) {l l' : List (Fin m)} {w w'}
    (hl : IsReduced l w) (hl' : IsReduced l' w') {a : Fin l.length → K} {a' : Fin l'.length → K}
    (ha : ∀ k, a k ∈ K⁰) (ha' : ∀ k, a' k ∈ K⁰)
    (h : evalWord (expGen hω x) l a = evalWord (expGen hω x) l' a') : w = w' := by
  have h1 := map_evalWord_eq (algebraMap K (FractionRing K)) (evalWord_stdExp_eq hω hx hy h)
  haveI : Nontrivial (FractionRing K) :=
    (IsLocalization.injective (FractionRing K) (M := K⁰) le_rfl).nontrivial
  have h2 := hl.hasPosition (algebraMap K (FractionRing K) ∘ a)
    fun k => IsLocalization.map_units _ ⟨a k, ha k⟩
  have h3 := hl'.hasPosition (algebraMap K (FractionRing K) ∘ a')
    fun k => IsLocalization.map_units _ ⟨a' k, ha' k⟩
  exact (h1 ▸ h2).unique h3

/-- **The parameters are determined by the product**, over every commutative ring, for parameters
that are not zero divisors. -/
theorem evalWord_injective (hω : ω.IsAlt) (hx : IsPath ω x) {y : V}
    (hy : IsLeftEnd ω x y) {l : List (Fin m)} {w} (hl : IsReduced l w) {a a' : Fin l.length → K}
    (ha : ∀ k, a k ∈ K⁰) (ha' : ∀ k, a' k ∈ K⁰)
    (h : evalWord (expGen hω x) l a = evalWord (expGen hω x) l a') : a = a' := by
  have h1 := map_evalWord_eq (algebraMap K (FractionRing K)) (evalWord_stdExp_eq hω hx hy h)
  have h2 := evalWord_stdExp_injective hl (fun k => IsLocalization.map_units _ ⟨a k, ha k⟩)
    (fun k => IsLocalization.map_units _ ⟨a' k, ha' k⟩) h1
  exact funext fun k => IsLocalization.injective (FractionRing K) le_rfl (congrFun h2 k)

end Path

/-! ## Proposition 4.2 -/

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]
variable {V : Type*} [AddCommGroup V] [Module K V] {ω : LinearMap.BilinForm K V} {x : Fin m → V}

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem braidRelations_expGen (hω : ω.IsAlt) (hx : IsPath ω x) : BraidRelations (expGen hω x) where
  zero i := by rw [expGen_eq, zero_smul, add_zero]
  add := (symplectic_theorem_4_1 hω hx).1
  far := (symplectic_theorem_4_1 hω hx).2.1
  braid := (symplectic_theorem_4_1 hω hx).2.2

/-- The set `E(w)`: the products of positive parameters over the reduced words of `w`. -/
def cell (hω : ω.IsAlt) (x : Fin m → V) (w : Perm (Fin (m + 1))) : Set (Module.End K V) :=
  {g | ∃ l, IsReduced l w ∧ ∃ a : Fin l.length → K, (∀ k, 0 < a k) ∧ evalWord (expGen hω x) l a = g}

/-- **Lam–Pylyavskyy, Proposition 4.2**, without the topology, which is in
`QOU.Transcendental.MathlibExt.ElectricalCellHomeo`. For a path of `m` vectors with a left end over an
ordered commutative ring:
1. the sets `E(w)` are disjoint;
2. every `ψ_l` is injective on positive parameters;
3. if positive elements are invertible, `E(w)` is the image of `ψ_l` for every reduced word `l` of
   `w`, and the sets `E(w)` cover the nonnegative part of the group.

The hypothesis in 3 is needed: the relation `uᵢ(a) uⱼ(b) uᵢ(c) = uⱼ(b c / S) uᵢ(S) uⱼ(a b / S)`,
`S = a + c + a b c`, divides by `S`.
Ref: [lam-pylyavskyy2015] Proposition 4.2. -/
theorem proposition_4_2 (hω : ω.IsAlt) (hx : IsPath ω x) {y : V}
    (hy : IsLeftEnd ω x y) :
    (∀ w w', w ≠ w' → Disjoint (cell hω x w) (cell hω x w')) ∧
    (∀ l w, IsReduced l w → Set.InjOn (evalWord (expGen hω x) l) {a | ∀ k, 0 < a k}) ∧
    ((∀ a : K, 0 < a → IsUnit a) →
      (∀ l w, IsReduced l w →
        cell hω x w = (evalWord (expGen hω x) l) '' {a | ∀ k, 0 < a k}) ∧
      ⋃ w, cell hω x w = nonnegPart (expGen hω x)) := by
  have hu := braidRelations_expGen hω hx
  have h0 : ∀ {a : K}, 0 < a → a ∈ K⁰ := fun h => mem_nonZeroDivisors_of_ne_zero h.ne'
  refine ⟨fun w w' hne => ?_, fun l w hl a ha a' ha' h => ?_, fun hK => ⟨fun l w hl => ?_, ?_⟩⟩
  · refine Set.disjoint_left.mpr ?_
    rintro _ ⟨l, hl, a, ha, rfl⟩ ⟨l', hl', a', ha', h⟩
    exact hne (eq_of_evalWord_eq hω hx hy hl hl' (fun k => h0 (ha k)) (fun k => h0 (ha' k))
      h.symm)
  · exact evalWord_injective hω hx hy hl (fun k => h0 (ha k)) (fun k => h0 (ha' k)) h
  · ext g
    constructor
    · rintro ⟨l', hl', h⟩
      exact (mem_cell_iff hu hK hl).mp ((mem_cell_iff hu hK hl').mpr h)
    · exact fun h => ⟨l, hl, h⟩
  · ext g
    rw [Set.mem_iUnion, SetLike.mem_coe, exists_cell hu hK, exists_comm]
    refine exists_congr fun w => ?_
    obtain ⟨l, hl⟩ := exists_isReduced w
    rw [mem_cell_iff hu hK hl]
    constructor
    · rintro ⟨l', hl', h⟩
      exact (mem_cell_iff hu hK hl).mp ((mem_cell_iff hu hK hl').mpr h)
    · exact fun h => ⟨l, hl, h⟩

end Ordered

/-! ## The symplectic group -/

/-- In `k^{2n}` with the form `pathForm`, the standard path has a left end. -/
theorem exists_isLeftEnd (n : ℕ) :
    ∃ y, IsLeftEnd (pathForm K (2 * n)) (fun i => Pi.single i (1 : K)) y := by
  refine ⟨fun j => if (j : ℕ) % 2 = 1 then -1 else 0, fun i => ?_⟩
  have hp : ∀ k, pad (fun j : Fin (2 * n) => if (j : ℕ) % 2 = 1 then (-1 : K) else 0) k
      = if k < 2 * n ∧ k % 2 = 1 then -1 else 0 := fun k => by
    by_cases h : k < 2 * n <;> simp [pad, h]
  have hi := i.2
  rw [pathForm_single, hp, hp]
  split_ifs <;> first | omega | simp

end MathlibExt.Electrical.Cells
