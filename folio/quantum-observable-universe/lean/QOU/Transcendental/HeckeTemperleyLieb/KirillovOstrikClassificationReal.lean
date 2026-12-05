import QOU.BringsSurface.KirillovOstrikHigherLevels
import QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikE8PositivityReal

/-!
# Twist + `S`-positivity leave exactly the Kirillov–Ostrik list, up to level 120

For a level `k` and a set `S` of nonzero labels put
`A_S = L_0 ⊕ ⨁_{j ∈ S} L_j` and call `A_S` **`S`-positive** when every row sum
`Σ_{j ∈ {0} ∪ S} sin(πn(j+1)/(k+2))`, `n = 1, …, k+1`, is `≥ 0`. Kirillov–Ostrik's
modular-invariance step (cited) says an étale algebra is `S`-positive, and every summand has
trivial twist. This module has one theorem, `kirillovOstrik_classification_upto_120`: for
`k ≤ 120` and `S` a nonempty set of nonzero trivial-twist labels, `A_S` is `S`-positive iff it is
`D_{2n}` (`S = {k}`, `4 ∣ k`), `E₆` (`k = 10`, `S = {6}`) or `E₈` (`k = 28`,
`S = {10, 18, 28}`). These are exactly KO's commutative algebras other than `L_0`.

Ingredients: the two-label classification `pairAlgebraLabels_upto_120` (Core) with the bridge
`kirillovOstrik_archimedean_step`; the sign certificates `higherCerts` (Core) for `|S| ≥ 2`; and
`e8_level28_positivity` for `E₈`. The real-number step inside is the same sign bridge, applied
group by group.
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikClassificationReal

open Real QOU.BringsSurface.KirillovOstrikADE QOU.BringsSurface.KirillovOstrikHigherLevels
open QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikSPositivityReal
open QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikE8PositivityReal

/-- The row-sum term `sin(πn(j+1)/(k+2))`. -/
noncomputable def rowTerm (k n j : ℕ) : ℝ := sin (π * ((n * (j + 1) : ℕ) : ℝ) / ((k + 2 : ℕ) : ℝ))

/-- `A_S = L_0 ⊕ ⨁_{j∈S} L_j` is `S`-positive at level `k`. -/
def SPositive (k : ℕ) (S : Finset ℕ) : Prop :=
  ∀ n ∈ Finset.Icc 1 (k + 1), 0 ≤ ∑ j ∈ insert 0 S, rowTerm k n j

/-- **Kirillov–Ostrik to level 120.** For `k ≤ 120` and `S` a nonempty set of nonzero
trivial-twist labels, `L_0 ⊕ ⨁_{j∈S} L_j` is `S`-positive iff it is `D_{2n}`, `E₆` or `E₈`. -/
theorem kirillovOstrik_classification_upto_120 (k : ℕ) (hk : k ≤ 120) (S : Finset ℕ)
    (hS : S ⊆ (trivialTwistLabels k).erase 0) (hne : S.Nonempty) :
    SPositive k S ↔ (S = {k} ∧ 4 ∣ k) ∨ (k = 10 ∧ S = {6}) ∨ (k = 28 ∧ S = e8Labels) := by
  have key := kirillovOstrik_archimedean_step.1
  have hN : (0 : ℝ) < ((k + 2 : ℕ) : ℝ) := by positivity
  have h0S : (0 : ℕ) ∉ S := fun h => by simpa using hS h
  -- group sums carry their combinatorial sign
  have groupReal : ∀ n g, groupShape g = true →
      ∃ c : ℝ, 0 < c ∧ (g.map (rowTerm k n)).sum = (groupSign k n g : ℝ) * c := by
    intro n g hg
    match g, hg with
    | [a], _ =>
      obtain ⟨c, hc, h⟩ := key (k + 2) (n * (a + 1)) (by omega)
      refine ⟨c, hc, ?_⟩
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, rowTerm,
        groupSign]
      exact h
    | [a, b], hab =>
      have hab' : a ≤ b := by simpa [groupShape] using hab
      obtain ⟨c1, hc1, h1⟩ := key (2 * (k + 2)) (n * (a + b + 2)) (by omega)
      obtain ⟨c2, hc2, h2⟩ := key (2 * (k + 2)) (n * (b - a) + (k + 2)) (by omega)
      refine ⟨2 * c1 * c2, by positivity, ?_⟩
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, rowTerm,
        groupSign]
      rw [sin_add_sin]
      have e1 : (π * ((n * (a + 1) : ℕ) : ℝ) / ((k + 2 : ℕ) : ℝ) +
          π * ((n * (b + 1) : ℕ) : ℝ) / ((k + 2 : ℕ) : ℝ)) / 2 =
          π * ((n * (a + b + 2) : ℕ) : ℝ) / ((2 * (k + 2) : ℕ) : ℝ) := by
        push_cast; field_simp; ring
      have e2 : cos ((π * ((n * (a + 1) : ℕ) : ℝ) / ((k + 2 : ℕ) : ℝ) -
          π * ((n * (b + 1) : ℕ) : ℝ) / ((k + 2 : ℕ) : ℝ)) / 2) =
          sin (π * ((n * (b - a) + (k + 2) : ℕ) : ℝ) / ((2 * (k + 2) : ℕ) : ℝ)) := by
        rw [← cos_neg, ← sin_add_pi_div_two]
        congr 1
        have hba : ((b - a : ℕ) : ℝ) = (b : ℝ) - a := Nat.cast_sub hab'
        push_cast [hba]; field_simp; ring
      rw [e1, e2, h1, h2]
      push_cast; ring
  -- a valid certificate makes the row sum negative
  have certNeg : ∀ a p n, certOK k a p n = true → a.Nodup →
      (a.map (rowTerm k n)).sum < 0 := by
    intro a p n hc _
    simp only [certOK, Bool.and_eq_true, List.all_eq_true, List.any_eq_true,
      decide_eq_true_eq] at hc
    obtain ⟨⟨⟨⟨⟨hperm, hshape⟩, _⟩, _⟩, hle⟩, ⟨g0, hg0, hlt⟩⟩ := hc
    have hsum : (a.map (rowTerm k n)).sum = (p.map fun g => (g.map (rowTerm k n)).sum).sum := by
      rw [← (List.isPerm_iff.mp hperm).map (rowTerm k n) |>.sum_eq, List.map_flatten,
        List.sum_flatten, List.map_map]
      rfl
    rw [hsum]
    have nonpos : ∀ g ∈ p, (g.map (rowTerm k n)).sum ≤ 0 := by
      intro g hg
      obtain ⟨c, hc, h⟩ := groupReal n g (hshape g hg)
      rw [h]
      have : (groupSign k n g : ℝ) ≤ 0 := by exact_mod_cast hle g hg
      nlinarith
    have neg0 : (g0.map (rowTerm k n)).sum < 0 := by
      obtain ⟨c, hc, h⟩ := groupReal n g0 (hshape g0 hg0)
      rw [h]
      have : (groupSign k n g0 : ℝ) < 0 := by exact_mod_cast hlt
      nlinarith
    have auxle : ∀ l : List ℝ, (∀ x ∈ l, x ≤ 0) → l.sum ≤ 0 := by
      intro l
      induction l with
      | nil => intro _; simp
      | cons x l ih =>
        intro h
        simp only [List.sum_cons]
        have := h x List.mem_cons_self
        have := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
        linarith
    have aux : ∀ l : List ℝ, (∀ x ∈ l, x ≤ 0) → (∃ x ∈ l, x < 0) → l.sum < 0 := by
      intro l
      induction l with
      | nil => intro _ h; simp at h
      | cons x l ih =>
        intro h1 h2
        simp only [List.sum_cons]
        have hx := h1 x List.mem_cons_self
        have hl : ∀ y ∈ l, y ≤ 0 := fun y hy => h1 y (List.mem_cons_of_mem _ hy)
        have hlsum := auxle l hl
        rcases h2 with ⟨y, hy, hylt⟩
        rcases List.mem_cons.mp hy with rfl | hy'
        · linarith
        · have := ih hl ⟨y, hy', hylt⟩; linarith
    apply aux
    · intro x hx
      obtain ⟨g, hg, rfl⟩ := List.mem_map.mp hx
      exact nonpos g hg
    · exact ⟨_, List.mem_map.mpr ⟨g0, hg0, rfl⟩, neg0⟩
  have hkr : k ∈ Finset.range 121 := Finset.mem_range.mpr (by omega)
  rcases Nat.lt_or_ge S.card 2 with hc | hc
  · -- one label: the two-label theorem
    obtain ⟨j, rfl⟩ : ∃ j, S = {j} :=
      Finset.card_eq_one.mp (by have := hne.card_pos; omega)
    have hj := hS (Finset.mem_singleton_self j)
    simp only [Finset.mem_erase, trivialTwistLabels, Finset.mem_filter, Finset.mem_range] at hj
    obtain ⟨hj0, hjk, htw⟩ := hj
    have hpair : SPositive k {j} ↔ PairPositive k j := by
      rw [(kirillovOstrik_archimedean_step.2 k j)]
      unfold SPositive
      refine forall₂_congr fun n _ => ?_
      rw [Finset.sum_insert (by simpa using Ne.symm hj0), Finset.sum_singleton]
      simp only [rowTerm, zero_add, mul_one]
    have hmem : PairPositive k j ↔ j ∈ pairAlgebraLabels k := by
      simp only [pairAlgebraLabels, Finset.mem_filter, Finset.mem_Icc]
      constructor
      · intro h; exact ⟨⟨by omega, by omega⟩, htw, h⟩
      · intro h; exact h.2.2
    rw [hpair, hmem, pairAlgebraLabels_upto_120 k hkr]
    have he8 : ({j} : Finset ℕ) ≠ e8Labels := by
      intro h; have := congrArg Finset.card h; simp [e8Labels] at this
    simp only [he8, and_false, or_false, Finset.singleton_inj]
    split_ifs with h1 h2
    · simp only [Finset.mem_singleton]
      constructor
      · rintro rfl; exact Or.inl ⟨rfl, h1.1⟩
      · rintro (⟨rfl, _⟩ | ⟨rfl, rfl⟩) <;> [rfl; exact absurd h1.1 (by decide)]
    · subst h2
      simp only [Finset.mem_singleton, true_and]
      constructor
      · rintro rfl; exact Or.inr rfl
      · rintro (⟨rfl, h⟩ | rfl)
        · exact absurd h (by decide)
        · rfl
    · simp only [Finset.notMem_empty, false_iff, not_or, not_and]
      refine ⟨fun hjk' h4 => h1 ⟨h4, by omega⟩, fun h10 => absurd h10 h2⟩
  · by_cases hE : k = 28 ∧ S = e8Labels
    · obtain ⟨rfl, rfl⟩ := hE
      simp only [and_self, or_true, iff_true]
      intro n hn
      have h := e8_level28_positivity.1 n hn
      have hsum : ∑ j ∈ insert 0 e8Labels, rowTerm 28 n j =
          sin (π * n / 30) + sin (π * n * 11 / 30) + sin (π * n * 19 / 30) +
            sin (π * n * 29 / 30) := by
        simp only [e8Labels, rowTerm]
        rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide),
          Finset.sum_insert (by decide), Finset.sum_singleton]
        push_cast
        ring_nf
      rw [hsum]; exact h
    · obtain ⟨c, hcmem, hck, hcS⟩ := higherCerts_cover k hkr S
        (Finset.mem_powerset.mpr hS) hc hE
      have hv := higherCerts_valid
      rw [List.all_eq_true] at hv
      have hcv := hv c hcmem
      simp only [Bool.and_eq_true] at hcv
      obtain ⟨hcert, hnd⟩ := hcv
      have hnd' : c.2.1.Nodup := by simpa using hnd
      rw [hck] at hcert
      have hneg := certNeg _ _ _ hcert hnd'
      have hn : c.2.2.2 ∈ Finset.Icc 1 (k + 1) := by
        simp only [certOK, Bool.and_eq_true, decide_eq_true_eq] at hcert
        exact Finset.mem_Icc.mpr ⟨hcert.1.1.1.2, hcert.1.1.2⟩
      have hsum : ∑ j ∈ insert 0 S, rowTerm k c.2.2.2 j = (c.2.1.map (rowTerm k c.2.2.2)).sum := by
        rw [← hcS, List.sum_toFinset _ hnd']
      constructor
      · intro hpos
        have := hpos _ hn
        rw [hsum] at this
        linarith
      · rintro (⟨rfl, _⟩ | ⟨_, rfl⟩ | h)
        · simp at hc
        · simp at hc
        · exact absurd h hE

end QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikClassificationReal
