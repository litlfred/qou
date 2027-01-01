import MathlibExt.HabiroKnot.Integrality
import HeckeTemperleyLieb.BraidedStrandAction

/-!
# The operators behind the sums over paths

`rOp r ν K` and `rInv r ν K` are the operators on `R^K ⊗ R^K` with the coefficients `co` of a crossing and of its inverse, for
an integer `ν` in place of `N`; steps to an index `≥ K` are left out. For `ν = K = N` they are the operator `R_J` of
Kirby–Melvin and its inverse. `wOp` is the product along a word.

* `wOp_entry`: the entries of `wOp` are the sums `amp` over paths.
* `openTr_entry`: the diagonal entries of the open trace are the sums `cF` over closed paths.
* `jonesPoly_eq`: **the coloured Jones polynomial of the closure of a braid is the normalised sum over closed paths that have
  the index `0` at the open strand**.

-- Ref: [murakami-murakami2001] §3
-/

namespace MathlibExt.HabiroKnot

open Finset MathlibExt.KashaevJones QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
open Finsupp (single linearCombination linearCombination_single smul_single)

variable {R : Type*} [CommRing R] (r : Rˣ) (ν : ℤ) (K : ℕ)

/-! ### One crossing -/

/-- The operator of a positive crossing. -/
noncomputable def rOp : Op R (Fin K × Fin K) :=
  linearCombination R fun p => ∑ n ∈ range ((p.2 : ℕ) + 1), co r ν p.1 p.2 n • tp (e R K (p.2 - n)) (e R K (p.1 + n))

/-- The operator of a negative crossing. -/
noncomputable def rInv : Op R (Fin K × Fin K) :=
  linearCombination R fun p => ∑ n ∈ range ((p.1 : ℕ) + 1), co r⁻¹ ν p.2 p.1 n • tp (e R K (p.2 + n)) (e R K (p.1 - n))

theorem rOp_tp {k l : ℕ} (hk : k < K) (hl : l < K) : rOp r ν K (tp (e R K k) (e R K l)) =
    ∑ n ∈ range (l + 1), co r ν k l n • tp (e R K (l - n)) (e R K (k + n)) := by
  have h1 : tp (e R K k) (e R K l) = single ((⟨k, hk⟩ : Fin K), (⟨l, hl⟩ : Fin K)) (1 : R) := by
    rw [e, e, dif_pos hk, dif_pos hl, tp_single, mul_one]
  rw [h1, rOp, linearCombination_single, one_smul]

theorem rInv_tp {k l : ℕ} (hk : k < K) (hl : l < K) : rInv r ν K (tp (e R K k) (e R K l)) =
    ∑ n ∈ range (k + 1), co r⁻¹ ν l k n • tp (e R K (l + n)) (e R K (k - n)) := by
  have h1 : tp (e R K k) (e R K l) = single ((⟨k, hk⟩ : Fin K), (⟨l, hl⟩ : Fin K)) (1 : R) := by
    rw [e, e, dif_pos hk, dif_pos hl, tp_single, mul_one]
  rw [h1, rInv, linearCombination_single, one_smul]

theorem sBinom_inv (n : ℕ) : ∀ k, sBinom r⁻¹ n k = sBinom r n k := by
  induction n with
  | zero =>
    rintro (_ | k)
    · rw [sBinom_zero, sBinom_zero]
    · rw [sBinom_eq_zero _ (by omega), sBinom_eq_zero _ (by omega)]
  | succ n ih =>
    rintro (_ | k)
    · rw [sBinom_zero, sBinom_zero]
    · by_cases h : k ≤ n
      swap
      · rw [sBinom_eq_zero _ (by omega), sBinom_eq_zero _ (by omega)]
      have h1 := pascal₁ r⁻¹ h 0
      have h2 := pascal₂ r h 0
      simp only [zp_inv, ih, zp_zero, one_mul] at h1 h2
      rw [h1, h2]
      congr 3 <;> ring

theorem num_inv (z : ℤ) : num r⁻¹ z = -num r z := by
  rw [num, num, zp_inv, zp_inv, show -(2 * z) = -2 * z by ring, show -(-2 * z) = 2 * z by ring]; ring

theorem co_inv (N i j n : ℕ) : co r⁻¹ N j i n = jcInv r N i j n := by
  rw [co, jcInv, sBinom_inv, zp_inv]
  have h1 : ∏ t ∈ range n, num r⁻¹ ((N : ℤ) - 1 - (j + t : ℕ)) = (-1) ^ n * wp r N j n := by
    rw [wp, ← card_range n, ← prod_const, card_range, ← prod_mul_distrib]
    exact prod_congr rfl fun t _ => by rw [num_inv, neg_one_mul]; rfl
  have h2 : -(wz (N : ℤ) i * wz N j + n * (wz N i - wz N j) - n * n - n) =
      -(wx N i * wx N j) - n * (wx N i - wx N j) + n * n + n := by simp only [wz, wx]; ring
  rw [h1, h2]; ring

theorem rOp_nat (N : ℕ) : rOp r N N = jonesOp r N :=
  op_ext_tp N fun k l hl => by
    by_cases hk : k < N
    · rw [rOp_tp r N N hk hl, jonesOp_tp r N hl (Nat.lt_succ_self l)]; rfl
    · rw [e_ge N (by omega : N ≤ k), map_zero, LinearMap.zero_apply, map_zero, map_zero]

theorem rInv_nat (N : ℕ) : rInv r N N = jonesInv r N :=
  op_ext_tp N fun k l hl => by
    by_cases hk : k < N
    · rw [rInv_tp r N N hk hl, jonesInv_tp r N hk hl]
      exact sum_congr rfl fun n _ => by rw [co_inv]
    · rw [e_ge N (by omega : N ≤ k), map_zero, LinearMap.zero_apply, map_zero, map_zero]

/-- The operator of a crossing. -/
noncomputable def cOp (c : Cr) : Op R (Fin K × Fin K) := if c.2 then rOp r ν K else rInv r ν K

/-! ### An operator at two neighbouring strands -/

section Gen

variable {ι : Type*}

/-- `1 ⊗ ⋯ ⊗ B ⊗ ⋯ ⊗ 1`, with `B` at the strands `i`, `i + 1`. As `gen`, for an operator that need not be invertible. -/
noncomputable def genO (B : Op R (ι × ι)) : (n : ℕ) → ℕ → Op R (Strand ι n)
  | 0, _ => 1
  | 1, _ => 1
  | n + 2, i => if i = n then lst2 (n := n) B else up (genO B (n + 1) i)

theorem gen_eq_genO (B : (Op R (ι × ι))ˣ) : ∀ n i, (gen B n i).1 = genO B.1 n i
  | 0, _ => rfl
  | 1, _ => rfl
  | n + 2, i => by
    rw [gen, genO]
    split_ifs
    · rfl
    · exact congrArg up (gen_eq_genO B (n + 1) i)

theorem gen_inv (B : (Op R (ι × ι))ˣ) : ∀ n i, (gen B n i)⁻¹ = gen B⁻¹ n i
  | 0, _ => inv_one
  | 1, _ => inv_one
  | n + 2, i => by
    rw [gen, gen]
    split_ifs
    · rw [map_inv]
    · rw [← map_inv, gen_inv B (n + 1) i]

theorem tens_comm_genO (B : Op R (ι × ι)) (x : Op R ι) (hx : Commute (ampL x * ampR x) B) (n : ℕ) :
    ∀ i < n, Commute (tens x (n + 1)) (genO B (n + 1) i) := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i hi
    rw [genO]
    split_ifs with h
    · rw [tens_two]
      exact Commute.mul_left (up_up_comm_lst2 _ _) (hx.map (lst2 (n := n)))
    · rw [tens]
      exact Commute.mul_left ((ih i (by omega)).map up) (up_comm_lst _ _).symm

theorem skew_comm_genO (B : Op R (ι × ι)) (x g h : Op R ι) (hg : Commute (ampL g * ampR g) B)
    (hh : Commute (ampL h * ampR h) B) (hx : Commute (ampL x * ampR g + ampL h * ampR x) B) (n : ℕ) :
    ∀ i < n, Commute (skew x g h (n + 1)) (genO B (n + 1) i) := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i hi
    rw [genO]
    split_ifs with hin
    · rw [skew_two]
      exact Commute.add_left (Commute.mul_left (up_up_comm_lst2 _ _) (hg.map (lst2 (n := n))))
        (Commute.mul_left (up_up_comm_lst2 _ _) (hx.map (lst2 (n := n))))
    · rw [skew]
      exact Commute.add_left (Commute.mul_left ((ih i (by omega)).map up) (up_comm_lst _ _).symm)
        (Commute.mul_left ((tens_comm_genO B h hh n i (by omega)).map up) (up_comm_lst _ _).symm)

end Gen

/-! ### Basis vectors -/

variable (R) in
/-- `e_{f(0)} ⊗ ⋯ ⊗ e_{f(m-1)}`; it is `0` if some `f(j) ≥ K`. -/
noncomputable def bas (f : ℕ → ℕ) : (m : ℕ) → Strand (Fin K) m →₀ R
  | 0 => single PUnit.unit 1
  | m + 1 => tp (J := Strand (Fin K) m) (bas f m) (e R K (f m))

theorem bas_congr {f f' : ℕ → ℕ} : ∀ m, (∀ j < m, f j = f' j) → bas R K f m = bas R K f' m
  | 0, _ => rfl
  | m + 1, h => by rw [bas, bas, bas_congr m fun j hj => h j (by omega), h m (by omega)]

theorem bas_ge {f : ℕ → ℕ} {j : ℕ} (hj : K ≤ f j) : ∀ m, j < m → bas R K f m = 0
  | 0, h => by omega
  | m + 1, h => by
    rw [bas]
    by_cases h1 : j = m
    · subst h1; rw [e_ge K hj, map_zero]; rfl
    · rw [bas_ge hj m (by omega), map_zero, LinearMap.zero_apply]; rfl

theorem cOp_tp (c : Cr) {i : ℕ} (hc : c.1 = i) {f : ℕ → ℕ} (h0 : f i < K) (h1 : f (i + 1) < K) :
    cOp r ν K c (tp (e R K (f i)) (e R K (f (i + 1)))) = ∑ n ∈ range (f (tgt c) + 1),
      co (rs r c) ν (f (src c)) (f (tgt c)) n •
        tp (e R K (mv (src c) (tgt c) n f i)) (e R K (mv (src c) (tgt c) n f (i + 1))) := by
  obtain ⟨j, b⟩ := c
  obtain rfl : j = i := hc
  cases b
  · refine (rInv_tp r ν K h0 h1).trans (sum_congr rfl fun n _ => ?_)
    simp [src, tgt, rs, mv]
  · refine (rOp_tp r ν K h0 h1).trans (sum_congr rfl fun n _ => ?_)
    simp [src, tgt, rs, mv]

theorem tq_sum {J : Type*} (u : J →₀ R) (s : Finset ℕ) (a : ℕ → R) (v v' : ℕ → Fin K →₀ R) :
    tq u (∑ n ∈ s, a n • tp (v n) (v' n)) = ∑ n ∈ s, a n • tp (tp u (v n)) (v' n) := by
  rw [map_sum]; exact sum_congr rfl fun n _ => by rw [map_smul, tq_tp]

theorem tp_sum {J : Type*} (s : Finset ℕ) (a : ℕ → R) (u : ℕ → J →₀ R) (v : Fin K →₀ R) :
    tp (∑ n ∈ s, a n • u n) v = ∑ n ∈ s, a n • tp (u n) v := by
  rw [map_sum, LinearMap.sum_apply]; exact sum_congr rfl fun n _ => by rw [map_smul, LinearMap.smul_apply]

theorem genO_bas (c : Cr) {f : ℕ → ℕ} : ∀ m, c.1 + 1 < m → (∀ j < m, f j < K) →
    genO (cOp r ν K c) m c.1 (bas R K f m) = ∑ n ∈ range (f (tgt c) + 1),
      co (rs r c) ν (f (src c)) (f (tgt c)) n • bas R K (mv (src c) (tgt c) n f) m
  | 0, h, _ => by omega
  | 1, h, _ => by omega
  | m + 2, h, hf => by
    rw [genO]
    split_ifs with hi
    · refine (last2_tp (J := Strand (Fin K) m) (cOp r ν K c) (bas R K f m) (e R K (f m)) (e R K (f (m + 1)))).trans ?_
      rw [cOp_tp r ν K c hi (hf m (by omega)) (hf (m + 1) (by omega))]
      refine (tq_sum K (bas R K f m) _ _ _ _).trans (sum_congr rfl fun n _ => ?_)
      have h2 : bas R K f m = bas R K (mv (src c) (tgt c) n f) m := bas_congr K m fun j hj => by
        rw [mv, if_neg (by unfold src; split_ifs <;> omega), if_neg (by unfold tgt; split_ifs <;> omega)]
      rw [h2]; rfl
    · refine (ampL_tp (J := Strand (Fin K) (m + 1)) (genO (cOp r ν K c) (m + 1) c.1) (bas R K f (m + 1))
        (e R K (f (m + 1)))).trans ?_
      refine (congrArg (fun v => tp (J := Strand (Fin K) (m + 1)) v (e R K (f (m + 1))))
        (genO_bas c (m + 1) (by omega) fun j hj => hf j (by omega))).trans ?_
      refine (tp_sum (J := Strand (Fin K) (m + 1)) K _ _ _ _).trans (sum_congr rfl fun n _ => ?_)
      have h2 : f (m + 1) = mv (src c) (tgt c) n f (m + 1) := by
        rw [mv, if_neg (by unfold src; split_ifs <;> omega), if_neg (by unfold tgt; split_ifs <;> omega)]
      rw [h2]; rfl

/-! ### Words -/

/-- The product of the operators of the crossings; the head of the list acts first. -/
noncomputable def wOp (n : ℕ) : List Cr → Op R (Strand (Fin K) (n + 1))
  | [] => 1
  | c :: w => wOp n w * genO (cOp r ν K c) (n + 1) c.1

theorem wOp_bas (n : ℕ) (s : Strand (Fin K) (n + 1)) : ∀ (w : List Cr), (∀ c ∈ w, c.1 < n) → ∀ f : ℕ → ℕ,
    (∀ j < n + 1, f j < K) →
      wOp r ν K n w (bas R K f (n + 1)) s = amp r ν K w f fun f' => bas R K f' (n + 1) s
  | [], _, _, _ => rfl
  | c :: w, hw, f, hf => by
    have hc := hw c (List.mem_cons_self ..)
    have hp : src c < n + 1 := by unfold src; split_ifs <;> omega
    have hq : tgt c < n + 1 := by unfold tgt; split_ifs <;> omega
    rw [wOp, amp, Module.End.mul_apply, genO_bas r ν K c (n + 1) (by omega) hf, map_sum, Finsupp.finset_sum_apply]
    refine sum_congr rfl fun t _ => ?_
    rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
    split_ifs with h
    · rw [wOp_bas n s w (fun c hc => hw c (List.mem_cons_of_mem _ hc)) _ fun j hj => ?_]
      unfold mv; split_ifs
      · have := hf _ hq; omega
      · exact h
      · exact hf j hj
    · rw [bas_ge K (j := tgt c) (by rw [mv, if_neg (src_ne_tgt c).symm, if_pos rfl]; omega) (n + 1) hq, map_zero,
        Finsupp.zero_apply, mul_zero]

/-- The indices of a basis vector. -/
def stE (ι : Type*) : (m : ℕ) → Strand ι m ≃ (Fin m → ι)
  | 0 => Equiv.ofUnique PUnit (Fin 0 → ι)
  | m + 1 => ((stE ι m).prodCongr (Equiv.refl ι)).trans ((Equiv.prodComm _ _).trans (Fin.snocEquiv fun _ => ι))

theorem stE_castSucc {ι : Type*} {m : ℕ} (s : Strand ι m) (x : ι) (j : Fin m) :
    stE ι (m + 1) (s, x) j.castSucc = stE ι m s j :=
  Fin.snoc_castSucc (α := fun _ => ι) x (stE ι m s) j

theorem stE_last {ι : Type*} {m : ℕ} (s : Strand ι m) (x : ι) : stE ι (m + 1) (s, x) (Fin.last m) = x :=
  Fin.snoc_last (α := fun _ => ι) x (stE ι m s)

theorem bas_single {f : ℕ → ℕ} : ∀ (m : ℕ) (s : Strand (Fin K) m), (∀ j : Fin m, f j = stE _ m s j) →
    bas R K f m = single s 1
  | 0, _, _ => rfl
  | m + 1, (s, x), h => by
    have h1 := h (Fin.last m)
    rw [stE_last, Fin.val_last] at h1
    rw [bas, bas_single m s fun j => ?_, h1, e_fin]
    · exact (tp_single (J := Strand (Fin K) m) s x 1 1).trans (by rw [mul_one]; rfl)
    · have := h j.castSucc
      rwa [stE_castSucc, Fin.coe_castSucc] at this

theorem bas_entry {m : ℕ} (s : Strand (Fin K) m) {f : ℕ → ℕ} (hf : ∀ j : Fin m, f j = stE _ m s j) (f' : ℕ → ℕ) :
    bas R K f' m s = dl m f f' := by
  unfold dl
  split_ifs with h
  · rw [bas_single K m s fun j => (h j j.2).trans (hf j), Finsupp.single_eq_same]
  · by_cases h1 : ∀ j < m, f' j < K
    swap
    · push_neg at h1
      obtain ⟨j, hj, h1⟩ := h1
      rw [bas_ge K h1 m hj, Finsupp.zero_apply]
    rw [bas_single K m ((stE _ m).symm fun j => ⟨f' j, h1 j j.2⟩) fun j => by rw [Equiv.apply_symm_apply]]
    refine Finsupp.single_eq_of_ne fun hs => h fun j hj => ?_
    rw [hs, Equiv.apply_symm_apply] at hf
    exact (hf ⟨j, hj⟩).symm

/-- **The diagonal entries of the operator of a word are sums over closed paths.** -/
theorem wOp_entry (n : ℕ) (w : List Cr) (hw : ∀ c ∈ w, c.1 < n) (s : Strand (Fin K) (n + 1)) (d : ℕ) :
    wOp r ν K n w (single s 1) s =
      amp r ν K w (ext d (stE _ _ s)) (dl (n + 1) (ext d (stE _ _ s))) := by
  have h : ∀ j : Fin (n + 1), ext d (stE _ _ s) j = stE _ _ s j := fun j => by rw [ext, dif_pos j.2]
  rw [← bas_single K (n + 1) s h, wOp_bas r ν K n s w hw _ fun j hj => ?_]
  · exact amp_congr r ν K w _ fun f' => bas_entry K s h f'
  · rw [ext, dif_pos hj]; exact Fin.is_lt _

/-! ### The open trace -/

theorem openTr_diag {ι : Type*} [Fintype ι] [DecidableEq ι] {m : Op R ι} {δ : ι → R}
    (hm : ∀ x, m (single x 1) = δ x • single x 1) (n : ℕ) :
    ∀ (F : Op R (Strand ι (n + 1))) (p : Strand ι 1), openTr m n F (single p 1) p =
      ∑ s : Strand ι (n + 1), if stE ι (n + 1) s 0 = stE ι 1 p 0 then
        (∏ j : Fin n, δ (stE ι (n + 1) s j.succ)) * F (single s 1) s else 0 := by
  induction n with
  | zero =>
    intro F p
    rw [Finset.sum_eq_single p]
    · rw [if_pos rfl]; simp [openTr]
    · intro s _ hs
      refine if_neg fun h => hs ((stE ι 1).injective (funext fun j => ?_))
      rwa [Fin.fin_one_eq_zero j]
    · exact fun h => absurd (mem_univ p) h
  | succ n ih =>
    intro F p
    rw [openTr_succ, ih]
    refine Eq.trans ?_ (Fintype.sum_prod_type (fun q : Strand ι (n + 1) × ι => if stE ι (n + 2) q 0 = stE ι 1 p 0 then
        (∏ j : Fin (n + 1), δ (stE ι (n + 2) q j.succ)) * F (single q 1) q else 0)).symm
    refine sum_congr rfl fun s _ => ?_
    have h0 : ∀ x, stE ι (n + 2) (s, x) 0 = stE ι (n + 1) s 0 := fun x => stE_castSucc s x 0
    simp only [h0]
    split_ifs
    swap
    · rw [sum_const_zero]
    have h1 : sp (F * lst m) (single s 1) s = ∑ x, (F * lst m : Op R (Strand ι (n + 2))) (single (s, x) 1) (s, x) :=
      pTr_single (J := Strand ι (n + 1)) (F * lst m) s s
    rw [h1, mul_sum]
    refine sum_congr rfl fun x _ => ?_
    have h2 : lst (n := n + 1) m (single (s, x) 1) = δ x • single (s, x) 1 := by
      refine (ampR_single (J := Strand ι (n + 1)) m s x).trans ?_
      rw [hm, Finsupp.mapDomain_smul, Finsupp.mapDomain_single]
      rfl
    have h3 : ∀ j : Fin n, stE ι (n + 2) (s, x) j.castSucc.succ = stE ι (n + 1) s j.succ := fun j => by
      rw [Fin.succ_castSucc]; exact stE_castSucc s x j.succ
    have h4 : stE ι (n + 2) (s, x) (Fin.last n).succ = x := by rw [Fin.succ_last]; exact stE_last s x
    have h5 : F (δ x • single (s, x) 1) (s, x) = δ x * F (single (s, x) 1) (s, x) :=
      DFunLike.congr_fun (LinearMap.map_smul F (δ x) (single ((s, x) : Strand ι (n + 2)) 1)) (s, x)
    rw [Module.End.mul_apply, h2]
    refine (congrArg (_ * ·) h5).trans ?_
    rw [Fin.prod_univ_castSucc, h4]
    simp only [h3]
    ring

/-- The weight `r^{z(2k-ν+1)}` on `e_k`. -/
noncomputable def wzOp (z : ℤ) : Op R (Fin K) := linearCombination R fun k : Fin K => zp r (z * wz ν k) • single k 1

theorem wzOp_single (z : ℤ) (k : Fin K) : wzOp r ν K z (single k 1) = zp r (z * wz ν k) • single k 1 := by
  rw [wzOp, linearCombination_single, one_smul]

/-- **The diagonal entries of the open trace are the sums over closed paths.** -/
theorem openTr_entry (n : ℕ) (w : List Cr) (hw : ∀ c ∈ w, c.1 < n) (p : Strand (Fin K) 1) (d : ℕ) :
    openTr (wzOp r ν K 2) n (wOp r ν K n w) (single p 1) p = cF r ν K n w d (stE (Fin K) 1 p 0 : Fin K) := by
  rw [openTr_diag (wzOp_single r ν K 2), cF, ← (stE (Fin K) (n + 1)).sum_comp]
  refine sum_congr rfl fun s _ => ?_
  rw [wOp_entry r ν K n w hw s d]
  simp only [Fin.ext_iff]

/-! ### Braids -/

/-- The braid of a word; the head of the list is the last factor. -/
def brd {n : ℕ} : List (Fin n × Bool) → BraidGroup n
  | [] => 1
  | c :: w => brd w * if c.2 then σ c.1 else (σ c.1)⁻¹

/-- The word with natural numbers as positions. -/
def wd {n : ℕ} (w : List (Fin n × Bool)) : List Cr := w.map fun c => ((c.1 : ℕ), c.2)

theorem wd_lt {n : ℕ} (w : List (Fin n × Bool)) : ∀ c ∈ wd w, c.1 < n := by
  intro c hc
  obtain ⟨a, _, rfl⟩ := List.mem_map.1 hc
  exact a.1.2

theorem brd_append {n : ℕ} (w w' : List (Fin n × Bool)) : brd (w ++ w') = brd w' * brd w := by
  induction w with
  | nil => rw [List.nil_append, brd, mul_one]
  | cons c w ih => rw [List.cons_append, brd, brd, ih, mul_assoc]

/-- Every braid is the braid of a word. -/
theorem exists_brd {n : ℕ} (b : BraidGroup n) : ∃ w, brd w = b := by
  have key : ∀ w : List (Fin n × Bool), ∃ w', brd w' = (brd w)⁻¹ := by
    intro w
    induction w with
    | nil => exact ⟨[], by rw [brd, inv_one]⟩
    | cons c w ih =>
      obtain ⟨w', h⟩ := ih
      refine ⟨w' ++ [(c.1, !c.2)], ?_⟩
      rw [brd_append, h, brd, brd, brd, one_mul, mul_inv_rev]
      cases c.2 <;> simp
  let S : Subgroup (BraidGroup n) :=
    { carrier := {b | ∃ w, brd w = b}
      one_mem' := ⟨[], rfl⟩
      mul_mem' := by
        rintro _ _ ⟨w, rfl⟩ ⟨w', rfl⟩
        exact ⟨w' ++ w, brd_append _ _⟩
      inv_mem' := by
        rintro _ ⟨w, rfl⟩
        exact key w }
  have htop : S = ⊤ := by
    refine eq_top_iff.2 (le_of_eq_of_le (PresentedGroup.closure_range_of _).symm ((Subgroup.closure_le _).2 ?_))
    rintro _ ⟨i, rfl⟩
    exact ⟨[(i, true)], by rw [brd, brd, one_mul]; rfl⟩
  have h : b ∈ S := by rw [htop]; exact Subgroup.mem_top b
  exact h

theorem writhe_brd {n : ℕ} (w : List (Fin n × Bool)) : writhe n (brd w) = wr (wd w) := by
  induction w with
  | nil => simp [brd, wd, wr, writhe]
  | cons c w ih =>
    rw [brd, writhe_mul, ih, add_comm]
    refine Eq.trans ?_ (List.sum_cons (a := sgn ((c.1 : ℕ), c.2))).symm
    congr 1
    obtain ⟨i, b⟩ := c
    cases b <;> simp [sgn, writhe_inv, writhe_σ]

variable (N : ℕ) [NeZero N]

theorem rep_brd (n : ℕ) (w : List (Fin n × Bool)) :
    ((jonesGen N).rep n (brd w)).1 = wOp tU N N n (wd w) := by
  induction w with
  | nil => rw [brd, map_one]; rfl
  | cons c w ih =>
    rw [brd, map_mul, Units.val_mul, ih]
    refine congrArg (wOp tU N N n (wd w) * ·) ?_
    obtain ⟨i, b⟩ := c
    cases b
    · dsimp only
      rw [if_neg (by simp), map_inv]
      change ((braidRep _ _ n (σ i))⁻¹).1 = _
      rw [braidRep_σ, gen_inv, gen_eq_genO, cOp, if_neg (by simp), rInv_nat]; rfl
    · dsimp only
      rw [if_pos rfl]
      change (braidRep _ _ n (σ i)).1 = _
      rw [braidRep_σ, gen_eq_genO, cOp, if_pos rfl, rOp_nat]; rfl

/-- **The coloured Jones polynomial is the normalised sum over closed paths with the index `0` at the open strand.** -/
theorem jonesPoly_eq (n : ℕ) (w : List (Fin n × Bool)) (d : ℕ) :
    jonesPoly N ⟨n, brd w⟩ = nF tU N N n (wd w) d 0 := by
  have h1 : (jonesGen N).mu = wzOp tU N N 2 := op_ext fun k => by
    rw [wzOp_single]
    change jonesMu tU N _ = _
    rw [jonesMu, linearCombination_single, one_smul, smul_single, smul_eq_mul, mul_one]; rfl
  have h2 := openTr_entry (tU) N N n (wd w) (wd_lt w) ((PUnit.unit, 0) : Strand (Fin N) 0 × Fin N) d
  have h3 : ((stE (Fin N) 1 ((PUnit.unit, 0) : Strand (Fin N) 0 × Fin N) 0 : Fin N) : ℕ) = 0 := by
    have := stE_last (m := 0) (PUnit.unit : Strand (Fin N) 0) (0 : Fin N)
    rw [show (0 : Fin 1) = Fin.last 0 from rfl]
    exact (congrArg Fin.val this).trans (Fin.val_zero N)
  rw [h3] at h2
  rw [jonesPoly, Enhanced.openInv, rep_brd, h1, LinearMap.smul_apply, nF]
  refine (Finsupp.smul_apply ..).trans ?_
  refine congrArg₂ (· * ·) ?_ h2
  change (((tU ^ ((N : ℤ) ^ 2 - 1)) ^ _ * (1 : (LaurentPolynomial ℤ)ˣ) ^ _ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = _
  rw [one_zpow, mul_one, ← zpow_mul, writhe_brd, zp]
  congr 2; ring

end MathlibExt.HabiroKnot
