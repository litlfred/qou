/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordList
import QOU.BraidsAndKnots.GenBraid.TripStates

set_option autoImplicit false

/-!
# Reading a configuration through a generic projection

A braid word is read off a braid from the order of its strands in the plane, after projecting
`(y, z) ↦ φ(y, z) = y + ε z`. A configuration is **level** for `ε` when its strands have distinct
`φ`; then its strands are ranked by `φ`, the strand of largest `φ` first (`rk`), and the
**standard configuration** of the ranks puts the strand of rank `r` at `(-(r + 1), 0)` (`sCfg`).

The standard configuration has the strands in the same order (`sCfg_lt_iff`); the standard
configuration itself has the ranks of its levels (`rkF_std`). Two level configurations with the
same order have the same ranks (`rkF_eq_of_iff`). When exactly the strands `a` and `b` change order
and `a` was above `b`, they were neighbours, and their ranks are exchanged (`rk_swap`).

## What is a DEFINITION here

* `GenBraid.phi ε v` — the projection `v.1 + ε v.2`.
* `GenBraid.Level ε X` — the strands of `X` have distinct projections.
* `GenBraid.rk ε X p`, `GenBraid.rkF ε X p` — the number of strands above `p`.
* `GenBraid.sCfg ε X` — the standard configuration of the ranks.

## What is a THEOREM here

* `GenBraid.rk_lt_rk` — a strand above another has a smaller rank.
* `GenBraid.rkF_injective`, `GenBraid.sCfg_lt_iff` — for a level configuration.
* `GenBraid.rkF_std` — the ranks of a standard configuration.
* `GenBraid.rkF_eq_of_iff` — the same order, the same ranks.
* `GenBraid.rk_swap` — exchanging two strands exchanges their ranks.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl)

namespace GenBraid

variable {n : ℕ}

/-- The projection `φ(y, z) = y + ε z`. -/
def phi (ε : ℝ) (v : ℝ × ℝ) : ℝ := v.1 + ε * v.2

lemma phi_eq_lin (ε : ℝ) (v : ℝ × ℝ) : phi ε v = lin 1 ε v := by simp [phi, lin]

lemma phi_sub (ε : ℝ) (v w : ℝ × ℝ) : phi ε (v - w) = phi ε v - phi ε w := by
  simp only [phi, Prod.fst_sub, Prod.snd_sub]; ring

/-- **A level configuration**: its strands have distinct projections. -/
def Level (ε : ℝ) (X : Cfg n) : Prop := ∀ p q, phi ε (X p) = phi ε (X q) → p = q

/-- The number of strands above `p`. -/
noncomputable def rk (ε : ℝ) (X : Cfg n) (p : Fin n) : ℕ :=
  (Finset.univ.filter fun q => phi ε (X p) < phi ε (X q)).card

lemma rk_lt (ε : ℝ) (X : Cfg n) (p : Fin n) : rk ε X p < n := by
  unfold rk
  calc (Finset.univ.filter fun q => phi ε (X p) < phi ε (X q)).card
      < (Finset.univ : Finset (Fin n)).card := by
        refine Finset.card_lt_card ⟨Finset.filter_subset _ _, fun h => ?_⟩
        have := h (Finset.mem_univ p)
        simp at this
    _ = n := by simp

/-- The rank of `p`, as a position. -/
noncomputable def rkF (ε : ℝ) (X : Cfg n) (p : Fin n) : Fin n := ⟨rk ε X p, rk_lt ε X p⟩

/-- **The standard configuration of the ranks.** -/
noncomputable def sCfg (ε : ℝ) (X : Cfg n) : Cfg n := fun p => (-lvl (rkF ε X p), 0)

/-- **A strand above another has a smaller rank.** -/
theorem rk_lt_rk {ε : ℝ} {X : Cfg n} {a b : Fin n} (h : phi ε (X b) < phi ε (X a)) :
    rk ε X a < rk ε X b := by
  unfold rk
  refine Finset.card_lt_card ⟨fun q hq => ?_, fun hs => ?_⟩
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hq ⊢
    linarith
  · have := hs (show a ∈ Finset.univ.filter fun q => phi ε (X b) < phi ε (X q) by simpa using h)
    simp at this

lemma rk_lt_iff {ε : ℝ} {X : Cfg n} (hX : Level ε X) (a b : Fin n) :
    rk ε X a < rk ε X b ↔ phi ε (X b) < phi ε (X a) := by
  constructor
  · intro h
    rcases lt_trichotomy (phi ε (X b)) (phi ε (X a)) with h1 | h1 | h1
    · exact h1
    · exact absurd (hX _ _ h1) (by rintro rfl; omega)
    · exact absurd (rk_lt_rk h1) (by omega)
  · exact rk_lt_rk

lemma rkF_injective {ε : ℝ} {X : Cfg n} (hX : Level ε X) : Function.Injective (rkF ε X) := by
  intro a b h
  have h' : rk ε X a = rk ε X b := congrArg Fin.val h
  rcases lt_trichotomy (phi ε (X b)) (phi ε (X a)) with h1 | h1 | h1
  · exact absurd (rk_lt_rk h1) (by omega)
  · exact hX _ _ h1.symm
  · exact absurd (rk_lt_rk h1) (by omega)

lemma lvl_lt_iff (a b : Fin n) : -lvl b < -lvl a ↔ a < b := by
  simp only [lvl, neg_lt_neg_iff, add_lt_add_iff_right, Nat.cast_lt, Fin.lt_def]

/-- **The standard configuration has the strands in the same order.** -/
theorem sCfg_lt_iff {ε : ℝ} {X : Cfg n} (hX : Level ε X) (a b : Fin n) :
    (sCfg ε X b).1 < (sCfg ε X a).1 ↔ phi ε (X b) < phi ε (X a) := by
  simp only [sCfg]
  rw [lvl_lt_iff, Fin.lt_def]
  exact rk_lt_iff hX a b

lemma sCfg_snd (ε : ℝ) (X : Cfg n) (p : Fin n) : (sCfg ε X p).2 = 0 := rfl

lemma sCfg_sub_fst (ε : ℝ) (X : Cfg n) (a b : Fin n) :
    (sCfg ε X a - sCfg ε X b).1 = (rk ε X b : ℝ) - rk ε X a := by
  simp only [sCfg, Prod.fst_sub, lvl, rkF]; ring

lemma phi_sCfg (ε : ℝ) (X : Cfg n) (p : Fin n) : phi ε (sCfg ε X p) = -lvl (rkF ε X p) := by
  simp [phi, sCfg]

lemma level_sCfg {ε : ℝ} {X : Cfg n} (hX : Level ε X) : Level ε (sCfg ε X) := by
  intro p q h
  rw [phi_sCfg, phi_sCfg, neg_inj] at h
  exact rkF_injective hX (GeomBraid.lvl_injective h)

lemma sCfg_low (ε : ℝ) (X : Cfg n) (p : Fin n) : (sCfg ε X p).1 ≤ -1 := by
  simp only [sCfg]; linarith [GeomBraid.one_le_lvl (rkF ε X p)]

/-- **The same order, the same ranks.** -/
theorem rkF_eq_of_iff {ε : ℝ} {X Y : Cfg n}
    (h : ∀ p q, phi ε (X p) < phi ε (X q) ↔ phi ε (Y p) < phi ε (Y q)) : rkF ε X = rkF ε Y := by
  funext p
  refine Fin.ext ?_
  show rk ε X p = rk ε Y p
  unfold rk
  congr 1
  ext q
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact h p q

/-- **The ranks of a standard configuration** are its levels. -/
theorem rkF_std (ε : ℝ) (σ : Equiv.Perm (Fin n)) : rkF ε (stdCfg σ) = σ := by
  funext p
  refine Fin.ext ?_
  show rk ε (stdCfg σ) p = (σ p).val
  unfold rk
  have e : (Finset.univ.filter fun q => phi ε (stdCfg σ p) < phi ε (stdCfg σ q)) =
      (Finset.Iio (σ p)).map σ.symm.toEmbedding := by
    ext q
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map, Finset.mem_Iio,
      Equiv.toEmbedding_apply]
    simp only [stdCfg, phi, mul_zero, add_zero]
    rw [lvl_lt_iff]
    constructor
    · intro h; exact ⟨σ q, h, by simp⟩
    · rintro ⟨r, hr, rfl⟩; simpa using hr
  rw [e, Finset.card_map, Fin.card_Iio]

/-- **Exchanging two strands exchanges their ranks.** If exactly the strands `a` and `b` change
their order, `a` going from above `b` to below it, then `a` and `b` were neighbours, and their
ranks are exchanged; every other rank stays. -/
theorem rk_swap {ε : ℝ} {X Y : Cfg n} (hX : Level ε X) (hY : Level ε Y) {a b : Fin n}
    (hab : phi ε (X b) < phi ε (X a)) (hba : phi ε (Y a) < phi ε (Y b))
    (h : ∀ p q, ¬ (p = a ∧ q = b) → ¬ (p = b ∧ q = a) →
      (phi ε (X p) < phi ε (X q) ↔ phi ε (Y p) < phi ε (Y q))) :
    rk ε X b = rk ε X a + 1 ∧ rk ε Y a = rk ε X a + 1 ∧ rk ε Y b = rk ε X a ∧
      ∀ r, r ≠ a → r ≠ b → rk ε Y r = rk ε X r := by
  have hne : a ≠ b := by rintro rfl; exact lt_irrefl _ hab
  -- the filters
  have fb : (Finset.univ.filter fun q => phi ε (X b) < phi ε (X q)) =
      insert a (Finset.univ.filter fun q => phi ε (X a) < phi ε (X q)) := by
    ext q
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    constructor
    · intro hq
      by_cases hqa : q = a
      · left; exact hqa
      · right
        rcases lt_trichotomy (phi ε (X a)) (phi ε (X q)) with h1 | h1 | h1
        · exact h1
        · exact absurd (hX _ _ h1).symm hqa
        · -- `q` strictly between `b` and `a`: impossible
          exfalso
          have hqb : q ≠ b := by rintro rfl; exact lt_irrefl _ hq
          have e1 := (h q a (by tauto) (by tauto)).1 h1
          have e2 := (h b q (by tauto) (by tauto)).1 hq
          exact lt_asymm hba (e2.trans e1)
    · rintro (rfl | hq)
      · exact hab
      · exact hab.trans hq
  have fa_nm : a ∉ (Finset.univ.filter fun q => phi ε (X a) < phi ε (X q)) := by simp
  have hb : rk ε X b = rk ε X a + 1 := by
    unfold rk; rw [fb, Finset.card_insert_of_notMem fa_nm]
  refine ⟨hb, ?_, ?_, ?_⟩
  · -- `a` now has `b` above it as well
    unfold rk
    have : (Finset.univ.filter fun q => phi ε (Y a) < phi ε (Y q)) =
        insert b (Finset.univ.filter fun q => phi ε (X a) < phi ε (X q)) := by
      ext q
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
      constructor
      · intro hq
        by_cases hqb : q = b
        · left; exact hqb
        · right
          exact (h a q (by tauto) (by tauto)).2 hq
      · rintro (rfl | hq)
        · exact hba
        · have hqb : q ≠ b := by
            rintro rfl; exact lt_asymm hab hq
          exact (h a q (by tauto) (by tauto)).1 hq
    rw [this, Finset.card_insert_of_notMem (by simp [hab.le])]
  · -- `b` loses `a`
    unfold rk
    have : (Finset.univ.filter fun q => phi ε (Y b) < phi ε (Y q)) =
        (Finset.univ.filter fun q => phi ε (X a) < phi ε (X q)) := by
      ext q
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · intro hq
        have hqa : q ≠ a := by rintro rfl; exact lt_asymm hba hq
        have h2 := (h b q (by tauto) (by tauto)).2 hq
        have hm : q ∈ Finset.univ.filter fun q => phi ε (X b) < phi ε (X q) := by simpa using h2
        rw [fb, Finset.mem_insert] at hm
        rcases hm with h1 | h1
        · exact absurd h1 hqa
        · simpa using h1
      · intro hq
        have hqa : q ≠ a := by rintro rfl; exact lt_irrefl _ hq
        exact (h b q (by tauto) (by tauto)).1 (hab.trans hq)
    rw [this]
  · -- every other strand keeps its rank
    intro r hra hrb
    unfold rk
    congr 1
    ext q
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact (h r q (by tauto) (by tauto)).symm

end GenBraid

end QOU.MathlibExt.PL
