import QOU.Observations.AngleStructureFeasibility
import ToricConicOpt.OrderedRingFarkas

/-!
# When an angle structure exists

`QOU.Optimization.AngleStructure star A pi` asks for angles `0 < A e < pi` on the edges with
sum `2 * pi` around every vertex. `AngleStructureFeasibility` proves necessary conditions and shows
that counting edges is not enough. This file gives the exact condition.

For a vertex weight `y : V → ℤ`, write `c_e(y)` for the sum of `y v` over the vertices `v` whose
star contains `e`. Summing the vertex equations with weights `y` gives
`Σ_e c_e(y) A_e = 2 pi Σ_v y_v`, and since `0 < A_e < pi` the left side is at most
`pi Σ_e max(c_e(y), 0)`, with equality only when every `c_e(y)` is zero. So

  `2 Σ_v y_v ≤ Σ_e max(c_e(y), 0)`, with equality only if every `c_e(y)` is `0`     (*)

is necessary.

* `VertexCriterion.of_angleStructure`: (*) is necessary, over every ordered commutative ring.
* `exists_angleStructure_iff`: (*) is sufficient: there are integers `0 < w e < N` with sum `2 N`
  around each vertex. This is Farkas' lemma over `ℤ`.
* `exists_angleStructure_of_criterion`: these weights give an angle structure over every ordered
  commutative ring with `pi = N * a`, for every `a > 0`.
* `vertexCriterion_iff_sign`: when each edge joins two distinct vertices, (*) only has to be
  checked for the weights with values `-1, 0, 1`, that is, for pairs of disjoint vertex sets.
* `exists_angleStructure_graph_iff`: the resulting criterion for a graph, a finite check.
* `tetrahedron_angleStructure`: the complete graph on four vertices, with every angle `2 pi / 3`.

This settles the linear programme of vertex conditions. That suitable angles come from an ideal
hyperbolic polyhedron, which also needs the inequalities for the other cutsets, is Rivin's
theorem ([rivin2003]) and is not proved here.

-- Ref: [rivin2003] Igor Rivin, "Combinatorial optimization in geometry",
--   Adv. Appl. Math. 31 (2003) 242–271.
-/

namespace QOU.Optimization

open ToricConicOpt.OrderedRing

variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq E]

/-- The sum of the vertex weights `y v` over the vertices whose star contains `e`. -/
def edgeWeight (star : V → Finset E) (y : V → ℤ) (e : E) : ℤ :=
  ∑ v, if e ∈ star v then y v else 0

/-- `2 Σ y_v ≤ Σ_e max(c_e(y), 0)`, with equality only if every `c_e(y)` is zero. -/
def CriterionAt (star : V → Finset E) (y : V → ℤ) : Prop :=
  2 * ∑ v, y v ≤ ∑ e, max (edgeWeight star y e) 0 ∧
    (2 * ∑ v, y v = ∑ e, max (edgeWeight star y e) 0 → ∀ e, edgeWeight star y e = 0)

/-- The criterion for all integer vertex weights. -/
def VertexCriterion (star : V → Finset E) : Prop := ∀ y : V → ℤ, CriterionAt star y

/-- The vertex equations summed with weights `y`. -/
theorem sum_edgeWeight_mul {R : Type*} [CommRing R] (star : V → Finset E) (y : V → ℤ) (A : E → R) :
    ∑ e, (edgeWeight star y e : R) * A e = ∑ v, (y v : R) * ∑ e ∈ star v, A e := by
  have h1 : ∀ e, (edgeWeight star y e : R) * A e
      = ∑ v, if e ∈ star v then (y v : R) * A e else 0 := fun e => by
    simp only [edgeWeight, Int.cast_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl fun v _ => by split_ifs <;> simp
  simp only [h1]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Finset.mul_sum, Finset.sum_ite_mem, Finset.univ_inter]

section OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Necessity.** An angle structure over any ordered commutative ring forces the criterion. -/
theorem VertexCriterion.of_angleStructure {star : V → Finset E} {A : E → R} {pi : R}
    (h : AngleStructure star A pi) : VertexCriterion star := by
  intro y
  have hle : ∀ e, (edgeWeight star y e : R) * A e ≤ ((max (edgeWeight star y e) 0 : ℤ) : R) * pi := by
    intro e
    rcases le_total (edgeWeight star y e) 0 with hc | hc
    · rw [max_eq_right hc]
      have : (edgeWeight star y e : R) ≤ 0 := by exact_mod_cast hc
      simpa using mul_nonpos_of_nonpos_of_nonneg this (h.angle_pos e).le
    · rw [max_eq_left hc]
      exact mul_le_mul_of_nonneg_left (h.angle_lt_pi e).le (by exact_mod_cast hc)
  have hsum : ∑ e, (edgeWeight star y e : R) * A e = ((2 * ∑ v, y v : ℤ) : R) * pi := by
    rw [sum_edgeWeight_mul]
    simp only [h.vertex]
    push_cast
    rw [← Finset.sum_mul]; ring
  have hmax : ∑ e, ((max (edgeWeight star y e) 0 : ℤ) : R) * pi
      = ((∑ e, max (edgeWeight star y e) 0 : ℤ) : R) * pi := by
    rw [← Finset.sum_mul]; push_cast; rfl
  constructor
  · have := Finset.sum_le_sum fun e (_ : e ∈ Finset.univ) => hle e
    rw [hsum, hmax] at this
    exact_mod_cast le_of_mul_le_mul_right this h.pi_pos
  · intro heq e
    rw [heq, ← hmax] at hsum
    have he := (Finset.sum_eq_sum_iff_of_le fun e _ => hle e).1 hsum e (Finset.mem_univ e)
    rcases lt_trichotomy (edgeWeight star y e) 0 with hc | hc | hc
    · rw [max_eq_right hc.le] at he
      have : (edgeWeight star y e : R) < 0 := by exact_mod_cast hc
      have := mul_neg_of_neg_of_pos this (h.angle_pos e)
      simp at he
      rcases he with he | he
      · exact he
      · exact absurd he (h.angle_pos e).ne'
    · exact hc
    · rw [max_eq_left hc.le] at he
      have : (0 : R) < edgeWeight star y e := by exact_mod_cast hc
      exact absurd (mul_left_cancel₀ this.ne' he) (h.angle_lt_pi e).ne

omit [Fintype V] [Fintype E] [DecidableEq E] in
/-- Scaling an integer angle structure to an ordered commutative ring. -/
theorem AngleStructure.scale {star : V → Finset E} {w : E → ℤ} {N : ℤ}
    (h : AngleStructure star w N) {a : R} (ha : 0 < a) :
    AngleStructure star (fun e => (w e : R) * a) (N * a) where
  pi_pos := mul_pos (by exact_mod_cast h.pi_pos) ha
  angle_pos e := mul_pos (by exact_mod_cast h.angle_pos e) ha
  angle_lt_pi e := mul_lt_mul_of_pos_right (by exact_mod_cast h.angle_lt_pi e) ha
  vertex v := by
    rw [← Finset.sum_mul, ← Int.cast_sum, h.vertex v]; push_cast; ring

end OrderedRing

/-- **Sufficiency.** The criterion gives integers `0 < w e < N` with sum `2 N` around each
vertex. -/
theorem exists_int_angleStructure {star : V → Finset E} (H : VertexCriterion star) :
    ∃ (w : E → ℤ) (N : ℤ), AngleStructure star w N := by
  -- coordinates: the weights `w e` and the straight angle `N`
  let p : Option (E ⊕ E) → Option E → ℤ
    | none => fun i => i.elim 1 fun _ => 0
    | some (.inl e) => fun i => i.elim 0 fun e' => if e' = e then 1 else 0
    | some (.inr e) => fun i => i.elim 1 fun e' => if e' = e then -1 else 0
  let h : V → Option E → ℤ := fun v i => i.elim (-2) fun e => if e ∈ star v then 1 else 0
  obtain ⟨x, hx, h0⟩ := exists_pos_of_no_certificate p h (by
    intro u y hu hE
    have hN := hE none
    have hw := fun e => hE (some e)
    simp only [p, h, Fintype.sum_option, Fintype.sum_sum_type, Option.elim_none, Option.elim_some,
      mul_one, mul_zero, zero_add, Finset.sum_const_zero, mul_ite, mul_neg, Finset.sum_ite_eq,
      Finset.mem_univ, if_true] at hN hw
    have hc : ∀ e, edgeWeight star (fun v => -y v) e = u (some (.inr e)) - u (some (.inl e)) := by
      intro e
      have h1 : edgeWeight star (fun v => -y v) e = -∑ v, if e ∈ star v then y v else 0 := by
        rw [edgeWeight, ← Finset.sum_neg_distrib]
        exact Finset.sum_congr rfl fun v _ => by split_ifs <;> simp
      have := hw e
      linarith
    have hN' : 2 * ∑ v, -y v = u none + ∑ e, u (some (.inr e)) := by
      rw [hN, Finset.mul_sum]; exact Finset.sum_congr rfl fun v _ => by ring
    have hmax : ∀ e, max (edgeWeight star (fun v => -y v) e) 0 ≤ u (some (.inr e)) := fun e =>
      max_le (by rw [hc e]; linarith [hu (some (.inl e))]) (hu _)
    have hs := Finset.sum_le_sum fun e (_ : e ∈ Finset.univ) => hmax e
    obtain ⟨hle, heq⟩ := H fun v => -y v
    have hz := heq (le_antisymm hle (by rw [hN']; linarith [hu none]))
    have hs0 : ∑ e, u (some (.inr e)) = 0 ∧ u none = 0 := by
      have e0 : ∑ e, max (edgeWeight star (fun v => -y v) e) 0 = 0 :=
        Finset.sum_eq_zero fun e _ => by simp [hz e]
      have h1 := Finset.sum_nonneg fun e (_ : e ∈ Finset.univ) => hu (some (.inr e))
      rw [e0, hN'] at hle
      constructor <;> linarith [hu none]
    have hr : ∀ e, u (some (.inr e)) = 0 := fun e =>
      (Finset.sum_eq_zero_iff_of_nonneg fun e _ => hu _).1 hs0.1 e (Finset.mem_univ e)
    rintro (_ | e | e)
    · exact hs0.2
    · have := hc e; rw [hz e, hr e] at this; linarith
    · exact hr e)
  refine ⟨fun e => x (some e), x none, ?_, fun e => ?_, fun e => ?_, fun v => ?_⟩
  · simpa [p, dot, Fintype.sum_option] using hx none
  · simpa [p, dot, Fintype.sum_option] using hx (some (.inl e))
  · have := hx (some (.inr e))
    simp [p, dot, Fintype.sum_option] at this
    linarith
  · have := h0 v
    simp only [h, dot, Fintype.sum_option, Option.elim_none, Option.elim_some, ite_mul, one_mul,
      zero_mul, Finset.sum_ite_mem, Finset.univ_inter] at this
    linarith

/-- **The exact condition for an angle structure.** -/
theorem exists_angleStructure_iff (star : V → Finset E) :
    (∃ (w : E → ℤ) (N : ℤ), AngleStructure star w N) ↔ VertexCriterion star :=
  ⟨fun ⟨_, _, h⟩ => .of_angleStructure h, exists_int_angleStructure⟩

/-- Under the criterion there is an angle structure over every ordered commutative ring. -/
theorem exists_angleStructure_of_criterion {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {star : V → Finset E} (H : VertexCriterion star) :
    ∃ N : ℤ, 0 < N ∧ ∀ a : R, 0 < a → ∃ A : E → R, AngleStructure star A (N * a) := by
  obtain ⟨w, N, h⟩ := exists_int_angleStructure H
  exact ⟨N, h.pi_pos, fun a ha => ⟨_, h.scale ha⟩⟩

/-! ## Graphs -/

section Graph

variable [DecidableEq V]

/-- The edges at `v`, for a graph whose edge `e` joins `s e` and `t e`. -/
def graphStar (s t : E → V) (v : V) : Finset E := Finset.univ.filter fun e => s e = v ∨ t e = v

theorem edgeWeight_graphStar {s t : E → V} (hst : ∀ e, s e ≠ t e) (y : V → ℤ) (e : E) :
    edgeWeight (graphStar s t) y e = y (s e) + y (t e) := by
  have : ∀ v, (if e ∈ graphStar s t v then y v else 0)
      = (if s e = v then y v else 0) + if t e = v then y v else 0 := fun v => by
    have := hst e
    simp only [graphStar, Finset.mem_filter, Finset.mem_univ, true_and]
    by_cases h1 : s e = v <;> by_cases h2 : t e = v <;> simp [h1, h2]
    exact absurd (h1.trans h2.symm) this
  simp [edgeWeight, this, Finset.sum_add_distrib]

/-- Removing one layer: `y = sign y + (y - sign y)`, and the positive part of `y s + y t` is the
sum of the positive parts of the two layers. -/
theorem max_layer (a b : ℤ) : max (a + b) 0
    = max (a.sign + b.sign) 0 + max ((a - a.sign) + (b - b.sign)) 0 := by
  rcases lt_trichotomy a 0 with ha | ha | ha <;> rcases lt_trichotomy b 0 with hb | hb | hb <;>
    simp only [Int.sign_eq_neg_one_of_neg, Int.sign_eq_one_of_pos, ha, hb, Int.sign_zero] <;> omega

/-- For a graph the criterion only has to be checked for weights with values `-1, 0, 1`. -/
theorem vertexCriterion_iff_sign {s t : E → V} (hst : ∀ e, s e ≠ t e) :
    VertexCriterion (graphStar s t) ↔
      ∀ y : V → ℤ, (∀ v, (y v).sign = y v) → CriterionAt (graphStar s t) y := by
  refine ⟨fun H y _ => H y, fun H => ?_⟩
  suffices ∀ (n : ℕ) (y : V → ℤ), ∑ v, (y v).natAbs = n → CriterionAt (graphStar s t) y from
    fun y => this _ y rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro y hy
    have h1 := H (fun v => (y v).sign) fun v => Int.sign_sign
    by_cases hz : ∀ v, (y v).sign = y v
    · simpa [hz] using h1
    push_neg at hz
    obtain ⟨v₀, hv₀⟩ := hz
    have hlt : ∀ v, (y v - (y v).sign).natAbs ≤ (y v).natAbs := fun v => by
      rcases lt_trichotomy (y v) 0 with h | h | h <;>
        simp only [Int.sign_eq_neg_one_of_neg, Int.sign_eq_one_of_pos, h, Int.sign_zero] <;> omega
    have hlt₀ : (y v₀ - (y v₀).sign).natAbs < (y v₀).natAbs := by
      rcases lt_trichotomy (y v₀) 0 with h | h | h
      · rw [Int.sign_eq_neg_one_of_neg h]; omega
      · simp [h] at hv₀
      · rw [Int.sign_eq_one_of_pos h]; omega
    have h2 := ih _ (hy ▸ Finset.sum_lt_sum (fun v _ => hlt v) ⟨v₀, Finset.mem_univ _, hlt₀⟩)
      (fun v => y v - (y v).sign) rfl
    simp only [CriterionAt, edgeWeight_graphStar hst] at h1 h2 ⊢
    have hS : ∑ v, y v = ∑ v, (y v).sign + ∑ v, (y v - (y v).sign) := by
      rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun v _ => by ring
    have hM : ∑ e, max (y (s e) + y (t e)) 0 = ∑ e, max ((y (s e)).sign + (y (t e)).sign) 0
        + ∑ e, max ((y (s e) - (y (s e)).sign) + (y (t e) - (y (t e)).sign)) 0 := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun e _ => max_layer _ _
    rw [hS, hM]
    refine ⟨by linarith [h1.1, h2.1], fun h e => ?_⟩
    have a1 := h1.2 (by linarith [h1.1, h2.1]) e
    have a2 := h2.2 (by linarith [h1.1, h2.1]) e
    linarith

/-- **Angle structures on a graph.** Let each edge `e` join two distinct vertices `s e` and `t e`.
Angles `0 < A e < pi` with sum `2 * pi` around every vertex exist (as integers, up to scale) exactly when every `y : V → {-1, 0, 1}` satisfies
`2 Σ y_v ≤ Σ_e max(y (s e) + y (t e), 0)`, with equality only if `y (s e) + y (t e) = 0` for every
edge. -/
theorem exists_angleStructure_graph_iff {s t : E → V} (hst : ∀ e, s e ≠ t e) :
    (∃ (w : E → ℤ) (N : ℤ), AngleStructure (graphStar s t) w N) ↔
      ∀ y : V → ℤ, (∀ v, (y v).sign = y v) →
        2 * ∑ v, y v ≤ ∑ e, max (y (s e) + y (t e)) 0 ∧
        (2 * ∑ v, y v = ∑ e, max (y (s e) + y (t e)) 0 → ∀ e, y (s e) + y (t e) = 0) := by
  rw [exists_angleStructure_iff, vertexCriterion_iff_sign hst]
  simp only [CriterionAt, edgeWeight_graphStar hst]

/-- The complete graph on four vertices has an angle structure: every angle is two thirds of a
straight angle. -/
theorem tetrahedron_angleStructure :
    AngleStructure (graphStar ![0, 0, 0, 1, 1, 2] ![1, 2, 3, 2, 3, 3] : Fin 4 → Finset (Fin 6))
      (fun _ => (2 : ℤ)) 3 where
  pi_pos := by norm_num
  angle_pos _ := by norm_num
  angle_lt_pi _ := by norm_num
  vertex v := by revert v; decide

end Graph

end QOU.Optimization
