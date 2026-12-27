/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.SymmetricFunctions.HookHom
import MathlibExt.DominantPermutation

set_option autoImplicit false

/-!
# Symmetric functions with `h_N = 1` and `h_n = 0` for `n > N`

* `schur_mul_schur`: the Littlewood–Richardson rule in the ring of symmetric functions.
* `cut R N`: the homomorphism with `h_N ↦ 1` and `h_n ↦ 0` for `n > N`.
* `cut_schur_mem`: the image of a Schur function is `0` or the image of a Schur function `s_ν` with
  `ν_1 < N`.
* `linearIndependent_cut`: the images of the `s_ν` with `ν_1 < N` are linearly independent.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.5 (the map `ϕ_N`)
-/

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi QOU.Mathlib.RSSYTSchur LittlewoodRichardson

variable {R : Type*} [CommRing R]

/-- **The Littlewood–Richardson rule** for Schur functions -/
theorem schur_mul_schur (mu nu : YoungDiagram) : schur R mu * schur R nu =
    ∑ lam : {lam : YoungDiagram // lam.cells.card = mu.cells.card + nu.cells.card},
      lrCoeff mu nu lam.1 • schur R lam.1 := by
  refine ext_ev (mu.card + nu.card) fun N hN => ?_
  have h1 : mu.card ≤ N := by omega
  have h2 : nu.card ≤ N := by omega
  rw [map_mul, ev_schur _ mu (rowLen_eq_zero_of_le (rowLen_card mu) h1),
    ev_schur _ nu (rowLen_eq_zero_of_le (rowLen_card nu) h2), SchurProduct.bsum_mul_bsum _ mu nu h1 h2, map_sum]
  refine sum_congr rfl fun lam _ => ?_
  rw [map_nsmul, ev_schur _ lam.1 (rowLen_eq_zero_of_le (rowLen_card lam.1) (by
    have := lam.2; change lam.1.card = mu.card + nu.card at this; omega)), nsmul_eq_mul]

/-- the diagram with given row lengths -/
theorem exists_rows (f : ℕ → ℕ) (hf : Antitone f) {k : ℕ} (hk : f k = 0) :
    ∃ nu : YoungDiagram, ∀ i, nu.rowLen i = f i := by
  let nu : YoungDiagram :=
    { cells := ((range k) ×ˢ (range (f 0))).filter fun c => c.2 < f c.1
      isLowerSet := by
        rintro ⟨a, b⟩ ⟨c, d⟩ ⟨h1, h2⟩ h
        simp only [coe_filter, mem_product, mem_range, Set.mem_setOf_eq] at h ⊢
        simp only at h1 h2
        have := hf h1
        omega }
  have hm : ∀ i j, (i, j) ∈ nu ↔ j < f i := by
    intro i j
    rw [← YoungDiagram.mem_cells]
    simp only [nu, mem_filter, mem_product, mem_range]
    refine ⟨fun h => h.2, fun h => ⟨⟨?_, h.trans_le (hf (Nat.zero_le i))⟩, h⟩⟩
    by_contra hc
    have := hf (not_lt.1 hc)
    omega
  refine ⟨nu, fun i => le_antisymm ?_ ?_⟩
  · by_contra h
    have := (hm i (f i)).1 (YoungDiagram.mem_iff_lt_rowLen.2 (not_le.1 h))
    omega
  · by_contra h
    have := YoungDiagram.mem_iff_lt_rowLen.1 ((hm i (nu.rowLen i)).2 (not_le.1 h))
    omega

theorem ext_rowLen {lam mu : YoungDiagram} (h : ∀ i, lam.rowLen i = mu.rowLen i) : lam = mu :=
  YoungDiagram.ext (Finset.ext fun ⟨i, j⟩ => by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
      YoungDiagram.mem_iff_lt_rowLen, h i])

variable (R) in
/-- `h_N ↦ 1` and `h_n ↦ 0` for `n > N` -/
noncomputable def cut (N : ℕ) : Sym R →ₐ[R] Sym R :=
  MvPolynomial.aeval fun i => if i + 1 < N then MvPolynomial.X i else if i + 1 = N then 1 else 0

theorem cut_Hz {N : ℕ} (hN : 0 < N) (n : ℤ) :
    cut R N (Hz R n) = if n < N then Hz R n else if n = N then 1 else 0 := by
  rcases lt_or_ge n 0 with h | h
  · rw [Hz, if_neg (by omega), map_zero, if_pos (by omega)]
  · lift n to ℕ using h
    rw [Hz, if_pos (Int.natCast_nonneg n), Int.toNat_natCast]
    cases n with
    | zero => rw [H, map_one, if_pos (by exact_mod_cast hN)]
    | succ n =>
      rw [H, cut, MvPolynomial.aeval_X]
      simp only [Nat.cast_lt, Nat.cast_inj]

theorem cut_schur (N k : ℕ) (lam : YoungDiagram) (h : lam.rowLen k = 0) : cut R N (schur R lam) =
    vol fun i j : Fin k => cut R N (Hz R ((lam.rowLen i : ℤ) - (i : ℕ) + (j : ℕ))) := by
  rw [schur_eq_top lam k h]
  exact map_vol (cut R N).toRingHom _

/-- a long first row -/
theorem cut_schur_long {N : ℕ} (hN : 0 < N) (lam : YoungDiagram) (h : N < lam.rowLen 0) :
    cut R N (schur R lam) = 0 := by
  have hk := rowLen_eq_zero_of_le (rowLen_card lam) (Nat.le_succ _)
  rw [cut_schur N (lam.card + 1) lam hk]
  refine vol_of_row_zero _ 0 fun j => ?_
  rw [cut_Hz hN, if_neg, if_neg] <;> simp only [Fin.val_zero] <;> push_cast <;> omega

/-- a first row of length `N` can be removed -/
theorem cut_schur_first {N : ℕ} (hN : 0 < N) (lam nu : YoungDiagram) (h : lam.rowLen 0 = N)
    (hnu : ∀ i, nu.rowLen i = lam.rowLen (i + 1)) : cut R N (schur R lam) = cut R N (schur R nu) := by
  have hk := rowLen_eq_zero_of_le (rowLen_card lam) (Nat.le_succ _)
  rw [cut_schur N (lam.card + 1) lam hk, cut_schur N lam.card nu (by rw [hnu]; exact hk), vol_succ]
  · congr 1; funext i j
    rw [hnu, Fin.val_succ, Fin.val_succ]
    push_cast
    congr 2; ring
  · intro j
    rw [cut_Hz hN, Fin.val_zero, h]
    by_cases hj : j = 0
    · subst hj; simp
    · have : 0 < (j : ℕ) := Fin.pos_iff_ne_zero.2 hj
      rw [if_neg hj, if_neg (by push_cast; omega), if_neg (by push_cast; omega)]

/-- **The image of a Schur function** is `0` or the image of a Schur function with first row shorter
than `N`. -/
theorem cut_schur_mem {N : ℕ} (hN : 0 < N) (k : ℕ) : ∀ lam : YoungDiagram, lam.rowLen k = 0 →
    cut R N (schur R lam) = 0 ∨ ∃ nu : YoungDiagram, nu.rowLen 0 < N ∧
      cut R N (schur R lam) = cut R N (schur R nu) := by
  induction k with
  | zero => intro lam h; exact Or.inr ⟨lam, by omega, rfl⟩
  | succ k ih =>
    intro lam h
    rcases lt_trichotomy (lam.rowLen 0) N with h1 | h1 | h1
    · exact Or.inr ⟨lam, h1, rfl⟩
    · obtain ⟨nu, hnu⟩ := exists_rows (fun i => lam.rowLen (i + 1))
        (fun a b hab => lam.rowLen_anti _ _ (Nat.succ_le_succ hab)) h
      rw [cut_schur_first hN lam nu h1 hnu]
      exact ih nu (by rw [hnu]; exact h)
    · exact Or.inl (cut_schur_long hN lam h1)

/-! ### Independence -/

/-- the exponent of `cut (h_n)`, `0 ≤ n ≤ N` -/
noncomputable def ex (N : ℕ) (n : ℤ) : ℕ →₀ ℕ := if 0 < n ∧ n < N then Finsupp.single (n.toNat - 1) 1 else 0

theorem cut_Hz_mon {N : ℕ} (hN : 0 < N) (n : ℤ) (h0 : 0 ≤ n) (h1 : n ≤ N) :
    cut R N (Hz R n) = MvPolynomial.monomial (ex N n) 1 := by
  rw [cut_Hz hN, ex]
  lift n to ℕ using h0
  rcases h1.lt_or_eq with h | h
  · rw [if_pos h, Hz, if_pos (Int.natCast_nonneg n), Int.toNat_natCast]
    cases n with
    | zero => simp [H]
    | succ n => rw [if_pos ⟨by omega, h⟩]; rfl
  · rw [if_neg (by omega), if_pos h, if_neg (by omega)]; simp

/-- the weight of an exponent -/
noncomputable def wt (K : ℤ) : (ℕ →₀ ℕ) →ₗ[ℕ] ℤ :=
  Finsupp.linearCombination ℕ fun m => ((m : ℤ) + 1) ^ 2 - 2 * K * (m + 1)

theorem wt_ex {N : ℕ} {K : ℤ} (hK : N ≤ K) (n : ℤ) (h0 : 0 ≤ n) (h1 : n ≤ N) :
    n ^ 2 - 2 * K * n ≤ wt K (ex N n) ∧ (n < N → wt K (ex N n) = n ^ 2 - 2 * K * n) := by
  unfold ex wt
  split_ifs with h
  · rw [Finsupp.linearCombination_single, one_smul, show ((n.toNat - 1 : ℕ) : ℤ) = n - 1 by omega]
    ring_nf; simp
  · rw [map_zero]
    refine ⟨by nlinarith, fun h2 => ?_⟩
    obtain rfl : n = 0 := by omega
    simp

/-- the exponent of the diagonal product -/
noncomputable def exS (N k : ℕ) (lam : YoungDiagram) : ℕ →₀ ℕ := ∑ i : Fin k, ex N (lam.rowLen i)

/-- the weight of a partition -/
def wtS (K : ℤ) (k : ℕ) (lam : YoungDiagram) : ℤ :=
  ∑ i : Fin k, ((lam.rowLen i : ℤ) ^ 2 - 2 * K * lam.rowLen i)

theorem row_lt {N : ℕ} {lam : YoungDiagram} (h : lam.rowLen 0 < N) (i : ℕ) : lam.rowLen i < N :=
  (lam.rowLen_anti _ _ (Nat.zero_le i)).trans_lt h

theorem wt_exS {N : ℕ} {K : ℤ} (hK : N ≤ K) (k : ℕ) {lam : YoungDiagram} (h : lam.rowLen 0 < N) :
    wt K (exS N k lam) = wtS K k lam := by
  rw [exS, map_sum]
  exact sum_congr rfl fun i _ => (wt_ex hK _ (Int.natCast_nonneg _) (by have := row_lt h i; omega)).2
    (by exact_mod_cast row_lt h i)

/-- the exponent determines the partition -/
theorem exS_injective {N k : ℕ} {lam mu : YoungDiagram} (hl : lam.rowLen k = 0) (hm : mu.rowLen k = 0)
    (h1 : lam.rowLen 0 < N) (h2 : mu.rowLen 0 < N) (h : exS N k lam = exS N k mu) : lam = mu := by
  have key : ∀ (nu : YoungDiagram), nu.rowLen k = 0 → nu.rowLen 0 < N → ∀ j,
      Finsupp.linearCombination ℕ (fun m => if j ≤ m then 1 else 0) (exS N k nu) = nu.colLen j := by
    intro nu hk h0 j
    have e : ∀ i : ℕ, Finsupp.linearCombination ℕ (fun m => if j ≤ m then 1 else 0) (ex N (nu.rowLen i)) =
        if j < nu.rowLen i then 1 else 0 := by
      intro i
      have := row_lt h0 i
      unfold ex
      split_ifs with a b b
      · rw [Finsupp.linearCombination_single, one_smul, Int.toNat_natCast, if_pos (by omega)]
      · rw [Finsupp.linearCombination_single, one_smul, Int.toNat_natCast, if_neg (by omega)]
      · omega
      · rw [map_zero]
    rw [exS, map_sum, sum_congr rfl fun (i : Fin k) _ => e i,
      Fin.sum_univ_eq_sum_range (fun i => if j < nu.rowLen i then 1 else 0) k, ← card_filter]
    rw [show (range k).filter (fun i => j < nu.rowLen i) = range (nu.colLen j) from ?_, card_range]
    ext i
    rw [mem_filter, mem_range, mem_range, ← YoungDiagram.mem_iff_lt_rowLen, YoungDiagram.mem_iff_lt_colLen]
    refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
    by_contra hc
    have h3 := YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 h)
    have h4 := nu.rowLen_anti _ _ (not_lt.1 hc)
    omega
  refine YoungDiagram.ext (Finset.ext fun ⟨i, j⟩ => ?_)
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen,
    YoungDiagram.mem_iff_lt_colLen, ← key lam hl h1, ← key mu hm h2, h]

/-- **The leading coefficients**: the exponent of `mu` occurs in the image of `s_lam` only for
`lam = mu`, unless `lam` has a smaller weight. -/
theorem coeff_cut_schur {N k : ℕ} (hN : 0 < N) {K : ℤ} (hK : N ≤ K) {lam mu : YoungDiagram}
    (hl : lam.rowLen k = 0) (hm : mu.rowLen k = 0) (h1 : lam.rowLen 0 < N) (h2 : mu.rowLen 0 < N)
    (hw : wtS K k mu ≤ wtS K k lam) :
    MvPolynomial.coeff (exS N k mu) (cut R N (schur R lam)) = if lam = mu then 1 else 0 := by
  let w : Fin k → ℤ := fun i => (lam.rowLen i : ℤ) - (i : ℕ)
  rw [cut_schur N k lam hl, vol, MvPolynomial.coeff_sum, sum_eq_single 1]
  · rw [Equiv.Perm.sign_one, Units.val_one, Int.cast_one, one_mul]
    have e : ∏ i : Fin k, cut R N (Hz R ((lam.rowLen i : ℤ) - (i : ℕ) + ((1 : Equiv.Perm (Fin k)) i : ℕ))) =
        MvPolynomial.monomial (exS N k lam) 1 := by
      rw [exS, MvPolynomial.monomial_sum_one]
      refine prod_congr rfl fun i _ => ?_
      rw [Equiv.Perm.coe_one, id, sub_add_cancel]
      exact cut_Hz_mon hN _ (Int.natCast_nonneg _) (by have := row_lt h1 i; omega)
    rw [e, MvPolynomial.coeff_monomial]
    exact if_congr ⟨exS_injective hl hm h1 h2, fun h => by rw [h]⟩ rfl rfl
  · intro σ _ hσ
    suffices hc : MvPolynomial.coeff (exS N k mu)
        (∏ i : Fin k, cut R N (Hz R ((lam.rowLen i : ℤ) - (i : ℕ) + (σ i : ℕ)))) = 0 by
      rw [← zsmul_eq_mul, MvPolynomial.coeff_smul, hc, smul_zero]
    by_cases hb : ∀ i, 0 ≤ w i + (σ i : ℕ) ∧ w i + (σ i : ℕ) ≤ N
    · rw [prod_congr rfl fun i _ => cut_Hz_mon hN _ (hb i).1 (hb i).2, ← MvPolynomial.monomial_sum_one,
        MvPolynomial.coeff_monomial, if_neg]
      intro h
      have h3 := congrArg (wt K) h
      rw [wt_exS hK k h2, map_sum] at h3
      have h4 : ∑ i, ((w i + (σ i : ℕ)) ^ 2 - 2 * K * (w i + (σ i : ℕ))) ≤ wtS K k mu :=
        (sum_le_sum fun i _ => (wt_ex hK _ (hb i).1 (hb i).2).1).trans_eq h3
      have h5 := _root_.MathlibExt.MeridianDeterminant.identity_dominates
        (fun i => w i ^ 2 - 2 * K * w i) (fun i => 2 * (w i - K)) (fun i j hij => by
          have a := lam.rowLen_anti _ _ (show (i : ℕ) ≤ j from le_of_lt hij)
          have b : (i : ℕ) < j := hij
          simp only [w]; omega) σ hσ
      beta_reduce at h5
      have h6 : wtS K k lam = ∑ i, (w i ^ 2 - 2 * K * w i + 2 * (w i - K) * (i : ℕ) + ((i : ℕ) : ℤ) ^ 2) :=
        sum_congr rfl fun i _ => by simp only [w]; ring
      have h7 : ∑ i, ((w i + (σ i : ℕ)) ^ 2 - 2 * K * (w i + (σ i : ℕ))) =
          ∑ i, (w i ^ 2 - 2 * K * w i + 2 * (w i - K) * (σ i : ℕ) + ((σ i : ℕ) : ℤ) ^ 2) :=
        sum_congr rfl fun i _ => by ring
      omega
    · push_neg at hb
      obtain ⟨i, hi⟩ := hb
      have h0 : cut R N (Hz R ((lam.rowLen i : ℤ) - (i : ℕ) + (σ i : ℕ))) = 0 := by
        rcases lt_or_ge (w i + (σ i : ℕ)) 0 with h | h
        · rw [Hz, if_neg (not_le.2 h), map_zero]
        · have := hi h
          rw [cut_Hz hN, if_neg (not_lt.2 this.le), if_neg this.ne']
      exact (congrArg _ (prod_eq_zero (mem_univ i) h0)).trans (MvPolynomial.coeff_zero _)
  · intro h; exact absurd (mem_univ _) h

/-- **Independence** -/
theorem linearIndependent_cut {N : ℕ} (hN : 0 < N) :
    LinearIndependent R fun nu : {nu : YoungDiagram // nu.rowLen 0 < N} => cut R N (schur R nu.1) := by
  refine linearIndependent_iff'.2 fun s g h a ha => ?_
  by_contra hga
  let k := s.sup fun nu => nu.1.card
  have hk : ∀ nu ∈ s, nu.1.rowLen k = 0 := fun nu hnu =>
    rowLen_eq_zero_of_le (rowLen_card nu.1)
      (le_sup (f := fun nu : {nu : YoungDiagram // nu.rowLen 0 < N} => nu.1.card) hnu)
  obtain ⟨m, ⟨hms, hgm⟩, hmin⟩ := Set.exists_min_image {nu | nu ∈ s ∧ g nu ≠ 0} (fun nu => wtS N k nu.1)
    (s.finite_toSet.subset fun _ h => h.1) ⟨a, ha, hga⟩
  have h1 := congrArg (MvPolynomial.coeff (exS N k m.1)) h
  rw [MvPolynomial.coeff_sum, MvPolynomial.coeff_zero, sum_eq_single m] at h1
  · rw [MvPolynomial.coeff_smul, coeff_cut_schur hN le_rfl (hk m hms) (hk m hms) m.2 m.2 le_rfl,
      if_pos rfl, smul_eq_mul, mul_one] at h1
    exact hgm h1
  · intro nu hnu hne
    rw [MvPolynomial.coeff_smul]
    by_cases hg : g nu = 0
    · rw [hg, zero_smul]
    · rw [coeff_cut_schur hN le_rfl (hk nu hnu) (hk m hms) nu.2 m.2 (hmin nu ⟨hnu, hg⟩),
        if_neg (fun e => hne (Subtype.ext e)), smul_zero]
  · intro h; exact absurd hms h

end QOU.SymmetricFunctions
