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

/-! ### Counting classes two ways -/

section Count3

variable {α : Type*} (R : α → α → Prop)

/-- Every point connected to `u` is one of `e 0, …, e (N-1)`. -/
def Only (e : ℕ → α) (N : ℕ) (u : α) : Prop := ∀ v, R u v → ∃ j < N, v = e j

/-- `x` satisfies `S` and is least among the `S`-points of its class. -/
def Rep3 (S : ℕ → Prop) (e : ℕ → α) (N : ℕ) (x : ℕ) : Prop :=
  S x ∧ ∀ y < N, S y → R (e y) (e x) → x ≤ y

/-- The least index `y < N'` with `R u (e' y)`, if any. -/
noncomputable def pick (e' : ℕ → α) (N' : ℕ) (u : α) : ℕ :=
  if h : ∃ y, y < N' ∧ R u (e' y) then Nat.find h else 0

variable {R}

theorem isRep_iff {N : ℕ} {P : List ℕ} {r : ℕ → ℕ → Prop} {S : ℕ → Prop} {e : ℕ → α}
    (hS : ∀ x < N, x ∉ P ↔ S x) (hr : ∀ x < N, ∀ y < N, S y → (r y x ↔ R (e y) (e x)))
    {x : ℕ} (hx : x < N) : IsRep N P r x ↔ Rep3 R S e N x := by
  unfold IsRep Rep3
  rw [hS x hx]
  refine and_congr_right fun _ => forall_congr' fun y => imp_congr_right fun hy => ?_
  rw [hS y hy]
  exact imp_congr_right fun hSy => imp_congr_left (hr x hx y hy hSy)

theorem card_isRep {N : ℕ} {P : List ℕ} {r : ℕ → ℕ → Prop} {S : ℕ → Prop} {e : ℕ → α}
    (hS : ∀ x < N, x ∉ P ↔ S x) (hr : ∀ x < N, ∀ y < N, S y → (r y x ↔ R (e y) (e x))) :
    ((Finset.range N).filter (IsRep N P r)).card =
      ((Finset.range N).filter (Rep3 R S e N)).card := by
  congr 1
  exact Finset.filter_congr fun x hx => isRep_iff hS hr (Finset.mem_range.mp hx)

variable (hR : Equivalence R) {Cl : α → Prop} (hCl : ∀ u v, R u v → Cl u → Cl v)

include hR in
theorem only_inv {e : ℕ → α} {N : ℕ} {u v : α} (h : Only R e N u) (huv : R u v) :
    Only R e N v := fun w hw => h w (hR.trans huv hw)

include hR in
/-- Classes inside the interface `e` are the closed classes meeting `e` and nothing else. -/
theorem card_split {e : ℕ → α} {N : ℕ} (hOC : ∀ x < N, Only R e N (e x) → Cl (e x)) :
    ((Finset.range N).filter (Rep3 R (fun x => Cl (e x)) e N)).card =
      ((Finset.range N).filter (Rep3 R (fun x => Only R e N (e x)) e N)).card +
      ((Finset.range N).filter
        (fun x => Rep3 R (fun x => Cl (e x)) e N x ∧ ¬ Only R e N (e x))).card := by
  rw [← Finset.filter_card_add_filter_neg_card_eq_card (fun x => Only R e N (e x)),
    Finset.filter_filter, Finset.filter_filter]
  congr 2
  refine Finset.filter_congr fun x hx => ?_
  have hx := Finset.mem_range.mp hx
  constructor
  · rintro ⟨⟨_, hmin⟩, ho⟩
    exact ⟨ho, fun y hy hoy hr => hmin y hy (hOC y hy hoy) hr⟩
  · rintro ⟨ho, hmin⟩
    refine ⟨⟨hOC x hx ho, fun y hy _ hr => hmin y hy (only_inv hR ho (hR.symm hr)) hr⟩, ho⟩

theorem pick_spec {e' : ℕ → α} {N' : ℕ} {u : α} (h : ∃ y, y < N' ∧ R u (e' y)) :
    pick R e' N' u < N' ∧ R u (e' (pick R e' N' u)) := by
  unfold pick; rw [dif_pos h]; exact Nat.find_spec h

theorem pick_le {e' : ℕ → α} {N' : ℕ} {u : α} {y : ℕ} (hy : y < N') (hr : R u (e' y)) :
    pick R e' N' u ≤ y := by
  have h : ∃ y, y < N' ∧ R u (e' y) := ⟨y, hy, hr⟩
  unfold pick; rw [dif_pos h]; exact Nat.find_min' h ⟨hy, hr⟩

variable {eA eB : ℕ → α} {NA NB : ℕ}

include hR hCl in
theorem pick_maps (hAB : ∀ x < NA, Cl (eA x) → ¬ Only R eA NA (eA x) → ∃ y < NB, R (eA x) (eB y))
    (hdisj : ∀ x y, eA x ≠ eB y) {x : ℕ} (hx : x < NA)
    (h : Rep3 R (fun x => Cl (eA x)) eA NA x ∧ ¬ Only R eA NA (eA x)) :
    pick R eB NB (eA x) < NB ∧
      (Rep3 R (fun y => Cl (eB y)) eB NB (pick R eB NB (eA x)) ∧
        ¬ Only R eB NB (eB (pick R eB NB (eA x)))) := by
  obtain ⟨y, hy, hr⟩ := hAB x hx h.1.1 h.2
  obtain ⟨hlt, hp⟩ := pick_spec (⟨y, hy, hr⟩ : ∃ y, y < NB ∧ R (eA x) (eB y))
  refine ⟨hlt, ⟨hCl _ _ hp h.1.1, fun y' hy' _ hr' => pick_le hy' (hR.trans hp (hR.symm hr'))⟩,
    fun ho => ?_⟩
  obtain ⟨j, -, hj⟩ := ho _ (hR.symm hp)
  exact hdisj x j hj

include hR hCl in
theorem pick_inv (hAB : ∀ x < NA, Cl (eA x) → ¬ Only R eA NA (eA x) → ∃ y < NB, R (eA x) (eB y))
    {x : ℕ} (hx : x < NA)
    (h : Rep3 R (fun x => Cl (eA x)) eA NA x ∧ ¬ Only R eA NA (eA x)) :
    pick R eA NA (eB (pick R eB NB (eA x))) = x := by
  obtain ⟨y, hy, hr⟩ := hAB x hx h.1.1 h.2
  obtain ⟨-, hp⟩ := pick_spec (⟨y, hy, hr⟩ : ∃ y, y < NB ∧ R (eA x) (eB y))
  have hex : ∃ x', x' < NA ∧ R (eB (pick R eB NB (eA x))) (eA x') := ⟨x, hx, hR.symm hp⟩
  obtain ⟨hlt, hq⟩ := pick_spec hex
  refine le_antisymm (pick_le hx (hR.symm hp)) ?_
  exact h.1.2 _ hlt (hCl _ _ (hR.trans hp hq) h.1.1) (hR.trans (hR.symm hq) (hR.symm hp))

include hR hCl in
/-- **Counting.** Classes inside `A` plus closed classes meeting `B` equals classes inside `B` plus
closed classes meeting `A`. -/
theorem count_two_ways
    (hOA : ∀ x < NA, Only R eA NA (eA x) → Cl (eA x))
    (hOB : ∀ y < NB, Only R eB NB (eB y) → Cl (eB y))
    (hAB : ∀ x < NA, Cl (eA x) → ¬ Only R eA NA (eA x) → ∃ y < NB, R (eA x) (eB y))
    (hBA : ∀ y < NB, Cl (eB y) → ¬ Only R eB NB (eB y) → ∃ x < NA, R (eB y) (eA x))
    (hdisj : ∀ x y, eA x ≠ eB y) :
    ((Finset.range NA).filter (Rep3 R (fun x => Only R eA NA (eA x)) eA NA)).card +
      ((Finset.range NB).filter (Rep3 R (fun y => Cl (eB y)) eB NB)).card =
    ((Finset.range NB).filter (Rep3 R (fun y => Only R eB NB (eB y)) eB NB)).card +
      ((Finset.range NA).filter (Rep3 R (fun x => Cl (eA x)) eA NA)).card := by
  rw [card_split hR hOA, card_split hR hOB]
  have hdisj' : ∀ y x, eB y ≠ eA x := fun y x h => hdisj x y h.symm
  have hb : ((Finset.range NA).filter
        (fun x => Rep3 R (fun x => Cl (eA x)) eA NA x ∧ ¬ Only R eA NA (eA x))).card =
      ((Finset.range NB).filter
        (fun y => Rep3 R (fun y => Cl (eB y)) eB NB y ∧ ¬ Only R eB NB (eB y))).card := by
    refine Finset.card_nbij' (fun x => pick R eB NB (eA x)) (fun y => pick R eA NA (eB y))
      ?_ ?_ ?_ ?_
    · intro x hx
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at hx ⊢
      exact pick_maps hR hCl hAB hdisj hx.1 hx.2
    · intro y hy
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at hy ⊢
      exact pick_maps hR hCl hBA hdisj' hy.1 hy.2
    · intro x hx
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at hx
      exact pick_inv hR hCl hAB hx.1 hx.2
    · intro y hy
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at hy
      exact pick_inv hR hCl hBA hy.1 hy.2
  rw [hb]; ring

end Count3

/-! ### The four compositions inside the three-layer picture -/

section EndConn

variable {f1 f2 : Pt → Pt} {mS : ℕ} {D : Bool → Pt → Prop}

/-- An outer point is connected to the far end of its path. -/
theorem conn_endOf (H : WalkHyp f1 f2 mS D) {x0 : Pt} (hx0 : D (bOf x0) x0)
    (hout : ∀ j, x0 ≠ .mid j) : Conn f1 f2 D x0 (endOf mS f1 f2 x0).1 := by
  have hnm : ¬ IsMid mS x0 := fun h => by obtain ⟨j, hj, _⟩ := h.eq; exact hout j hj
  obtain ⟨T, hT, hTm⟩ := exists_end H hx0 hnm (H.fix _ _ hx0 hout)
  rw [endOf_eq H hx0 hout hT hTm]
  exact conn_alt H hx0 T hT.2.2

end EndConn

theorem ι12_inj {x y : Pt} (h : ι12 x = ι12 y) : x = y := by
  cases x <;> cases y <;> simp_all [ι12]

theorem ι23_inj {x y : Pt} (h : ι23 x = ι23 y) : x = y := by
  cases x <;> cases y <;> simp_all [ι23]

/-- Middle layer of `d₂ d₃` = top layer of `d₁ d₂`. -/
def tau : Pt → Pt
  | .bot i => .mid i
  | .mid j => .top j
  | .top t => .top t

def sig : Pt → Pt
  | .bot i => .bot i
  | .mid j => .bot j
  | .top t => .mid t

theorem tau_spec {m k : ℕ} (w : List Bool) {y : Pt} (hy : V1 m k y) :
    V2 m k (tau y) ∧ ι12 (tau y) = ι23 y ∧ ι12 (P2 m k w (tau y)) = ι23 (P1 m k w y) := by
  cases y with
  | bot i => refine ⟨hy, rfl, ?_⟩; simp only [tau, P1, P2]; split_ifs <;> rfl
  | mid j => refine ⟨hy, rfl, ?_⟩; simp only [tau, P1, P2]; split_ifs <;> rfl
  | top t => exact hy.elim

theorem sig_spec {m k : ℕ} (w : List Bool) {x : Pt} (hx : V2 m k x) :
    V1 m k (sig x) ∧ ι23 (sig x) = ι12 x ∧ ι23 (P1 m k w (sig x)) = ι12 (P2 m k w x) := by
  have hs : V1 m k (sig x) := by cases x with
    | bot i => exact hx.elim
    | mid j => exact hx
    | top t => exact hx
  have ht : tau (sig x) = x := by cases x with
    | bot i => exact hx.elim
    | mid j => rfl
    | top t => rfl
  obtain ⟨-, h2, h3⟩ := tau_spec w hs
  rw [ht] at h2 h3
  exact ⟨hs, h2.symm, h3.symm⟩

theorem ιL_V2 {k l : ℕ} {y : Pt} (hy : V2 k l y) : ιL y = ι23 y := by
  cases y with
  | bot i => exact hy.elim
  | mid j => rfl
  | top t => rfl

theorem ιR_V1 {n m : ℕ} {y : Pt} (hy : V1 n m y) : ιR y = ι12 y := by
  cases y with
  | bot i => rfl
  | mid j => rfl
  | top t => exact hy.elim

theorem ιL_pt1 {n k p : ℕ} : ιL (pt1 n k p) = ι12 (ptOf n k p) := by
  unfold pt1 ptOf; split_ifs <;> rfl

theorem ιR_pt2 {m l p : ℕ} : ιR (pt2 m l p) = ι23 (ptOf m l p) := by
  unfold pt2 ptOf; split_ifs <;> rfl

/-- Image of an outer point of `d₁ d₂` in `(d₁ d₂) d₃`. -/
def κL : Pt → Pt
  | .bot i => .bot i
  | .mid j => .mid j
  | .top t => .mid t

/-- Image of an outer point of `d₂ d₃` in `d₁ (d₂ d₃)`. -/
def κR : Pt → Pt
  | .bot i => .mid i
  | .mid j => .mid j
  | .top t => .top t

theorem κL_ptOf {n k p : ℕ} : κL (ptOf n k p) = pt1 n k p := by
  unfold ptOf pt1; split_ifs <;> rfl

theorem κR_ptOf {m l p : ℕ} : κR (ptOf m l p) = pt2 m l p := by
  unfold ptOf pt2; split_ifs <;> rfl

section Inst

variable {n m k l : ℕ} {d1 : TLDiagram n m} {d2 : TLDiagram m k} {d3 : TLDiagram k l}

theorem c3_equiv : Equivalence (C3 d1 d2 d3) := Relation.EqvGen.is_equivalence _

theorem adj3_symm {u v : P3} (h : Adj3 d1 d2 d3 u v) : Adj3 d1 d2 d3 v u := by
  obtain ⟨x, h | h | h⟩ := h
  · obtain ⟨hx, rfl, rfl⟩ := h
    obtain ⟨h1, h2, -⟩ := P1_spec n m d1.w d1.len d1.bal x hx
    exact ⟨_, Or.inl ⟨h1, rfl, by rw [h2]⟩⟩
  · obtain ⟨hx, rfl, rfl⟩ := h
    obtain ⟨h1, h2, -⟩ := P2_spec m k d2.w d2.len d2.bal x hx
    exact ⟨_, Or.inr (Or.inl ⟨h1, rfl, by rw [h2]⟩)⟩
  · obtain ⟨hx, rfl, rfl⟩ := h
    obtain ⟨h1, h2, -⟩ := P2_spec k l d3.w d3.len d3.bal x hx
    exact ⟨_, Or.inr (Or.inr ⟨h1, rfl, by rw [h2]⟩)⟩

/-! #### `d₁ d₂` -/

theorem hmap12 : ∀ b u, DG n m k b u →
    C3 d1 d2 d3 (ι12 u) (ι12 (F (P1 n m d1.w) (P2 m k d2.w) b u)) := by
  intro b u hu
  apply Relation.EqvGen.rel
  cases b
  · exact ⟨u, Or.inr (Or.inl ⟨hu, rfl, rfl⟩)⟩
  · exact ⟨u, Or.inl ⟨hu, rfl, rfl⟩⟩

theorem hfwd12 : ∀ j < m, ∀ w, Adj3 d1 d2 d3 (ι12 (.mid j)) w →
    ∃ b, w = ι12 (F (P1 n m d1.w) (P2 m k d2.w) b (.mid j)) := by
  rintro j _ w ⟨x, h | h | h⟩
  · obtain ⟨_, hx, rfl⟩ := h
    obtain rfl := ι12_inj hx
    exact ⟨true, rfl⟩
  · obtain ⟨_, hx, rfl⟩ := h
    obtain rfl := ι12_inj hx
    exact ⟨false, rfl⟩
  · obtain ⟨_, hx, -⟩ := h
    cases x <;> simp [ι12, ιL] at hx

theorem hbwd12 : ∀ j < m, ∀ w, Adj3 d1 d2 d3 w (ι12 (.mid j)) →
    ∃ b, w = ι12 (F (P1 n m d1.w) (P2 m k d2.w) b (.mid j)) :=
  fun j hj w h => hfwd12 j hj w (adj3_symm h)

theorem closed12_iff {x : ℕ} :
    Closed (P1 n m d1.w) (P2 m k d2.w) m (DG n m k) (.mid x) ↔
      Only (C3 d1 d2 d3) P3.a m (.a x) :=
  sub_closed_iff (walkHyp d1 d2) hmap12 hfwd12 hbwd12 (fun _ _ h => ι12_inj h)

theorem loops12 : (compRaw n m k d1.w d2.w).2 =
    ((Finset.range m).filter
      (Rep3 (C3 d1 d2 d3) (fun x => Only (C3 d1 d2 d3) P3.a m (.a x)) P3.a m)).card := by
  rw [compRaw_loops]
  refine card_isRep (fun x hx => ?_) (fun x hx y hy hS => ?_)
  · rw [mem_pathMids d1 d2 hx, not_not]; exact closed12_iff
  · exact sub_conn_iff (walkHyp d1 d2) hmap12 hfwd12 hbwd12 (fun _ _ h => ι12_inj h)
      (closed12_iff.mpr hS)

/-! #### `d₂ d₃` -/

theorem hmap23 : ∀ b u, DG m k l b u →
    C3 d1 d2 d3 (ι23 u) (ι23 (F (P1 m k d2.w) (P2 k l d3.w) b u)) := by
  intro b u hu
  apply Relation.EqvGen.rel
  cases b
  · have hu' : V2 k l u := hu
    exact ⟨u, Or.inr (Or.inr ⟨hu', (ιL_V2 hu').symm,
      (ιL_V2 (P2_spec k l d3.w d3.len d3.bal u hu').1).symm⟩)⟩
  · have hu' : V1 m k u := hu
    obtain ⟨h1, h2, h3⟩ := tau_spec d2.w hu'
    exact ⟨tau u, Or.inr (Or.inl ⟨h1, h2.symm, h3.symm⟩)⟩

theorem hfwd23 : ∀ j < k, ∀ w, Adj3 d1 d2 d3 (ι23 (.mid j)) w →
    ∃ b, w = ι23 (F (P1 m k d2.w) (P2 k l d3.w) b (.mid j)) := by
  rintro j hj w ⟨x, h | h | h⟩
  · obtain ⟨hx, hu, -⟩ := h
    cases x <;> simp_all [ι12, ι23, V1]
  · obtain ⟨_, hu, rfl⟩ := h
    have : x = .top j := by cases x <;> simp_all [ι12, ι23]
    subst this
    exact ⟨true, (tau_spec d2.w (show V1 m k (.mid j) from hj)).2.2⟩
  · obtain ⟨hx, hu, rfl⟩ := h
    have : x = .mid j := by cases x <;> simp_all [ιL, ι23]
    subst this
    exact ⟨false, ιL_V2 (P2_spec k l d3.w d3.len d3.bal _ hx).1⟩

theorem hbwd23 : ∀ j < k, ∀ w, Adj3 d1 d2 d3 w (ι23 (.mid j)) →
    ∃ b, w = ι23 (F (P1 m k d2.w) (P2 k l d3.w) b (.mid j)) :=
  fun j hj w h => hfwd23 j hj w (adj3_symm h)

theorem closed23_iff {y : ℕ} :
    Closed (P1 m k d2.w) (P2 k l d3.w) k (DG m k l) (.mid y) ↔
      Only (C3 d1 d2 d3) P3.b k (.b y) :=
  sub_closed_iff (walkHyp d2 d3) hmap23 hfwd23 hbwd23 (fun _ _ h => ι23_inj h)

theorem loops23 : (compRaw m k l d2.w d3.w).2 =
    ((Finset.range k).filter
      (Rep3 (C3 d1 d2 d3) (fun y => Only (C3 d1 d2 d3) P3.b k (.b y)) P3.b k)).card := by
  rw [compRaw_loops]
  refine card_isRep (fun x hx => ?_) (fun x hx y hy hS => ?_)
  · rw [mem_pathMids d2 d3 hx, not_not]; exact closed23_iff
  · exact sub_conn_iff (walkHyp d2 d3) hmap23 hfwd23 hbwd23 (fun _ _ h => ι23_inj h)
      (closed23_iff.mpr hS)

/-- Closed in the three-layer picture. -/
def Cl3 (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l) (u : P3) : Prop :=
  ∀ v, C3 d1 d2 d3 u v → Int3 m k v

/-! #### `(d₁ d₂) d₃` -/

section QL

variable (e12 : TLDiagram n k) (he12 : ∀ q < n + k, partner e12.w q = compPartner d1 d2 q)

/-- Projection of the three-layer picture onto `(d₁ d₂) d₃`. -/
noncomputable def projL (d1 : TLDiagram n m) (d2 : TLDiagram m k) : P3 → Option Pt
  | .bot i => some (.bot i)
  | .a j => Pj (P1 n m d1.w) (P2 m k d2.w) (DG n m k) κL (.mid j)
  | .b j => some (.mid j)
  | .top t => some (.top t)

include he12 in
theorem hendL : ∀ w, OutS (DG n m k) w →
    Conn (P1 n k e12.w) (P2 k l d3.w) (DG n k l) (κL w)
      (κL (endOf m (P1 n m d1.w) (P2 m k d2.w) w).1) := by
  intro w hw
  have H := walkHyp d1 d2
  have hD := outS_dom H hw
  obtain ⟨hpw, hplt⟩ := ptOf_posOf n m k w hD hw.2
  obtain ⟨hyD, hyout, -, -⟩ := endOf_spec H hD hw.2
  obtain ⟨hpy, -⟩ := ptOf_posOf n m k _ hyD hyout
  have hy : (endOf m (P1 n m d1.w) (P2 m k d2.w) w).1 =
      ptOf n k (compPartner d1 d2 (posOf n k w)) := by
    unfold compPartner; rw [hpw, hpy]
  have h1 : κL w = pt1 n k (posOf n k w) := by rw [← κL_ptOf, hpw]
  have h2 : κL (endOf m (P1 n m d1.w) (P2 m k d2.w) w).1 =
      pt1 n k (partner e12.w (posOf n k w)) := by rw [hy, κL_ptOf, he12 _ hplt]
  rw [h1, h2]
  refine Relation.EqvGen.rel _ _ ⟨true, V1_pt1 n k hplt, ?_⟩
  show P1 n k e12.w (pt1 n k _) = _
  rw [P1_eq n k e12.w _ (V1_pt1 n k hplt), pos1_pt1 n k hplt]

include he12 in
theorem projL_ι12 {x : Pt} (hx : ∃ b, DG n m k b x) :
    RQ (P1 n k e12.w) (P2 k l d3.w) (DG n k l) (projL d1 d2 (ι12 x))
      (Pj (P1 n m d1.w) (P2 m k d2.w) (DG n m k) κL x) := by
  have H := walkHyp d1 d2
  cases x with
  | mid j => exact rq_refl _
  | bot i =>
    exact rq_symm (pj_out H (hendL e12 he12) ⟨hx, fun j h => Pt.noConfusion h⟩)
  | top t =>
    exact rq_symm (pj_out H (hendL e12 he12) ⟨hx, fun j h => Pt.noConfusion h⟩)

theorem projL_ιL (y : Pt) : projL d1 d2 (ιL y) = some y := by cases y <;> rfl

include he12 in
theorem hprojL : ∀ u v, Adj3 d1 d2 d3 u v →
    RQ (P1 n k e12.w) (P2 k l d3.w) (DG n k l) (projL d1 d2 u) (projL d1 d2 v) := by
  have H := walkHyp d1 d2
  rintro u v ⟨x, h | h | h⟩
  · obtain ⟨hx, rfl, rfl⟩ := h
    have hy := (P1_spec n m d1.w d1.len d1.bal x hx).1
    have he : Conn (P1 n m d1.w) (P2 m k d2.w) (DG n m k) x (P1 n m d1.w x) :=
      Relation.EqvGen.rel _ _ ⟨true, hx, rfl⟩
    exact rq_trans (projL_ι12 e12 he12 ⟨true, hx⟩)
      (rq_trans (pj_rq H (hendL e12 he12) he) (rq_symm (projL_ι12 e12 he12 ⟨true, hy⟩)))
  · obtain ⟨hx, rfl, rfl⟩ := h
    have hy := (P2_spec m k d2.w d2.len d2.bal x hx).1
    have he : Conn (P1 n m d1.w) (P2 m k d2.w) (DG n m k) x (P2 m k d2.w x) :=
      Relation.EqvGen.rel _ _ ⟨false, hx, rfl⟩
    exact rq_trans (projL_ι12 e12 he12 ⟨false, hx⟩)
      (rq_trans (pj_rq H (hendL e12 he12) he) (rq_symm (projL_ι12 e12 he12 ⟨false, hy⟩)))
  · obtain ⟨hx, rfl, rfl⟩ := h
    rw [projL_ιL, projL_ιL]
    exact Relation.EqvGen.rel _ _ ⟨false, hx, rfl⟩

include he12 in
theorem hqmapL : ∀ b u, DG n k l b u →
    C3 d1 d2 d3 (ιL u) (ιL (F (P1 n k e12.w) (P2 k l d3.w) b u)) := by
  intro b u hu
  cases b
  · exact Relation.EqvGen.rel _ _ ⟨u, Or.inr (Or.inr ⟨hu, rfl, rfl⟩)⟩
  · have hu' : V1 n k u := hu
    have H := walkHyp d1 d2
    have hp := pos1_lt n k u hu'
    obtain ⟨hD, hout⟩ := outer_ptOf n m k hp
    obtain ⟨hyD, hyout, -, -⟩ := endOf_spec H hD hout
    obtain ⟨hpy, -⟩ := ptOf_posOf n m k _ hyD hyout
    have e1 : ιL u = ι12 (ptOf n k (pos1 n k u)) := by rw [← ιL_pt1, pt1_pos1 n k u hu']
    have e2 : ιL (F (P1 n k e12.w) (P2 k l d3.w) true u) =
        ι12 (endOf m (P1 n m d1.w) (P2 m k d2.w) (ptOf n k (pos1 n k u))).1 := by
      show ιL (P1 n k e12.w u) = _
      rw [P1_eq n k e12.w u hu', he12 _ hp, ιL_pt1]; unfold compPartner; rw [hpy]
    rw [e1, e2]
    exact sub_map hmap12 (conn_endOf H hD hout)

include he12 in
theorem quotL_closed_iff {y : ℕ} (hy : y < k) :
    Closed (P1 n k e12.w) (P2 k l d3.w) k (DG n k l) (.mid y) ↔ Cl3 d1 d2 d3 (.b y) :=
  quot_closed_iff (walkHyp e12 d3) (hqmapL e12 he12) (hprojL e12 he12) (fun _ _ => rfl)
    (fun _ hj => hj)
    (fun v hv h => by
      cases v with
      | bot i => exact h _ rfl
      | a j => exact hv
      | b j => exact hv
      | top t => exact h _ rfl)
    (fun p _ h => by cases p <;> exact h) hy

include he12 in
theorem loopsL : (compRaw n k l e12.w d3.w).2 =
    ((Finset.range k).filter
      (Rep3 (C3 d1 d2 d3) (fun y => Cl3 d1 d2 d3 (.b y)) P3.b k)).card := by
  rw [compRaw_loops]
  refine card_isRep (fun x hx => ?_) (fun x hx y hy _ => ?_)
  · rw [mem_pathMids e12 d3 hx, not_not]; exact quotL_closed_iff e12 he12 hx
  · exact quot_conn_iff (hqmapL e12 he12) (hprojL e12 he12) (fun _ _ => rfl) hy hx

end QL

/-! #### `d₁ (d₂ d₃)` -/

section QR

variable (e23 : TLDiagram m l) (he23 : ∀ r < m + l, partner e23.w r = compPartner d2 d3 r)

/-- Projection of the three-layer picture onto `d₁ (d₂ d₃)`. -/
noncomputable def projR (d2 : TLDiagram m k) (d3 : TLDiagram k l) : P3 → Option Pt
  | .bot i => some (.bot i)
  | .a j => some (.mid j)
  | .b j => Pj (P1 m k d2.w) (P2 k l d3.w) (DG m k l) κR (.mid j)
  | .top t => some (.top t)

include he23 in
theorem hendR : ∀ w, OutS (DG m k l) w →
    Conn (P1 n m d1.w) (P2 m l e23.w) (DG n m l) (κR w)
      (κR (endOf k (P1 m k d2.w) (P2 k l d3.w) w).1) := by
  intro w hw
  have H := walkHyp d2 d3
  have hD := outS_dom H hw
  obtain ⟨hpw, hplt⟩ := ptOf_posOf m k l w hD hw.2
  obtain ⟨hyD, hyout, -, -⟩ := endOf_spec H hD hw.2
  obtain ⟨hpy, -⟩ := ptOf_posOf m k l _ hyD hyout
  have hy : (endOf k (P1 m k d2.w) (P2 k l d3.w) w).1 =
      ptOf m l (compPartner d2 d3 (posOf m l w)) := by
    unfold compPartner; rw [hpw, hpy]
  have h1 : κR w = pt2 m l (posOf m l w) := by rw [← κR_ptOf, hpw]
  have h2 : κR (endOf k (P1 m k d2.w) (P2 k l d3.w) w).1 =
      pt2 m l (partner e23.w (posOf m l w)) := by rw [hy, κR_ptOf, he23 _ hplt]
  rw [h1, h2]
  refine Relation.EqvGen.rel _ _ ⟨false, V2_pt2 m l hplt, ?_⟩
  show P2 m l e23.w (pt2 m l _) = _
  rw [P2_eq m l e23.w _ (V2_pt2 m l hplt), pos2_pt2 m l hplt]

include he23 in
theorem projR_ι23 {x : Pt} (hx : ∃ b, DG m k l b x) :
    RQ (P1 n m d1.w) (P2 m l e23.w) (DG n m l) (projR d2 d3 (ι23 x))
      (Pj (P1 m k d2.w) (P2 k l d3.w) (DG m k l) κR x) := by
  have H := walkHyp d2 d3
  cases x with
  | mid j => exact rq_refl _
  | bot i =>
    exact rq_symm (pj_out H (hendR e23 he23) ⟨hx, fun j h => Pt.noConfusion h⟩)
  | top t =>
    exact rq_symm (pj_out H (hendR e23 he23) ⟨hx, fun j h => Pt.noConfusion h⟩)

theorem projR_ι12 {x : Pt} (hx : V1 n m x) : projR d2 d3 (ι12 x) = some x := by
  cases x with
  | bot i => rfl
  | mid j => rfl
  | top t => exact hx.elim

include he23 in
theorem hprojR : ∀ u v, Adj3 d1 d2 d3 u v →
    RQ (P1 n m d1.w) (P2 m l e23.w) (DG n m l) (projR d2 d3 u) (projR d2 d3 v) := by
  have H := walkHyp d2 d3
  rintro u v ⟨x, h | h | h⟩
  · obtain ⟨hx, rfl, rfl⟩ := h
    rw [projR_ι12 hx, projR_ι12 (P1_spec n m d1.w d1.len d1.bal x hx).1]
    exact Relation.EqvGen.rel _ _ ⟨true, hx, rfl⟩
  · obtain ⟨hx, rfl, rfl⟩ := h
    obtain ⟨h1, h2, h3⟩ := sig_spec d2.w hx
    rw [← h2, ← h3]
    have hy := (P1_spec m k d2.w d2.len d2.bal _ h1).1
    have he : Conn (P1 m k d2.w) (P2 k l d3.w) (DG m k l) (sig x) (P1 m k d2.w (sig x)) :=
      Relation.EqvGen.rel _ _ ⟨true, h1, rfl⟩
    exact rq_trans (projR_ι23 e23 he23 ⟨true, h1⟩)
      (rq_trans (pj_rq H (hendR e23 he23) he) (rq_symm (projR_ι23 e23 he23 ⟨true, hy⟩)))
  · obtain ⟨hx, rfl, rfl⟩ := h
    have hy := (P2_spec k l d3.w d3.len d3.bal x hx).1
    rw [ιL_V2 hx, ιL_V2 hy]
    have he : Conn (P1 m k d2.w) (P2 k l d3.w) (DG m k l) x (P2 k l d3.w x) :=
      Relation.EqvGen.rel _ _ ⟨false, hx, rfl⟩
    exact rq_trans (projR_ι23 e23 he23 ⟨false, hx⟩)
      (rq_trans (pj_rq H (hendR e23 he23) he) (rq_symm (projR_ι23 e23 he23 ⟨false, hy⟩)))

include he23 in
theorem hqmapR : ∀ b u, DG n m l b u →
    C3 d1 d2 d3 (ιR u) (ιR (F (P1 n m d1.w) (P2 m l e23.w) b u)) := by
  intro b u hu
  cases b
  · have hu' : V2 m l u := hu
    have H := walkHyp d2 d3
    have hp := pos2_lt m l u hu'
    obtain ⟨hD, hout⟩ := outer_ptOf m k l hp
    obtain ⟨hyD, hyout, -, -⟩ := endOf_spec H hD hout
    obtain ⟨hpy, -⟩ := ptOf_posOf m k l _ hyD hyout
    have e1 : ιR u = ι23 (ptOf m l (pos2 m l u)) := by rw [← ιR_pt2, pt2_pos2 m l u hu']
    have e2 : ιR (F (P1 n m d1.w) (P2 m l e23.w) false u) =
        ι23 (endOf k (P1 m k d2.w) (P2 k l d3.w) (ptOf m l (pos2 m l u))).1 := by
      show ιR (P2 m l e23.w u) = _
      rw [P2_eq m l e23.w u hu', he23 _ hp, ιR_pt2]; unfold compPartner; rw [hpy]
    rw [e1, e2]
    exact sub_map hmap23 (conn_endOf H hD hout)
  · have hu' : V1 n m u := hu
    show C3 d1 d2 d3 (ιR u) (ιR (P1 n m d1.w u))
    rw [ιR_V1 hu', ιR_V1 (P1_spec n m d1.w d1.len d1.bal u hu').1]
    exact Relation.EqvGen.rel _ _ ⟨u, Or.inl ⟨hu', rfl, rfl⟩⟩

include he23 in
theorem quotR_closed_iff {x : ℕ} (hx : x < m) :
    Closed (P1 n m d1.w) (P2 m l e23.w) m (DG n m l) (.mid x) ↔ Cl3 d1 d2 d3 (.a x) :=
  quot_closed_iff (walkHyp d1 e23) (hqmapR e23 he23) (hprojR e23 he23) (fun _ _ => rfl)
    (fun _ hj => hj)
    (fun v hv h => by
      cases v with
      | bot i => exact h _ rfl
      | a j => exact hv
      | b j => exact hv
      | top t => exact h _ rfl)
    (fun p _ h => by cases p <;> exact h) hx

include he23 in
theorem loopsR : (compRaw n m l d1.w e23.w).2 =
    ((Finset.range m).filter
      (Rep3 (C3 d1 d2 d3) (fun x => Cl3 d1 d2 d3 (.a x)) P3.a m)).card := by
  rw [compRaw_loops]
  refine card_isRep (fun x hx => ?_) (fun x hx y hy _ => ?_)
  · rw [mem_pathMids d1 e23 hx, not_not]; exact quotR_closed_iff e23 he23 hx
  · exact quot_conn_iff (hqmapR e23 he23) (hprojR e23 he23) (fun _ _ => rfl) hy hx

end QR

end Inst

/-- **L4, loops.** The two bracketings remove the same number of closed loops. -/
theorem loops_assoc {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l)
    (e12 : TLDiagram n k) (he12 : ∀ q < n + k, partner e12.w q = compPartner d1 d2 q)
    (e23 : TLDiagram m l) (he23 : ∀ r < m + l, partner e23.w r = compPartner d2 d3 r) :
    (compRaw n m k d1.w d2.w).2 + (compRaw n k l e12.w d3.w).2 =
      (compRaw m k l d2.w d3.w).2 + (compRaw n m l d1.w e23.w).2 := by
  rw [loops12 (d3 := d3), loopsL e12 he12, loops23 (d1 := d1), loopsR e23 he23]
  refine count_two_ways c3_equiv (fun u v huv hu w hw => hu w (c3_equiv.trans huv hw))
    ?_ ?_ ?_ ?_ (fun _ _ h => P3.noConfusion h)
  · intro x _ h v hv; obtain ⟨j, hj, rfl⟩ := h v hv; exact hj
  · intro x _ h v hv; obtain ⟨j, hj, rfl⟩ := h v hv; exact hj
  · intro x _ hc hno
    simp only [Only, not_forall, not_exists, not_and] at hno
    obtain ⟨v, hv, hne⟩ := hno
    have hi := hc v hv
    cases v with
    | bot i => exact hi.elim
    | a j => exact (hne j hi rfl).elim
    | b j => exact ⟨j, hi, hv⟩
    | top t => exact hi.elim
  · intro y _ hc hno
    simp only [Only, not_forall, not_exists, not_and] at hno
    obtain ⟨v, hv, hne⟩ := hno
    have hi := hc v hv
    cases v with
    | bot i => exact hi.elim
    | a j => exact ⟨j, hi, hv⟩
    | b j => exact (hne j hi rfl).elim
    | top t => exact hi.elim

theorem comp_snd {n m k : ℕ} {d1 : TLDiagram n m} {d2 : TLDiagram m k} {e : TLDiagram n k}
    {L : ℕ} (h : d1.comp d2 = some (e, L)) : L = (compRaw n m k d1.w d2.w).2 := by
  unfold TLDiagram.comp at h
  dsimp only at h
  split_ifs at h
  simp only [Option.some.injEq, Prod.mk.injEq] at h
  exact h.2.symm

/-- **L4.** Composition of Temperley-Lieb diagrams is associative, loop counts included. -/
theorem assoc_full {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l) :
    leftAssoc d1 d2 d3 = rightAssoc d1 d2 d3 := by
  obtain ⟨e12, L12, h12, p12⟩ := comp_planar d1 d2
  obtain ⟨e23, L23, h23, p23⟩ := comp_planar d2 d3
  obtain ⟨eL, LL, hL, pL⟩ := comp_planar e12 d3
  obtain ⟨eR, LR, hR, pR⟩ := comp_planar d1 e23
  have hc := compPartner_assoc d1 d2 d3 e12 p12 e23 p23
  have hw : eL.w = eR.w := by
    rw [← wordOf_partner eL.w eL.bal, ← wordOf_partner eR.w eR.bal, eL.len, eR.len]
    simp only [wordOf]
    refine List.map_congr_left fun p hp => ?_
    have hp' := List.mem_range.mp hp
    rw [pL p hp', pR p hp', hc p hp']
  have hloop : L12 + LL = L23 + LR := by
    rw [comp_snd h12, comp_snd hL, comp_snd h23, comp_snd hR]
    exact loops_assoc d1 d2 d3 e12 p12 e23 p23
  have e1 : leftAssoc d1 d2 d3 = some (eL, L12 + LL) := by simp [leftAssoc, h12, hL]
  have e2 : rightAssoc d1 d2 d3 = some (eR, L23 + LR) := by simp [rightAssoc, h23, hR]
  rw [e1, e2, TLDiagram.ext' hw, hloop]

/-- **R-TL associativity.** The linear composition of Temperley-Lieb diagrams with loop value `δ`
is associative. -/
theorem compLin_assoc_all {𝕜 : Type*} [CommRing 𝕜] (δ : 𝕜) {n m k l : ℕ}
    (f : Hom (𝕜 := 𝕜) n m) (g : Hom (𝕜 := 𝕜) m k) (h : Hom (𝕜 := 𝕜) k l) :
    compLin δ (compLin δ f g) h = compLin δ f (compLin δ g h) :=
  compLin_assoc δ (fun d1 d2 d3 => assoc_full d1 d2 d3) f g h

end Assoc
end RTL
