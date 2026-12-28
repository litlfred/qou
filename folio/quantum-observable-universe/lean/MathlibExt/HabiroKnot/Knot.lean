import MathlibExt.HabiroKnot.Lowering

/-!
# Braids whose closure is a knot

If the closure of the braid is a knot, its strands form one cycle. A closed path with an index below `N` then has all its
indices below `N`, because an index below `N` stays below `N` along its strand.

* `cF_restrict`: for the open index `0` the bound `K ≥ N` of the indices does not matter.
* `cF_shift`: for the open index `N` all indices are at least `N`, and the shift by `N` turns `N` into `-N`.
* `even_wr_add`: the exponent sum plus `n` is even, by the sign of the cycle.
* `nF_symm`: **at a root of unity of order `K` the values for `N` and `K - N` agree**.

-- Ref: [habiro2008] Section 6.2, formula (6.5)
-/

namespace MathlibExt.HabiroKnot

open Finset MathlibExt.KashaevJones QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.BraidedStrandAction

variable {R : Type*} [CommRing R] (r : Rˣ)

/-- The strands of the word form one cycle. -/
def OneCycle (n : ℕ) (w : List Cr) : Prop := ∀ i ≤ n, ∀ j ≤ n, ∃ k : ℕ, (prm w ^ k) i = j

theorem exists_step {p : ℕ → Prop} (π : Equiv.Perm ℕ) : ∀ (k : ℕ) (j : ℕ), p j → ¬ p ((π ^ k) j) → ∃ i : ℕ, i < k ∧
    p ((π ^ i) j) ∧ ¬ p ((π ^ (i + 1)) j)
  | 0, _, h, h' => absurd h h'
  | k + 1, j, h, h' => by
    by_cases h1 : p ((π ^ k) j)
    · exact ⟨k, Nat.lt_succ_self k, h1, h'⟩
    · obtain ⟨i, hi, h2⟩ := exists_step π k j h h1
      exact ⟨i, by omega, h2⟩

/-- **A closed path of a knot does not have indices on both sides of `N`.** -/
theorem amp_closed {n N K : ℕ} {w : List Cr} (hw : ∀ c ∈ w, c.1 < n) (h1 : OneCycle n w) {f : ℕ → ℕ} {i j : ℕ}
    (hi : i ≤ n) (hj : j ≤ n) (hfi : f i < N) (hfj : N ≤ f j) : amp r N K w f (dl (n + 1) f) = 0 := by
  have hw' : ∀ c ∈ w, c.1 + 1 < n + 1 := fun c hc => by have := hw c hc; omega
  obtain ⟨k, hk⟩ := h1 i hi j hj
  obtain ⟨t, _, h2, h3⟩ := exists_step (p := fun j => f j < N) (prm w) k i hfi (by rw [hk]; omega)
  refine amp_eq_zero r w f _ ((prm w ^ t) i) h2 fun f' hf' => ?_
  rw [pow_succ', Equiv.Perm.mul_apply] at h3
  have h4 : ∀ t : ℕ, (prm w ^ t) i < n + 1 := fun t => by
    induction t with
    | zero => exact Nat.lt_succ_of_le hi
    | succ t ih => rw [pow_succ', Equiv.Perm.mul_apply]; exact prm_lt w hw' _ ih
  refine if_neg fun h => h3 ?_
  rw [← h _ (prm_lt w hw' _ (h4 t))]; exact hf'

theorem ext_of_lt {n K : ℕ} (d : ℕ) (s : Fin (n + 1) → Fin K) (j : Fin (n + 1)) : ext d s j = s j := by
  rw [ext, dif_pos j.2]

/-- **For the open index `0` the bound of the indices does not matter.** -/
theorem cF_restrict {n N K : ℕ} (hN : 0 < N) (hK : N ≤ K) {w : List Cr} (hw : ∀ c ∈ w, c.1 < n) (h1 : OneCycle n w) :
    cF r N K n w 0 0 = cF r N N n w 0 0 := by
  symm
  refine Fintype.sum_of_injective (fun (s : Fin (n + 1) → Fin N) j => Fin.castLE hK (s j)) (fun s s' h => ?_) _ _ ?_ ?_
  · funext j; exact Fin.castLE_injective hK (congrFun h j)
  · intro s hs
    split_ifs with h0
    swap
    · rfl
    obtain ⟨j, hj⟩ : ∃ j, N ≤ (s j : ℕ) := by
      by_contra h
      push_neg at h
      exact hs ⟨fun j => ⟨s j, h j⟩, funext fun j => Fin.ext rfl⟩
    rw [amp_closed r hw h1 (i := 0) (j := j) (by omega) (by omega) ?_ ?_, mul_zero]
    · rw [show (0 : ℕ) = ((0 : Fin (n + 1)) : ℕ) from rfl, ext_of_lt, h0]; exact hN
    · rw [ext_of_lt]; exact hj
  · intro s
    have h2 : ext 0 (fun j => Fin.castLE hK (s j)) = ext 0 s := funext fun j => by unfold ext; split_ifs <;> rfl
    have h3 : ∀ j, ext 0 s j < N := fun j => by unfold ext; split_ifs; exacts [Fin.is_lt _, hN]
    dsimp only
    rw [h2, amp_restrict r hK w _ _ h3]; rfl

/-- **For the open index `N` the shift by `N` turns `N` into `-N`.** -/
theorem cF_shift {n N M : ℕ} (hM : 0 < M) (hr : ∀ a, 0 < a → a < M + N → IsLeftRegular (num r (a : ℕ)))
    {w : List Cr} (hw : ∀ c ∈ w, c.1 < n) (h1 : OneCycle n w) :
    cF r N (M + N) n w N N = cF r (-N) M n w 0 0 := by
  have hw' : ∀ c ∈ w, c.1 + 1 < n + 1 := fun c hc => by have := hw c hc; omega
  symm
  refine Fintype.sum_of_injective (fun (s : Fin (n + 1) → Fin M) j => ⟨(s j : ℕ) + N, by omega⟩) (fun s s' h => ?_) _ _ ?_ ?_
  · funext j
    have := congrArg Fin.val (congrFun h j)
    dsimp only at this
    exact Fin.ext (by omega)
  · intro s hs
    split_ifs with h0
    swap
    · rfl
    obtain ⟨j, hj⟩ : ∃ j, (s j : ℕ) < N := by
      by_contra h
      push_neg at h
      exact hs ⟨fun j => ⟨(s j : ℕ) - N, by have := h j; omega⟩, funext fun j => Fin.ext (by
        dsimp only; have := h j; omega)⟩
    rw [amp_closed r hw h1 (i := j) (j := 0) (by omega) (by omega) ?_ ?_, mul_zero]
    · rw [ext_of_lt]; exact hj
    · rw [show (0 : ℕ) = ((0 : Fin (n + 1)) : ℕ) from rfl, ext_of_lt, h0]
  · intro s
    set f := ext 0 s with hf
    have h2 : ext N (fun j => (⟨(s j : ℕ) + N, by omega⟩ : Fin (M + N))) = fun j => f j + N := funext fun j => by
      rw [hf]; unfold ext; split_ifs <;> simp
    have h3 : ∀ j, f j < M := fun j => by rw [hf]; unfold ext; split_ifs; exacts [Fin.is_lt _, hM]
    dsimp only
    rw [h2]
    simp only [Nat.add_eq_right]
    split_ifs
    swap
    · rfl
    congr 1
    · refine prod_congr rfl fun j _ => ?_
      congr 1; simp only [wz]; push_cast; ring
    have h4 := amp_shift r N M (n + 1) w hw' f (fun f' => gau r N (n + 1) f * dl (n + 1) (fun j => f j + N) f') (dl (n + 1) f)
      (fun f' j hj hj' => by
        dsimp only
        rw [dl, if_neg fun h => by have := h j hj; omega, mul_zero])
      (fun f' => by
        dsimp only
        unfold dl
        by_cases h : ∀ j < n + 1, f' j = f j
        · rw [if_pos h, if_pos fun j hj => congrArg (· + N) (h j hj), gau, gau]
          exact congrArg (· * 1) (prod_congr rfl fun j hj => by rw [h j (mem_range.1 hj)])
        · rw [if_neg h, if_neg fun h' => h fun j hj => by have := h' j hj; dsimp only at this; omega, mul_zero, mul_zero])
    rw [amp_smul] at h4
    have h5 : IsLeftRegular (gau r N (n + 1) f) := by
      refine prod_induction _ IsLeftRegular (fun _ _ => IsLeftRegular.mul) isRegular_one.left fun j _ => ?_
      refine prod_induction _ IsLeftRegular (fun _ _ => IsLeftRegular.mul) isRegular_one.left fun t ht => ?_
      exact hr _ (by omega) (by have := h3 j; have := mem_range.1 ht; omega)
    exact (h5 h4).symm

theorem cF_indep (ν : ℤ) (K n : ℕ) {w : List Cr} (hw : ∀ c ∈ w, c.1 < n) (d d' : ℕ) {a : ℕ} (ha : a < K) :
    cF r ν K n w d a = cF r ν K n w d' a := by
  have h : ∀ d, _ := fun d => openTr_entry r ν K n w hw ((PUnit.unit, ⟨a, ha⟩) : Strand (Fin K) 0 × Fin K) d
  have h8 : stE (Fin K) 1 ((PUnit.unit, ⟨a, ha⟩) : Strand (Fin K) 0 × Fin K) 0 = ⟨a, ha⟩ :=
    stE_last (m := 0) (PUnit.unit : Strand (Fin K) 0) (⟨a, ha⟩ : Fin K)
  rw [h8] at h
  exact (h d).symm.trans (h d')

/-- **At a root of unity of order `K` the values for `N` and `K - N` agree.** -/
theorem nF_symm {n N M : ℕ} (hN : 0 < N) (hM : 0 < M) (hK : zp r (4 * (M + N : ℕ)) = 1)
    (hr : ∀ a, 0 < a → a < M + N → IsLeftRegular (num r (a : ℕ))) {w : List Cr} (hw : ∀ c ∈ w, c.1 < n)
    (h1 : OneCycle n w) (h2 : Even (wr w + n)) : nF r N N n w 0 0 = nF r M M n w 0 0 := by
  have h0 : num r (M + N : ℕ) = 0 := by
    rw [num, show (2 : ℤ) * (M + N : ℕ) = -2 * (M + N : ℕ) + 4 * (M + N : ℕ) by ring, zp_add, hK, mul_one, sub_self]
  have h3 := periodic_of_mem r hK (nF_mem r M n w hw h2 0 0) (-N)
  rw [show (-N : ℤ) + (M + N : ℕ) = M by push_cast; ring] at h3
  rw [h3, nF, nF, neg_sq, ← cF_shift r hM hr hw h1, ← cF_restrict r hN (Nat.le_add_left N M) hw h1,
    cF_indep r N (M + N) n hw N 0 (by omega), cF_eq_zero_index r N (M + N) h0 hr n w hw 0 N (by omega)]

/-! ### Knots -/

/-- The closure of the braid is a knot: its strands form one cycle. -/
def KnotBraid {n : ℕ} (b : BraidGroup n) : Prop := ∀ i j : Fin (n + 1), (braidPerm n b).SameCycle i j

theorem prm_wd {n : ℕ} : ∀ (w : List (Fin n × Bool)) (j : Fin (n + 1)), prm (wd w) j = braidPerm n (brd w) j
  | [], j => by rw [brd, map_one]; rfl
  | c :: w, j => by
    have h : braidPerm n (if c.2 then σ c.1 else (σ c.1)⁻¹) = Equiv.swap c.1.castSucc c.1.succ := by
      split_ifs
      · exact braidPerm_σ _
      · rw [map_inv, braidPerm_σ, Equiv.swap_inv]
    rw [brd, map_mul, h, Equiv.Perm.mul_apply, ← prm_wd w]
    change prm (wd w) (Equiv.swap (c.1 : ℕ) (c.1 + 1) j) = _
    congr 1
    rw [Equiv.swap_apply_def, Equiv.swap_apply_def]
    simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
    split_ifs <;> simp

theorem prm_pow {n : ℕ} (w : List (Fin n × Bool)) (j : Fin (n + 1)) (k : ℕ) :
    (prm (wd w) ^ k) j = ((braidPerm n (brd w) ^ k) j : Fin (n + 1)) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ', pow_succ', Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, ih, prm_wd]

theorem oneCycle_wd {n : ℕ} {w : List (Fin n × Bool)} (h : KnotBraid (brd w)) : OneCycle n (wd w) := by
  intro i hi j hj
  obtain ⟨k, _, hk⟩ := (h ⟨i, by omega⟩ ⟨j, by omega⟩).exists_pow_eq'
  exact ⟨k, by rw [show i = ((⟨i, by omega⟩ : Fin (n + 1)) : ℕ) from rfl, prm_pow, hk]⟩

theorem sign_brd {n : ℕ} (w : List (Fin n × Bool)) : Equiv.Perm.sign (braidPerm n (brd w)) = (-1) ^ wr (wd w) := by
  induction w with
  | nil => rw [brd, map_one, map_one]; rfl
  | cons c w ih =>
    have h : braidPerm n (if c.2 then σ c.1 else (σ c.1)⁻¹) = Equiv.swap c.1.castSucc c.1.succ := by
      split_ifs
      · exact braidPerm_σ _
      · rw [map_inv, braidPerm_σ, Equiv.swap_inv]
    have h1 : wr (wd (c :: w)) = sgn ((c.1 : ℕ), c.2) + wr (wd w) := List.sum_cons
    have h2 : ((-1 : ℤˣ)) ^ sgn ((c.1 : ℕ), c.2) = -1 := by unfold sgn; split_ifs <;> rfl
    rw [brd, map_mul, map_mul, h, Equiv.Perm.sign_swap (Fin.castSucc_lt_succ (i := c.1)).ne, ih, h1, zpow_add, h2, mul_comm]

/-- **For a knot the exponent sum plus the number of closed strands is even.** -/
theorem even_wr_add {n : ℕ} {w : List (Fin n × Bool)} (h : KnotBraid (brd w)) : Even (wr (wd w) + n) := by
  have h1 : Equiv.Perm.sign (braidPerm n (brd w)) = (-1) ^ (n : ℤ) := by
    rcases n with _ | n
    · rw [show braidPerm 0 (brd w) = 1 from Equiv.ext fun i => by rw [Fin.fin_one_eq_zero i]; exact Fin.fin_one_eq_zero _,
        map_one]; rfl
    · have hs : ∀ i, braidPerm (n + 1) (brd w) i ≠ i := fun i hi => by
        obtain ⟨k, hk⟩ := h i (i + 1)
        rw [Equiv.Perm.zpow_apply_eq_self_of_apply_eq_self hi] at hk
        simp at hk
      have hc : (braidPerm (n + 1) (brd w)).IsCycle := ⟨0, hs 0, fun j _ => h 0 j⟩
      have hs' : (braidPerm (n + 1) (brd w)).support = univ :=
        eq_univ_iff_forall.2 fun i => Equiv.Perm.mem_support.2 (hs i)
      rw [hc.sign, hs', card_univ, Fintype.card_fin, zpow_natCast, pow_succ (-1 : ℤˣ) (n + 1)]; simp
  rw [sign_brd] at h1
  by_contra h2
  obtain ⟨m, hm⟩ := Int.not_even_iff_odd.1 h2
  have h3 : ((-1 : ℤˣ)) ^ (wr (wd w) + n) = 1 := by rw [zpow_add, h1, ← mul_zpow]; simp
  rw [hm, zpow_add, zpow_mul, show ((-1 : ℤˣ)) ^ (2 : ℤ) = 1 from rfl, one_zpow, one_mul] at h3
  exact absurd h3 (by decide)

/-! ### The coloured Jones polynomial of a knot -/

theorem map_nF {S : Type*} [CommRing S] (φ : R →+* S) (ν : ℤ) (K n : ℕ) (w : List Cr) (d a : ℕ) :
    φ (nF r ν K n w d a) = nF (Units.map φ.toMonoidHom r) ν K n w d a := by
  rw [nF, nF, cF, cF, map_mul, map_zp, map_sum]
  congr 1
  refine sum_congr rfl fun s _ => ?_
  split_ifs
  · rw [map_mul, map_prod, map_amp]
    simp only [map_zp]
    congr 1
    refine amp_congr _ _ _ _ _ fun f' => ?_
    unfold dl; split_ifs
    · exact map_one φ
    · exact map_zero φ
  · exact map_zero φ

theorem colouredJones_eq (N : ℕ) [NeZero N] {n : ℕ} (w : List (Fin n × Bool)) :
    colouredJones N r ⟨n, brd w⟩ = nF r N N n (wd w) 0 0 := by
  rw [colouredJones, jonesPoly_eq N n w 0, map_nF, spec_tU]

/-- **The symmetry of the coloured Jones polynomials of a knot at roots of unity**: if `r^{4(M+N)} = 1` and no
`r^{2a} - r^{-2a}` with `0 < a < M + N` is a zero divisor, the values at `r` for the dimensions `N` and `M` agree. -/
theorem colouredJones_symm (N M : ℕ) [NeZero N] [NeZero M] (hK : zp r (4 * (M + N : ℕ)) = 1)
    (hr : ∀ a, 0 < a → a < M + N → IsLeftRegular (num r (a : ℕ))) {n : ℕ} {b : BraidGroup n} (h : KnotBraid b) :
    colouredJones N r ⟨n, b⟩ = colouredJones M r ⟨n, b⟩ := by
  obtain ⟨w, rfl⟩ := exists_brd b
  rw [colouredJones_eq, colouredJones_eq]
  exact nF_symm r (Nat.pos_of_ne_zero (NeZero.ne N)) (Nat.pos_of_ne_zero (NeZero.ne M)) hK hr (wd_lt w) (oneCycle_wd h)
    (even_wr_add h)

end MathlibExt.HabiroKnot
