import HeckeTemperleyLieb.RTL.Loops

/-!
# R-TL associativity, loop counts across bracketings

Step 3. The three-layer picture of `d₁ : n → m`, `d₂ : m → k`, `d₃ : k → l` has two interfaces,
`A` (m points, between d₁ and d₂) and `B` (k points, between d₂ and d₃). Its closed components
are counted twice:

* left bracketing: closed components meeting only `A` are the loops of `d₁ d₂`; the others are
  the loops of `(d₁ d₂) d₃`, since a path of `d₁ d₂` is one arc of the composite;
* right bracketing: symmetrically, with `B` in place of `A`.

A class meeting both interfaces is counted once in each, by its least `B` point on the left and
by its least `A` point on the right, so the two totals agree.
-/

namespace RTL
namespace Assoc

open Classical

/-- Points of the three-layer picture. -/
inductive P3 | bot (i : ℕ) | a (j : ℕ) | b (j : ℕ) | top (l : ℕ)
  deriving DecidableEq

/-- Embedding of the `d₁ d₂` picture: middle = `A`, top = `B`. -/
def ι12 : Pt → P3
  | .bot i => .bot i
  | .mid j => .a j
  | .top t => .b t

/-- Embedding of the `d₂ d₃` picture: bottom = `A`, middle = `B`. -/
def ι23 : Pt → P3
  | .bot i => .a i
  | .mid j => .b j
  | .top t => .top t

/-- Embedding of the `(d₁ d₂) d₃` picture: middle = `B`. -/
def ιL : Pt → P3
  | .bot i => .bot i
  | .mid j => .b j
  | .top t => .top t

/-- Embedding of the `d₁ (d₂ d₃)` picture: middle = `A`. -/
def ιR : Pt → P3
  | .bot i => .bot i
  | .mid j => .a j
  | .top t => .top t

/-- Interface points. -/
def Int3 (m k : ℕ) : P3 → Prop
  | .a j => j < m
  | .b j => j < k
  | _ => False

/-- Valid points. -/
def Valid3 (n m k l : ℕ) : P3 → Prop
  | .bot i => i < n
  | .a j => j < m
  | .b j => j < k
  | .top t => t < l

section Three

variable {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l)

/-- One arc of one of the three diagrams. -/
def Adj3 (u v : P3) : Prop := ∃ x,
  (V1 n m x ∧ u = ι12 x ∧ v = ι12 (P1 n m d1.w x)) ∨
  (V2 m k x ∧ u = ι12 x ∧ v = ι12 (P2 m k d2.w x)) ∨
  (V2 k l x ∧ u = ιL x ∧ v = ιL (P2 k l d3.w x))

/-- Connected in the three-layer picture. -/
def C3 : P3 → P3 → Prop := Relation.EqvGen (Adj3 d1 d2 d3)

variable {d1 d2 d3}

/-- A predicate preserved across every arc is constant on components. -/
theorem c3_closed {S : P3 → Prop} (hS : ∀ u v, Adj3 d1 d2 d3 u v → (S u ↔ S v)) {u v : P3}
    (h : C3 d1 d2 d3 u v) : S u ↔ S v := by
  induction h with
  | rel x y hxy => exact hS x y hxy
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

theorem adj3_valid {u v : P3} (h : Adj3 d1 d2 d3 u v) :
    Valid3 n m k l u ∧ Valid3 n m k l v := by
  obtain ⟨x, h | h | h⟩ := h
  · obtain ⟨hx, rfl, rfl⟩ := h
    have hy := (P1_spec n m d1.w d1.len d1.bal x hx).1
    constructor
    · cases x <;> simp_all [V1, ι12, Valid3]
    · cases hP : P1 n m d1.w x <;> rw [hP] at hy <;> simp_all [V1, ι12, Valid3]
  · obtain ⟨hx, rfl, rfl⟩ := h
    have hy := (P2_spec m k d2.w d2.len d2.bal x hx).1
    constructor
    · cases x <;> simp_all [V2, ι12, Valid3]
    · cases hP : P2 m k d2.w x <;> rw [hP] at hy <;> simp_all [V2, ι12, Valid3]
  · obtain ⟨hx, rfl, rfl⟩ := h
    have hy := (P2_spec k l d3.w d3.len d3.bal x hx).1
    constructor
    · cases x <;> simp_all [V2, ιL, Valid3]
    · cases hP : P2 k l d3.w x <;> rw [hP] at hy <;> simp_all [V2, ιL, Valid3]

theorem c3_valid {u v : P3} (h : C3 d1 d2 d3 u v) (hu : Valid3 n m k l u) :
    Valid3 n m k l v := by
  refine (c3_closed (S := fun w => w = u ∨ Valid3 n m k l w) (fun x y hxy => ?_) h).mp
    (Or.inl rfl) |>.elim (fun e => e ▸ hu) id
  have := adj3_valid hxy
  exact ⟨fun _ => Or.inr this.2, fun _ => Or.inr this.1⟩

/-! ### A two-layer picture inside the three-layer one -/

section Sub

variable {f1 f2 : Pt → Pt} {mS : ℕ} {D : Bool → Pt → Prop} (H : WalkHyp f1 f2 mS D)
  {ι : Pt → P3}
  (hmap : ∀ b u, D b u → C3 d1 d2 d3 (ι u) (ι (F f1 f2 b u)))
  (hfwd : ∀ j < mS, ∀ w, Adj3 d1 d2 d3 (ι (.mid j)) w → ∃ b, w = ι (F f1 f2 b (.mid j)))
  (hbwd : ∀ j < mS, ∀ w, Adj3 d1 d2 d3 w (ι (.mid j)) → ∃ b, w = ι (F f1 f2 b (.mid j)))
  (hinj : ∀ x j, ι x = ι (.mid j) → x = .mid j)

include hmap in
theorem sub_map {u v : Pt} (h : Conn f1 f2 D u v) : C3 d1 d2 d3 (ι u) (ι v) := by
  induction h with
  | rel x y hxy => obtain ⟨b, hb, rfl⟩ := hxy; exact hmap b x hb
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact Relation.EqvGen.trans _ _ _ ih1 ih2

include H hfwd hbwd in
theorem sub_class {x : ℕ} (hc : Closed f1 f2 mS D (.mid x)) {v : P3}
    (hv : C3 d1 d2 d3 (ι (.mid x)) v) : ∃ u, Conn f1 f2 D (.mid x) u ∧ v = ι u := by
  refine (c3_closed (S := fun w => ∃ u, Conn f1 f2 D (.mid x) u ∧ w = ι u)
    (fun w w' hww' => ?_) hv).mp ⟨_, Relation.EqvGen.refl _, rfl⟩
  have step : ∀ u, Conn f1 f2 D (.mid x) u → ∀ b, Conn f1 f2 D (.mid x) (F f1 f2 b u) := by
    intro u hu b
    obtain ⟨j, rfl, hj⟩ := (hc u hu).eq
    exact Relation.EqvGen.trans _ _ _ hu
      (Relation.EqvGen.rel _ _ ⟨b, H.mid b _ (show IsMid mS (.mid j) from hj), rfl⟩)
  constructor
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨j, rfl, hj⟩ := (hc u hu).eq
    obtain ⟨b, rfl⟩ := hfwd j hj w' hww'
    exact ⟨_, step _ hu b, rfl⟩
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨j, rfl, hj⟩ := (hc u hu).eq
    obtain ⟨b, rfl⟩ := hbwd j hj w hww'
    exact ⟨_, step _ hu b, rfl⟩

include H hmap hfwd hbwd hinj in
/-- A middle point lies on a closed loop of the sub-picture iff its three-layer component stays
on this interface. -/
theorem sub_closed_iff {x : ℕ} :
    Closed f1 f2 mS D (.mid x) ↔ ∀ v, C3 d1 d2 d3 (ι (.mid x)) v → ∃ j < mS, v = ι (.mid j) := by
  constructor
  · intro hc v hv
    obtain ⟨u, hu, rfl⟩ := sub_class H hfwd hbwd hc hv
    obtain ⟨j, rfl, hj⟩ := (hc u hu).eq
    exact ⟨j, hj, rfl⟩
  · intro h w hw
    obtain ⟨j, hj, he⟩ := h _ (sub_map hmap hw)
    rw [hinj w j he]; exact hj

include H hmap hfwd hbwd hinj in
theorem sub_conn_iff {x y : ℕ} (hc : Closed f1 f2 mS D (.mid x)) :
    Conn f1 f2 D (.mid x) (.mid y) ↔ C3 d1 d2 d3 (ι (.mid x)) (ι (.mid y)) := by
  refine ⟨sub_map hmap, fun h => ?_⟩
  obtain ⟨u, hu, he⟩ := sub_class H hfwd hbwd hc h
  rwa [hinj u y he.symm] at hu

end Sub

/-! ### A quotient picture -/

/-- Equal-or-connected on optional points of a picture. -/
def RQ (g1 g2 : Pt → Pt) (DQ : Bool → Pt → Prop) : Option Pt → Option Pt → Prop
  | none, none => True
  | some p, some q => Conn g1 g2 DQ p q
  | _, _ => False

theorem rq_refl {g1 g2 : Pt → Pt} {DQ : Bool → Pt → Prop} : ∀ o, RQ g1 g2 DQ o o
  | none => trivial
  | some _ => Relation.EqvGen.refl _

theorem rq_symm {g1 g2 : Pt → Pt} {DQ : Bool → Pt → Prop} :
    ∀ {o o'}, RQ g1 g2 DQ o o' → RQ g1 g2 DQ o' o
  | none, none, _ => trivial
  | some _, some _, h => Relation.EqvGen.symm _ _ h

theorem rq_trans {g1 g2 : Pt → Pt} {DQ : Bool → Pt → Prop} :
    ∀ {o o' o''}, RQ g1 g2 DQ o o' → RQ g1 g2 DQ o' o'' → RQ g1 g2 DQ o o''
  | none, none, none, _, _ => trivial
  | some _, some _, some _, h, h' => Relation.EqvGen.trans _ _ _ h h'

section Quot

variable {g1 g2 : Pt → Pt} {mQ : ℕ} {DQ : Bool → Pt → Prop} (HQ : WalkHyp g1 g2 mQ DQ)
  {ιQ : Pt → P3} {proj : P3 → Option Pt}
  (hqmap : ∀ b u, DQ b u → C3 d1 d2 d3 (ιQ u) (ιQ (F g1 g2 b u)))
  (hproj : ∀ u v, Adj3 d1 d2 d3 u v → RQ g1 g2 DQ (proj u) (proj v))
  (hpm : ∀ j < mQ, proj (ιQ (.mid j)) = some (.mid j))
  (hvalid : ∀ j < mQ, Valid3 n m k l (ιQ (.mid j)))
  (hint : ∀ v, Valid3 n m k l v → (∀ p, proj v = some p → IsMid mQ p) → Int3 m k v)
  (hint2 : ∀ p, (∃ b, DQ b p) → Int3 m k (ιQ p) → IsMid mQ p)

include hproj in
theorem c3_rq {u v : P3} (h : C3 d1 d2 d3 u v) : RQ g1 g2 DQ (proj u) (proj v) := by
  induction h with
  | rel x y hxy => exact hproj x y hxy
  | refl => exact rq_refl _
  | symm _ _ _ ih => exact rq_symm ih
  | trans _ _ _ _ _ ih1 ih2 => exact rq_trans ih1 ih2

include hqmap hproj hpm in
theorem quot_conn_iff {y y' : ℕ} (hy : y < mQ) (hy' : y' < mQ) :
    Conn g1 g2 DQ (.mid y) (.mid y') ↔ C3 d1 d2 d3 (ιQ (.mid y)) (ιQ (.mid y')) := by
  refine ⟨sub_map hqmap, fun h => ?_⟩
  have := c3_rq hproj h
  rwa [hpm y hy, hpm y' hy'] at this

include HQ hqmap hproj hpm hvalid hint hint2 in
theorem quot_closed_iff {y : ℕ} (hy : y < mQ) :
    Closed g1 g2 mQ DQ (.mid y) ↔ ∀ v, C3 d1 d2 d3 (ιQ (.mid y)) v → Int3 m k v := by
  constructor
  · intro hc v hv
    refine hint v (c3_valid hv (hvalid y hy)) fun p hp => hc p ?_
    have := c3_rq hproj hv
    rwa [hpm y hy, hp] at this
  · intro h w hw
    exact hint2 w (conn_valid HQ hw (b := true) (HQ.mid true _ (show IsMid mQ (.mid y) from hy)))
      (h _ (sub_map hqmap hw))

end Quot

/-! ### Projecting an eliminated interface onto path ends -/

section Proj

variable {f1 f2 : Pt → Pt} {mS : ℕ} {D : Bool → Pt → Prop} (H : WalkHyp f1 f2 mS D)
  {g1 g2 : Pt → Pt} {DQ : Bool → Pt → Prop} {κ : Pt → Pt}

/-- Outer points of a picture. -/
def OutS (D : Bool → Pt → Prop) (w : Pt) : Prop := (∃ b, D b w) ∧ ∀ j, w ≠ .mid j

/-- A point of a picture, sent to the image of an outer point of its component (if any). -/
noncomputable def Pj (f1 f2 : Pt → Pt) (D : Bool → Pt → Prop) (κ : Pt → Pt) (u : Pt) :
    Option Pt :=
  if h : ∃ w, OutS D w ∧ Conn f1 f2 D u w then some (κ (Classical.choose h)) else none

include H in
theorem outS_dom {w : Pt} (h : OutS D w) : D (bOf w) w := by
  obtain ⟨⟨b, hb⟩, hout⟩ := h
  have := H.side b w hb hout
  have e : bOf w = b := by cases w <;> simpa [bOf] using this
  rw [e]; exact hb

include H in
/-- Two outer points of one component are equal or the two ends of a path. -/
theorem star (hend : ∀ w, OutS D w → Conn g1 g2 DQ (κ w) (κ (endOf mS f1 f2 w).1))
    {w w' : Pt} (hw : OutS D w) (hw' : OutS D w') (h : Conn f1 f2 D w w') :
    Conn g1 g2 DQ (κ w) (κ w') := by
  have hD := outS_dom H hw
  have hnm : ¬ IsMid mS w := fun h => by obtain ⟨j, hj, _⟩ := h.eq; exact hw.2 j hj
  have hfix := H.fix _ _ hD hw.2
  obtain ⟨T, hT, hTm⟩ := exists_end H hD hnm hfix
  obtain ⟨s, hs, rfl⟩ := (path_class H hD hT hfix _).mp h
  rcases Nat.eq_zero_or_pos s with h0 | h0
  · subst h0; exact Relation.EqvGen.refl _
  · rcases Nat.lt_or_ge s T with hsT | hsT
    · obtain ⟨j, hj, _⟩ := (hT.2.2 s h0 hsT).eq
      exact absurd hj (hw'.2 j)
    · rw [show s = T by omega, ← endOf_eq H hD hw.2 hT hTm]
      exact hend w hw

include H in
theorem pj_rq (hend : ∀ w, OutS D w → Conn g1 g2 DQ (κ w) (κ (endOf mS f1 f2 w).1))
    {u v : Pt} (h : Conn f1 f2 D u v) :
    RQ g1 g2 DQ (Pj f1 f2 D κ u) (Pj f1 f2 D κ v) := by
  unfold Pj
  by_cases hu : ∃ w, OutS D w ∧ Conn f1 f2 D u w
  · have hv : ∃ w, OutS D w ∧ Conn f1 f2 D v w := by
      obtain ⟨w, hw, hc⟩ := hu
      exact ⟨w, hw, Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ h) hc⟩
    rw [dif_pos hu, dif_pos hv]
    have hu' := Classical.choose_spec hu
    have hv' := Classical.choose_spec hv
    refine star H hend hu'.1 hv'.1 ?_
    exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ hu'.2)
      (Relation.EqvGen.trans _ _ _ h hv'.2)
  · have hv : ¬ ∃ w, OutS D w ∧ Conn f1 f2 D v w := by
      rintro ⟨w, hw, hc⟩
      exact hu ⟨w, hw, Relation.EqvGen.trans _ _ _ h hc⟩
    rw [dif_neg hu, dif_neg hv]; trivial

include H in
theorem pj_out (hend : ∀ w, OutS D w → Conn g1 g2 DQ (κ w) (κ (endOf mS f1 f2 w).1))
    {w : Pt} (hw : OutS D w) : RQ g1 g2 DQ (Pj f1 f2 D κ w) (some (κ w)) := by
  have hu : ∃ w', OutS D w' ∧ Conn f1 f2 D w w' := ⟨w, hw, Relation.EqvGen.refl _⟩
  unfold Pj
  rw [dif_pos hu]
  have hu' := Classical.choose_spec hu
  exact star H hend hu'.1 hw (Relation.EqvGen.symm _ _ hu'.2)

end Proj

end Three

end Assoc
end RTL
