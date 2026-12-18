import Mathlib.Tactic
import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.AxialDistanceBound
import QOU.BringsSurface.SeminormalHermitian

/-!
# A positive symmetrizer for every seminormal block

Bean `qou-g2ph`, item E, the global step. Pure algebra and combinatorics; no physical reading.

`SeminormalHermitian.seminormal_word_pos` gives `χ_λ(w w†) > 0` in a seminormal block once a
positive diagonal `g` with `diag g · ρ(σ_k) = ρ(σ_k)ᵀ · diag g` for every `k` is supplied. This
file constructs one, with no square roots, for every shape and every real `q > 1`.

**The weight.** Write `c_i(T)` for the content of the cell of `T` holding `i`, and put
`φ(d) = 1 + a(d) a(−d)` for `d < −1`, `φ(d) = 1` otherwise. Then
`g(T) = ∏_{1 ≤ i < j ≤ n} φ(c_j(T) − c_i(T))`.

* `cont_swap`: the swap `s_k` permutes the content sequence by the transposition `(k k+1)`.
* `gsym_swap`: so every ordered pair keeps its order except `(k, k+1)`, whose difference flips
  sign, and `g(s_k T) φ(d) = g(T) φ(−d)` with `d` the axial distance.
* `gsym_symmetrizes`: `diag g · genMat_k = genMat_kᵀ · diag g` for every `k`. Admissible swaps
  have `|d| ≥ 2` (`two_le_natAbs_axialDist`), where `φ` agrees with `offDiag`.
* `gsym_pos`: `g > 0` for real `q > 1`, by `pair_factor_pos`.
* `seminormal_word_pos'`: hence `χ_λ(w w†) > 0` for every word with non-zero matrix, with no
  symmetrizer hypothesis left.

This replaces the citation of the Hoefsmit–Ram norm in `SeminormalHermitian` by a proof.
-/

namespace QOU.Brings.GlobalSymmetrizer

open Matrix QOU.SchurWeyl QOU.SchurWeyl.Seminormal QOU.SchurWeyl.TableauCells
open QOU.Mathlib (StandardYoungTableau)

variable {μ : YoungDiagram} {K : Type*} [CommRing K] (q : K)

/-- The pair weight: the off-diagonal factor at negative distance, kept away from `d = −1`. -/
noncomputable def phi (d : ℤ) : K :=
  if d < -1 then 1 + seminormalParam q d * seminormalParam q (-d) else 1

/-- The content of the cell holding `i`. -/
noncomputable def cont (T : StandardYoungTableau μ) (i : ℕ) : ℤ := cellContent (cellOf T i)

/-- The factor of an ordered pair. -/
noncomputable def pairW (T : StandardYoungTableau μ) (i j : ℕ) : K :=
  if i < j then phi q (cont T j - cont T i) else 1

/-- **The symmetrizer.** -/
noncomputable def gsym (T : StandardYoungTableau μ) : K :=
  ∏ i ∈ Finset.Icc 1 μ.cells.card, ∏ j ∈ Finset.Icc 1 μ.cells.card, pairW q T i j

theorem axialDist_eq_cont (T : StandardYoungTableau μ) (k : ℕ) :
    axialDist T k = cont T (k + 1) - cont T k := rfl

theorem cont_swap (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) {i : ℕ}
    (hi : i ∈ Set.Icc 1 μ.cells.card) :
    cont (swapTableau T k hk hkn hadm) i = cont T (Equiv.swap k (k + 1) i) := by
  unfold cont
  by_cases h1 : i = k
  · subst h1; rw [Equiv.swap_apply_left, cellOf_swapTableau_self]
  by_cases h2 : i = k + 1
  · subst h2; rw [Equiv.swap_apply_right, cellOf_swapTableau_succ]
  rw [Equiv.swap_apply_of_ne_of_ne h1 h2, cellOf_swapTableau_of_ne T hk hkn hadm hi h1 h2]

/-- Two functions that agree off two points of a finset: their products differ by the values
at those points. -/
theorem prod_two_points {α M : Type*} [DecidableEq α] [CommMonoid M] (s : Finset α)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s) (hab : a ≠ b) (f g : α → M)
    (h : ∀ x ∈ s, x ≠ a → x ≠ b → f x = g x) :
    (∏ x ∈ s, f x) * (g a * g b) = (∏ x ∈ s, g x) * (f a * f b) := by
  have hb' : b ∈ s.erase a := Finset.mem_erase.2 ⟨hab.symm, hb⟩
  have hrest : ∏ x ∈ (s.erase a).erase b, f x = ∏ x ∈ (s.erase a).erase b, g x :=
    Finset.prod_congr rfl fun x hx => by
      obtain ⟨hxb, hx'⟩ := Finset.mem_erase.1 hx
      obtain ⟨hxa, hxs⟩ := Finset.mem_erase.1 hx'
      exact h x hxs hxa hxb
  rw [← Finset.mul_prod_erase s f ha, ← Finset.mul_prod_erase s g ha,
    ← Finset.mul_prod_erase _ f hb', ← Finset.mul_prod_erase _ g hb', hrest]
  ac_rfl

/-- Reindexing a product over `Icc 1 n` by the transposition `(k k+1)`. -/
theorem prod_swap_reindex {M : Type*} [CommMonoid M] {n k : ℕ} (hk : 1 ≤ k) (hkn : k + 1 ≤ n)
    (f : ℕ → M) :
    ∏ i ∈ Finset.Icc 1 n, f (Equiv.swap k (k + 1) i) = ∏ i ∈ Finset.Icc 1 n, f i := by
  refine Finset.prod_nbij' (fun i => Equiv.swap k (k + 1) i) (fun i => Equiv.swap k (k + 1) i)
    ?_ ?_ ?_ ?_ ?_
  · intro i hi
    simp only [Finset.mem_Icc] at hi ⊢
    rw [Equiv.swap_apply_def]; split_ifs <;> omega
  · intro i hi
    simp only [Finset.mem_Icc] at hi ⊢
    rw [Equiv.swap_apply_def]; split_ifs <;> omega
  · intro i _; simp
  · intro i _; simp
  · intro i _; rfl

/-- **The swap changes the symmetrizer by the ratio of the two pair weights.** -/
theorem gsym_swap (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    gsym q (swapTableau T k hk hkn hadm) * phi q (axialDist T k) =
      gsym q T * phi q (-axialDist T k) := by
  set S := Finset.Icc 1 μ.cells.card
  set σ := Equiv.swap k (k + 1)
  -- rewrite the swapped contents through `σ`
  have h1 : gsym q (swapTableau T k hk hkn hadm) =
      ∏ i ∈ S, ∏ j ∈ S, (if i < j then phi q (cont T (σ j) - cont T (σ i)) else 1) := by
    refine Finset.prod_congr rfl fun i hi => Finset.prod_congr rfl fun j hj => ?_
    have hi' : i ∈ Set.Icc 1 μ.cells.card := by simpa [S] using hi
    have hj' : j ∈ Set.Icc 1 μ.cells.card := by simpa [S] using hj
    simp only [pairW, cont_swap T hk hkn hadm hi', cont_swap T hk hkn hadm hj']
    rfl
  -- reindex both products by `σ`
  have h2 : (∏ i ∈ S, ∏ j ∈ S, (if i < j then phi q (cont T (σ j) - cont T (σ i)) else 1)) =
      ∏ i ∈ S, ∏ j ∈ S, (if σ i < σ j then phi q (cont T j - cont T i) else 1) := by
    have inner : ∀ i, (∏ j ∈ S, (if i < j then phi q (cont T (σ j) - cont T (σ i)) else 1)) =
        ∏ j ∈ S, (if i < σ j then phi q (cont T j - cont T (σ i)) else 1) := by
      intro i
      refine Eq.trans (Finset.prod_congr rfl fun j _ => ?_) (prod_swap_reindex hk hkn
        (fun j => if i < σ j then phi q (cont T j - cont T (σ i)) else (1 : K)))
      simp [σ]
    simp_rw [inner]
    refine Eq.trans (Finset.prod_congr rfl fun i _ => ?_) (prod_swap_reindex hk hkn
      (fun i => ∏ j ∈ S, if σ i < σ j then phi q (cont T j - cont T i) else (1 : K)))
    simp [σ]
  have hkS : k ∈ S := by simp [S]; omega
  have hk1S : k + 1 ∈ S := by simp [S]; omega
  have hσk : σ k = k + 1 := Equiv.swap_apply_left _ _
  have hσk1 : σ (k + 1) = k := Equiv.swap_apply_right _ _
  rw [h1, h2]
  unfold gsym pairW
  rw [← Finset.prod_product', ← Finset.prod_product']
  have key := prod_two_points (S ×ˢ S) (a := (k, k + 1)) (b := (k + 1, k))
    (Finset.mem_product.2 ⟨hkS, hk1S⟩) (Finset.mem_product.2 ⟨hk1S, hkS⟩)
    (by simp)
    (fun p => if σ p.1 < σ p.2 then phi q (cont T p.2 - cont T p.1) else 1)
    (fun p => if p.1 < p.2 then phi q (cont T p.2 - cont T p.1) else 1)
    (by
      rintro ⟨i, j⟩ hp ha hb
      have hij : σ i < σ j ↔ i < j := by
        simp only [ne_eq, Prod.mk.injEq, not_and] at ha hb
        simp only [σ, Equiv.swap_apply_def]
        split_ifs <;> omega
      simp only [hij])
  simp only [hσk, hσk1,
    show ¬ (k + 1 < k) by omega, show k < k + 1 by omega, if_true, if_false, one_mul,
    mul_one] at key
  rw [axialDist_eq_cont, neg_sub]
  exact key

/-- `phi` agrees with `offDiag` away from `d = ±1`. -/
theorem phi_eq_offDiag {d : ℤ} (hd : 2 ≤ d.natAbs) :
    phi q d = SeminormalRep.offDiag q d := by
  unfold phi SeminormalRep.offDiag
  by_cases h : d < 0
  · rw [if_pos (by omega), if_pos h]
  · rw [if_neg (by omega), if_neg h]

/-- **The symmetrizer symmetrizes every generator.** -/
theorem gsym_symmetrizes (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    diagonal (gsym (μ := μ) q) * SeminormalRep.genMat q k hk hkn =
      (SeminormalRep.genMat q k hk hkn)ᵀ * diagonal (gsym q) := by
  classical
  have hkI : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have hk1I : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  ext T' T
  rw [diagonal_mul, mul_diagonal, transpose_apply]
  by_cases hTT : T' = T
  · subst hTT; ring
  by_cases hadm : SwapAdmissible T k
  · by_cases hs : T' = swapTableau T k hk hkn hadm
    · subst hs
      have hne := SeminormalRep.swapTableau_ne T hk hkn hadm
      have hadm' := swapAdmissible_swapTableau T hk hkn hadm
      have e1 := SeminormalRep.genMat_swap q k hk hkn hadm hne
      have e2 := SeminormalRep.genMat_swap q k hk hkn hadm'
        (SeminormalRep.swapTableau_ne _ hk hkn hadm')
      rw [swapTableau_involutive] at e2
      rw [e1, e2, axialDist_swapTableau]
      have hd := two_le_natAbs_axialDist T hkI hk1I hadm
      have hd' : 2 ≤ (-axialDist T k).natAbs := by rwa [Int.natAbs_neg]
      rw [← phi_eq_offDiag q hd, ← phi_eq_offDiag q hd', gsym_swap q T hk hkn hadm]
      ring
    · rw [SeminormalRep.genMat_apply_of_ne q k hk hkn hTT hadm hs]
      by_cases hadm' : SwapAdmissible T' k
      · by_cases hs' : T = swapTableau T' k hk hkn hadm'
        · exfalso; apply hs
          have := swapTableau_involutive T' hk hkn hadm'
          subst hs'; exact this.symm
        · rw [SeminormalRep.genMat_apply_of_ne q k hk hkn (Ne.symm hTT) hadm' hs']; ring
      · rw [SeminormalRep.genMat_of_not_admissible q k hk hkn (Ne.symm hTT) hadm']; ring
  · rw [SeminormalRep.genMat_of_not_admissible q k hk hkn hTT hadm]
    by_cases hadm' : SwapAdmissible T' k
    · by_cases hs' : T = swapTableau T' k hk hkn hadm'
      · exfalso; apply hadm
        rw [hs']; exact swapAdmissible_swapTableau T' hk hkn hadm'
      · rw [SeminormalRep.genMat_apply_of_ne q k hk hkn (Ne.symm hTT) hadm' hs']; ring
    · rw [SeminormalRep.genMat_of_not_admissible q k hk hkn (Ne.symm hTT) hadm']; ring

/-- **The symmetrizer is positive** for real `q > 1`. -/
theorem gsym_pos (q : ℝ) (hq : 1 < q) (T : StandardYoungTableau μ) : 0 < gsym q T := by
  unfold gsym
  refine Finset.prod_pos fun i _ => Finset.prod_pos fun j _ => ?_
  unfold pairW phi
  split_ifs with h1 h2
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, cont T j - cont T i = -(m : ℤ) :=
      ⟨(-(cont T j - cont T i)).toNat, by omega⟩
    rw [hm, neg_neg]
    exact QOU.Brings.SeminormalHermitian.pair_factor_pos q hq m (by omega)
  · exact one_pos
  · exact one_pos

/-- **Every word times its star has positive trace in every seminormal block**, for real
`q > 1`, with no symmetrizer hypothesis. -/
theorem seminormal_word_pos' {μ : YoungDiagram} (q : ℝ) (hq : 1 < q)
    (l : List (Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) ℝ))
    (hgen : ∀ M ∈ l, ∃ k hk hkn, M = SeminormalRep.genMat q k hk hkn)
    (hne : l.prod ≠ 0) : 0 < (l.prod * l.reverse.prod).trace :=
  QOU.Brings.SeminormalHermitian.seminormal_word_pos q (gsym q) (gsym_pos q hq) l hgen
    (fun k hk hkn => gsym_symmetrizes q k hk hkn) hne

end QOU.Brings.GlobalSymmetrizer

