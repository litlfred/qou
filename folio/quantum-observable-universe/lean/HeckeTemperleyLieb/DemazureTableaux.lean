import HeckeTemperleyLieb.DemazureStandardColumns
import HeckeTemperleyLieb.DemazureFiberTrace

/-!
# Demazure characters as sums over standard column sequences

A sequence `(C₁, …, C_r)` of subsets of `{0, …, n}` with sizes `k₁, …, k_r` is *standard below* `w` when
there are `w ≥ τ₁ ≥ ⋯ ≥ τ_r` in the Bruhat order with `C_j = τ_j({0, …, k_j - 1})` (`IsStd`). Then

  `π_w (∏_j x₀ ⋯ x_{k_j - 1}) = ∑ ∏_j x^{C_j}`    (`demPerm_prod_colMon`),

the sum over the sequences standard below `w`. For a partition `λ` with column lengths `k_j` the left
side is the Demazure character `D_w(λ)`. So `D_w(λ)` has non-negative coefficients and grows with `w`.
-/

set_option autoImplicit false

universe v

namespace Demazure

open MvPolynomial Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Machinery.BruhatRank QOU.Machinery.CoxeterBruhat

variable {n : ℕ}

/-- The sequence `Cs` has a chain of lifts `w ≥ τ₁ ≥ τ₂ ≥ ⋯` with `τ_j({0, …, k_j - 1}) = C_j`. -/
def IsStd : Perm (Fin (n + 1)) → List ℕ → List (Finset (Fin (n + 1))) → Prop
  | _, [], [] => True
  | w, k :: ks, C :: Cs => ∃ τ, Le τ w ∧ col τ k = C ∧ IsStd τ ks Cs
  | _, [], _ :: _ => False
  | _, _ :: _, [] => False

instance decIsStd : ∀ (w : Perm (Fin (n + 1))) (ks : List ℕ) (Cs : List (Finset (Fin (n + 1)))),
    Decidable (IsStd w ks Cs)
  | _, [], [] => isTrue trivial
  | w, k :: ks, C :: Cs => by
    haveI : ∀ τ : Perm (Fin (n + 1)), Decidable (IsStd τ ks Cs) := fun τ => decIsStd τ ks Cs
    unfold IsStd
    infer_instance
  | _, [], _ :: _ => isFalse id
  | _, _ :: _, [] => isFalse id

theorem IsStd.mono {u w : Perm (Fin (n + 1))} (h : Le u w) :
    ∀ {ks : List ℕ} {Cs : List (Finset (Fin (n + 1)))}, IsStd u ks Cs → IsStd w ks Cs
  | [], [], _ => trivial
  | _ :: _, _ :: _, ⟨τ, h1, h2, h3⟩ => ⟨τ, h1.trans h, h2, h3⟩

theorem IsStd.length : ∀ {w : Perm (Fin (n + 1))} {ks : List ℕ} {Cs : List (Finset (Fin (n + 1)))},
    IsStd w ks Cs → Cs.length = ks.length
  | _, [], [], _ => rfl
  | _, _ :: _, _ :: _, ⟨_, _, _, h⟩ => congrArg Nat.succ h.length

/-- The sequences of `r` subsets. -/
def seqs (n : ℕ) : ℕ → Finset (List (Finset (Fin (n + 1))))
  | 0 => {[]}
  | r + 1 => (Finset.univ ×ˢ seqs n r).image fun p => p.1 :: p.2

theorem mem_seqs : ∀ {r : ℕ} {Cs : List (Finset (Fin (n + 1)))}, Cs ∈ seqs n r ↔ Cs.length = r
  | 0, Cs => by simp [seqs]
  | r + 1, [] => by simp [seqs]
  | r + 1, C :: Cs => by simp [seqs, mem_seqs]

/-- The column sequences that are standard below `w`. -/
def std (w : Perm (Fin (n + 1))) (ks : List ℕ) : Finset (List (Finset (Fin (n + 1)))) :=
  (seqs n ks.length).filter (IsStd w ks)

theorem mem_std {w : Perm (Fin (n + 1))} {ks : List ℕ} {Cs : List (Finset (Fin (n + 1)))} :
    Cs ∈ std w ks ↔ IsStd w ks Cs := by
  rw [std, Finset.mem_filter, mem_seqs]
  exact ⟨fun h => h.2, fun h => ⟨h.length, h⟩⟩

theorem std_mono {u w : Perm (Fin (n + 1))} (h : Le u w) (ks : List ℕ) : std u ks ⊆ std w ks :=
  fun _ hT => mem_std.2 ((mem_std.1 hT).mono h)

/-- **The Demazure character formula by standard column sequences**, for any list of column lengths. -/
theorem demPerm_prod_colMon : ∀ (ks : List ℕ) (w : Perm (Fin (n + 1))),
    demPerm w (ks.map fun k => colMon (col 1 k)).prod = ∑ T ∈ std w ks, (T.map colMon).prod
  | [], w => by
    have h : std w [] = {[]} := by
      ext T; rw [mem_std, Finset.mem_singleton]
      cases T with
      | nil => exact iff_of_true trivial rfl
      | cons C T => exact iff_of_false id (List.cons_ne_nil _ _)
    have h1 : ∀ u : Perm (Fin (n + 1)), demPerm u 1 = 1 := fun u => by
      induction u using perm_induction with
      | h1 => exact demPerm_one 1
      | hs i u hu ih => rw [demPerm_sw_mul hu, ih, dem_of_swap (castSucc_ne_succ' i) (map_one _)]
    simp [h, h1]
  | k :: ks, w => by
    obtain ⟨S, m, hS, hm, hg⟩ := demPerm_colMon_mul k w
    have h : std w (k :: ks) = S.biUnion fun C => (std (m C) ks).image (C :: ·) := by
      ext T
      simp only [Finset.mem_biUnion, Finset.mem_image, mem_std]
      constructor
      · intro hT
        cases T with
        | nil => exact hT.elim
        | cons C T =>
          obtain ⟨τ, h1, h2, h3⟩ := hT
          have hC := (hS C).2 ⟨τ, h1, h2⟩
          exact ⟨C, hC, T, h3.mono ((hm C hC).2.2 τ h1 h2), rfl⟩
      · rintro ⟨C, hC, T, hT, rfl⟩
        exact ⟨m C, (hm C hC).1, (hm C hC).2.1, hT⟩
    rw [List.map_cons, List.prod_cons, hg, h, Finset.sum_biUnion]
    · refine Finset.sum_congr rfl fun C _ => ?_
      rw [demPerm_prod_colMon ks (m C), Finset.mul_sum,
        Finset.sum_image fun _ _ _ _ h => (List.cons.inj h).2]
      exact Finset.sum_congr rfl fun T _ => by rw [List.map_cons, List.prod_cons]
    · intro C _ D _ hne
      refine Finset.disjoint_left.2 fun T hT hT' => hne ?_
      obtain ⟨_, _, rfl⟩ := Finset.mem_image.1 hT
      obtain ⟨_, _, h⟩ := Finset.mem_image.1 hT'
      exact (List.cons.inj h).1.symm

/-! ## The least and the greatest permutation -/

theorem one_le (w : Perm (Fin (n + 1))) : Le 1 w := by
  induction w using perm_induction with
  | h1 => exact Le.refl 1
  | hs i u hu ih => exact ih.trans ((if_pos hu : star i u = _) ▸ le_star i u)

theorem le_longest (w : Perm (Fin (n + 1))) : Le w (longest n) := by
  induction w using perm_induction with
  | h1 => exact one_le _
  | hs i u hu ih =>
    have h1 : star i (longest n) = longest n := if_neg fun h => by
      have h2 : (longest n)⁻¹ = longest n := 
        inv_eq_of_mul_eq_one_left (Equiv.ext fun x => Fin.rev_rev x)
      rw [Asc, h2] at h
      exact absurd (Fin.rev_lt_rev.1 h) (Fin.castSucc_lt_succ (i := i)).asymm
    exact h1 ▸ (if_pos hu : star i u = _) ▸ ih.star i

/-- The rank order is the Bruhat order of the Coxeter system. -/
theorem le_iff_bruhatLe {u w : Perm (Fin (n + 1))} :
    Le u w ↔ BruhatLe (permCoxeterSystem n) u w :=
  ⟨bruhatLe_of_rk_le, fun h => rk_le_of_bruhatLe h⟩

/-! ## Partitions -/

/-- The column lengths of a shape. -/
def cols (μ : YoungDiagram) : List ℕ := (List.range (μ.rowLen 0)).map μ.colLen

theorem xpow_eq (μ : YoungDiagram) :
    xpow n μ = ((cols μ).map fun k => colMon (col (1 : Perm (Fin (n + 1))) k)).prod := by
  have hl : ∀ (f : ℕ → MvPolynomial (Fin (n + 1)) ℤ) (N : ℕ),
      ((List.range N).map f).prod = ∏ j ∈ Finset.range N, f j := fun f N => by
    induction N with
    | zero => rfl
    | succ N ih => rw [List.range_succ, List.map_append, List.prod_append, ih, Finset.prod_range_succ,
        List.map_singleton, List.prod_singleton]
  have hc : ∀ j, colMon (col (1 : Perm (Fin (n + 1))) (μ.colLen j)) =
      ∏ y : Fin (n + 1), if (y : ℕ) < μ.colLen j then X y else 1 := fun j => by
    rw [colMon, col, Finset.prod_filter]; simp
  rw [cols, List.map_map, hl, xpow]
  simp only [Function.comp_apply, hc]
  rw [Finset.prod_comm]
  refine Finset.prod_congr rfl fun y _ => ?_
  have hf : (Finset.range (μ.rowLen 0)).filter (fun j => (y : ℕ) < μ.colLen j) =
      Finset.range (μ.rowLen y) := by
    ext j
    rw [Finset.mem_filter, Finset.mem_range, Finset.mem_range, ← YoungDiagram.mem_iff_lt_colLen,
      ← YoungDiagram.mem_iff_lt_rowLen, ← YoungDiagram.mem_iff_lt_rowLen]
    exact ⟨fun h => h.2, fun h => ⟨μ.up_left_mem (Nat.zero_le _) le_rfl h, h⟩⟩
  rw [← Finset.prod_filter, hf, Finset.prod_const, Finset.card_range]

/-- **The Demazure character of a partition** is the sum of `x^T` over the column sequences standard
below `w`. -/
theorem demChar_eq_sum (w : Perm (Fin (n + 1))) (μ : YoungDiagram) :
    demChar w μ = ∑ T ∈ std w (cols μ), (T.map colMon).prod := by
  rw [demChar, xpow_eq, demPerm_prod_colMon]

/-- The columns `{0, …, k_j - 1}` are standard below every `w`. -/
theorem highest_mem_std (w : Perm (Fin (n + 1))) : ∀ ks : List ℕ, ks.map (col 1) ∈ std w ks
  | [] => mem_std.2 trivial
  | _ :: ks => mem_std.2 ⟨1, one_le w, rfl, mem_std.1 (highest_mem_std 1 ks)⟩

/-- The value `x^T` of a column sequence. -/
def seqVal {R : Type*} [CommRing R] (x : Fin (n + 1) → R) (T : List (Finset (Fin (n + 1)))) : R :=
  (T.map fun C => ∏ y ∈ C, x y).prod

theorem aeval_demChar {R : Type*} [CommRing R] (x : Fin (n + 1) → R) (w : Perm (Fin (n + 1)))
    (μ : YoungDiagram) : aeval x (demChar w μ) = ∑ T ∈ std w (cols μ), seqVal x T := by
  rw [demChar_eq_sum, map_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [map_list_prod, List.map_map, seqVal]
  congr 2
  funext C
  simp [colMon]

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem seqVal_pos {x : Fin (n + 1) → R} (hx : ∀ y, 0 < x y) (T : List (Finset (Fin (n + 1)))) :
    0 < seqVal x T := by
  induction T with
  | nil => simp [seqVal]
  | cons C T ih =>
    rw [seqVal, List.map_cons, List.prod_cons]
    exact mul_pos (Finset.prod_pos fun y _ => hx y) ih

/-- **`rem:demazure-fiber-share`.** `B_w = std w (cols μ)` is the set of the column sequences of shape
`μ` that are standard below `w`.

* `D_w(λ) = ∑_{T ∈ B_w} x^T`, over every commutative ring;
* `B_u ⊆ B_w` for `u ≤ w` in the Bruhat order, and the columns `{0, …, k_j - 1}` are in every `B_w`;
* at positive `x` in an ordered commutative ring, `0 < x^λ ≤ D_u(λ) ≤ D_w(λ)` for `u ≤ w`;
* so a `t` with `t · D_{w₀}(λ) = D_w(λ)` satisfies `0 < t ≤ 1`;
* at `x = 1`, `D_w(λ)` is the number of elements of `B_w`, and `B_{w₀}` has as many elements as there
  are semistandard tableaux of shape `λ` with entries in `{0, …, n}`. -/
theorem demazure_share (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n + 1) :
    (∀ (S : Type v) [CommRing S] (x : Fin (n + 1) → S) (w : Perm (Fin (n + 1))),
      aeval x (demChar w μ) = ∑ T ∈ std w (cols μ), seqVal x T) ∧
    (∀ u w : Perm (Fin (n + 1)), BruhatLe (permCoxeterSystem n) u w →
      std u (cols μ) ⊆ std w (cols μ)) ∧
    (∀ w : Perm (Fin (n + 1)), (cols μ).map (col 1) ∈ std w (cols μ)) ∧
    (∀ x : Fin (n + 1) → R, (∀ y, 0 < x y) → ∀ u w : Perm (Fin (n + 1)),
      BruhatLe (permCoxeterSystem n) u w →
        0 < ∏ y, x y ^ μ.rowLen y ∧ ∏ y, x y ^ μ.rowLen y ≤ aeval x (demChar u μ) ∧
          aeval x (demChar u μ) ≤ aeval x (demChar w μ)) ∧
    (∀ x : Fin (n + 1) → R, (∀ y, 0 < x y) → ∀ (w : Perm (Fin (n + 1))) (t : R),
      t * aeval x (demChar (longest n) μ) = aeval x (demChar w μ) → 0 < t ∧ t ≤ 1) ∧
    (∀ w : Perm (Fin (n + 1)), aeval (fun _ => (1 : ℤ)) (demChar w μ) = (std w (cols μ)).card) ∧
    (std (longest n) (cols μ)).card = (tableaux μ (n + 1)).card := by
  have hmono : ∀ x : Fin (n + 1) → R, (∀ y, 0 < x y) → ∀ u w : Perm (Fin (n + 1)), Le u w →
      aeval x (demChar u μ) ≤ aeval x (demChar w μ) := fun x hx u w h => by
    rw [aeval_demChar, aeval_demChar]
    exact Finset.sum_le_sum_of_subset_of_nonneg (std_mono h _) fun T _ _ => (seqVal_pos hx T).le
  have hone : ∀ x : Fin (n + 1) → R, aeval x (demChar 1 μ) = ∏ y, x y ^ μ.rowLen y := fun x => by
    rw [demChar, demPerm_one, xpow]; simp
  have hpos : ∀ x : Fin (n + 1) → R, (∀ y, 0 < x y) → 0 < ∏ y, x y ^ μ.rowLen y :=
    fun x hx => Finset.prod_pos fun y _ => pow_pos (hx y) _
  have hcard : ∀ w : Perm (Fin (n + 1)),
      aeval (fun _ => (1 : ℤ)) (demChar w μ) = (std w (cols μ)).card := fun w => by
    rw [aeval_demChar]
    simp [seqVal]
  refine ⟨fun S _ x w => aeval_demChar x w μ, fun u w h => std_mono (le_iff_bruhatLe.2 h) _,
    fun w => highest_mem_std w _, fun x hx u w h => ⟨hpos x hx, hone x ▸ hmono x hx 1 u (one_le u),
      hmono x hx u w (le_iff_bruhatLe.2 h)⟩, fun x hx w t ht => ?_, hcard, ?_⟩
  · have h1 : 0 < aeval x (demChar w μ) := (hone x ▸ hpos x hx).trans_le (hmono x hx 1 w (one_le w))
    have h2 := hmono x hx w _ (le_longest w)
    have h3 := h1.trans_le h2
    refine ⟨(mul_pos_iff_of_pos_right h3).1 (ht.symm ▸ h1), le_of_mul_le_mul_right ?_ h3⟩
    rwa [ht, one_mul]
  · have h := demChar_longest μ hμ fun _ => (1 : ℤ)
    rw [hcard] at h
    simpa using h

end Ordered

end Demazure
