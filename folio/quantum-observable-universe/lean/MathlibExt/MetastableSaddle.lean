/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleChainPotential
import Mathlib.Combinatorics.SimpleGraph.Paths

/-!
# The mean exit time of a reversible chain and the lowest saddle

The conductance of an edge of a reversible chain is `μ y * P y z`. The saddle value from `x` to `J`
is the largest `κ` such that a path from `x` to `J` has only edges of conductance at least `κ`. In
an energy landscape, where conductances are `q ^ (-H)`, it is `q ^ (-H)` at the lowest saddle.

`exists_saddle` proves, for every irreducible reversible chain, that the saddle value `κ` is the
capacity between `x` and `J` up to a factor that depends only on the number of states: it is at most
`|Γ|` times the capacity, and the capacity is at most `|Γ| ^ 2 κ`. `saddle_mean_time` gives the mean
time `E` from `x` to `J` in the same way: `μ x ≤ |Γ| ^ 2 κ E` and `κ E ≤ |Γ| ∑ μ h`, where `h` is
the potential of `x` against `J`. By `sum_sq_potential` and `mean_exit_time` the sum is the weight
of the valley of `x`. So the exponential rate of `E` is the height of the lowest saddle above `x`.

-- Ref: [bovier-eckhoff-gayrard-klein2002] A. Bovier, M. Eckhoff, V. Gayrard, M. Klein,
--      Metastability and low lying spectra in reversible Markov chains, Commun. Math. Phys. 228
--      (2002), 219–255.
-/

set_option autoImplicit false

namespace MathlibExt.ReversibleChain

open Finset

variable {Γ R : Type*} [Fintype Γ] [DecidableEq Γ] [CommRing R] [LinearOrder R]
  [IsStrictOrderedRing R] {P : Γ → Γ → R} {μ : Γ → R} {J : Finset Γ} {x : Γ} {h : Γ → R}

omit [IsStrictOrderedRing R] in
/-- **The flow through a cut**: for a set `A` with `x ∈ A` that does not meet `J`, the capacity is
the flow out of `A`. -/
theorem capacity_eq_cut (hP : IsChain P) (hμ : IsReversible P μ) (hh : IsPotential P {x} J h)
    {A : Finset Γ} (hx : x ∈ A) (hA : Disjoint A J) :
    μ x * (1 - step P h x) = ∑ y ∈ A, ∑ z ∈ Aᶜ, μ y * P y z * (h y - h z) := by
  have h1 : ∑ y ∈ A, μ y * (h y - step P h y) = μ x * (1 - step P h x) := by
    rw [sum_eq_single_of_mem x hx fun y hy hyx => by
      rw [hh.sub_step (by simp [hyx, disjoint_left.1 hA hy]), mul_zero],
      hh.one x (mem_singleton_self x)]
  have h2 : ∀ y, μ y * (h y - step P h y) = ∑ z ∈ A, μ y * P y z * (h y - h z) +
      ∑ z ∈ Aᶜ, μ y * P y z * (h y - h z) := fun y => by
    rw [sum_add_sum_compl]
    calc μ y * (h y - step P h y) = μ y * ((∑ z, P y z) * h y - ∑ z, P y z * h z) := by
          rw [hP.sum_eq_one, one_mul, step]
      _ = _ := by
          rw [sum_mul, ← sum_sub_distrib, mul_sum]
          exact sum_congr rfl fun z _ => by ring
  have h3 : ∑ y ∈ A, ∑ z ∈ A, μ y * P y z * (h y - h z) = 0 := by
    have h4 : ∑ y ∈ A, ∑ z ∈ A, μ y * P y z * h z = ∑ y ∈ A, ∑ z ∈ A, μ y * P y z * h y := by
      rw [sum_comm]
      exact sum_congr rfl fun y _ => sum_congr rfl fun z _ => by rw [hμ.symm]
    simp only [mul_sub, sum_sub_distrib, h4, sub_self]
  rw [← h1, sum_congr rfl fun y _ => h2 y, sum_add_distrib, h3, zero_add]

/-- **A cut bounds the capacity from above.** -/
theorem capacity_le_of_cut (hP : IsChain P) (hμ : IsReversible P μ) (hh : IsPotential P {x} J h)
    {A : Finset Γ} (hx : x ∈ A) (hA : Disjoint A J) {κ : R} (hκ0 : 0 ≤ κ)
    (hκ : ∀ y ∈ A, ∀ z ∉ A, μ y * P y z ≤ κ) :
    μ x * (1 - step P h x) ≤ Fintype.card Γ ^ 2 * κ := by
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have hh0 := hh.nonneg hP hne
  have hh1 := hh.le_one hP hne
  have hcard : ∀ B : Finset Γ, (B.card : R) ≤ Fintype.card Γ := fun B =>
    Nat.cast_le.2 (card_le_univ B)
  rw [capacity_eq_cut hP hμ hh hx hA]
  have h1 : ∀ y ∈ A, ∑ z ∈ Aᶜ, μ y * P y z * (h y - h z) ≤ Fintype.card Γ * κ := fun y hy => by
    refine (sum_le_card_nsmul _ _ κ fun z hz => ?_).trans ?_
    · refine le_trans (mul_le_of_le_one_right (mul_nonneg (hμ.pos y).le (hP.nonneg y z)) ?_)
        (hκ y hy z (mem_compl.1 hz))
      linarith [hh1 y, hh0 z]
    · rw [nsmul_eq_mul]; exact mul_le_mul_of_nonneg_right (hcard _) hκ0
  refine (sum_le_card_nsmul _ _ _ h1).trans ?_
  rw [nsmul_eq_mul, sq, mul_assoc]
  exact mul_le_mul_of_nonneg_right (hcard _) (mul_nonneg (Nat.cast_nonneg _) hκ0)

/-- **An edge bounds the capacity from below**: the flow through an edge is at most the capacity. -/
theorem flow_le_capacity (hP : IsChain P) (hμ : IsReversible P μ) (hh : IsPotential P {x} J h)
    (u v : Γ) : μ u * P u v * (h u - h v) ≤ μ x * (1 - step P h x) := by
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have hh0 := hh.nonneg hP hne
  have hh1 := hh.le_one hP hne
  have hc : ∀ y z, 0 ≤ μ y * P y z := fun y z => mul_nonneg (hμ.pos y).le (hP.nonneg y z)
  rcases le_or_gt (h u) (h v) with huv | huv
  · refine (mul_nonpos_of_nonneg_of_nonpos (hc u v) (sub_nonpos.2 huv)).trans
      (mul_nonneg (hμ.pos x).le (sub_nonneg.2 ?_))
    exact (hP.step_mono hh1 x).trans_eq (hP.step_const 1 x)
  set A := univ.filter fun y => h u ≤ h y with hA
  have hmem : ∀ y, y ∈ A ↔ h u ≤ h y := fun y => by simp [hA]
  have hx : x ∈ A := (hmem x).2 (by rw [hh.one x (mem_singleton_self x)]; exact hh1 u)
  have hd : Disjoint A J := disjoint_left.2 fun y hy hyJ => by
    have := (hmem y).1 hy
    rw [hh.zero y hyJ] at this
    exact absurd ((hh0 v).trans_lt huv) (not_lt.2 this)
  rw [capacity_eq_cut hP hμ hh hx hd]
  have h0 : ∀ y ∈ A, ∀ z ∈ Aᶜ, 0 ≤ μ y * P y z * (h y - h z) := fun y hy z hz => by
    refine mul_nonneg (hc y z) ?_
    have h1 := (hmem y).1 hy
    have h2 := not_le.1 fun h => mem_compl.1 hz ((hmem z).2 h)
    linarith
  have hu : u ∈ A := (hmem u).2 le_rfl
  have hv : v ∈ Aᶜ := mem_compl.2 fun h => absurd ((hmem v).1 h) (not_le.2 huv)
  exact (single_le_sum (h0 u hu) hv).trans
    (single_le_sum (f := fun y => ∑ z ∈ Aᶜ, μ y * P y z * (h y - h z))
      (fun y hy => sum_nonneg (h0 y hy)) hu)

/-- The graph of the edges of conductance at least `κ`. -/
def conductanceGraph (hμ : IsReversible P μ) (κ : R) : SimpleGraph Γ where
  Adj y z := y ≠ z ∧ κ ≤ μ y * P y z
  symm := ⟨fun y z hyz => ⟨hyz.1.symm, by rw [← hμ.symm]; exact hyz.2⟩⟩
  loopless := ⟨fun y hy => hy.1 rfl⟩

/-- **A path bounds the capacity from below**: `κ` is at most the number of states times the
capacity when a path from `x` to `J` has only edges of conductance at least `κ`. -/
theorem le_capacity_of_walk (hP : IsChain P) (hμ : IsReversible P μ)
    (hh : IsPotential P {x} J h) {κ : R} (hκ : 0 ≤ κ) {j : Γ} (hj : j ∈ J)
    (p : (conductanceGraph hμ κ).Walk x j) :
    κ ≤ Fintype.card Γ * (μ x * (1 - step P h x)) := by
  have hcap := (mul_zero (μ x * P x x)).symm.trans_le
    ((congrArg _ (sub_self (h x)).symm).trans_le (flow_le_capacity hP hμ hh x x))
  have key : ∀ {a b : Γ} (p : (conductanceGraph hμ κ).Walk a b),
      κ * (h a - h b) ≤ p.length * (μ x * (1 - step P h x)) := by
    intro a b p
    induction p with
    | nil => simp
    | @cons a c b hac p ih =>
      have h1 := flow_le_capacity hP hμ hh a c
      have h2 : κ * (h a - h c) ≤ μ x * (1 - step P h x) := by
        rcases le_or_gt (h c) (h a) with h3 | h3
        · exact (mul_le_mul_of_nonneg_right hac.2 (sub_nonneg.2 h3)).trans h1
        · exact (mul_nonpos_of_nonneg_of_nonpos hκ (sub_nonpos.2 h3.le)).trans hcap
      rw [SimpleGraph.Walk.length_cons]; push_cast
      linarith
  have h1 := key p.bypass
  rw [hh.one x (mem_singleton_self x), hh.zero j hj, sub_zero, mul_one] at h1
  refine h1.trans (mul_le_mul_of_nonneg_right (Nat.cast_le.2 p.bypass_isPath.length_lt.le) hcap)

/-- **The saddle value is the capacity up to a factor `|Γ| ^ 2`.** Some conductance `κ` is attained
on a path from `x` to `J` whose edges all have conductance at least `κ`, while `x` is separated from
`J` by a cut whose edges all have conductance at most `κ`. -/
theorem exists_saddle (hP : IsChain P) (hμ : IsReversible P μ) (hxJ : x ∉ J) (hJ : J.Nonempty)
    (hh : IsPotential P {x} J h) : ∃ κ, 0 < κ ∧
      (∃ j ∈ J, Nonempty ((conductanceGraph hμ κ).Walk x j)) ∧
      (∃ A : Finset Γ, x ∈ A ∧ Disjoint A J ∧ ∀ y ∈ A, ∀ z ∉ A, μ y * P y z ≤ κ) ∧
      κ ≤ Fintype.card Γ * (μ x * (1 - step P h x)) ∧
      μ x * (1 - step P h x) ≤ Fintype.card Γ ^ 2 * κ := by
  -- the set reached from `x` through edges of conductance greater than `v`
  let B : R → Finset Γ := fun v => (Set.toFinite {y |
    Relation.ReflTransGen (fun y z => v < μ y * P y z) x y}).toFinset
  have hB : ∀ v y, y ∈ B v ↔ Relation.ReflTransGen (fun y z => v < μ y * P y z) x y :=
    fun v y => Set.Finite.mem_toFinset _
  have hxB : ∀ v, x ∈ B v := fun v => (hB v x).2 .refl
  have hout : ∀ v, ∀ y ∈ B v, ∀ z ∉ B v, μ y * P y z ≤ v := fun v y hy z hz =>
    not_lt.1 fun h => hz ((hB v z).2 (((hB v y).1 hy).tail h))
  -- the least conductance that separates `x` from `J`
  let S : Set R := {v | v ∈ Set.range (fun e : Γ × Γ => μ e.1 * P e.1 e.2) ∧ Disjoint (B v) J}
  have hSfin : S.Finite := (Set.finite_range _).subset fun v hv => hv.1
  have hSne : S.Nonempty := by
    obtain ⟨e, -, he⟩ := exists_max_image univ (fun e : Γ × Γ => μ e.1 * P e.1 e.2)
      ⟨(x, x), mem_univ _⟩
    refine ⟨_, ⟨e, rfl⟩, disjoint_left.2 fun y hy hyJ => hxJ ?_⟩
    have h1 := (hB _ y).1 hy
    rcases h1.cases_tail with h2 | ⟨z, -, h2⟩
    · rwa [h2] at hyJ
    · exact absurd (he (z, y) (mem_univ _)) (not_le.2 h2)
  obtain ⟨κ, ⟨hκr, hκd⟩, hmin⟩ := Set.exists_min_image S id hSfin hSne
  have hpos : 0 < κ := by
    refine lt_of_le_of_ne ?_ fun h0 => ?_
    · obtain ⟨e, rfl⟩ := hκr
      exact mul_nonneg (hμ.pos _).le (hP.nonneg _ _)
    · obtain ⟨j, hj⟩ := hJ
      obtain ⟨y, hy, z, hz, hyz⟩ := hP.irreducible (B κ) ⟨x, hxB κ⟩ fun h =>
        disjoint_left.1 hκd (h ▸ mem_univ j) hj
      have h1 := hout κ y hy z hz
      rw [← h0] at h1
      exact absurd (mul_pos (hμ.pos y) hyz) (not_lt.2 h1)
  have hwalk : ∃ j ∈ J, Nonempty ((conductanceGraph hμ κ).Walk x j) := by
    by_contra! hc
    let A : Finset Γ := (Set.toFinite {y | Nonempty ((conductanceGraph hμ κ).Walk x y)}).toFinset
    have hA : ∀ y, y ∈ A ↔ Nonempty ((conductanceGraph hμ κ).Walk x y) :=
      fun y => Set.Finite.mem_toFinset _
    have hxA : x ∈ A := (hA x).2 ⟨.nil⟩
    have hAJ : Disjoint A J := disjoint_left.2 fun y hy hyJ =>
      (not_isEmpty_iff.2 ((hA y).1 hy)) (hc y hyJ)
    have hlt : ∀ y ∈ A, ∀ z ∉ A, μ y * P y z < κ := fun y hy z hz => by
      by_contra! h
      obtain ⟨p⟩ := (hA y).1 hy
      exact hz ((hA z).2 ⟨p.concat ⟨fun h => hz (h ▸ hy), h⟩⟩)
    obtain ⟨j, hj⟩ := hJ
    obtain ⟨e, he, hmax⟩ := exists_max_image (A ×ˢ Aᶜ) (fun e : Γ × Γ => μ e.1 * P e.1 e.2)
      ⟨(x, j), mem_product.2 ⟨hxA, mem_compl.2 fun h => disjoint_left.1 hAJ h hj⟩⟩
    have he' := mem_product.1 he
    have hsub : ∀ y, Relation.ReflTransGen (fun y z => μ e.1 * P e.1 e.2 < μ y * P y z) x y →
        y ∈ A := fun y hy => by
      induction hy with
      | refl => exact hxA
      | @tail y z _ hyz ih =>
        by_contra hz
        exact absurd (hmax (y, z) (mem_product.2 ⟨ih, mem_compl.2 hz⟩)) (not_le.2 hyz)
    have hS : μ e.1 * P e.1 e.2 ∈ S := ⟨⟨e, rfl⟩, disjoint_left.2 fun y hy hyJ =>
      disjoint_left.1 hAJ (hsub y ((hB _ y).1 hy)) hyJ⟩
    exact absurd (hmin _ hS) (not_le.2 (hlt e.1 he'.1 e.2 (mem_compl.1 he'.2)))
  obtain ⟨j, hj, ⟨p⟩⟩ := hwalk
  exact ⟨κ, hpos, ⟨j, hj, ⟨p⟩⟩, ⟨B κ, hxB κ, hκd, hout κ⟩,
    le_capacity_of_walk hP hμ hh hpos.le hj p,
    capacity_le_of_cut hP hμ hh (hxB κ) hκd hpos.le (hout κ)⟩

/-- **The mean exit time and the saddle value.** -/
theorem saddle_mean_time (hP : IsChain P) (hμ : IsReversible P μ) {w : Γ → R}
    (hh : IsPotential P {x} J h) (hw : IsMeanTime P J w) (hJ : J.Nonempty) {κ : R}
    (h1 : κ ≤ Fintype.card Γ * (μ x * (1 - step P h x)))
    (h2 : μ x * (1 - step P h x) ≤ Fintype.card Γ ^ 2 * κ) :
    μ x ≤ Fintype.card Γ ^ 2 * (κ * w x) ∧ κ * w x ≤ Fintype.card Γ * ∑ y, μ y * h y := by
  have hw0 := hw.nonneg hP hJ x
  have h3 := mul_meanTime hμ hh hw
  have h4 : μ x ≤ ∑ y, μ y * h y := by
    have := single_le_sum (f := fun y => μ y * h y) (fun y _ => mul_nonneg (hμ.pos y).le
      (hh.nonneg hP ⟨x, by simp⟩ y)) (mem_univ x)
    simpa [hh.one x (mem_singleton_self x)] using this
  constructor
  · rw [← mul_assoc]
    exact (h4.trans_eq h3.symm).trans (mul_le_mul_of_nonneg_right h2 hw0)
  · rw [← h3, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right h1 hw0

end MathlibExt.ReversibleChain
