/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgeLift
import BraidKnotOctonion.Topology.PL.Braiding.BridgeInsert

set_option autoImplicit false

/-!
# The path from an angular closed braid to a standard one

Two moves join an angular closed braid to the standard one that a generic braid closes into;
both are straight in suitable coordinates, and both keep the braid good.

**Directions.** Two lifts `θ`, `Θ` of direction families to the perimeter (`IsLift`) are joined
by their convex combinations `(1 - t) θ + t Θ`, with scales `(1 - t) λ + t μ`: the defining
conditions of a lift are linear inequalities (`IsLift.convex`).

**Data.** Six half-planes inserted just after the first one carry data very close to the
first column `P`. A **shear functional** `ell κ (Y, Z) = Y - κ Z`, with `κ` larger than every
slope `ΔY / ΔZ` between two strands of `P` (`shear`), separates the strands of `P`; the inserted
columns, at parameters at most `step` on the first slab, order the strands in the same way
(`ell_order_ins`). Move these six columns in a straight line to targets on the line `Z = 0`
whose first coordinates order the strands in the same way. Along the way the first eight
columns all order the strands the same way under `ell`, so no two strands meet on the seven
slabs between them: the value of `ell` along a slab is a convex combination of two
same-ordered values (`slabDistinct_datPath`). The other slabs do not move.

## What is a DEFINITION here

* `Bridge.dirPath`, `Bridge.datPath` — the two straight paths.
* `Bridge.ell κ v` — the shear functional; `Bridge.shear P` — a slope that separates `P`.
* `Bridge.step a b` — a parameter small enough to keep the order of `a` against `b`.
* `Bridge.rank f p` — the number of strands with larger `f`.
* `Bridge.colTgt T R` — the data with columns `1, …, 6` replaced by the targets `T`.

## What is a THEOREM here

* `Bridge.IsLift.convex` — convex combinations of lifts are lifts.
* `Bridge.ell_shear_injective` — the shear separates the strands of an injective column.
* `Bridge.step_pos`, `Bridge.step_lt_one`, `Bridge.order_step` — the step keeps the order.
* `Bridge.slabDistinct_datPath`, `Bridge.datPath_pos` — **moving the six inserted columns to
  same-ordered targets on `Z = 0` keeps the strands slab-distinct and the data positive.**
* `Bridge.rank_lt_of_lt` — larger values have smaller rank.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {n : ℕ}

namespace Bridge

/-! ## 1. Directions -/

/-- The straight path between two lifts. -/
noncomputable def dirPath (lam θ μ Θ : ℕ → ℝ) (t : ℝ) (k : ℕ) : ℝ × ℝ :=
  ((1 - t) * lam k + t * μ k) • peri ((1 - t) * θ k + t * Θ k)

/-- **Convex combinations of lifts are lifts.** -/
theorem IsLift.convex {M : ℕ} {d e : ℕ → ℝ × ℝ} {lam θ μ Θ : ℕ → ℝ} (h0 : IsLift M d lam θ)
    (h1 : IsLift M e μ Θ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    IsLift M (dirPath lam θ μ Θ t) (fun k => (1 - t) * lam k + t * μ k)
      (fun k => (1 - t) * θ k + t * Θ k) := by
  obtain ⟨ht0, ht1⟩ := ht
  have hc : ∀ {x y X Y : ℝ}, x < y → X < Y → (1 - t) * x + t * X < (1 - t) * y + t * Y := by
    intro x y X Y h h'
    rcases eq_or_lt_of_le ht0 with e | e
    · subst e; simpa using h
    · nlinarith
  refine ⟨by nlinarith [h0.zero_le, h1.zero_le], ?_, fun k hk => ?_, fun k _ => rfl,
    fun k hk => ?_, ?_⟩
  · have := hc h0.lt_four h1.lt_four; linarith
  · have := hc (h0.pos k hk) (h1.pos k hk); simpa using this
  · obtain ⟨a1, a2⟩ := h0.step k hk
    obtain ⟨b1, b2⟩ := h1.step k hk
    constructor
    · exact hc a1 b1
    · have := hc a2 b2; linarith
  · obtain ⟨a1, a2⟩ := h0.close
    obtain ⟨b1, b2⟩ := h1.close
    constructor
    · have := hc a1 b1; linarith
    · have := hc a2 b2; linarith

/-! ## 2. Data -/

/-- The straight path between two families of data. -/
def datPath (D0 D1 : Fin n → ℕ → ℝ × ℝ) (t : ℝ) (p : Fin n) (k : ℕ) : ℝ × ℝ :=
  (1 - t) • D0 p k + t • D1 p k

/-- The shear functional. -/
def ell (κ : ℝ) (v : ℝ × ℝ) : ℝ := v.1 - κ * v.2

lemma ell_comb (κ a b : ℝ) (v w : ℝ × ℝ) : ell κ (a • v + b • w) = a * ell κ v + b * ell κ w := by
  simp [ell]; ring

/-- A slope larger than every slope between two strands of `P`. -/
noncomputable def shear (P : Fin n → ℝ × ℝ) : ℝ :=
  1 + ∑ p, ∑ q, |((P p).1 - (P q).1) / ((P p).2 - (P q).2)|

/-- **The shear separates the strands of an injective column.** -/
theorem ell_shear_injective {P : Fin n → ℝ × ℝ} (hP : Function.Injective P) :
    Function.Injective fun p => ell (shear P) (P p) := by
  intro p q h
  simp only [ell] at h
  by_contra hne
  have hle : |((P p).1 - (P q).1) / ((P p).2 - (P q).2)| ≤
      ∑ p, ∑ q, |((P p).1 - (P q).1) / ((P p).2 - (P q).2)| := by
    refine le_trans ?_ (Finset.single_le_sum (fun i _ => Finset.sum_nonneg
      (fun j _ => abs_nonneg _)) (Finset.mem_univ p))
    exact Finset.single_le_sum (f := fun j => |((P p).1 - (P j).1) / ((P p).2 - (P j).2)|)
      (fun j _ => abs_nonneg _) (Finset.mem_univ q)
  by_cases hz : (P p).2 - (P q).2 = 0
  · have hy : (P p).1 - (P q).1 = 0 := by
      have : (P p).1 - (P q).1 = shear P * ((P p).2 - (P q).2) := by linarith
      rw [this, hz, mul_zero]
    exact hne (hP (Prod.ext (by linarith) (by linarith)))
  · have : shear P = ((P p).1 - (P q).1) / ((P p).2 - (P q).2) := by
      rw [eq_div_iff hz]; linarith
    have h2 := le_abs_self (((P p).1 - (P q).1) / ((P p).2 - (P q).2))
    unfold shear at this
    linarith

/-- The smallest gap of `a` off the diagonal, capped at `1`. -/
noncomputable def stepA (a : Fin n → Fin n → ℝ) : ℝ :=
  (insert 1 ((Finset.univ.filter fun pq : Fin n × Fin n => pq.1 ≠ pq.2).image
    fun pq => |a pq.1 pq.2|)).min' (Finset.insert_nonempty _ _)

/-- The total size of `a` and `b`. -/
noncomputable def stepB (a b : Fin n → Fin n → ℝ) : ℝ := ∑ p, ∑ q, (|a p q| + |b p q|)

/-- **A parameter small enough to keep the order of `a` against `b`.** -/
noncomputable def step (a b : Fin n → Fin n → ℝ) : ℝ := stepA a / (2 * (stepB a b + 1))

section step
variable {a b : Fin n → Fin n → ℝ}

lemma stepB_nonneg : 0 ≤ stepB a b :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => by positivity

lemma stepA_pos (ha : ∀ p q, p ≠ q → a p q ≠ 0) : 0 < stepA a := by
  have hm := Finset.min'_mem _ (Finset.insert_nonempty (1 : ℝ)
    ((Finset.univ.filter fun pq : Fin n × Fin n => pq.1 ≠ pq.2).image fun pq => |a pq.1 pq.2|))
  unfold stepA
  rcases Finset.mem_insert.1 hm with h | h
  · rw [h]; exact one_pos
  · obtain ⟨pq, hpq, e⟩ := Finset.mem_image.1 h
    rw [← e]
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hpq
    exact abs_pos.2 (ha _ _ hpq)

lemma stepA_le_one : stepA a ≤ 1 := Finset.min'_le _ _ (Finset.mem_insert_self _ _)

lemma stepA_le {p q : Fin n} (hpq : p ≠ q) : stepA a ≤ |a p q| :=
  Finset.min'_le _ _ (Finset.mem_insert_of_mem (Finset.mem_image.2
    ⟨(p, q), by simp [hpq], rfl⟩))

lemma le_stepB (p q : Fin n) : |a p q| + |b p q| ≤ stepB a b := by
  refine le_trans ?_ (Finset.single_le_sum (fun i _ => Finset.sum_nonneg
    (fun j _ => by positivity)) (Finset.mem_univ p))
  exact Finset.single_le_sum (f := fun j => |a p j| + |b p j|) (fun j _ => by positivity)
    (Finset.mem_univ q)

lemma step_pos (ha : ∀ p q, p ≠ q → a p q ≠ 0) : 0 < step a b :=
  div_pos (stepA_pos ha) (by linarith [stepB_nonneg (a := a) (b := b)])

lemma step_lt_one : step a b < 1 := by
  unfold step
  rw [div_lt_one (by linarith [stepB_nonneg (a := a) (b := b)])]
  linarith [stepA_le_one (a := a), stepB_nonneg (a := a) (b := b)]

/-- **The step keeps the order**: a positive `a p q` stays positive when moved by at most the
step towards `b p q`. -/
theorem order_step (ha : ∀ p q, p ≠ q → a p q ≠ 0) {p q : Fin n} (hne : p ≠ q)
    (hpq : 0 < a p q) {l : ℝ} (hl0 : 0 ≤ l) (hl : l ≤ step a b) :
    0 < (1 - l) * a p q + l * b p q := by
  have hA := stepA_le (a := a) hne
  rw [abs_of_pos hpq] at hA
  have hB := le_stepB (a := a) (b := b) p q
  rw [abs_of_pos hpq] at hB
  have hB0 := stepB_nonneg (a := a) (b := b)
  have hAp := stepA_pos ha
  have hb := neg_abs_le (b p q)
  -- `step * stepB < stepA`
  have hs : step a b * stepB a b < stepA a := by
    unfold step
    rw [div_mul_eq_mul_div, div_lt_iff₀ (by linarith)]
    nlinarith
  have h1 : l * (a p q + |b p q|) ≤ step a b * stepB a b :=
    mul_le_mul hl hB (by positivity) ((step_pos ha).le)
  nlinarith [mul_nonneg hl0 (show 0 ≤ |b p q| + b p q by linarith)]

end step

/-! ## 3. Moving the inserted columns -/

/-- The data with columns `1, …, 6` replaced by the targets `T`. -/
noncomputable def colTgt (T : ℕ → Fin n → ℝ × ℝ) (R : Fin n → ℕ → ℝ × ℝ) (p : Fin n) (k : ℕ) :
    ℝ × ℝ :=
  if 1 ≤ k ∧ k ≤ 6 then T k p else R p k

section move
variable {M : ℕ} {σ : Equiv.Perm (Fin n)} {R : Fin n → ℕ → ℝ × ℝ} {T : ℕ → Fin n → ℝ × ℝ}
  {κ : ℝ}

lemma datPath_colTgt_of_not {t : ℝ} (p : Fin n) {k : ℕ} (hk : ¬ (1 ≤ k ∧ k ≤ 6)) :
    datPath R (colTgt T R) t p k = R p k := by
  unfold datPath colTgt; rw [if_neg hk]; module

/-- **Moving the six inserted columns keeps the data positive.** -/
theorem datPath_pos (hR : ∀ p k, k < M → 0 < (R p k).1) (hT : ∀ k p, 0 < (T k p).1) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : ∀ p k, k < M → 0 < (datPath R (colTgt T R) t p k).1 := by
  intro p k hk
  by_cases hc : 1 ≤ k ∧ k ≤ 6
  · unfold datPath colTgt; rw [if_pos hc]
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    have := hR p k hk; have := hT k p
    rcases eq_or_lt_of_le ht.1 with e | e
    · subst e; simpa
    · nlinarith [ht.2]
  · rw [datPath_colTgt_of_not p hc]; exact hR p k hk

/-- **Moving the six inserted columns to same-ordered targets on `Z = 0` keeps the strands
slab-distinct.** The hypotheses: the slabs of `R` are distinct; `ell κ` separates the strands
of column `0`; columns `0, …, 7` of `R` and the targets order the strands as column `0` does. -/
theorem slabDistinct_datPath (hM : 8 ≤ M) (hR : SlabDistinct M σ R)
    (hinj : Function.Injective fun p => ell κ (R p 0))
    (hord : ∀ k, k ≤ 7 → ∀ p q, ell κ (R p 0) < ell κ (R q 0) → ell κ (R p k) < ell κ (R q k))
    (hT2 : ∀ k p, (T k p).2 = 0)
    (hTord : ∀ k p q, ell κ (R p 0) < ell κ (R q 0) → (T k p).1 < (T k q).1) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : SlabDistinct M σ (datPath R (colTgt T R) t) := by
  obtain ⟨ht0, ht1⟩ := ht
  set W := datPath R (colTgt T R) t
  -- the first eight columns order the strands as column `0` does
  have hW : ∀ k, k ≤ 7 → ∀ p q, ell κ (R p 0) < ell κ (R q 0) → ell κ (W p k) < ell κ (W q k) := by
    intro k hk p q hpq
    by_cases hc : 1 ≤ k ∧ k ≤ 6
    · simp only [W, datPath, colTgt, if_pos hc, ell_comb]
      have e1 := hord k hk p q hpq
      have e2 : ell κ (T k p) < ell κ (T k q) := by
        simp only [ell, hT2, mul_zero, sub_zero]; exact hTord k p q hpq
      rcases eq_or_lt_of_le ht0 with e | e
      · subst e; simpa using e1
      · nlinarith
    · simp only [W]
      rw [datPath_colTgt_of_not p hc, datPath_colTgt_of_not q hc]
      exact hord k hk p q hpq
  intro k hk s hs p p' he
  rcases Nat.lt_or_ge k 7 with h7 | h7
  · -- a slab between two of the first eight columns
    have hn : ∀ x, angDataNext M σ W x k = W x (k + 1) := fun x => by
      unfold angDataNext; rw [if_pos (by omega)]
    rw [hn, hn] at he
    have he' := congrArg (ell κ) he
    rw [ell_comb, ell_comb] at he'
    by_contra hne
    obtain ⟨hs0, hs1⟩ := hs
    have key : ∀ x y, ell κ (R x 0) < ell κ (R y 0) →
        (1 - s) * ell κ (W x k) + s * ell κ (W x (k + 1)) <
          (1 - s) * ell κ (W y k) + s * ell κ (W y (k + 1)) := by
      intro x y hxy
      have e1 := hW k (by omega) x y hxy
      have e2 := hW (k + 1) (by omega) x y hxy
      rcases eq_or_lt_of_le hs0 with e | e
      · subst e; simpa using e1
      · nlinarith
    rcases lt_or_gt_of_ne (fun e => hne (hinj e)) with c | c
    · exact absurd he' (key p p' c).ne
    · exact absurd he' (key p' p c).ne'
  · -- the other slabs do not move
    have hc : ¬ (1 ≤ k ∧ k ≤ 6) := by omega
    have hn : ∀ x, angDataNext M σ W x k = angDataNext M σ R x k := by
      intro x
      unfold angDataNext
      split_ifs with h
      · exact datPath_colTgt_of_not x (by omega)
      · exact datPath_colTgt_of_not (σ x) (by omega)
    rw [hn, hn] at he
    simp only [W] at he
    rw [datPath_colTgt_of_not p hc, datPath_colTgt_of_not p' hc] at he
    exact hR k hk s hs p p' he

end move

/-! ## 4. Ranks -/

/-- The number of strands with a larger value of `f`. -/
noncomputable def rank (f : Fin n → ℝ) (p : Fin n) : ℕ := (Finset.univ.filter fun q => f p < f q).card

lemma rank_lt (f : Fin n → ℝ) (p : Fin n) : rank f p < n := by
  unfold rank
  calc (Finset.univ.filter fun q => f p < f q).card < (Finset.univ : Finset (Fin n)).card :=
        Finset.card_lt_card ⟨Finset.filter_subset _ _, fun h => by
          have := h (Finset.mem_univ p); simp at this⟩
    _ = n := by simp

/-- **Larger values have smaller rank.** -/
theorem rank_lt_of_lt {f : Fin n → ℝ} {p q : Fin n} (h : f p < f q) : rank f q < rank f p := by
  unfold rank
  refine Finset.card_lt_card ⟨fun x hx => ?_, fun hs => ?_⟩
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢; linarith
  · have := hs (show q ∈ Finset.univ.filter fun x => f p < f x by simp [h])
    simp at this

/-- The rank as a strand. -/
noncomputable def rankFin (f : Fin n → ℝ) (p : Fin n) : Fin n := ⟨rank f p, rank_lt f p⟩

lemma rankFin_injective {f : Fin n → ℝ} (hf : Function.Injective f) :
    Function.Injective (rankFin f) := by
  intro p q h
  by_contra hne
  have h' : rank f p = rank f q := congrArg Fin.val h
  rcases lt_or_gt_of_ne (fun e => hne (hf e)) with c | c
  · exact absurd h' (rank_lt_of_lt c).ne'
  · exact absurd h' (rank_lt_of_lt c).ne

end Bridge

end QOU.MathlibExt.PL
