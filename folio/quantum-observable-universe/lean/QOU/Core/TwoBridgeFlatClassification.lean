import QOU.Core.TwoBridgeFlatConverse

/-!
# QOU.Core.TwoBridgeFlatClassification — flat cocycles are Dehn labellings

A change of choice `γ` in each tetrahedron turns the element `m` of a face from `x` to `y` into
`γ x · m · (γ y)⁻¹` (`Word.FlatCocycle.gauge`). We show that every flat cocycle on the collapsed
triangulation of a mixed 2-bridge word becomes normal after such a change
(`Word.FlatCocycle.gauge_normal`), and conclude (`Word.FlatCocycle.exists_dehn`):

**every flat cocycle on the collapsed triangulation comes, up to a choice in each tetrahedron, from a
labelling of the regions of the diagram with Dehn's relations of the knot group.**

With `Word.exists_flatCocycle` this identifies the representations of the fundamental group of the
glued tetrahedra in any group with those of the knot group of the diagram. No ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {w : Word n} {Γ : Type*} [Group Γ] {one p : Fin (n + 1)}

namespace FlatCocycle

/-- `tgt x f` is the kept corner at the end of the path from the face `f` of a kept corner `x`. -/
def IsEnd (w : Word n) (tgt : Fin (n + 1) × Fin 4 → Fin 4 → Fin (n + 1) × Fin 4) : Prop :=
  ∀ (x y : Fin (n + 1) × Fin 4) (f g : Fin 4) (σ : Fin 4 → Fin 4), ¬ w.Removed x → ¬ w.Removed y →
    w.diagram.Through cut (x, f) (y, g) σ → tgt x f = y

theorem exists_isEnd [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (hn : 2 ≤ n) :
    ∃ tgt, IsEnd w tgt := by
  have key : ∀ x f, ∃ z, ¬ w.Removed x → ∀ y g σ, ¬ w.Removed y →
      w.diagram.Through cut (x, f) (y, g) σ → z = y := by
    intro x f
    by_cases h : ¬ w.Removed x ∧ ∃ y g σ, ¬ w.Removed y ∧ w.diagram.Through cut (x, f) (y, g) σ
    · obtain ⟨hx, y, g, σ, hy, ht⟩ := h
      exact ⟨y, fun _ y' g' σ' hy' ht' => congrArg Prod.fst
        (Through.unique (p := (x, f)) (q := (y, g)) (q' := (y', g')) (w.collapsible hn) hx hy hy'
          ht ht').1⟩
    · exact ⟨x, fun hx y g σ hy ht => absurd ⟨hx, y, g, σ, hy, ht⟩ h⟩
  choose tgt htgt using key
  exact ⟨tgt, fun x y f g σ hx hy ht => htgt x f hx y g σ hy ht⟩

/-- **A change of choice in each tetrahedron.** -/
def gauge {tgt : Fin (n + 1) × Fin 4 → Fin 4 → Fin (n + 1) × Fin 4} (hd : IsEnd w tgt)
    (c : w.FlatCocycle Γ) (γ : Fin (n + 1) × Fin 4 → Γ) : w.FlatCocycle Γ where
  el x f := γ x * c.el x f * (γ (tgt x f))⁻¹
  pot x e := c.pot x e * (γ x)⁻¹
  flat x y f g σ hx hy ht e he hf := by
    rw [hd x y f g σ hx hy ht, ← c.flat x y f g σ hx hy ht e he hf]
    group

variable (c : w.FlatCocycle Γ) (one p)

/-- The crossing number `k`, or the last one. -/
def idx (n k : ℕ) : Fin (n + 1) := ⟨min k n, by omega⟩

theorem idx_val (i : Fin (n + 1)) : idx n i.val = i := Fin.ext (by
  have := i.isLt; change min i.val n = i.val; omega)

/-- The change at `N_k`, going down the middle column. -/
def gaugeN : ℕ → Γ
  | 0 => 1
  | k + 1 =>
    if w.letter (idx n (k + 1)) = w.letter (idx n k) then
      gaugeN k * c.el (w.N (idx n k)) (fa (w.letter (idx n k))) *
        (if idx n (k + 1) = p then 1 else c.el (w.I (idx n k)) 0) *
          (c.el (w.N (idx n (k + 1))) (fa (w.letter (idx n (k + 1)))))⁻¹
    else gaugeN k * c.el (w.N (idx n k)) (fa (w.letter (idx n k))) * c.el (w.I (idx n k)) 0

/-- The change at each corner that makes a cocycle normal. -/
def gaugeAt (x : Fin (n + 1) × Fin 4) : Γ :=
  if x.2 = north (w.letter x.1) then c.gaugeN p x.1.val
  else if x.2 = south (w.letter x.1) then
    if w.letter (su x.1) = w.letter x.1 then c.gaugeN p (su x.1).val * (c.el x 0)⁻¹
    else c.gaugeN p (su x.1).val * c.el (w.N (su x.1)) (fa (w.letter (su x.1))) *
      (if su x.1 = p then 1 else (c.el x 0)⁻¹)
  else c.gaugeN p x.1.val * c.el (w.N x.1) (fa (w.letter x.1))

variable {c one p}

theorem gaugeAt_N (i : Fin (n + 1)) : c.gaugeAt p (w.N i) = c.gaugeN p i.val := if_pos rfl

theorem gaugeAt_S (i : Fin (n + 1)) : c.gaugeAt p (w.S i) =
    if w.letter (su i) = w.letter i then c.gaugeN p (su i).val * (c.el (w.S i) 0)⁻¹
    else c.gaugeN p (su i).val * c.el (w.N (su i)) (fa (w.letter (su i))) *
      (if su i = p then 1 else (c.el (w.S i) 0)⁻¹) := by
  have h : ∀ b, south b ≠ north b := by decide
  rw [gaugeAt, if_neg (show ¬ (w.S i).2 = north (w.letter (w.S i).1) from h _)]
  exact if_pos rfl

theorem gaugeAt_I (i : Fin (n + 1)) :
    c.gaugeAt p (w.I i) = c.gaugeN p i.val * c.el (w.N i) (fa (w.letter i)) := by
  have h : ∀ b, inner b ≠ north b ∧ inner b ≠ south b := by decide
  rw [gaugeAt, if_neg (show ¬ (w.I i).2 = north (w.letter (w.I i).1) from (h _).1),
    if_neg (show ¬ (w.I i).2 = south (w.letter (w.I i).1) from (h _).2)]
  rfl

/-- One step down the middle column. -/
theorem gaugeN_succ {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) : c.gaugeN p j.val =
    if w.letter j = w.letter i then
      c.gaugeN p i.val * c.el (w.N i) (fa (w.letter i)) * (if j = p then 1 else c.el (w.I i) 0) *
        (c.el (w.N j) (fa (w.letter j)))⁻¹
    else c.gaugeN p i.val * c.el (w.N i) (fa (w.letter i)) * c.el (w.I i) 0 := by
  have hj : idx n (i.val + 1) = j := by rw [hij]; exact idx_val j
  conv_lhs => rw [← hij, gaugeN, hj, idx_val i]

/-- **Every flat cocycle becomes normal** after a change of choice in each tetrahedron. -/
theorem gauge_normal {tgt : Fin (n + 1) × Fin 4 → Fin 4 → Fin (n + 1) × Fin 4}
    (hd : IsEnd w tgt) (h : w.Mixed one p) (c : w.FlatCocycle Γ) :
    (c.gauge hd (c.gaugeAt p)).Normal one p := by
  intro x y f g σ t hf
  have hx := (isTet_iff h x).1 (t.row h).1
  have hy := (isTet_iff h y).1 (t.row h).2.1
  change c.gaugeAt p x * c.el x f * (c.gaugeAt p (tgt x f))⁻¹ = 1
  rw [hd _ _ _ _ _ hx hy (t.row h).2.2.1, mul_inv_eq_one]
  have hv0 : ∀ b, fb b ≠ 0 ∧ fa b ≠ 0 ∧ fb b ≠ fa b ∧ (1 : Fin 4) ≠ 0 := by decide
  have hNS : ∀ i j, w.S i ≠ w.N j := by
    intro i j e
    obtain rfl : i = j := congrArg Prod.fst e
    exact (show ∀ b, south b ≠ north b by decide) _ (congrArg Prod.snd e)
  cases t with
  | north_inner a b => rw [gaugeAt_N, gaugeAt_I]
  | south_inner a b =>
    rcases hf with hf | ⟨i, hi, -⟩
    · exact absurd hf (hv0 _).1
    · exact absurd hi (hNS _ _)
  | @north_south i a b =>
    rcases hf with hf | ⟨j, hi, hf⟩
    · exact absurd hf (hv0 _).1
    · obtain rfl : i = j := congrArg Prod.fst hi
      exact absurd hf (hv0 _).2.2.1
  | middle_SN a b d e =>
    rw [gaugeAt_S, su_of a, if_pos e, gaugeAt_N, inv_mul_cancel_right]
  | middle_SI a b d e =>
    rw [gaugeAt_S, su_of a, if_neg e, if_neg d.ne, gaugeAt_I, inv_mul_cancel_right]
  | middle_II a b d e =>
    rw [gaugeAt_I, gaugeAt_I, gaugeN_succ a, if_pos e, if_neg d.ne, inv_mul_cancel_right]
  | middle_IN a b d e =>
    rw [gaugeAt_I, gaugeAt_N, gaugeN_succ a, if_neg e]
  | outer a b d =>
    rcases hf with hf | ⟨i, hi, -⟩
    · exact absurd hf (hv0 false).2.2.2
    · exact absurd hi (hNS _ _)
  | first_inner_I a b =>
    rcases hf with hf | ⟨i, hi, -⟩
    · exact absurd hf (hv0 _).1
    · exact absurd hi (hNS _ _)
  | first_inner_N a b =>
    rcases hf with hf | ⟨i, hi, -⟩
    · exact absurd hf (hv0 _).1
    · exact absurd hi (hNS _ _)
  | last_inner_I a b =>
    rw [gaugeAt_N, gaugeAt_I, gaugeN_succ a, if_pos b, if_pos rfl, mul_one, inv_mul_cancel_right]
  | last_inner_S a b =>
    rw [gaugeAt_N, gaugeAt_S, su_of a, if_neg b, if_pos rfl, mul_one]
  | first_outer a b d =>
    rcases hf with hf | ⟨i, hi, -⟩
    · exact absurd hf (hv0 _).2.1
    · exact absurd hi (hNS _ _)
  | last_outer =>
    rcases hf with hf | ⟨j, hi, hf⟩
    · exact absurd hf (hv0 _).1
    · obtain rfl : p = j := congrArg Prod.fst hi
      exact absurd hf (hv0 _).2.2.1

/-- **Every flat cocycle comes from a Dehn labelling**, up to a choice in each tetrahedron. -/
theorem exists_dehn [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) (c : w.FlatCocycle Γ) :
    ∃ r : RegionLabels n Γ, w.Dehn r ∧ r.outer (w.letter one) = 1 ∧
      ∃ γ : Fin (n + 1) × Fin 4 → Γ, ∀ x y f g σ, w.Table one p x f y g σ →
        c.el x f = (γ x)⁻¹ * dehnEl w r one x f * γ y := by
  have hn : 2 ≤ n := by
    have := h.p_val; have := h.one_val; have := Fin.lt_def.1 h.one_lt; omega
  obtain ⟨tgt, hd⟩ := exists_isEnd (w := w) hn
  have hc := gauge_normal hd h c
  refine ⟨_, dehn_dehnOf h hc, outer_one, c.gaugeAt p, fun x y f g σ t => ?_⟩
  rw [← el_eq_dehnEl h hc t]
  change _ = (c.gaugeAt p x)⁻¹ * (c.gaugeAt p x * c.el x f * (c.gaugeAt p (tgt x f))⁻¹) * _
  rw [hd _ _ _ _ _ ((isTet_iff h x).1 (t.row h).1) ((isTet_iff h y).1 (t.row h).2.1)
    (t.row h).2.2.1]
  group

/-- Crossing a face back gives the inverse element. -/
theorem el_back (h : w.Mixed one p) (c : w.FlatCocycle Γ) {x y : Fin (n + 1) × Fin 4} {f g : Fin 4}
    {σ : Fin 4 → Fin 4} (t : w.Table one p x f y g σ) : c.el y g = (c.el x f)⁻¹ := by
  have hx := (isTet_iff h x).1 (t.row h).1
  have hy := (isTet_iff h y).1 (t.row h).2.1
  obtain ⟨τ, ht, hτ⟩ := (t.row h).2.2.1.symm
  have hinj : Function.Injective σ := Function.LeftInverse.injective hτ
  obtain ⟨e, he, hf⟩ : ∃ e : Sym2 (Fin 4), ¬ e.IsDiag ∧ f ∉ e :=
    ⟨s(f + 1, f + 2), (show ∀ f : Fin 4, ¬ s(f + 1, f + 2).IsDiag ∧ f ∉ s(f + 1, f + 2) by
      decide) f⟩
  have e1 := c.flat _ _ _ _ _ hx hy (t.row h).2.2.1 e he hf
  have hg : g ∉ e.map σ := by
    rw [← t.map_face, Sym2.mem_map]
    rintro ⟨a, ha, hab⟩
    exact hf (hinj hab ▸ ha)
  have hd : ¬ (e.map σ).IsDiag := by
    intro hd; exact he ((Sym2.isDiag_map hinj).1 hd)
  have e2 := c.flat _ _ _ _ _ hy hx ht _ hd hg
  rw [Sym2.map_map, show τ ∘ σ = id from funext hτ, Sym2.map_id, ← e1, mul_assoc] at e2
  exact eq_inv_of_mul_eq_one_right (mul_eq_left.1 e2)

/-! ## Uniqueness -/

/-- **The labelling is determined by the cocycle**, once the choice at `S_1` and the label of the
outer region beside the crossing `1` are fixed. -/
theorem dehn_unique (h : w.Mixed one p) {r r' : RegionLabels n Γ} (hr : w.Dehn r)
    (hr' : w.Dehn r') (ho : r.outer (w.letter one) = 1) (ho' : r'.outer (w.letter one) = 1)
    (hS : underS w r one = underS w r' one)
    (hf : underFirst w r one = underFirst w r' one) :
    r.outer = r'.outer ∧ r.top = r'.top ∧ ∀ i, 0 < i → r.reg i = r'.reg i := by
  have h1 := h.one_val
  have h01 := h.zero_lt_one
  have t1 : r.top (!w.letter one) = r'.top (!w.letter one) := by
    rw [underFirst, underFirst, ho, ho'] at hf
    exact mul_left_cancel hf
  have r1 : r.reg one = r'.reg one := by
    rw [underS, underS, r.above_zero (before_one h1 _), r'.above_zero (before_one h1 _), t1] at hS
    exact inv_injective (mul_right_cancel hS)
  have t2 : r.top (w.letter one) = r'.top (w.letter one) := by
    have a := hr.outer_eq h01
    have b := hr'.outer_eq h01
    rw [r.above_zero (before_one h1 _), r.above_zero (before_one h1 _), ho] at a
    rw [r'.above_zero (before_one h1 _), r'.above_zero (before_one h1 _), ho', ← t1, ← r1] at b
    rw [a, mul_assoc, mul_assoc] at b
    exact mul_right_cancel b
  have top : r.top = r'.top := by
    funext b
    rcases eq_or_ne b (w.letter one) with rfl | hb
    · exact t2
    · rw [Bool.eq_not.2 hb]; exact t1
  have outer : r.outer = r'.outer := by
    funext b
    rcases eq_or_ne b (w.letter one) with rfl | hb
    · rw [ho, ho']
    · rw [Bool.eq_not.2 hb, ← hr.first', ← hr'.first', ho, ho', top]
  have above : ∀ (b : Bool) (i : Fin (n + 1)), (∀ m, 0 < m → m < i → r.reg m = r'.reg m) →
      r.above w b i = r'.above w b i := fun b i hm => by
    rcases w.before_cases b i with ⟨e, -⟩ | ⟨e, e', -⟩
    · rw [r.above_zero e, r'.above_zero e, top]
    · rw [r.above_pos e, r'.above_pos e, hm _ e e']
  refine ⟨outer, top, ?_⟩
  have all : ∀ (d : ℕ) (i : Fin (n + 1)), i.val = d → 0 < i → r.reg i = r'.reg i := by
    intro d
    induction d using Nat.strong_induction_on with
    | _ d ih =>
      intro i hi h0
      have hm : ∀ m, 0 < m → m < i → r.reg m = r'.reg m := fun m a b =>
        ih m.val (by have := Fin.lt_def.1 b; omega) m rfl a
      have a := hr.outer_eq h0
      have b := hr'.outer_eq h0
      rw [above _ i hm, above _ i hm, outer] at a
      exact mul_left_cancel (a.symm.trans b)
  exact fun i h0 => all i.val i rfl h0

/-- A change of choice between two Dehn cocycles that is `1` at `S_1` is `1` all the way down. -/
theorem change_eq_one (h : w.Mixed one p) {r r' : RegionLabels n Γ}
    {δ : Fin (n + 1) × Fin 4 → Γ} (h1 : δ (w.S one) = 1)
    (hδ : ∀ x y f g σ, w.Table one p x f y g σ →
      dehnEl w r one x f = δ x * dehnEl w r' one x f * (δ y)⁻¹) :
    ∀ (d : ℕ) (i : Fin (n + 1)), i.val = d + 2 → i ≤ p →
      δ (w.N i) = 1 ∧ (i < p → δ (w.I i) = 1) := by
  have hv := h.one_val
  -- Along a row with trivial elements the change is constant.
  have triv : ∀ x y f g σ, w.Table one p x f y g σ → dehnEl w r one x f = 1 →
      dehnEl w r' one x f = 1 → δ x = δ y := fun x y f g σ t e e' => by
    have := hδ x y f g σ t
    rw [e, e', mul_one] at this
    exact (mul_inv_eq_one.1 this.symm)
  have hNI : ∀ i, one < i → i < p → δ (w.N i) = δ (w.I i) := fun i a b =>
    triv _ _ _ _ _ (Table.north_inner a b) (dehnEl_N_fa _ _) (dehnEl_N_fa _ _)
  intro d
  induction d with
  | zero =>
    intro j hj hjp
    have hij : one.val + 1 = j.val := by omega
    have hoj : one < j := Fin.lt_def.2 (by omega)
    by_cases hl : w.letter j = w.letter one
    · have e := triv _ _ _ _ _ (Table.middle_SN hij le_rfl hjp hl) (dehnEl_S_middle _ _).1
        (dehnEl_S_middle _ _).1
      rw [h1] at e
      exact ⟨e.symm, fun hj' => (hNI j hoj hj').symm.trans e.symm⟩
    · rcases hjp.eq_or_lt with rfl | hj'
      · have e := triv _ _ _ _ _ (Table.last_inner_S (one := one) hij hl) (dehnEl_N_fa _ _)
          (dehnEl_N_fa _ _)
        exact ⟨e.trans h1, fun hj' => absurd hj' (lt_irrefl _)⟩
      · have e := triv _ _ _ _ _ (Table.middle_SI hij le_rfl hj' hl) (dehnEl_S_middle _ _).1
          (dehnEl_S_middle _ _).1
        rw [h1] at e
        exact ⟨(hNI j hoj hj').trans e.symm, fun _ => e.symm⟩
  | succ d ih =>
    intro j hj hjp
    have hij : (pr j).val + 1 = j.val := by change j.val - 1 + 1 = _; omega
    have hlt : pr j < j := Fin.lt_def.2 (by omega)
    have hoi : one < pr j := Fin.lt_def.2 (by omega)
    have hoj : one < j := hoi.trans hlt
    have q := (ih (pr j) (by omega) (hlt.le.trans hjp)).2 (hlt.trans_le hjp)
    by_cases hl : w.letter j = w.letter (pr j)
    · rcases hjp.eq_or_lt with rfl | hj'
      · have e := triv _ _ _ _ _ (Table.last_inner_I (one := one) hij hl) (dehnEl_N_fa _ _)
          (dehnEl_N_fa _ _)
        exact ⟨e.trans q, fun hj' => absurd hj' (lt_irrefl _)⟩
      · have e := triv _ _ _ _ _ (Table.middle_II hij hoi hj' hl) (dehnEl_I _ _ _)
          (dehnEl_I _ _ _)
        rw [q] at e
        exact ⟨(hNI j hoj hj').trans e.symm, fun _ => e.symm⟩
    · have e := triv _ _ _ _ _ (Table.middle_IN hij hoi hjp hl) (dehnEl_I _ _ _) (dehnEl_I _ _ _)
      rw [q] at e
      exact ⟨e.symm, fun hj' => (hNI j hoj hj').symm.trans e.symm⟩

/-- `c` is the cocycle of the labelling `r`, up to a choice in each tetrahedron that is `1` at the
base `S_1`. -/
def ComesFrom (c : w.FlatCocycle Γ) (one p : Fin (n + 1)) (r : RegionLabels n Γ) : Prop :=
  w.Dehn r ∧ r.outer (w.letter one) = 1 ∧ ∃ γ : Fin (n + 1) × Fin 4 → Γ, γ (w.S one) = 1 ∧
    ∀ x y f g σ, w.Table one p x f y g σ → c.el x f = (γ x)⁻¹ * dehnEl w r one x f * γ y

/-- Conjugation of the labels. -/
def conj (g : Γ) (r : RegionLabels n Γ) : RegionLabels n Γ where
  outer b := g⁻¹ * r.outer b * g
  top b := g⁻¹ * r.top b * g
  reg i := g⁻¹ * r.reg i * g

theorem above_conj (g : Γ) (r : RegionLabels n Γ) (b : Bool) (i : Fin (n + 1)) :
    (conj g r).above w b i = g⁻¹ * r.above w b i * g := by
  unfold RegionLabels.above; split_ifs <;> rfl

theorem dehn_conj (g : Γ) {r : RegionLabels n Γ} (hr : w.Dehn r) : w.Dehn (conj g r) := by
  have key : ∀ a b d e : Γ, a⁻¹ * b * (d⁻¹ * e) = 1 →
      (g⁻¹ * a * g)⁻¹ * (g⁻¹ * b * g) * ((g⁻¹ * d * g)⁻¹ * (g⁻¹ * e * g)) = 1 := by
    intro a b d e he
    calc _ = g⁻¹ * (a⁻¹ * b * (d⁻¹ * e)) * g := by group
      _ = 1 := by rw [he]; group
  refine ⟨key _ _ _ _ hr.first, fun i hi => ?_, ?_⟩
  · rw [above_conj, above_conj]; exact key _ _ _ _ (hr.cross i hi)
  · exact congrArg (fun a => g⁻¹ * a * g) hr.closed

theorem dehnEl_conj (g : Γ) (r : RegionLabels n Γ) (x : Fin (n + 1) × Fin 4) (f : Fin 4) :
    dehnEl w (conj g r) one x f = g⁻¹ * dehnEl w r one x f * g := by
  have key : ∀ a b : Γ, (g⁻¹ * a * g)⁻¹ * (g⁻¹ * b * g) = g⁻¹ * (a⁻¹ * b) * g := by
    intro a b; group
  have k1 : (1 : Γ) = g⁻¹ * 1 * g := by group
  unfold dehnEl underN underS underFirst
  rw [above_conj, above_conj]
  split_ifs
  · exact key _ _
  · exact k1
  · exact key _ _
  · exact key _ _
  · exact k1
  · exact k1

/-- **Classification.** Every flat cocycle on the collapsed triangulation comes from a labelling of
the regions with Dehn's relations, and the labelling is unique. In other words, for every group `Γ`
the homomorphisms to `Γ` from the fundamental group of the glued tetrahedra, based at `S_1`, are the
homomorphisms to `Γ` from the knot group in Dehn's presentation. -/
theorem existsUnique_dehn [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) (c : w.FlatCocycle Γ) :
    (∃ r, c.ComesFrom one p r) ∧ ∀ r r', c.ComesFrom one p r → c.ComesFrom one p r' →
      r.outer = r'.outer ∧ r.top = r'.top ∧ ∀ i, 0 < i → r.reg i = r'.reg i := by
  constructor
  · obtain ⟨r, hr, ho, γ, hγ⟩ := exists_dehn h c
    refine ⟨conj (γ (w.S one)) r, dehn_conj _ hr, ?_, fun x => (γ (w.S one))⁻¹ * γ x,
      inv_mul_cancel _, fun x y f g σ t => ?_⟩
    · change _⁻¹ * r.outer _ * _ = 1
      rw [ho]; group
    · rw [hγ x y f g σ t, dehnEl_conj]; group
  · rintro r r' ⟨hr, ho, γ, h1, hγ⟩ ⟨hr', ho', γ', h1', hγ'⟩
    have hδ : ∀ x y f g σ, w.Table one p x f y g σ → dehnEl w r one x f =
        γ x * (γ' x)⁻¹ * dehnEl w r' one x f * (γ y * (γ' y)⁻¹)⁻¹ := fun x y f g σ t => by
      have a := hγ x y f g σ t
      rw [hγ' x y f g σ t] at a
      calc dehnEl w r one x f = γ x * ((γ x)⁻¹ * dehnEl w r one x f * γ y) * (γ y)⁻¹ := by group
        _ = _ := by rw [← a]; group
    have hS : γ (w.S one) * (γ' (w.S one))⁻¹ = 1 := by rw [h1, h1']; group
    have all : ∀ (d : ℕ) (i : Fin (n + 1)), i.val = d + 2 → i ≤ p →
        γ (w.N i) * (γ' (w.N i))⁻¹ = 1 ∧ (i < p → γ (w.I i) * (γ' (w.I i))⁻¹ = 1) :=
      change_eq_one (δ := fun x => γ x * (γ' x)⁻¹) h hS hδ
    have hv := h.one_val
    have hlt := Fin.lt_def.1 h.one_lt
    have hp := p.isLt
    refine dehn_unique h hr hr' ho ho' ?_ ?_
    · have hij : one.val + 1 = (⟨one.val + 1, by omega⟩ : Fin (n + 1)).val := rfl
      have hjp : (⟨one.val + 1, by omega⟩ : Fin (n + 1)) ≤ p := Fin.le_def.2 hlt
      have q := all 0 ⟨one.val + 1, by omega⟩ (by change one.val + 1 = _; omega) hjp
      generalize (⟨one.val + 1, by omega⟩ : Fin (n + 1)) = j at hij hjp q
      rw [← dehnEl_S_fb (one := one), ← dehnEl_S_fb (one := one)]
      by_cases hl : w.letter j = w.letter one
      · have hj' := hjp.lt_of_ne (by
          rintro rfl
          obtain ⟨i, a, b, e⟩ := h.exists_ne
          have : i = j := Fin.ext (by
            have := Fin.lt_def.1 a; have := Fin.le_def.1 b; omega)
          exact e (this ▸ hl))
        have e := hδ _ _ _ _ _ (Table.first_inner_I hij hl)
        rw [hS, q.2 hj'] at e
        rw [e]; group
      · have e := hδ _ _ _ _ _ (Table.first_inner_N hij hl)
        rw [hS, q.1] at e
        rw [e]; group
    · have hne : (Finset.univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).Nonempty := by
        obtain ⟨m, a, -, b⟩ := h.exists_ne
        exact ⟨m, Finset.mem_filter.2 ⟨Finset.mem_univ _, a, b⟩⟩
      obtain ⟨-, a, b⟩ := Finset.mem_filter.1 (Finset.min'_mem _ hne)
      have hmin : ∀ m, one < m → w.letter m ≠ w.letter one →
          (Finset.univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).min' hne ≤ m :=
        fun m d e => Finset.min'_le _ m (Finset.mem_filter.2 ⟨Finset.mem_univ _, d, e⟩)
      generalize (Finset.univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).min' hne = t
        at a b hmin
      have htp : t ≤ p := by
        obtain ⟨m, d, e, f⟩ := h.exists_ne
        exact (hmin m d f).trans e
      have q := (all (t.val - 2) t (by have := Fin.lt_def.1 a; omega) htp).1
      have e := hδ _ _ _ _ _ (Table.first_outer a b hmin)
      rw [hS, q] at e
      rw [← dehnEl_S_first, ← dehnEl_S_first, e]; group

end FlatCocycle

end Word

end QOU.Core.OctahedralGluing
