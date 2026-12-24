import QOU.Core.TwoBridgeKnot

/-!
# QOU.Core.TwoBridgeFlattening — a flattening of the collapsed 2-bridge triangulation

A **flattening** gives each tetrahedron three integers with sum `1`, one for each pair of opposite
edges, so that the sum around every edge of the triangulation is `2`. It is part of the definition
of the 1-loop invariant (Garoufalidis–Yoon, arXiv 2411.03801, §2.1). For a mixed 2-bridge word
we give one in closed form (`Word.flat`): `1` at the axis and its opposite edge for the north
and south corners, and `1` at the edges `{0, fb}`, `{1, fa}` for the inner corners. The sum around
every edge is `2` (`Word.isFlattening_flat`).

Garoufalidis and Yoon (§4.2, Lemmas 4.2–4.5) choose the other pair of edges at the inner
corners. Then the sum is wrong at four arcs, and they correct it by moving a contribution along the
strand. With the choice made here no correction is needed.

Finite combinatorics over `ℤ`.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

open EdgeName

/-- **A flattening**: integers with sum `1` on each tetrahedron and sum `2` around each edge. -/
structure IsFlattening (w : Word n) [DecidablePred w.Removed] (one p : Fin (n + 1))
    (f : Fin (n + 1) × Fin 4 → Fin 3 → ℤ) : Prop where
  tet : ∀ x, ¬ w.Removed x → f x 0 + (f x 1 + f x 2) = 1
  edge : ∀ e, w.IsEdge e →
    w.edgeProd one p (fun x q => Multiplicative.ofAdd (f x q)) (w.name one p e) =
      Multiplicative.ofAdd 2

/-- **The flattening.** -/
def flat (w : Word n) (x : Fin (n + 1) × Fin 4) (q : Fin 3) : ℤ :=
  if x.2 = inner (w.letter x.1) then (if q = qb (w.letter x.1) then 1 else 0)
  else if q = 0 then 1 else 0

theorem flat_N (i : Fin (n + 1)) (q : Fin 3) : w.flat (w.N i) q = if q = 0 then 1 else 0 := by
  have hv : ∀ b : Bool, north b ≠ inner b := by decide
  exact if_neg (hv _)

theorem flat_S (i : Fin (n + 1)) (q : Fin 3) : w.flat (w.S i) q = if q = 0 then 1 else 0 := by
  have hv : ∀ b : Bool, south b ≠ inner b := by decide
  exact if_neg (hv _)

theorem flat_I (i : Fin (n + 1)) (q : Fin 3) :
    w.flat (w.I i) q = if q = qb (w.letter i) then 1 else 0 := if_pos rfl

theorem q_facts : ∀ b : Bool, qa b ≠ 0 ∧ qb b ≠ 0 ∧ qa b ≠ qb b := by decide

theorem flat_tet (x : Fin (n + 1) × Fin 4) : w.flat x 0 + (w.flat x 1 + w.flat x 2) = 1 := by
  unfold flat
  by_cases h1 : x.2 = inner (w.letter x.1)
  · simp only [if_pos h1]
    cases w.letter x.1 <;> decide
  · simp only [if_neg h1]
    decide

variable [DecidablePred w.Removed]

/-- Around the edge of an arc, each end of the arc contributes `1`. -/
theorem edgeProd_flat_arc (h : w.Mixed one p) (i : Fin (n + 1)) :
    w.edgeProd one p (fun x q => Multiplicative.ofAdd (w.flat x q)) (U i) =
      ∏ j ∈ Icc one p, (if w.underAt p j = i then Multiplicative.ofAdd 1 else 1) *
        (if w.overAt j = i then Multiplicative.ofAdd 1 else 1) := by
  let T : Multiplicative ℤ := Multiplicative.ofAdd 1
  let s : Fin (n + 1) × Fin 4 → Fin 3 → Multiplicative ℤ := fun x q =>
    Multiplicative.ofAdd (w.flat x q)
  have vN : ∀ i q, s (w.N i) q = if q = 0 then T else 1 := fun i q => by
    simp only [s, flat_N]; split_ifs <;> rfl
  have vS : ∀ i q, s (w.S i) q = if q = 0 then T else 1 := fun i q => by
    simp only [s, flat_S]; split_ifs <;> rfl
  have vI : ∀ i q, s (w.I i) q = if q = qb (w.letter i) then T else 1 := fun i q => by
    simp only [s, flat_I]; split_ifs <;> rfl
  have a0 : ∀ b, qa b ≠ 0 := fun b => (q_facts b).1
  have b0 : ∀ b, qb b ≠ 0 := fun b => (q_facts b).2.1
  have ab : ∀ b, qa b ≠ qb b := fun b => (q_facts b).2.2
  -- all corners at the arc parts are `1`, except `Q` at the inner corners
  have eN : ∀ j q, q ≠ 0 → w.ext s (w.N j) q = 1 := fun j q hq => by
    unfold ext; rw [vN, if_neg hq, ite_self]
  have eS : ∀ j q, q ≠ 0 → w.ext s (w.S j) q = 1 := fun j q hq => by
    unfold ext; rw [vS, if_neg hq, ite_self]
  have eP : ∀ j, w.ext s (w.I j) (qa (w.letter j)) = 1 := fun j => by
    unfold ext; rw [vI, if_neg (ab _), ite_self]
  have eQ : ∀ j, one < j → j < p → w.ext s (w.I j) (qb (w.letter j)) = T := fun j a b => by
    rw [ext_of_not ((isTet_iff h _).1 (isTet_I a b)), vI, if_pos rfl]
  have eQ' : ∀ j, ¬ (one < j ∧ j < p) → w.ext s (w.I j) (qb (w.letter j)) = 1 := fun j a =>
    ext_of_removed (removed_I h a) _
  have hu : ∀ j, upper w (w.ext s) j = 1 := fun j => by
    rw [upper, eS _ _ (b0 _), eP, mul_one]
  have hl : ∀ j, lower w (w.ext s) j = 1 := fun j => by
    rw [lower, eN _ _ (b0 _), eP, mul_one]
  have h0 : (∏ k, if w.before (w.letter k) k = 0 then w.ext s (w.N k) 0 else 1) *
      ∏ k, (if w.before (!w.letter k) k = 0 then w.ext s (w.I k) 0 else 1) = T := by
    obtain ⟨t, ht, htp⟩ := h.exists_first
    rw [prod_region_zero_eq h s ht htp, prod_eq_one fun k _ => by rw [vI, if_neg (b0 _).symm],
      vN, if_pos rfl, mul_one]
  have ht : (∏ k, if w.before (w.letter k) k = w.turn p then w.ext s (w.N k) 0 else 1) *
      (w.ext s (w.S (w.turn p)) 0 *
      ∏ k, if w.before (!w.letter k) k = w.turn p then w.ext s (w.I k) 0 else 1) = T := by
    rw [prod_region_turn_eq h s, prod_eq_one fun k _ => by rw [vI, if_neg (b0 _).symm],
      vS, if_pos rfl, mul_one]
  have hNp : w.ext s (w.N p) 0 = T := by
    rw [ext_of_not ((isTet_iff h _).1 (isTet_N h.one_lt le_rfl)), vN, if_pos rfl]
  have hS1 : w.ext s (w.S one) 0 = T := by
    rw [ext_of_not ((isTet_iff h _).1 (isTet_S le_rfl h.one_lt)), vS, if_pos rfl]
  rw [show w.edgeProd one p (fun x q => Multiplicative.ofAdd (w.flat x q)) (U i) =
    w.edgeProd one p s (U i) from rfl, edgeProd_arc h, h0, ht, hNp, hS1]
  simp only [eN _ _ (a0 _), eN _ _ (b0 _), eS _ _ (a0 _), eS _ _ (b0 _), hu, hl, one_mul, mul_one]
  refine ((prod_subset (subset_univ (Icc one p)) fun j _ hj => ?_).symm).trans
    (prod_congr rfl fun j hj => ?_)
  · have hj : ¬ (one ≤ j ∧ j ≤ p) := fun a => hj (mem_Icc.2 a)
    have hj1 : j ≠ one := fun e => hj ⟨e.ge, e.trans_le h.one_lt.le⟩
    have hjp : j ≠ p := fun e => hj ⟨h.one_lt.le.trans_eq e.symm, e.le⟩
    simp only [if_neg hj1, if_neg hjp, eQ' j fun a => hj ⟨a.1.le, a.2.le⟩, one_mul, ite_self]
  · obtain ⟨a, b⟩ := mem_Icc.1 hj
    rcases a.eq_or_lt with rfl | a
    · rw [eQ' _ fun a => lt_irrefl _ a.1, if_neg h.one_lt.ne, if_pos rfl]
      simp only [one_mul, mul_one]; rfl
    · rcases b.eq_or_lt with rfl | b
      · rw [eQ' _ fun a => lt_irrefl _ a.2, if_pos rfl, if_neg a.ne']
        simp only [one_mul, mul_one]; rfl
      · rw [eQ j a b, if_neg b.ne, if_neg a.ne']
        simp only [mul_one]; rfl

/-- **`flat` is a flattening.** -/
theorem isFlattening_flat (h : w.Mixed one p) : w.IsFlattening one p w.flat where
  tet x _ := flat_tet x
  edge e he := by
    have hu := used_name h he
    generalize w.name one p e = l at hu
    cases l with
    | C i =>
      rw [edgeProd_C h _ hu]
      simp only [flat_N, flat_S, flat_I, if_neg (q_facts _).2.1.symm]
      rfl
    | R i =>
      obtain ⟨⟨h1, h2⟩, h3⟩ := hu
      obtain ⟨j, hj, hjp⟩ := exists_next h h2 h3
      rw [edgeProd_R h _ h1 hj hjp h3, prod_eq_one fun k _ => by
        rw [flat_I, if_neg (q_facts _).2.1.symm]; rfl]
      simp only [flat_N, flat_S]
      rfl
    | U i =>
      have hi : i < p := hu
      rw [edgeProd_flat_arc h, ← prod_mul_distrib.symm]
      have e1 : ∀ (P : Fin (n + 1) → Prop) [DecidablePred P],
          ∏ j ∈ Icc one p, (if P j then Multiplicative.ofAdd (1 : ℤ) else 1) =
            Multiplicative.ofAdd ((∑ j ∈ Icc one p, if P j then 1 else 0 : ℕ) : ℤ) := fun P _ => by
        rw [Nat.cast_sum, ofAdd_sum]
        exact prod_congr rfl fun j _ => by split_ifs <;> rfl
      rw [e1, e1, ← ofAdd_add, ← Nat.cast_add, add_comm, arc_ends h hi]
      rfl

end Word

end QOU.Core.OctahedralGluing
