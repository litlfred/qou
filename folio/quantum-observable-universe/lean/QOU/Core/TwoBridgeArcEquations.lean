import QOU.Core.TwoBridgeSegmentVariables
import Mathlib.Algebra.BigOperators.Fin

/-!
# QOU.Core.TwoBridgeArcEquations — the arc equations are quotients of the segment equations

For the collapsed triangulation of a mixed 2-bridge word, let the three parameters of each
tetrahedron multiply to a constant `c` with `c² = 1` (for shape parameters `c = -1`), and let the
C-, R- and meridian equations hold. For the segment of the middle column between the crossings `i`
and `i + 1` put (`Word.seg`)

  `E i = Q(S_i) P(I_i) / (Q(N_{i+1}) P(I_{i+1}))`,

where `P`, `Q` are the parameters at the edges `{0, fa}`, `{1, fb}` and `{0, fb}`, `{1, fa}`, and the
parameters of a removed corner are `1`. Then the product of the parameters around the edge
`U i` is (`Word.edgeProd_U`)

  `∏_j (c E (j - 1) if the under-arc at j is U i) (c / E j if the over-arc at j is U i)`.

So, up to the sign `c`, every O/U-equation is a quotient of the equations `E i = 1`. These are the
critical point equations of the Yokota potential in the segment variables. This is the step "the
system `x_i ∂V/∂x_i` is equivalent to the system `g'_i`" in the proof of Garoufalidis–Yoon
(arXiv 2411.03801), Lemma 4.8, there quoted from Murakami–Yokota. The identification of `E i`
with the derivative of the potential is not part of this file.

Everything holds in a commutative group; no field is used.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

open EdgeName

section Shift

variable {M : Type*} [CommMonoid M]

/-- Reindexing a product over neighbouring crossings. -/
theorem prod_pr_eq_prod_su (f : Fin (n + 1) → Fin (n + 1) → M) (h0 : f 0 0 = 1)
    (hn : f (Fin.last n) (Fin.last n) = 1) : ∏ j, f (pr j) j = ∏ j, f j (su j) := by
  rw [Fin.prod_univ_succ, Fin.prod_univ_castSucc (fun j => f j (su j)),
    show pr (0 : Fin (n + 1)) = 0 from rfl, h0, one_mul,
    show su (Fin.last n) = Fin.last n from Fin.ext (min_eq_right (Nat.le_succ n)), hn, mul_one]
  refine prod_congr rfl fun i _ => ?_
  rw [show pr i.succ = i.castSucc from Fin.ext (by simp [pr]),
    show su i.castSucc = i.succ from Fin.ext (by simp [su, Nat.succ_le_of_lt i.isLt])]

/-- The parameters, continued by `1` to the removed corners. -/
def ext (w : Word n) [DecidablePred w.Removed] (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    (x : Fin (n + 1) × Fin 4) (q : Fin 3) : M := if w.Removed x then 1 else s x q

/-- The upper half `Q(S_i) P(I_i)` of the equation of the segment below `i`. -/
def upper (w : Word n) (t : Fin (n + 1) × Fin 4 → Fin 3 → M) (i : Fin (n + 1)) : M :=
  t (w.S i) (qb (w.letter i)) * t (w.I i) (qa (w.letter i))

/-- The lower half `Q(N_i) P(I_i)` of the equation of the segment above `i`. -/
def lower (w : Word n) (t : Fin (n + 1) × Fin 4 → Fin 3 → M) (i : Fin (n + 1)) : M :=
  t (w.N i) (qb (w.letter i)) * t (w.I i) (qa (w.letter i))

/-- The label of the under-arc, as a crossing. -/
def underAt (w : Word n) (p i : Fin (n + 1)) : Fin (n + 1) := if i = p then w.turn p else i

/-- The label of the over-arc, as a crossing. -/
def overAt (w : Word n) (i : Fin (n + 1)) : Fin (n + 1) := w.before (w.letter i) i

variable [DecidablePred w.Removed]

theorem ext_of_removed {s : Fin (n + 1) × Fin 4 → Fin 3 → M} {x : Fin (n + 1) × Fin 4}
    (h : w.Removed x) (q : Fin 3) : w.ext s x q = 1 := if_pos h

theorem ext_of_not {s : Fin (n + 1) × Fin 4 → Fin 3 → M} {x : Fin (n + 1) × Fin 4}
    (h : ¬ w.Removed x) (q : Fin 3) : w.ext s x q = s x q := if_neg h

theorem corner_one (b : Bool) (l l01 l0a l0b l1a l1b lab : EdgeName n) :
    corner b (fun _ => (1 : M)) l l01 l0a l0b l1a l1b lab = 1 := by
  simp [corner]

variable (h : w.Mixed one p)
include h

theorem removed_N {i : Fin (n + 1)} (hi : ¬ (one < i ∧ i ≤ p)) : w.Removed (w.N i) := by
  by_contra hc
  have hv : ∀ b : Bool, north b ≠ south b ∧ north b ≠ inner b := by decide
  rcases (isTet_iff h _).2 hc with ⟨j, a, b, e⟩ | ⟨j, -, -, e⟩ | ⟨j, -, -, e⟩ <;>
    obtain rfl : i = j := congrArg Prod.fst e
  · exact hi ⟨a, b⟩
  · exact (hv _).1 (congrArg Prod.snd e)
  · exact (hv _).2 (congrArg Prod.snd e)

theorem removed_S {i : Fin (n + 1)} (hi : ¬ (one ≤ i ∧ i < p)) : w.Removed (w.S i) := by
  by_contra hc
  have hv : ∀ b : Bool, south b ≠ north b ∧ south b ≠ inner b := by decide
  rcases (isTet_iff h _).2 hc with ⟨j, -, -, e⟩ | ⟨j, a, b, e⟩ | ⟨j, -, -, e⟩ <;>
    obtain rfl : i = j := congrArg Prod.fst e
  · exact (hv _).1 (congrArg Prod.snd e)
  · exact hi ⟨a, b⟩
  · exact (hv _).2 (congrArg Prod.snd e)

theorem removed_I {i : Fin (n + 1)} (hi : ¬ (one < i ∧ i < p)) : w.Removed (w.I i) := by
  by_contra hc
  have hv : ∀ b : Bool, inner b ≠ north b ∧ inner b ≠ south b := by decide
  rcases (isTet_iff h _).2 hc with ⟨j, -, -, e⟩ | ⟨j, -, -, e⟩ | ⟨j, a, b, e⟩ <;>
    obtain rfl : i = j := congrArg Prod.fst e
  · exact (hv _).1 (congrArg Prod.snd e)
  · exact (hv _).2 (congrArg Prod.snd e)
  · exact hi ⟨a, b⟩

/-- The gluing equations as one product over all crossings. -/
theorem edgeProd_eq_univ (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (l : EdgeName n) :
    w.edgeProd one p s l = ∏ i,
      (corner (w.letter i) (w.ext s (w.N i)) l (w.axis p one i) (w.underArc p i)
        (w.overArc (pr i)) (w.overArc i) (w.overArc i)
        (w.region p one (w.before (w.letter i) i)) *
      (corner (w.letter i) (w.ext s (w.S i)) l (w.axis p one i) (w.underArc p i)
        (w.underArc p i) (w.underArc p (su i)) (w.overArc i) (w.region p one i) *
      corner (w.letter i) (w.ext s (w.I i)) l (w.axis p one i) (w.overArc (pr i))
        (w.underArc p i) (w.overArc i) (w.underArc p (su i))
        (w.region p one (w.before (!w.letter i) i)))) := by
  have e1 : ∀ x, w.Removed x → w.ext s x = fun _ => 1 := fun x hx =>
    funext fun q => ext_of_removed hx q
  have e2 : ∀ x, ¬ w.Removed x → w.ext s x = s x := fun x hx => funext fun q => ext_of_not hx q
  rw [edgeProd_eq h, prod_mul_distrib, prod_mul_distrib]
  refine congrArg₂ _ ?_ (congrArg₂ _ ?_ ?_)
  · refine (prod_congr rfl fun i hi => ?_).trans (prod_subset (subset_univ _) fun i _ hi => ?_)
    · have := mem_Ioc.1 hi
      rw [e2 _ ((isTet_iff h _).1 (isTet_N this.1 this.2))]
    · rw [e1 _ (removed_N h fun hc => hi (mem_Ioc.2 hc)), corner_one]
  · refine (prod_congr rfl fun i hi => ?_).trans (prod_subset (subset_univ _) fun i _ hi => ?_)
    · have := mem_Ico.1 hi
      rw [e2 _ ((isTet_iff h _).1 (isTet_S this.1 this.2))]
    · rw [e1 _ (removed_S h fun hc => hi (mem_Ico.2 hc)), corner_one]
  · refine (prod_congr rfl fun i hi => ?_).trans (prod_subset (subset_univ _) fun i _ hi => ?_)
    · have := mem_Ioo.1 hi
      rw [e2 _ ((isTet_iff h _).1 (isTet_I this.1 this.2))]
    · rw [e1 _ (removed_I h fun hc => hi (mem_Ioo.2 hc)), corner_one]

omit h in
theorem ite_mul_ite (P : Prop) [Decidable P] (a b : M) :
    (if P then a else 1) * (if P then b else 1) = if P then a * b else 1 := by
  split_ifs <;> simp

omit h [DecidablePred w.Removed] in
theorem ite_axis (i j : Fin (n + 1)) (a : M) : (if w.axis p one j = U i then a else 1) =
    (if j = one then (if w.overAt j = i then a else 1) else 1) *
      (if j = one then 1 else if j = p then (if w.underAt p j = i then a else 1) else 1) := by
  unfold axis overArc underArc
  split_ifs <;> simp_all [overAt, underAt]

omit h [DecidablePred w.Removed] in
theorem ite_region (i j : Fin (n + 1)) (a : M) : (if w.region p one j = U i then a else 1) =
    (if j = 0 then (if w.underAt p one = i then a else 1) else 1) *
      (if j = 0 then 1 else if j = w.turn p then (if w.overAt p = i then a else 1) else 1) := by
  unfold region overArc underArc
  split_ifs <;> simp_all [overAt, underAt]

omit h in
theorem axis_removed (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (x : Fin (n + 1) × Fin 4) (P : Prop)
    [Decidable P] (hx : P → w.Removed x) : (if P then w.ext s x 0 else 1) = 1 := by
  split_ifs with hc
  · exact ext_of_removed (hx hc) 0
  · rfl

omit h [DecidablePred w.Removed] in
/-- The parameters at the arc edges, regrouped by the arc they belong to. -/
theorem prod_arcs (t : Fin (n + 1) × Fin 4 → Fin 3 → M) (i : Fin (n + 1))
    (hS0 : upper w t 0 = 1) (hSn : upper w t (Fin.last n) = 1)
    (hN0 : lower w t 0 = 1) (hNn : lower w t (Fin.last n) = 1) :
    (∏ j, ((if w.underAt p j = i then t (w.N j) (qa (w.letter j)) else 1) *
        (if w.overAt (pr j) = i then t (w.N j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then t (w.N j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then t (w.N j) (qa (w.letter j)) else 1)) *
      ((if w.underAt p j = i then t (w.S j) (qa (w.letter j)) else 1) *
        (if w.underAt p j = i then t (w.S j) (qb (w.letter j)) else 1) *
        (if w.underAt p (su j) = i then t (w.S j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then t (w.S j) (qa (w.letter j)) else 1)) *
      ((if w.overAt (pr j) = i then t (w.I j) (qa (w.letter j)) else 1) *
        (if w.underAt p j = i then t (w.I j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then t (w.I j) (qb (w.letter j)) else 1) *
        (if w.underAt p (su j) = i then t (w.I j) (qa (w.letter j)) else 1))) =
    ∏ j, (if w.underAt p j = i then t (w.N j) (qa (w.letter j)) *
          (t (w.S j) (qa (w.letter j)) * t (w.S j) (qb (w.letter j))) *
          t (w.I j) (qb (w.letter j)) * upper w t (pr j) else 1) *
      (if w.overAt j = i then t (w.N j) (qa (w.letter j)) * t (w.N j) (qb (w.letter j)) *
          t (w.S j) (qa (w.letter j)) * t (w.I j) (qb (w.letter j)) * lower w t (su j) else 1) := by
  have h1 : ∏ j, (if w.overAt (pr j) = i then lower w t j else 1) =
      ∏ j, if w.overAt j = i then lower w t (su j) else 1 :=
    prod_pr_eq_prod_su (fun a b => if w.overAt a = i then lower w t b else 1)
      (by simp [hN0]) (by simp [hNn])
  have h2 : ∏ j, (if w.underAt p j = i then upper w t (pr j) else 1) =
      ∏ j, if w.underAt p (su j) = i then upper w t j else 1 :=
    prod_pr_eq_prod_su (fun a b => if w.underAt p b = i then upper w t a else 1)
      (by simp [hS0]) (by simp [hSn])
  simp only [← ite_mul_ite]
  simp only [prod_mul_distrib, h2, ← h1]
  simp only [upper, lower, ← ite_mul_ite, prod_mul_distrib]
  ac_rfl

omit [DecidablePred w.Removed] in
/-- The parameters at the axes that lie on arcs. -/
theorem prod_axes (Z : Fin (n + 1) → M) (i : Fin (n + 1)) :
    (∏ j, if w.axis p one j = U i then Z j else 1) =
      (if w.overAt one = i then Z one else 1) * (if w.underAt p p = i then Z p else 1) := by
  simp only [ite_axis, prod_mul_distrib, prod_ite_eq', mem_univ, if_true]
  congr 1
  rw [prod_eq_single p]
  · rw [if_neg h.ne, if_pos rfl]
  · intro j _ hj; rw [if_neg hj]; split_ifs <;> rfl
  · intro hp; exact absurd (mem_univ _) hp

omit [DecidablePred w.Removed] in
/-- The parameters at the regions that are joined to arcs; `g j` is the region at the crossing `j`. -/
theorem prod_regions (Z : Fin (n + 1) → M) (g : Fin (n + 1) → Fin (n + 1)) (i : Fin (n + 1)) :
    (∏ j, if w.region p one (g j) = U i then Z j else 1) =
      (if w.underAt p one = i then ∏ j, (if g j = 0 then Z j else 1) else 1) *
        (if w.overAt p = i then ∏ j, (if g j = w.turn p then Z j else 1) else 1) := by
  have hite : ∀ (P : Prop) [Decidable P] (F : Fin (n + 1) → M),
      (if P then ∏ j, F j else 1) = ∏ j, if P then F j else 1 := fun P _ F => by
    split_ifs <;> simp
  rw [hite, hite, ← prod_mul_distrib]
  refine prod_congr rfl fun j _ => ?_
  rw [ite_region]
  have h0 := h.turn_pos.ne'
  by_cases h1 : g j = 0
  · rw [h1]; simp [Ne.symm h0]
  · by_cases h2 : g j = w.turn p
    · rw [h2]; simp [h0]
    · simp [h1, h2]

/-- **The arc equations, crossing by crossing.** -/
theorem edgeProd_arc (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (i : Fin (n + 1)) :
    w.edgeProd one p s (U i) = ∏ j,
      (if w.underAt p j = i then w.ext s (w.N j) (qa (w.letter j)) *
          (w.ext s (w.S j) (qa (w.letter j)) * w.ext s (w.S j) (qb (w.letter j))) *
          w.ext s (w.I j) (qb (w.letter j)) * upper w (w.ext s) (pr j) *
          ((if j = p then w.ext s (w.N p) 0 else 1) * (if j = one then
            (∏ k, if w.before (w.letter k) k = 0 then w.ext s (w.N k) 0 else 1) *
            ∏ k, (if w.before (!w.letter k) k = 0 then w.ext s (w.I k) 0 else 1) else 1)) else 1) *
      (if w.overAt j = i then w.ext s (w.N j) (qa (w.letter j)) *
          w.ext s (w.N j) (qb (w.letter j)) * w.ext s (w.S j) (qa (w.letter j)) *
          w.ext s (w.I j) (qb (w.letter j)) * lower w (w.ext s) (su j) *
          ((if j = one then w.ext s (w.S one) 0 else 1) * (if j = p then
            (∏ k, if w.before (w.letter k) k = w.turn p then w.ext s (w.N k) 0 else 1) *
            (w.ext s (w.S (w.turn p)) 0 *
            ∏ k, if w.before (!w.letter k) k = w.turn p then w.ext s (w.I k) 0 else 1) else 1))
        else 1) := by
  have hp1 := h.one_lt
  have hlast : p < Fin.last n := Fin.lt_def.2 (by have := h.p_val; rw [Fin.val_last]; omega)
  have h00 := h.zero_lt_one
  have rS0 : w.Removed (w.S 0) := removed_S h fun hc => absurd hc.1 (not_le.2 h00)
  have rI0 : w.Removed (w.I 0) := removed_I h fun hc => absurd hc.1 (not_lt.2 h00.le)
  have rN0 : w.Removed (w.N 0) := removed_N h fun hc => absurd hc.1 (not_lt.2 h00.le)
  have rSn : w.Removed (w.S (Fin.last n)) := removed_S h fun hc => absurd hc.2 (not_lt.2 hlast.le)
  have rIn : w.Removed (w.I (Fin.last n)) := removed_I h fun hc => absurd hc.2 (not_lt.2 hlast.le)
  have rNn : w.Removed (w.N (Fin.last n)) := removed_N h fun hc => absurd hc.2 (not_le.2 hlast)
  have rN1 : w.Removed (w.N one) := removed_N h fun hc => lt_irrefl _ hc.1
  have rI1 : w.Removed (w.I one) := removed_I h fun hc => lt_irrefl _ hc.1
  have rSp : w.Removed (w.S p) := removed_S h fun hc => lt_irrefl _ hc.2
  have rIp : w.Removed (w.I p) := removed_I h fun hc => lt_irrefl _ hc.2
  have harc := prod_arcs (p := p) (w.ext s) i
    (by rw [upper, ext_of_removed rS0, ext_of_removed rI0, one_mul])
    (by rw [upper, ext_of_removed rSn, ext_of_removed rIn, one_mul])
    (by rw [lower, ext_of_removed rN0, ext_of_removed rI0, one_mul])
    (by rw [lower, ext_of_removed rNn, ext_of_removed rIn, one_mul])
  -- split off the axes and the regions
  have hsplit : w.edgeProd one p s (U i) =
      (∏ j, ((if w.underAt p j = i then w.ext s (w.N j) (qa (w.letter j)) else 1) *
        (if w.overAt (pr j) = i then w.ext s (w.N j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then w.ext s (w.N j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then w.ext s (w.N j) (qa (w.letter j)) else 1)) *
      ((if w.underAt p j = i then w.ext s (w.S j) (qa (w.letter j)) else 1) *
        (if w.underAt p j = i then w.ext s (w.S j) (qb (w.letter j)) else 1) *
        (if w.underAt p (su j) = i then w.ext s (w.S j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then w.ext s (w.S j) (qa (w.letter j)) else 1)) *
      ((if w.overAt (pr j) = i then w.ext s (w.I j) (qa (w.letter j)) else 1) *
        (if w.underAt p j = i then w.ext s (w.I j) (qb (w.letter j)) else 1) *
        (if w.overAt j = i then w.ext s (w.I j) (qb (w.letter j)) else 1) *
        (if w.underAt p (su j) = i then w.ext s (w.I j) (qa (w.letter j)) else 1))) *
      (∏ j, if w.axis p one j = U i then
        w.ext s (w.N j) 0 * w.ext s (w.S j) 0 * w.ext s (w.I j) 0 else 1) *
      (∏ j, if w.region p one (w.before (w.letter j) j) = U i then w.ext s (w.N j) 0 else 1) *
      ((∏ j, if w.region p one j = U i then w.ext s (w.S j) 0 else 1) *
        ∏ j, if w.region p one (w.before (!w.letter j) j) = U i then w.ext s (w.I j) 0 else 1) := by
    rw [edgeProd_eq_univ h, ← prod_mul_distrib, ← prod_mul_distrib, ← prod_mul_distrib,
      ← prod_mul_distrib]
    refine prod_congr rfl fun j _ => ?_
    have hU : ∀ a : Fin (n + 1), (U a = U i) = (a = i) := fun a =>
      propext ⟨fun e => EdgeName.U.inj e, congrArg U⟩
    have h1 : ∀ a, w.underArc p a = U (w.underAt p a) := fun _ => rfl
    have h2 : ∀ a, w.overArc a = U (w.overAt a) := fun _ => rfl
    simp only [corner, h1, h2, hU, ← ite_mul_ite]
    ac_rfl
  have hsingle : ∀ (r : Fin (n + 1)) (F : Fin (n + 1) → M), (∏ j, if j = r then F j else 1) = F r :=
    fun r F => by rw [prod_ite_eq' univ r F, if_pos (mem_univ _)]
  rw [hsplit, harc, prod_axes h, prod_regions h _ fun j => w.before (w.letter j) j,
    prod_regions h _ fun j => j, prod_regions h _ fun j => w.before (!w.letter j) j, hsingle,
    hsingle, ext_of_removed rN1, ext_of_removed rI1, ext_of_removed rSp, ext_of_removed rIp,
    ext_of_removed rS0]
  -- put them back at the crossings `1` and `p`
  have hback : ∀ (f : Fin (n + 1) → Fin (n + 1)) (r : Fin (n + 1)) (a : M),
      (if f r = i then a else 1) = ∏ j, if f j = i then (if j = r then a else 1) else 1 := by
    intro f r a
    rw [prod_eq_single r (fun j _ hj => by rw [if_neg hj, ite_self])
      (fun hr => absurd (mem_univ _) hr), if_pos rfl]
  simp only [one_mul, mul_one]
  simp only [← ite_mul_ite (M := M)]
  rw [hback w.overAt one, hback (w.underAt p) p, hback (w.underAt p) one, hback w.overAt p,
    hback (w.underAt p) one, hback w.overAt p, hback (w.underAt p) one, hback w.overAt p]
  repeat rw [← prod_mul_distrib]
  refine prod_congr rfl fun j _ => ?_
  by_cases hu : w.underAt p j = i <;> by_cases hv : w.overAt j = i <;>
    simp only [hu, hv, if_true, if_false, one_mul, mul_one, ite_self] <;> ac_rfl

end Shift

section Solve

variable {M : Type*} [CommGroup M]

/-- The cancellation at a crossing for its under-arc. -/
theorem cancel_under {A : Type*} [AddCommGroup A] {c zn pn qn zs ps qs zi pi qi a : A}
    (hc : c + c = 0) (hn : zn + (pn + qn) = c) (hs : zs + (ps + qs) = c) (hi : zi + (pi + qi) = c)
    (hz : zn + (zs + zi) = 0) : pn + (ps + qs) + qi + a = c + (a - (qn + pi)) := by
  have h : pn + (ps + qs) + qi + a - (c + (a - (qn + pi))) =
      (zn + (pn + qn) - c) + (zs + (ps + qs) - c) + (zi + (pi + qi) - c) -
        (zn + (zs + zi)) + (c + c) := by abel
  rw [hn, hs, hi, hz, hc] at h
  exact sub_eq_zero.1 (h.trans (by abel))

/-- The cancellation at a crossing for its over-arc. -/
theorem cancel_over {A : Type*} [AddCommGroup A] {c zn pn qn zs ps qs zi pi qi b : A}
    (hc : c + c = 0) (hn : zn + (pn + qn) = c) (hs : zs + (ps + qs) = c) (hi : zi + (pi + qi) = c)
    (hz : zn + (zs + zi) = 0) : pn + qn + ps + qi + b = c + (b - (qs + pi)) := by
  have h : pn + qn + ps + qi + b - (c + (b - (qs + pi))) =
      (zn + (pn + qn) - c) + (zs + (ps + qs) - c) + (zi + (pi + qi) - c) -
        (zn + (zs + zi)) + (c + c) := by abel
  rw [hn, hs, hi, hz, hc] at h
  exact sub_eq_zero.1 (h.trans (by abel))

/-- **The equation of the middle segment below the crossing `i`.** -/
def seg (w : Word n) [DecidablePred w.Removed] (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    (i : Fin (n + 1)) : M := upper w (w.ext s) i / lower w (w.ext s) (su i)

/-- There is a first crossing with another letter. -/
theorem Mixed.exists_first (h : w.Mixed one p) : ∃ t, w.First one t ∧ t ≤ p := by
  have hne : (univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).Nonempty := by
    obtain ⟨m, a, -, c⟩ := h.exists_ne
    exact ⟨m, mem_filter.2 ⟨mem_univ _, a, c⟩⟩
  obtain ⟨-, a, c⟩ := mem_filter.1 (min'_mem _ hne)
  have hmin : ∀ m, one < m → w.letter m ≠ w.letter one → min' _ hne ≤ m :=
    fun m d e => min'_le _ _ (mem_filter.2 ⟨mem_univ _, d, e⟩)
  obtain ⟨m, a', b', c'⟩ := h.exists_ne
  exact ⟨_, ⟨a, c, hmin⟩, (hmin m a' c').trans b'⟩

variable [DecidablePred w.Removed]

/-- The corners at the region beside the crossing `1`. -/
theorem prod_region_zero_eq (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    {t : Fin (n + 1)} (ht : w.First one t) (htp : t ≤ p) :
    (∏ k, if w.before (w.letter k) k = 0 then w.ext s (w.N k) 0 else 1) *
      ∏ k, (if w.before (!w.letter k) k = 0 then w.ext s (w.I k) 0 else 1) =
      s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0 := by
  have hbt : w.before (w.letter t) t = 0 := w.before_eq_zero fun m a b e => by
    have hm : one ≤ m := Fin.le_def.2 (by
      have := Fin.lt_def.1 a; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
    rcases hm.eq_or_lt with rfl | hm
    · exact ht.2.1 e.symm
    · exact absurd (ht.2.2 m hm fun e' => ht.2.1 (e.symm.trans e')) (not_le.2 b)
  congr 1
  · rw [prod_eq_single t]
    · rw [if_pos hbt, ext_of_not ((isTet_iff h _).1 (isTet_N ht.1 htp))]
    · intro k _ hk
      split_ifs with e
      · refine ext_of_removed (removed_N h fun hc => hk ?_) 0
        obtain ⟨a, b⟩ := edges_first_outer' h hc.1 e
        exact le_antisymm (b t ht.1 ht.2.1) (ht.2.2 k hc.1 a)
      · rfl
    · exact fun hc => absurd (mem_univ _) hc
  · rw [← inner_region_zero h ht htp, prod_filter]
    symm
    refine (prod_congr rfl fun k hk => ?_).trans (prod_subset (subset_univ _) fun k _ hk => ?_)
    · have := mem_Ioo.1 hk
      rw [ext_of_not ((isTet_iff h _).1 (isTet_I this.1 this.2))]
    · split_ifs
      · exact ext_of_removed (removed_I h fun hc => hk (mem_Ioo.2 hc)) 0
      · rfl

/-- The parameters at the region beside the crossing `1`, for a solution. -/
theorem prod_region_zero (h : w.Mixed one p) {s : Fin (n + 1) × Fin 4 → Fin 3 → M}
    (hz : w.Reduced one p fun x => s x 0) :
    (∏ k, if w.before (w.letter k) k = 0 then w.ext s (w.N k) 0 else 1) *
      ∏ k, (if w.before (!w.letter k) k = 0 then w.ext s (w.I k) 0 else 1) = s (w.S one) 0 := by
  obtain ⟨t, ht, htp⟩ := h.exists_first
  rw [prod_region_zero_eq h s ht htp]
  exact hz.meridian t ht htp

/-- The corners at the region beside the crossing `p`. -/
theorem prod_region_turn_eq (h : w.Mixed one p) (s : Fin (n + 1) × Fin 4 → Fin 3 → M) :
    (∏ k, if w.before (w.letter k) k = w.turn p then w.ext s (w.N k) 0 else 1) *
      (w.ext s (w.S (w.turn p)) 0 *
      ∏ k, if w.before (!w.letter k) k = w.turn p then w.ext s (w.I k) 0 else 1) =
      s (w.S (w.turn p)) 0 * ∏ k ∈ Ioo (w.turn p) p, s (w.I k) 0 := by
  obtain ⟨a, b, c⟩ := h.turn_spec
  have h0 := h.turn_pos
  have hlast : ∀ m, w.turn p < m → m ≤ p → w.letter m = w.letter p := fun m d e => by
    rcases e.eq_or_lt with rfl | e
    · rfl
    rcases w.before_cases (!w.letter p) p with ⟨h1, -⟩ | ⟨-, -, -, h4⟩
    · exact absurd h1 h0.ne'
    · have := h4 m d e
      revert this; cases w.letter m <;> cases w.letter p <;> decide
  have hset : (Ioo one p).filter (fun k => w.before (!w.letter k) k = w.turn p) =
      Ioo (w.turn p) p := by
    ext k
    simp only [mem_filter, mem_Ioo]
    constructor
    · rintro ⟨hk, e⟩
      refine ⟨?_, hk.2⟩
      rw [← e]; exact before_lt _ (h.zero_lt_one.trans hk.1)
    · rintro ⟨d, e⟩
      refine ⟨⟨c.trans_lt d, e⟩, ?_⟩
      rw [hlast k d e.le]
      exact w.before_eq h0 d b fun m f g hm => by
        rw [hlast m f (g.trans e).le] at hm
        revert hm; cases w.letter p <;> decide
  have hN : ∏ k, (if w.before (w.letter k) k = w.turn p then w.ext s (w.N k) 0 else 1) = 1 := by
    refine prod_eq_one fun k _ => ?_
    split_ifs with e
    · refine ext_of_removed (removed_N h fun hc => ?_) 0
      rcases w.before_cases (w.letter k) k with ⟨h1, -⟩ | ⟨-, h2, h3, -⟩
      · exact absurd (e.symm.trans h1) h0.ne'
      · rw [e] at h2 h3
        rw [hlast k h2 hc.2, b] at h3
        revert h3; cases w.letter p <;> decide
    · rfl
  have hI : ∏ k, (if w.before (!w.letter k) k = w.turn p then w.ext s (w.I k) 0 else 1) =
      ∏ k ∈ Ioo (w.turn p) p, s (w.I k) 0 := by
    rw [← hset, prod_filter]
    symm
    refine (prod_congr rfl fun k hk => ?_).trans (prod_subset (subset_univ _) fun k _ hk => ?_)
    · have := mem_Ioo.1 hk
      rw [ext_of_not ((isTet_iff h _).1 (isTet_I this.1 this.2))]
    · split_ifs
      · exact ext_of_removed (removed_I h fun hc => hk (mem_Ioo.2 hc)) 0
      · rfl
  rw [hN, hI, one_mul, ext_of_not ((isTet_iff h _).1 (isTet_S c a))]

/-- The parameters at the region beside the crossing `p`, for a solution. -/
theorem prod_region_turn (h : w.Mixed one p) {s : Fin (n + 1) × Fin 4 → Fin 3 → M}
    (hz : w.Reduced one p fun x => s x 0) :
    (∏ k, if w.before (w.letter k) k = w.turn p then w.ext s (w.N k) 0 else 1) *
      (w.ext s (w.S (w.turn p)) 0 *
      ∏ k, if w.before (!w.letter k) k = w.turn p then w.ext s (w.I k) 0 else 1) =
      s (w.N p) 0 := by
  obtain ⟨x, hx⟩ := hz.exists_segments h
  obtain ⟨a, b, c⟩ := h.turn_spec
  have hlast : ∀ m, w.turn p < m → m < p → w.letter m = w.letter p := fun m d e => by
    rcases w.before_cases (!w.letter p) p with ⟨h1, -⟩ | ⟨-, -, -, h4⟩
    · exact absurd h1 h.turn_pos.ne'
    · have := h4 m d e
      revert this; cases w.letter m <;> cases w.letter p <;> decide
  have eS : s (w.S (w.turn p)) 0 = pw (w.letter (w.turn p)) (x (w.turn p))⁻¹ := hx.south _ c a
  have eN : s (w.N p) 0 = pw (w.letter p) (x (pr p)) := hx.north p h.one_lt le_rfl
  rw [prod_region_turn_eq h s,
    prod_inner (z := fun x => s x 0) (b := w.letter p) a fun k hk =>
      (hx.inner k (c.trans_lt (mem_Ioo.1 hk).1) (mem_Ioo.1 hk).2).trans (by
        rw [hlast k (mem_Ioo.1 hk).1 (mem_Ioo.1 hk).2]),
    eS, eN, b, pw_not, ← pw_inv, inv_inv, ← pw_mul, mul_div_cancel]

/-- **The arc equations are quotients of the segment equations.** Up to the constant `c` with
`c² = 1`, the product of the parameters around the edge `U i` is the product of `seg (j - 1)` over
the under-arcs `j` and of `(seg j)⁻¹` over the over-arcs `j` that make up this edge. -/
theorem edgeProd_U (h : w.Mixed one p) {s : Fin (n + 1) × Fin 4 → Fin 3 → M} {c : M}
    (hc : c * c = 1) (hs : ∀ x, ¬ w.Removed x → s x 0 * (s x 1 * s x 2) = c)
    (hz : w.Reduced one p fun x => s x 0) (i : Fin (n + 1)) :
    w.edgeProd one p s (U i) = ∏ j ∈ Icc one p,
      (if w.underAt p j = i then c * w.seg s (pr j) else 1) *
        (if w.overAt j = i then c * (w.seg s j)⁻¹ else 1) := by
  have hq : ∀ x, ¬ w.Removed x → ∀ b, s x 0 * (s x (qa b) * s x (qb b)) = c := fun x hx b => by
    cases b
    · exact (congrArg _ (mul_comm _ _)).trans (hs x hx)
    · exact hs x hx
  have hN : ∀ j, one < j → j ≤ p → ∀ q, w.ext s (w.N j) q = s (w.N j) q := fun j a b q =>
    ext_of_not ((isTet_iff h _).1 (isTet_N a b)) q
  have hS : ∀ j, one ≤ j → j < p → ∀ q, w.ext s (w.S j) q = s (w.S j) q := fun j a b q =>
    ext_of_not ((isTet_iff h _).1 (isTet_S a b)) q
  have hI : ∀ j, one < j → j < p → ∀ q, w.ext s (w.I j) q = s (w.I j) q := fun j a b q =>
    ext_of_not ((isTet_iff h _).1 (isTet_I a b)) q
  have hN' : ∀ j, ¬ (one < j ∧ j ≤ p) → ∀ q, w.ext s (w.N j) q = 1 := fun j a q =>
    ext_of_removed (removed_N h a) q
  have hS' : ∀ j, ¬ (one ≤ j ∧ j < p) → ∀ q, w.ext s (w.S j) q = 1 := fun j a q =>
    ext_of_removed (removed_S h a) q
  have hI' : ∀ j, ¬ (one < j ∧ j < p) → ∀ q, w.ext s (w.I j) q = 1 := fun j a q =>
    ext_of_removed (removed_I h a) q
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := Fin.lt_def.1 h.one_lt
  have hsupr : ∀ j, one ≤ j → j ≤ p → su (pr j) = j := fun j a b => su_of (by
    have := Fin.le_def.1 a; change j.val - 1 + 1 = _; omega)
  rw [edgeProd_arc h]
  refine ((prod_subset (subset_univ (Icc one p)) fun j _ hj => ?_).symm).trans
    (prod_congr rfl fun j hj => ?_)
  · -- outside, everything is `1`
    have hj : ¬ (one ≤ j ∧ j ≤ p) := fun a => hj (mem_Icc.2 a)
    have hv : j.val = 0 ∨ j.val = n := by
      simp only [Fin.le_def] at hj; have := j.isLt; omega
    have hj1 : j ≠ one := fun e => hj ⟨e.ge, e.trans_le h.one_lt.le⟩
    have hjp : j ≠ p := fun e => hj ⟨h.one_lt.le.trans_eq e.symm, e.le⟩
    have hu : upper w (w.ext s) (pr j) = 1 := by
      have : ¬ (one ≤ pr j ∧ pr j < p) := by
        simp only [Fin.le_def, Fin.lt_def, pr]; omega
      rw [upper, hS' _ this, hI' _ fun a => this ⟨a.1.le, a.2⟩, one_mul]
    have hl : lower w (w.ext s) (su j) = 1 := by
      have : ¬ (one < su j ∧ su j ≤ p) := by
        simp only [Fin.le_def, Fin.lt_def, su]; omega
      rw [lower, hN' _ this, hI' _ fun a => this ⟨a.1, a.2.le⟩, one_mul]
    simp only [hu, hl, if_neg hj1, if_neg hjp, hN' j fun a => hj ⟨a.1.le, a.2⟩,
      hS' j fun a => hj ⟨a.1, a.2.le⟩, hI' j fun a => hj ⟨a.1.le, a.2.le⟩, one_mul, ite_self]
  · obtain ⟨a, b⟩ := mem_Icc.1 hj
    rw [prod_region_zero h hz, prod_region_turn h hz, seg, seg, hsupr j a b, inv_div]
    have hc' : c = c⁻¹ := eq_inv_of_mul_eq_one_left hc
    refine congrArg₂ _ (if_congr Iff.rfl ?_ rfl) (if_congr Iff.rfl ?_ rfl)
    · rcases a.eq_or_lt with rfl | a
      · have hu : upper w (w.ext s) (pr one) = 1 := by
          have : ¬ (one ≤ pr one ∧ pr one < p) := by
            simp only [Fin.le_def, Fin.lt_def, pr]; omega
          rw [upper, hS' _ this, hI' _ fun a => this ⟨a.1.le, a.2⟩, one_mul]
        rw [hu, lower, if_neg h.one_lt.ne, if_pos rfl]
        simp only [hN' one fun a => lt_irrefl _ a.1, hI' one fun a => lt_irrefl _ a.1,
          hS one le_rfl h.one_lt, one_mul, mul_one, div_one]
        rw [mul_comm]
        exact hq _ ((isTet_iff h _).1 (isTet_S le_rfl h.one_lt)) _
      · rcases b.eq_or_lt with rfl | b
        · rw [lower, if_pos rfl, if_neg a.ne']
          simp only [hN j a le_rfl, hS' j fun a => lt_irrefl _ a.2, hI' j fun a => lt_irrefl _ a.2,
            mul_one]
          rw [← hq _ ((isTet_iff h _).1 (isTet_N a le_rfl)) (w.letter j)]
          rw [mul_div_assoc', eq_div_iff_mul_eq']
          ac_rfl
        · rw [lower, if_neg b.ne, if_neg a.ne', mul_one, mul_one]
          simp only [hN j a b.le, hS j a.le b, hI j a b]
          exact cancel_under (A := Additive M) hc (hq _ ((isTet_iff h _).1 (isTet_N a b.le)) _)
            (hq _ ((isTet_iff h _).1 (isTet_S a.le b)) _)
            (hq _ ((isTet_iff h _).1 (isTet_I a b)) _) (hz.c_eq j a b)
    · rcases b.eq_or_lt with rfl | b
      · have hl : lower w (w.ext s) (su j) = 1 := by
          have : ¬ (one < su j ∧ su j ≤ j) := by
            simp only [Fin.le_def, Fin.lt_def, su]; omega
          rw [lower, hN' _ this, hI' _ fun a => this ⟨a.1, a.2.le⟩, one_mul]
        rw [hl, upper, if_neg h.one_lt.ne', if_pos rfl]
        simp only [hS' j fun a => lt_irrefl _ a.2, hI' j fun a => lt_irrefl _ a.2,
          hN j h.one_lt le_rfl, one_mul, mul_one, div_one]
        rw [mul_comm]
        exact hq _ ((isTet_iff h _).1 (isTet_N h.one_lt le_rfl)) _
      · rcases a.eq_or_lt with rfl | a
        · rw [upper, if_pos rfl, if_neg b.ne]
          simp only [hN' one fun a => lt_irrefl _ a.1, hI' one fun a => lt_irrefl _ a.1,
            hS one le_rfl b, one_mul, mul_one]
          rw [← hq _ ((isTet_iff h _).1 (isTet_S le_rfl b)) (w.letter one)]
          rw [mul_div_assoc', eq_div_iff_mul_eq']
          ac_rfl
        · rw [upper, if_neg b.ne, if_neg a.ne', mul_one, mul_one]
          simp only [hN j a b.le, hS j a.le b, hI j a b]
          exact cancel_over (A := Additive M) hc (hq _ ((isTet_iff h _).1 (isTet_N a b.le)) _)
            (hq _ ((isTet_iff h _).1 (isTet_S a.le b)) _)
            (hq _ ((isTet_iff h _).1 (isTet_I a b)) _) (hz.c_eq j a b)

end Solve

end Word

end QOU.Core.OctahedralGluing
