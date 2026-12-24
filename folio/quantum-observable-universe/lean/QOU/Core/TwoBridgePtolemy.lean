import QOU.Core.TwoBridgeKnot

/-!
# QOU.Core.TwoBridgePtolemy — Ptolemy coordinates of the collapsed 2-bridge triangulation

**Ptolemy coordinates** give each edge of an ideal triangulation a value, so that the shape
parameters of each tetrahedron are cross-ratios of the values at its six edges. For a 2-bridge knot we write them
down (`Word.ptol`) from a solution of the critical point equations of the Yokota potential.

Everything is written additively, in an abelian group `G`: the use is `G = (units of a ring) / ± 1`.
The data (`Word.Crit`) are, for the middle segments `1 ≤ i < p`, the classes `x i` of the segment
variable, `a i` of `1 - x_i` and `d i` of `x_i - x_{i-1}`; the critical point equations become linear
relations between them. The conventions `x 0 = a 0 = d 1 = 0`, `a p = 0`, `d p = x (p-1)` make the
equations at the two ends equal to the others.

The values at the arcs are potentials `V` of the segment variables along the arc graph. The values at the
regions are `Word.rho`. The main point is that they close up at the last region, `Word.rho_turn`; this is
the equation of the longitude, and it needs that the diagram is one of a knot.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {G : Type*} [AddCommGroup G]

open EdgeName

/-- **The critical point equations, as linear relations.** -/
structure Crit (w : Word n) (one p : Fin (n + 1)) (x a d : Fin (n + 1) → G) : Prop where
  x_zero : x 0 = 0
  a_zero : a 0 = 0
  d_one : d one = 0
  a_last : a p = 0
  d_last : d p = x (pr p)
  same_a : ∀ k, one ≤ k → k < p → w.letter (su k) = w.letter k → a (su k) + x (pr k) = x k + a (pr k)
  same_d : ∀ k, one ≤ k → k < p → w.letter (su k) = w.letter k → d (su k) + x (pr k) = d k
  turn_a : ∀ k, one ≤ k → k < p → w.letter (su k) ≠ w.letter k →
    a (pr k) + a k + x k = a (su k) + d k
  turn_d : ∀ k, one ≤ k → k < p → w.letter (su k) ≠ w.letter k → d k + d (su k) = 2 • a k + x (pr k)

/-- The sum of the segment variables before `k`. -/
def part (one : Fin (n + 1)) (x : Fin (n + 1) → G) (k : Fin (n + 1)) : G := ∑ l ∈ Ico one k, x l

/-- **The values at the regions**; `u` is the value at the arc `1`. -/
def rho (one : Fin (n + 1)) (x a : Fin (n + 1) → G) (u : G) (j : Fin (n + 1)) : G :=
  if j = 0 then u else u + a one + part one x j + x (pr j) - a (pr j)

theorem su_val (h : w.Mixed one p) {k : Fin (n + 1)} (hk : k < p) : (su k).val = k.val + 1 := by
  have := Fin.lt_def.1 hk; have := h.p_val; simp only [su]; omega

theorem pr_su (h : w.Mixed one p) {k : Fin (n + 1)} (hk : k < p) : pr (su k) = k := by
  have := su_val h hk; exact Fin.ext (by simp only [pr]; omega)

theorem pr_one (h : w.Mixed one p) : pr one = 0 := by
  have := h.one_val; exact Fin.ext (by simp only [pr, this]; rfl)

theorem part_su (h : w.Mixed one p) (x : Fin (n + 1) → G) {k : Fin (n + 1)} (h1 : one ≤ k)
    (hk : k < p) : part one x (su k) = part one x k + x k := by
  have e := su_val h hk
  have : Ico one (su k) = insert k (Ico one k) := by
    ext l; simp only [mem_Ico, mem_insert, Fin.le_def, Fin.lt_def, Fin.ext_iff, e] at *; omega
  rw [part, this, sum_insert right_notMem_Ico, add_comm]; rfl

/-- Induction along the crossings `1, …, p`. -/
theorem step_induction (h : w.Mixed one p) {P : Fin (n + 1) → Prop} (h1 : P one)
    (hs : ∀ k, one ≤ k → k < p → P k → P (su k)) : ∀ k, one ≤ k → k ≤ p → P k := by
  have key : ∀ m : ℕ, ∀ k : Fin (n + 1), k.val = 1 + m → k ≤ p → P k := fun m => by
    induction m with
    | zero => intro k hk _; rwa [show k = one from Fin.ext (hk.trans h.one_val.symm)]
    | succ m ih =>
      intro k hk hp
      have hp' := Fin.le_def.1 hp
      have hpr : (pr k).val = 1 + m := by simp only [pr]; omega
      have hlt : pr k < p := Fin.lt_def.2 (by omega)
      have := hs (pr k) (Fin.le_def.2 (by rw [h.one_val]; omega)) hlt (ih _ hpr hlt.le)
      rwa [show su (pr k) = k from Fin.ext (by rw [su_val h hlt]; omega)] at this
  intro k h1' hp
  have := Fin.le_def.1 h1'
  have := h.one_val
  exact key (k.val - 1) k (by omega) hp

variable {x a d : Fin (n + 1) → G}

/-- **The values at the two regions beside the crossing `k`**: at the north and at the inner corner. -/
theorem rho_before (h : w.Mixed one p) (hc : Crit w one p x a d) (u : G) :
    ∀ k, one ≤ k → k ≤ p → rho one x a u (w.overAt k) = u + a one + part one x k - a k ∧
      rho one x a u (w.before (!w.letter k) k) =
        u + a one + part one x k - a k + d k - a (pr k) := by
  have h1 := h.one_val
  refine step_induction h ?_ fun k hk hkp ih => ?_
  · have hz : ∀ b, w.before b one = 0 := fun b => w.before_eq_zero fun m c e => by
      have := Fin.lt_def.1 c; have := Fin.lt_def.1 e; rw [Fin.val_zero] at *; omega
    have hp : part one x one = 0 := by rw [part, Ico_self, sum_empty]
    rw [overAt, hz, hz, rho, if_pos rfl, hp, pr_one h, hc.a_zero, hc.d_one]
    constructor <;> abel
  · obtain ⟨i1, i2⟩ := ih
    have e := (su_val h hkp).symm
    have h0 : 0 < k := h.zero_lt_one.trans_le hk
    have hr : rho one x a u k = u + a one + part one x k + x (pr k) - a (pr k) := if_neg h0.ne'
    rw [part_su h x hk hkp, pr_su h hkp, overAt]
    by_cases hl : w.letter (su k) = w.letter k
    · have ha := hc.same_a k hk hkp hl
      have hd := hc.same_d k hk hkp hl
      rw [hl, w.before_succ_self e h0 rfl, w.before_succ_ne e (by cases w.letter k <;> decide), i2, hr]
      constructor
      · linear_combination (norm := module) ha
      · linear_combination (norm := module) ha - hd
    · have ha := hc.turn_a k hk hkp hl
      have hd := hc.turn_d k hk hkp hl
      have hl' : w.letter k = !w.letter (su k) := by
        revert hl; cases w.letter k <;> cases w.letter (su k) <;> simp
      rw [w.before_succ_ne e (fun hc => hl hc.symm), w.before_succ_self e h0 hl', hr,
        show w.letter (su k) = !w.letter k by rw [hl', Bool.not_not], i2]
      constructor
      · linear_combination (norm := module) -ha
      · linear_combination (norm := module) -ha - hd

theorem rho_overAt (h : w.Mixed one p) (hc : Crit w one p x a d) (u : G) {k : Fin (n + 1)}
    (h1 : one ≤ k) (hk : k ≤ p) :
    rho one x a u (w.overAt k) = u + a one + part one x k - a k := (rho_before h hc u k h1 hk).1

theorem rho_turn_eq (h : w.Mixed one p) (hc : Crit w one p x a d) (u : G) :
    rho one x a u (w.turn p) = u + a one + part one x p + x (pr p) - a (pr p) := by
  have := (rho_before h hc u p h.one_lt.le le_rfl).2
  rw [hc.a_last, hc.d_last] at this
  exact this.trans (by abel)

/-- Along a segment the value at the region grows twice as much as the value at the arc. -/
theorem rho_step (h : w.Mixed one p) (hc : Crit w one p x a d) (u : G) {i : Fin (n + 1)}
    (h1 : one ≤ i) (hi : i < p) :
    rho one x a u (w.underAt p (su i)) = rho one x a u (w.overAt i) + 2 • x i := by
  rw [rho_overAt h hc u h1 hi.le, underAt]
  have hs := part_su h x h1 hi
  split_ifs with hp
  · rw [rho_turn_eq h hc, ← hp, pr_su h hi, hs]; abel
  · rw [rho, if_neg (fun e => by
      have := congrArg Fin.val e; rw [su_val h hi, Fin.val_zero] at this; omega), pr_su h hi, hs]
    abel

variable {V : Fin (n + 1) → G}

/-- For a knot, the values at the regions and at the arcs with the same number are related. -/
theorem rho_arc (h : w.Mixed one p) (hk : w.diagram.IsKnot) (hc : Crit w one p x a d)
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + x i)
    {j : Fin (n + 1)} (hj : j < p) : rho one x a (V one) j + V one = a one + 2 • V j := by
  have key : ∀ r b : Arc p, Relation.EqvGen (fun a b => ∃ j, src h j = a ∧ tgt h j = b) r b →
      rho one x a (V one) r.1 - 2 • V r.1 = rho one x a (V one) b.1 - 2 • V b.1 := by
    intro r b hrb
    induction hrb with
    | rel r b hrb =>
      obtain ⟨i, rfl, rfl⟩ := hrb
      obtain ⟨h1, h2⟩ := mem_Ico.1 i.2
      change rho one x a (V one) (w.overAt i.1) - 2 • V (w.overAt i.1) =
        rho one x a (V one) (w.underAt p (su i.1)) - 2 • V (w.underAt p (su i.1))
      rw [rho_step h hc _ h1 h2, hV _ h1 h2]; abel
    | refl _ => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ i1 i2 => exact i1.trans i2
  have e := key ⟨one, h.one_lt⟩ ⟨j, hj⟩ (arc_connected h hk _ _)
  have h1 : rho one x a (V one) one = V one + a one := by
    rw [rho, if_neg h.zero_lt_one.ne', part, Ico_self, sum_empty, pr_one h, hc.x_zero, hc.a_zero]
    abel
  simp only [h1] at e
  linear_combination (norm := module) -e

/-- Each arc has two ends. -/
theorem sum_arcs (h : w.Mixed one p) (V : Fin (n + 1) → G) :
    ∑ j ∈ Icc one p, V (w.underAt p j) + ∑ j ∈ Icc one p, V (w.overAt j) =
      2 • ∑ v ∈ univ.filter (· < p), V v := by
  have key : ∀ f : Fin (n + 1) → Fin (n + 1), (∀ j ∈ Icc one p, f j < p) →
      ∑ j ∈ Icc one p, V (f j) =
        ∑ v ∈ univ.filter (· < p), (∑ j ∈ Icc one p, if f j = v then 1 else 0 : ℕ) • V v := by
    intro f hf
    simp only [sum_smul]
    rw [sum_comm]
    refine sum_congr rfl fun j hj => ?_
    rw [sum_eq_single (f j)]
    · rw [if_pos rfl, one_smul]
    · intro v _ hv; rw [if_neg hv.symm, zero_smul]
    · intro hc; exact absurd (by simpa using hf j hj) hc
  rw [key (w.underAt p) fun j hj => used_under h (mem_Icc.1 hj).2, key w.overAt fun j hj =>
      used_over (one := one) (h.zero_lt_one.trans_le (mem_Icc.1 hj).1) (mem_Icc.1 hj).2,
    ← sum_add_distrib, smul_sum]
  refine sum_congr rfl fun v hv => ?_
  rw [← add_smul, add_comm, arc_ends h (mem_filter.1 hv).2]

/-- The sum of all segment variables, from the arcs. -/
theorem part_last (h : w.Mixed one p)
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + x i) :
    part one x p + 2 • V 0 + V one = 2 • V (w.turn p) + V (w.overAt p) := by
  have h1 := h.one_val
  -- the under-arcs, without the crossing `1`, along the segments
  have e1 : ∑ j ∈ Icc one p, V (w.underAt p j) =
      V one + ∑ i ∈ Ico one p, V (w.underAt p (su i)) := by
    have hset : Icc one p = insert one ((Ico one p).image su) := by
      ext j
      simp only [mem_Icc, mem_insert, mem_image, mem_Ico]
      constructor
      · rintro ⟨a1, a2⟩
        rcases a1.eq_or_lt with rfl | a1
        · exact Or.inl rfl
        · have b1 := Fin.lt_def.1 a1
          have b2 := Fin.le_def.1 a2
          have hlt : pr j < p := Fin.lt_def.2 (by simp only [pr]; omega)
          exact Or.inr ⟨pr j, ⟨Fin.le_def.2 (by simp only [pr]; omega), hlt⟩,
            Fin.ext (by rw [su_val h hlt]; simp only [pr]; omega)⟩
      · rintro (rfl | ⟨i, ⟨a1, a2⟩, rfl⟩)
        · exact ⟨le_rfl, h.one_lt.le⟩
        · have b1 := Fin.le_def.1 a1
          have b2 := Fin.lt_def.1 a2
          exact ⟨Fin.le_def.2 (by rw [su_val h a2]; omega), Fin.le_def.2 (by rw [su_val h a2]; omega)⟩
    rw [hset, sum_insert, sum_image]
    · rw [underAt, if_neg h.one_lt.ne]
    · intro i hi j hj hij
      have := congrArg Fin.val hij
      rw [su_val h (mem_Ico.1 hi).2, su_val h (mem_Ico.1 hj).2] at this
      exact Fin.ext (by omega)
    · intro hm
      obtain ⟨i, hi, e⟩ := mem_image.1 hm
      have := congrArg Fin.val e
      rw [su_val h (mem_Ico.1 hi).2] at this
      have := Fin.le_def.1 (mem_Ico.1 hi).1
      omega
  -- the under-arcs, by number
  have e2 : ∑ j ∈ Icc one p, V (w.underAt p j) =
      V (w.turn p) + ∑ i ∈ Ico one p, V i := by
    rw [← Ico_insert_right h.one_lt.le, sum_insert right_notMem_Ico, underAt, if_pos rfl]
    congr 1
    exact sum_congr rfl fun i hi => by rw [underAt, if_neg (mem_Ico.1 hi).2.ne]
  have e3 : ∑ v ∈ univ.filter (· < p), V v = V 0 + ∑ i ∈ Ico one p, V i := by
    have : univ.filter (· < p) = insert (0 : Fin (n + 1)) (Ico one p) := by
      ext j
      have := Fin.lt_def.1 h.one_lt
      simp only [mem_filter, mem_univ, true_and, mem_insert, mem_Ico, Fin.lt_def, Fin.le_def,
        Fin.ext_iff, Fin.val_zero]
      omega
    rw [this, sum_insert]
    intro hm
    exact absurd (mem_Ico.1 hm).1 (not_le.2 h.zero_lt_one)
  have e4 : ∑ j ∈ Icc one p, V (w.overAt j) = V (w.overAt p) + ∑ i ∈ Ico one p, V (w.overAt i) := by
    rw [← Ico_insert_right h.one_lt.le, sum_insert right_notMem_Ico]
  have e5 : ∑ i ∈ Ico one p, V (w.underAt p (su i)) =
      ∑ i ∈ Ico one p, V (w.overAt i) + part one x p := by
    rw [part, ← sum_add_distrib]
    exact sum_congr rfl fun i hi => hV i (mem_Ico.1 hi).1 (mem_Ico.1 hi).2
  have e6 := sum_arcs h V
  rw [e4, e3] at e6
  rw [e5] at e1
  linear_combination (norm := module) (2 : ℤ) • e2 - e1 - e6

/-- **The values at the regions close up**: the last region has the value of the over-arc at `p`. -/
theorem rho_turn (h : w.Mixed one p) (hk : w.diagram.IsKnot) (hc : Crit w one p x a d)
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + x i) :
    rho one x a (V one) (w.turn p) = V (w.overAt p) := by
  have e0 := rho_arc h hk hc hV h.zero_lt
  rw [rho, if_pos rfl] at e0
  have e1 := rho_arc h hk hc hV h.turn_spec.1
  have e2 := rho_arc h hk hc hV (before_lt (w := w) (w.letter p) h.zero_lt)
  have e3 := rho_overAt h hc (V one) h.one_lt.le le_rfl
  rw [hc.a_last] at e3
  have e4 := part_last h hV
  change rho one x a (V one) (w.overAt p) + V one = a one + 2 • V (w.overAt p) at e2
  linear_combination (norm := module) e1 - e4 + e2 - e3 - e0

/-- **The Ptolemy coordinates**, as classes. -/
def ptol (w : Word n) (one : Fin (n + 1)) (x a : Fin (n + 1) → G) (V : Fin (n + 1) → G) :
    EdgeName n → G
  | .U i => V i
  | .R i => rho one x a (V one) i
  | .C i => V i + V (w.overAt i) + a i - rho one x a (V one) i

theorem ptol_region (h : w.Mixed one p) (hk : w.diagram.IsKnot) (hc : Crit w one p x a d)
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + x i) (i : Fin (n + 1)) :
    ptol w one x a V (w.region p one i) = rho one x a (V one) i := by
  unfold region
  split_ifs with h0 ht
  · rw [h0, rho, if_pos rfl]
    change V (w.underAt p one) = _
    rw [underAt, if_neg h.one_lt.ne]
  · rw [ht, rho_turn h hk hc hV]; rfl
  · rfl

/-- **The south corners.** -/
theorem ptol_S (h : w.Mixed one p) (hk : w.diagram.IsKnot) (hc : Crit w one p x a d)
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + x i) {i : Fin (n + 1)}
    (h1 : one ≤ i) (hi : i < p) :
    ptol w one x a V (w.axis p one i) + ptol w one x a V (w.region p one i) =
      V (w.underAt p i) + V (w.overAt i) + a i := by
  rw [ptol_region h hk hc hV, axis, underAt, if_neg hi.ne, if_neg hi.ne]
  split_ifs with h0
  · subst h0
    rw [rho, if_neg h.zero_lt_one.ne', part, Ico_self, sum_empty, pr_one h, hc.x_zero, hc.a_zero]
    change V (w.overAt i) + _ = _
    abel
  · change V i + V (w.overAt i) + a i - rho one x a (V one) i + _ = _
    abel

/-- **The north corners.** -/
theorem ptol_N (h : w.Mixed one p) (hk : w.diagram.IsKnot) (hc : Crit w one p x a d)
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + x i) {i : Fin (n + 1)}
    (h1 : one < i) (hi : i ≤ p) :
    ptol w one x a V (w.axis p one i) + ptol w one x a V (w.region p one (w.before (w.letter i) i)) =
      V (w.overAt (pr i)) + V (w.overAt i) + a (pr i) := by
  have b1 := Fin.lt_def.1 h1
  have b2 := Fin.le_def.1 hi
  have hlt : pr i < p := Fin.lt_def.2 (by simp only [pr]; omega)
  have h1' : one ≤ pr i := Fin.le_def.2 (by simp only [pr]; omega)
  have hsp : su (pr i) = i := Fin.ext (by rw [su_val h hlt]; simp only [pr]; omega)
  have hv := hV _ h1' hlt
  rw [hsp] at hv
  have ho := rho_overAt h hc (V one) h1.le hi
  rw [ptol_region h hk hc hV, axis, if_neg h1.ne']
  change _ + rho one x a (V one) (w.overAt i) = _
  split_ifs with hp
  · subst hp
    change V (w.underAt i i) + _ = _
    have e1 := rho_turn h hk hc hV
    rw [rho_turn_eq h hc] at e1
    rw [ho, hc.a_last, hv]
    linear_combination (norm := module) e1
  · rw [underAt, if_neg hp] at hv
    change V i + V (w.overAt i) + a i - rho one x a (V one) i + _ = _
    rw [ho, hv, rho, if_neg (h.zero_lt_one.trans h1).ne']
    abel

/-- **The inner corners.** -/
theorem ptol_I (h : w.Mixed one p) (hk : w.diagram.IsKnot) (hc : Crit w one p x a d)
    (hV : ∀ i, one ≤ i → i < p → V (w.underAt p (su i)) = V (w.overAt i) + x i) {i : Fin (n + 1)}
    (h1 : one < i) (hi : i < p) :
    ptol w one x a V (w.axis p one i) + ptol w one x a V (w.region p one (w.before (!w.letter i) i)) =
      V (w.overAt (pr i)) + V (w.overAt i) + d i := by
  have hN := ptol_N h hk hc hV h1 hi.le
  obtain ⟨e1, e2⟩ := rho_before h hc (V one) i h1.le hi.le
  rw [ptol_region h hk hc hV] at hN ⊢
  change _ + rho one x a (V one) (w.overAt i) = _ at hN
  rw [e1] at hN
  rw [e2]
  linear_combination (norm := module) hN

end Word

end QOU.Core.OctahedralGluing
