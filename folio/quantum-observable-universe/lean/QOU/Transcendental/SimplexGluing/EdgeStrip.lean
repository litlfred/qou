import QOU.Core.TriangleFlip
import QOU.Transcendental.SimplexGluing.Space
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# SimplexGluing: a strip along an edge of a triangle

* `exists_strip`: the part `x (1 - x) ^ 2 ≤ y z` of a triangle without its vertices, where `x` is the coordinate
  that vanishes on the edge `k` and `y`, `z` are the other two, is a closed strip `[0, 1] × (0, 1)` with the edge
  at the end `0`.

Archimedean step: T3 `exists_strip`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open Point

/-- **A closed strip along an edge.** -/
theorem exists_strip (k : Fin 3) : ∃ P : ℝ → Ioo (0 : ℝ) 1 → Point (Fin 3) ℝ 2,
    ((Continuous fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => P x.1 x.2) ∧
      (Function.Injective fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => P x.1 x.2) ∧
        IsClosedMap fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => P x.1 x.2) ∧
    (∀ u ∈ Icc (0 : ℝ) 1, ∀ d, ((P u d).coord k = 0 ↔ u = 0) ∧ (∀ i, i ≠ k → 0 < (P u d).coord i) ∧
      (P u d).coord k * (1 - (P u d).coord k) ^ 2 ≤ ∏ i ∈ Finset.univ.erase k, (P u d).coord i ∧
      ((P u d).coord k * (1 - (P u d).coord k) ^ 2 = ∏ i ∈ Finset.univ.erase k, (P u d).coord i ↔ u = 1)) ∧
    ∀ a : Point (Fin 3) ℝ 2, a.coord k * (1 - a.coord k) ^ 2 ≤ ∏ i ∈ Finset.univ.erase k, a.coord i →
      ∃ u ∈ Icc (0 : ℝ) 1, ∃ d, P u d = a := by
  obtain ⟨i, j, hij, hik, hjk, hall⟩ : ∃ i j : Fin 3, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧ ∀ l, l = i ∨ l = j ∨ l = k := by
    revert k; decide
  have hprod : ∀ a : Fin 3 → ℝ, ∏ l ∈ Finset.univ.erase k, a l = a i * a j := fun a => by
    have : Finset.univ.erase k = {i, j} := by
      ext l
      rw [Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]
      rcases hall l with rfl | rfl | rfl <;> simp [hik, hjk, Ne.symm hik, Ne.symm hjk]
    rw [this, Finset.prod_pair hij]
  have hsum : ∀ a : Fin 3 → ℝ, ∑ l, a l = a i + a j + a k := fun a => by
    have : (Finset.univ : Finset (Fin 3)) = {i, j, k} := by
      ext l; simpa using hall l
    rw [this, Finset.sum_insert (by simp [hij, hik]), Finset.sum_pair hjk, add_assoc]
  have hcoord : ∀ l, Continuous fun p : Point (Fin 3) ℝ 2 => p.coord l := fun l =>
    (continuous_apply l).comp continuous_induced_dom
  -- The coordinates of the strip.
  let m : ℝ → ℝ := fun d => d * (1 - d)
  have hm : ∀ d : Ioo (0 : ℝ) 1, 0 < m d ∧ m d < 1 := fun d => by
    have h1 := d.2.1; have h2 := d.2.2
    refine ⟨mul_pos h1 (by linarith), ?_⟩
    change (d : ℝ) * (1 - d) < 1; nlinarith
  let v : ℝ → ℝ := fun u => max 0 (min u 1)
  have hv : ∀ u, 0 ≤ v u ∧ v u ≤ 1 := fun u => ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩
  have hv' : ∀ u ∈ Icc (0 : ℝ) 1, v u = u := fun u hu => by
    change max 0 (min u 1) = u; rw [min_eq_left hu.2, max_eq_right hu.1]
  let c : ℝ → ℝ → Fin 3 → ℝ := fun u d l =>
    if l = i then (1 - v u * m d) * d else if l = j then (1 - v u * m d) * (1 - d) else v u * m d
  have ci : ∀ u d, c u d i = (1 - v u * m d) * d := fun u d => if_pos rfl
  have cj : ∀ u d, c u d j = (1 - v u * m d) * (1 - d) := fun u d => (if_neg hij.symm).trans (if_pos rfl)
  have ck : ∀ u d, c u d k = v u * m d := fun u d => (if_neg hik.symm).trans (if_neg hjk.symm)
  have hvm : ∀ u (d : Ioo (0 : ℝ) 1), 0 ≤ v u * m d ∧ v u * m d < 1 := fun u d =>
    ⟨mul_nonneg (hv u).1 (hm d).1.le, (mul_le_of_le_one_left (hm d).1.le (hv u).2).trans_lt (hm d).2⟩
  have ip : ∀ u (d : Ioo (0 : ℝ) 1), 0 < c u d i := fun u d => by
    rw [ci]; exact mul_pos (by linarith [(hvm u d).2]) d.2.1
  have jp : ∀ u (d : Ioo (0 : ℝ) 1), 0 < c u d j := fun u d => by
    rw [cj]; exact mul_pos (by linarith [(hvm u d).2]) (by linarith [d.2.2])
  have c0 : ∀ u (d : Ioo (0 : ℝ) 1) l, 0 ≤ c u d l := fun u d l => by
    rcases hall l with rfl | rfl | rfl
    · exact (ip u d).le
    · exact (jp u d).le
    · rw [ck]; exact (hvm u d).1
  let P : ℝ → Ioo (0 : ℝ) 1 → Point (Fin 3) ℝ 2 := fun u d =>
    { coord := c u d
      nonneg := c0 u d
      sum_eq := by rw [hsum, ci, cj, ck]; ring
      card := by
        refine (Finset.card_pair hij).ge.trans (Finset.card_le_card fun l hl => ?_)
        rcases Finset.mem_insert.1 hl with rfl | hl
        · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (ip u d).ne'⟩
        · obtain rfl := Finset.mem_singleton.1 hl
          exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (jp u d).ne'⟩ }
  have cP : Continuous fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => P x.1 x.2 := by
    refine continuous_induced_rng.2 (continuous_pi fun l => ?_)
    have h1 : Continuous fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => (x.2 : ℝ) :=
      continuous_subtype_val.comp continuous_snd
    have h2 : Continuous fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => v x.1 * m x.2 :=
      (continuous_const.max ((continuous_subtype_val.comp continuous_fst).min continuous_const)).mul
        (h1.mul (continuous_const.sub h1))
    change Continuous fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => if l = i then (1 - v x.1 * m x.2) * (x.2 : ℝ)
      else if l = j then (1 - v x.1 * m x.2) * (1 - (x.2 : ℝ)) else v x.1 * m x.2
    split_ifs
    · exact (continuous_const.sub h2).mul h1
    · exact (continuous_const.sub h2).mul (continuous_const.sub h1)
    · exact h2
  -- The strip in the triangle.
  let St : Set (Point (Fin 3) ℝ 2) := {a | a.coord k * (1 - a.coord k) ^ 2 ≤ a.coord i * a.coord j}
  have hSt : IsClosed St := isClosed_le ((hcoord k).mul ((continuous_const.sub (hcoord k)).pow 2))
    ((hcoord i).mul (hcoord j))
  have pos : ∀ a ∈ St, 0 < a.coord i ∧ 0 < a.coord j ∧ a.coord i + a.coord j = 1 - a.coord k := by
    intro a ha
    have hs := (hsum a.coord).symm.trans a.sum_eq
    have hi := a.nonneg i; have hj := a.nonneg j; have hk := a.nonneg k
    have hlt := coord_lt_one a
    change a.coord k * (1 - a.coord k) ^ 2 ≤ a.coord i * a.coord j at ha
    have key : a.coord i * a.coord j = 0 → False := fun e => by
      rw [e] at ha
      have h1 : 0 < (1 - a.coord k) ^ 2 := pow_pos (by linarith [hlt k]) 2
      have h2 : a.coord k = 0 := le_antisymm (by
        by_contra h; exact absurd (mul_pos (not_le.1 h) h1) (not_lt.2 ha)) hk
      rcases mul_eq_zero.1 e with h | h
      · linarith [hlt j]
      · linarith [hlt i]
    exact ⟨hi.lt_of_ne fun e => key (by rw [← e, zero_mul]), hj.lt_of_ne fun e => key (by rw [← e, mul_zero]),
      by linarith⟩
  have q0 : ∀ a ∈ St, 0 < a.coord i / (a.coord i + a.coord j) ∧ a.coord i / (a.coord i + a.coord j) < 1 :=
    fun a ha => by
      obtain ⟨h1, h2, _⟩ := pos a ha
      exact ⟨div_pos h1 (by linarith), (div_lt_one (by linarith)).2 (by linarith)⟩
  have q1 : ∀ a ∈ St, m (a.coord i / (a.coord i + a.coord j)) =
      a.coord i * a.coord j / (a.coord i + a.coord j) ^ 2 := fun a ha => by
    obtain ⟨h1, h2, _⟩ := pos a ha
    have : a.coord i + a.coord j ≠ 0 := by linarith
    change _ / _ * (1 - _ / _) = _
    field_simp
    ring
  have q2 : ∀ a ∈ St, 0 ≤ a.coord k * (a.coord i + a.coord j) ^ 2 / (a.coord i * a.coord j) ∧
      a.coord k * (a.coord i + a.coord j) ^ 2 / (a.coord i * a.coord j) ≤ 1 := fun a ha => by
    obtain ⟨h1, h2, h3⟩ := pos a ha
    refine ⟨div_nonneg (mul_nonneg (a.nonneg k) (sq_nonneg _)) (mul_pos h1 h2).le,
      (div_le_one (mul_pos h1 h2)).2 ?_⟩
    rw [h3]; exact ha
  let I : St → Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 := fun a => (⟨_, q2 a.1 a.2⟩, ⟨_, q0 a.1 a.2⟩)
  have cI : Continuous I := by
    have hc := fun l => (hcoord l).comp (continuous_subtype_val (p := fun a => a ∈ St))
    refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (Continuous.subtype_mk ?_ _)
    · exact ((hc k).mul (((hc i).add (hc j)).pow 2)).div₀ ((hc i).mul (hc j)) fun a =>
        (mul_pos (pos a.1 a.2).1 (pos a.1 a.2).2.1).ne'
    · exact (hc i).div₀ ((hc i).add (hc j)) fun a => by
        have := pos a.1 a.2; exact (add_pos this.1 this.2.1).ne'
  have PI : ∀ a : St, P (I a).1 (I a).2 = a.1 := fun a => by
    obtain ⟨h1, h2, h3⟩ := pos a.1 a.2
    have h4 : a.1.coord i + a.1.coord j ≠ 0 := by linarith
    have e : v (I a).1 * m (I a).2 = a.1.coord k := by
      rw [hv' _ (I a).1.2]
      change _ * m (_ / _) = _
      rw [q1 a.1 a.2]
      change a.1.coord k * (a.1.coord i + a.1.coord j) ^ 2 / (a.1.coord i * a.1.coord j) * _ = _
      have := h1.ne'; have := h2.ne'
      field_simp
    refine Point.ext (funext fun l => ?_)
    change c (I a).1 (I a).2 l = _
    rcases hall l with rfl | rfl | rfl
    · rw [ci, e, ← h3]; exact mul_div_cancel₀ _ h4
    · rw [cj, e, ← h3]
      change _ * (1 - a.1.coord i / _) = _
      field_simp
      ring
    · rw [ck, e]
  have val : ∀ u ∈ Icc (0 : ℝ) 1, ∀ d : Ioo (0 : ℝ) 1, c u d i * c u d j - c u d k * (1 - c u d k) ^ 2 =
      (1 - u * m d) ^ 2 * (m d * (1 - u)) := fun u hu d => by
    rw [ci, cj, ck, hv' u hu]; change _ = (1 - u * (d * (1 - d))) ^ 2 * ((d * (1 - d)) * (1 - u))
    change (1 - u * (d * (1 - d))) * d * _ - u * (d * (1 - d)) * _ = _
    ring
  have hPS : ∀ x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1, P x.1 x.2 ∈ St := fun x => by
    have := val x.1 x.1.2 x.2
    have h1 : 0 ≤ (1 - (x.1 : ℝ) * m x.2) ^ 2 * (m x.2 * (1 - x.1)) :=
      mul_nonneg (sq_nonneg _) (mul_nonneg (hm _).1.le (by linarith [x.1.2.2]))
    change c x.1 x.2 k * (1 - c x.1 x.2 k) ^ 2 ≤ c x.1 x.2 i * c x.1 x.2 j
    linarith
  have IP : ∀ x (hx : P x.1.1 x.2 ∈ St), I ⟨P x.1.1 x.2, hx⟩ = x := by
    rintro ⟨⟨u, hu⟩, d⟩ hx
    have h1 : (1 - v u * m d) ≠ 0 := by linarith [(hvm u d).2]
    have hs : c u d i + c u d j = 1 - v u * m d := by rw [ci, cj]; ring
    have e2 : c u d i / (c u d i + c u d j) = d := by rw [hs, ci]; exact mul_div_cancel_left₀ _ h1
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext e2)
    change c u d k * (c u d i + c u d j) ^ 2 / (c u d i * c u d j) = u
    have h2 := (hm d).1.ne'
    have h3 : (d : ℝ) ≠ 0 := d.2.1.ne'
    have h4 : 1 - (d : ℝ) ≠ 0 := by linarith [d.2.2]
    have h5 : c u d i * c u d j = (1 - v u * m d) ^ 2 * m d := by
      rw [ci, cj]; change _ = _ * ((d : ℝ) * (1 - d)); ring
    rw [hs, h5, ck, hv' u hu]
    rw [hv' u hu] at h1
    field_simp
  refine ⟨P, ⟨cP, fun x y e => ?_, fun D hD => ?_⟩, fun u hu d => ⟨?_, ?_, ?_, ?_⟩,
    fun a ha => ?_⟩
  · rw [← IP x (hPS x), ← IP y (hPS y)]
    exact congrArg I (Subtype.ext e)
  · convert hSt.isClosedEmbedding_subtypeVal.isClosedMap _ (hD.preimage cI) using 1
    ext a
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨_, hPS x⟩, by change I _ ∈ D; rw [IP]; exact hx, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨I a, ha, PI a⟩
  · change c u d k = 0 ↔ _
    rw [ck, hv' u hu, mul_eq_zero, or_iff_left (hm d).1.ne']
  · intro l hl
    rcases hall l with rfl | rfl | rfl
    · exact ip u d
    · exact jp u d
    · exact absurd rfl hl
  · rw [hprod]; exact hPS (⟨u, hu⟩, d)
  · rw [hprod]
    change c u d k * (1 - c u d k) ^ 2 = c u d i * c u d j ↔ _
    have h1 := val u hu d
    have h2 : (1 - u * m d) ≠ 0 := by have := (hvm u d).2; rw [hv' u hu] at this; linarith
    constructor
    · intro e
      rw [e, sub_self] at h1
      rcases mul_eq_zero.1 ((mul_eq_zero.1 h1.symm).resolve_left (pow_ne_zero 2 h2)) with h | h
      · exact absurd h (hm d).1.ne'
      · linarith
    · intro e
      rw [e, sub_self, mul_zero, mul_zero] at h1
      rw [e]; linarith
  · rw [hprod] at ha
    exact ⟨(I ⟨a, ha⟩).1, (I ⟨a, ha⟩).1.2, (I ⟨a, ha⟩).2, PI ⟨a, ha⟩⟩

end QOU.Core.SimplexGluing
