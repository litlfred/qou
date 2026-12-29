import MathlibExt.Electrical.ElectricalWords

/-!
# Efficient permutations

A permutation `w` of `1, …, 2n+1` is efficient (Lam–Pylyavskyy, Section 4.2) if
`w(1) < w(3) < ⋯ < w(2n+1)`, `w(2) < w(4) < ⋯ < w(2n)` and `w(2i-1) < w(2i)` for `1 ≤ i ≤ n`.
Places and values start at `0` in this file.

* `IsEfficient.of_adj_mul`: efficient permutations are closed under going down in the left weak order.
* `IsEfficient.eq_of_even`: an efficient permutation is determined by the set of its values at the
  places `0, 2, …, 2n`.
* `exists_reduced_of_not_efficient`: a permutation that is not efficient has a reduced word that ends
  in an even letter, or in `i ± 1, i` with `i` odd (letters start at `0`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Section 4.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Equiv

/-- Efficient permutations. Places start at `0`, so the odd places of the source are even here. -/
structure IsEfficient {n : ℕ} (w : Perm (Fin (2 * n + 1))) : Prop where
  /-- `w(1) < w(3) < ⋯` and `w(2) < w(4) < ⋯`. -/
  row : ∀ a b : Fin (2 * n + 1), (a : ℕ) % 2 = (b : ℕ) % 2 → a < b → w a < w b
  /-- `w(1) < w(2)`, `w(3) < w(4)`, …. -/
  col : ∀ a b : Fin (2 * n + 1), (a : ℕ) % 2 = 0 → (a : ℕ) + 1 = b → w a < w b

variable {n : ℕ}

theorem isEfficient_one : IsEfficient (1 : Perm (Fin (2 * n + 1))) :=
  ⟨fun _ _ _ h => h, fun _ _ _ h => Fin.lt_def.mpr (by simp only [Perm.one_apply]; omega)⟩

theorem adj_mul_inv_castSucc {m : ℕ} (w : Perm (Fin (m + 1))) (i : Fin m) :
    (adj i * w) (w⁻¹ i.castSucc) = i.succ := by
  rw [Perm.mul_apply, Perm.inv_def, Equiv.apply_symm_apply, adj_castSucc]

theorem adj_mul_inv_succ {m : ℕ} (w : Perm (Fin (m + 1))) (i : Fin m) :
    (adj i * w) (w⁻¹ i.succ) = i.castSucc := by
  rw [Perm.mul_apply, Perm.inv_def, Equiv.apply_symm_apply, adj_succ]

/-- If `w` has an ascent at `i` and `sᵢ w` is efficient, then `i` stands at an odd and `i + 1` at an
even place of `w`. -/
theorem IsEfficient.parity {w : Perm (Fin (2 * n + 1))} {i : Fin (2 * n)}
    (h : IsEfficient (adj i * w)) (hi : Ascent w i) :
    (w⁻¹ i.castSucc : ℕ) % 2 = 1 ∧ (w⁻¹ i.succ : ℕ) % 2 = 0 := by
  have hp := adj_mul_inv_castSucc w i
  have hq := adj_mul_inv_succ w i
  have hlt : w⁻¹ i.castSucc < w⁻¹ i.succ := hi
  generalize w⁻¹ i.castSucc = p at hp hlt ⊢
  generalize w⁻¹ i.succ = q at hq hlt ⊢
  have hcs := Fin.castSucc_lt_succ (i := i)
  have h0 : (p : ℕ) % 2 ≠ (q : ℕ) % 2 := fun h1 => by
    have := h.row p q h1 hlt
    rw [hp, hq] at this
    exact this.not_gt hcs
  by_contra h1
  have hq1 : (q : ℕ) % 2 = 1 ∧ (p : ℕ) % 2 = 0 := by omega
  have hpq := Fin.lt_def.mp hlt
  let q' : Fin (2 * n + 1) := ⟨q - 1, by omega⟩
  have h2 : (adj i * w) q' < (adj i * w) q := h.col q' q (by simp only [q']; omega)
    (by simp only [q']; omega)
  have h3 : (adj i * w) p ≤ (adj i * w) q' := by
    rcases (show p ≤ q' from Fin.le_def.mpr (by simp only [q']; omega)).eq_or_lt with h4 | h4
    · rw [h4]
    · exact (h.row p q' (by simp only [q']; omega) h4).le
  have := h3.trans_lt h2
  rw [hp, hq] at this
  exact this.not_gt hcs

/-- Going down in the left weak order keeps the order of values in place. -/
theorem lt_of_adj_mul_lt {m : ℕ} {w : Perm (Fin (m + 1))} {i : Fin m} (hi : Ascent w i)
    {a b : Fin (m + 1)} (hab : a < b) (h : (adj i * w) a < (adj i * w) b) : w a < w b := by
  by_contra hn
  have hne : w b < w a := lt_of_le_of_ne (not_lt.mp hn) fun h => hab.ne' (w.injective h)
  have hv : ∀ c, (w c ≠ i.castSucc ∧ w c ≠ i.succ ∧ (adj i * w) c = w c) ∨
      (w c = i.castSucc ∧ (adj i * w) c = i.succ) ∨ (w c = i.succ ∧ (adj i * w) c = i.castSucc) := by
    intro c
    by_cases h1 : w c = i.castSucc
    · exact Or.inr (Or.inl ⟨h1, by rw [Perm.mul_apply, h1, adj_castSucc]⟩)
    · by_cases h2 : w c = i.succ
      · exact Or.inr (Or.inr ⟨h2, by rw [Perm.mul_apply, h2, adj_succ]⟩)
      · exact Or.inl ⟨h1, h2, by
          rw [Perm.mul_apply, adj_of_ne]
          · exact fun h => h1 (Fin.ext h)
          · exact fun h => h2 (Fin.ext h)⟩
  have ha := hv a
  have hb := hv b
  simp only [Fin.ext_iff, Fin.lt_def, Fin.coe_castSucc, Fin.val_succ, ne_eq] at ha hb h hne
  -- the only pair whose order changes is `i + 1, i`
  have h1 : (w a : ℕ) = i + 1 ∧ (w b : ℕ) = i := by omega
  have h2 : a = w⁻¹ i.succ := by rw [Perm.eq_inv_iff_eq]; exact Fin.ext h1.1
  have h3 : b = w⁻¹ i.castSucc := by rw [Perm.eq_inv_iff_eq]; exact Fin.ext h1.2
  rw [h2, h3] at hab
  exact hab.not_gt hi

theorem IsEfficient.of_adj_mul {w : Perm (Fin (2 * n + 1))} {i : Fin (2 * n)}
    (h : IsEfficient (adj i * w)) (hi : Ascent w i) : IsEfficient w :=
  ⟨fun a b h1 h2 => lt_of_adj_mul_lt hi h2 (h.row a b h1 h2),
    fun a b h1 h2 => lt_of_adj_mul_lt hi (Fin.lt_def.mpr (by omega)) (h.col a b h1 h2)⟩

/-- An efficient permutation is determined by its set of values at the even places. -/
theorem IsEfficient.eq_of_even {w v : Perm (Fin (2 * n + 1))} (hw : IsEfficient w)
    (hv : IsEfficient v)
    (h : ∀ x, (w⁻¹ x : ℕ) % 2 = 0 ↔ (v⁻¹ x : ℕ) % 2 = 0) : w = v := by
  have key : ∀ r : ℕ, (∀ x, (w⁻¹ x : ℕ) % 2 = r ↔ (v⁻¹ x : ℕ) % 2 = r) →
      ∀ a : Fin (2 * n + 1), (a : ℕ) % 2 = r → w a = v a := by
    intro r hr
    have hmw : StrictMono fun a : {a : Fin (2 * n + 1) // (a : ℕ) % 2 = r} => w a.1 :=
      fun a b hab => hw.row a.1 b.1 (a.2.trans b.2.symm) hab
    have hmv : StrictMono fun a : {a : Fin (2 * n + 1) // (a : ℕ) % 2 = r} => v a.1 :=
      fun a b hab => hv.row a.1 b.1 (a.2.trans b.2.symm) hab
    have hrange : ∀ u : Perm (Fin (2 * n + 1)),
        Set.range (fun a : {a : Fin (2 * n + 1) // (a : ℕ) % 2 = r} => u a.1)
          = {x | (u⁻¹ x : ℕ) % 2 = r} := fun u => by
      ext x
      constructor
      · rintro ⟨a, rfl⟩
        simp only [Set.mem_setOf_eq, Perm.inv_def, Equiv.symm_apply_apply]
        exact a.2
      · exact fun hx => ⟨⟨u⁻¹ x, hx⟩, Equiv.apply_symm_apply _ _⟩
    have := (StrictMono.range_inj hmw hmv).mp (by
      rw [hrange, hrange]; ext x; exact hr x)
    exact fun a ha => congrFun this ⟨a, ha⟩
  refine Equiv.ext fun a => ?_
  rcases Nat.mod_two_eq_zero_or_one (a : ℕ) with ha | ha
  · exact key 0 h a ha
  · exact key 1 (fun x => by have := h x; omega) a ha

/-! ## Reduced words from the right -/

section Right

variable {m : ℕ}

theorem wordPerm_reverse (l : List (Fin m)) : wordPerm l.reverse = (wordPerm l)⁻¹ := by
  rw [wordPerm, wordPerm, List.prod_inv_reverse, List.map_reverse, List.map_map]
  congr 3

theorem IsReduced.reverse {l : List (Fin m)} {w} (h : IsReduced l w) : IsReduced l.reverse w⁻¹ := by
  rw [isReduced_iff] at h ⊢
  refine ⟨by rw [wordPerm_reverse, h.1], fun l' hl' => ?_⟩
  have := h.2 l'.reverse (by rw [wordPerm_reverse, hl', inv_inv])
  rwa [List.length_reverse] at this ⊢

/-- If `w(i) < w(i + 1)`, a reduced word of `w` and the letter `i` form a reduced word of `w sᵢ`. -/
theorem IsReduced.append_singleton {l : List (Fin m)} {w} (h : IsReduced l w) {i : Fin m}
    (hi : w i.castSucc < w i.succ) : IsReduced (l ++ [i]) (w * adj i) := by
  have h1 : IsReduced (i :: l.reverse) (adj i * w⁻¹) :=
    h.reverse.cons (by rw [Ascent, inv_inv]; exact hi)
  have h2 := h1.reverse
  rwa [List.reverse_cons, List.reverse_reverse, mul_inv_rev, inv_inv, adj_inv] at h2

theorem mul_adj_castSucc (w : Perm (Fin (m + 1))) (i : Fin m) :
    (w * adj i) i.castSucc = w i.succ := by rw [Perm.mul_apply, adj_castSucc]

theorem mul_adj_succ (w : Perm (Fin (m + 1))) (i : Fin m) :
    (w * adj i) i.succ = w i.castSucc := by rw [Perm.mul_apply, adj_succ]

/-- If `w(i) > w(i + 1)`, then `w` has a reduced word that ends in `i`. -/
theorem exists_append_singleton {w : Perm (Fin (m + 1))} {i : Fin m} (hi : w i.succ < w i.castSucc) :
    ∃ l, IsReduced l (w * adj i) ∧ IsReduced (l ++ [i]) w := by
  obtain ⟨l, hl⟩ := exists_isReduced (w * adj i)
  refine ⟨l, hl, ?_⟩
  have := hl.append_singleton (i := i) (by rwa [mul_adj_castSucc, mul_adj_succ])
  rwa [mul_assoc, adj_mul_self, mul_one] at this

end Right

/-- A permutation that is not efficient has a reduced word that ends in an even letter, or in `j, i`
with `i` odd and `j = i ± 1`. -/
theorem exists_reduced_of_not_efficient {w : Perm (Fin (2 * n + 1))} (h : ¬ IsEfficient w) :
    (∃ (i : Fin (2 * n)) (l : List (Fin (2 * n))) (w' : Perm (Fin (2 * n + 1))), (i : ℕ) % 2 = 0 ∧
      IsReduced l w' ∧ IsReduced (l ++ [i]) w) ∨
    ∃ (i j : Fin (2 * n)) (l : List (Fin (2 * n))) (w' : Perm (Fin (2 * n + 1))), (i : ℕ) % 2 = 1 ∧
      ((i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) ∧ IsReduced (l ++ [i]) w' ∧ IsReduced (l ++ [j, i]) w := by
  by_cases h1 : ∃ i : Fin (2 * n), (i : ℕ) % 2 = 0 ∧ w i.succ < w i.castSucc
  · obtain ⟨i, hi, hlt⟩ := h1
    obtain ⟨l, hl, hl'⟩ := exists_append_singleton hlt
    exact Or.inl ⟨i, l, _, hi, hl, hl'⟩
  push_neg at h1
  have hcol : ∀ a b : Fin (2 * n + 1), (a : ℕ) % 2 = 0 → (a : ℕ) + 1 = b → w a < w b := by
    intro a b ha hab
    have := h1 ⟨a, by omega⟩ ha
    refine lt_of_le_of_ne ?_ fun h => absurd (congrArg Fin.val (w.injective h)) (by omega)
    convert this using 2
    all_goals first | rfl | exact Fin.ext hab.symm | (apply Fin.ext; simp; done) | (apply Fin.ext; simp; omega) | skip
  -- neighbours of the same parity in the wrong order
  obtain ⟨p, hp, hlt⟩ : ∃ p : ℕ, ∃ hp : p + 2 < 2 * n + 1, w ⟨p + 2, hp⟩ < w ⟨p, by omega⟩ := by
    by_contra hn
    push_neg at hn
    refine h ⟨fun a b hab hlt => ?_, hcol⟩
    have key : ∀ k, ∀ hk : (a : ℕ) + 2 * (k + 1) < 2 * n + 1, w a < w ⟨a + 2 * (k + 1), hk⟩ := by
      have step : ∀ p, ∀ hp : p + 2 < 2 * n + 1, w ⟨p, by omega⟩ < w ⟨p + 2, hp⟩ := fun p hp =>
        lt_of_le_of_ne (hn p hp) fun h => absurd (congrArg Fin.val (w.injective h)) (by simp)
      intro k
      induction k with
      | zero => exact fun hk => step a hk
      | succ k ih => exact fun hk => (ih (by omega)).trans (step _ hk)
    have hlt' := Fin.lt_def.mp hlt
    have := key ((b - a) / 2 - 1) (by omega)
    convert this using 2
    exact Fin.ext (by simp only; omega)
  refine Or.inr ?_
  let i₀ : Fin (2 * n) := ⟨p, by omega⟩
  let i₁ : Fin (2 * n) := ⟨p + 1, by omega⟩
  have a0 : adj i₀ ⟨p, by omega⟩ = ⟨p + 1, by omega⟩ := adj_castSucc i₀
  have a0' : adj i₀ ⟨p + 1, by omega⟩ = ⟨p, by omega⟩ := adj_succ i₀
  have a0'' : adj i₀ ⟨p + 2, hp⟩ = ⟨p + 2, hp⟩ :=
    adj_of_ne _ _ (by simp only [i₀]; omega) (by simp only [i₀]; omega)
  have a1 : adj i₁ ⟨p + 1, by omega⟩ = ⟨p + 2, hp⟩ := adj_castSucc i₁
  have a1' : adj i₁ ⟨p + 2, hp⟩ = ⟨p + 1, by omega⟩ := adj_succ i₁
  have a1'' : adj i₁ ⟨p, by omega⟩ = ⟨p, by omega⟩ :=
    adj_of_ne _ _ (by simp only [i₁]; omega) (by simp only [i₁]; omega)
  rcases Nat.mod_two_eq_zero_or_one p with h2 | h2
  · -- `w(p + 1) > w(p) > w(p + 2)`
    have h3 : w ⟨p, by omega⟩ < w ⟨p + 1, by omega⟩ := hcol _ _ h2 rfl
    have h4 : (w * adj i₁) ⟨p + 1, by omega⟩ < (w * adj i₁) ⟨p, by omega⟩ := by
      rw [Perm.mul_apply, Perm.mul_apply, a1, a1'']; exact hlt
    obtain ⟨l, hl, hl'⟩ := exists_append_singleton (i := i₀) h4
    have h5 : IsReduced ((l ++ [i₀]) ++ [i₁]) (w * adj i₁ * adj i₁) :=
      hl'.append_singleton (by rw [mul_adj_castSucc, mul_adj_succ]; exact hlt.trans h3)
    rw [mul_assoc, adj_mul_self, mul_one, List.append_assoc] at h5
    have h6 : (w * adj i₁ * adj i₀) ⟨p + 1, by omega⟩ < (w * adj i₁ * adj i₀) ⟨p + 2, hp⟩ := by
      rw [Perm.mul_apply, Perm.mul_apply, Perm.mul_apply, Perm.mul_apply, a0', a0'', a1', a1'']
      exact h3
    exact ⟨i₁, i₀, l, _, by simp only [i₁]; omega, Or.inr rfl, hl.append_singleton (i := i₁) h6, h5⟩
  · -- `w(p) > w(p + 2) > w(p + 1)`
    have h3 : w ⟨p + 1, by omega⟩ < w ⟨p + 2, hp⟩ := hcol _ _ (by simp only; omega) rfl
    have h4 : (w * adj i₀) ⟨p + 2, hp⟩ < (w * adj i₀) ⟨p + 1, by omega⟩ := by
      rw [Perm.mul_apply, Perm.mul_apply, a0', a0'']; exact hlt
    obtain ⟨l, hl, hl'⟩ := exists_append_singleton (i := i₁) h4
    have h5 : IsReduced ((l ++ [i₁]) ++ [i₀]) (w * adj i₀ * adj i₀) :=
      hl'.append_singleton (by rw [mul_adj_castSucc, mul_adj_succ]; exact h3.trans hlt)
    rw [mul_assoc, adj_mul_self, mul_one, List.append_assoc] at h5
    have h6 : (w * adj i₀ * adj i₁) ⟨p, by omega⟩ < (w * adj i₀ * adj i₁) ⟨p + 1, by omega⟩ := by
      rw [Perm.mul_apply, Perm.mul_apply, Perm.mul_apply, Perm.mul_apply, a1, a1'', a0, a0'']
      exact h3
    exact ⟨i₀, i₁, l, _, h2, Or.inl rfl, hl.append_singleton (i := i₀) h6, h5⟩

end MathlibExt.Electrical.Cells
