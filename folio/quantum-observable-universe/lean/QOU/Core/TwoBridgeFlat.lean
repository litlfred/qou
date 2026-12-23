import QOU.Core.TwoBridgeDehn

/-!
# QOU.Core.TwoBridgeFlat — flat cocycles on the collapsed 2-bridge triangulation

A homomorphism from the fundamental group of the glued space of a triangulation without its
vertices to a group `Γ` is given, up to a choice in each tetrahedron, by an element of `Γ` for each
face pairing such that the product round each edge is `1`. We record the last condition by
**potentials** (`Word.FlatCocycle`): an element `pot x e` for each edge `e` of each tetrahedron `x`,
multiplied by the element of a face whenever that face is crossed. Then every closed walk round an
edge has product `1` (`Word.FlatCocycle.edge_walk`), and conversely potentials exist if these products are `1`
(`Word.FlatCocycle.exists_of_edge_walk`).

`Word.exists_flatCocycle`: every labelling of the regions of the diagram that satisfies Dehn's
relations of the knot group gives a flat cocycle on the collapsed triangulation of the word, with
the elements `Word.dehnEl` on the table of face pairings. Any group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {w : Word n} {Γ : Type*} [Group Γ] {one p : Fin (n + 1)}

/-- **A flat cocycle** on the collapsed triangulation. -/
structure FlatCocycle (w : Word n) (Γ : Type*) [Group Γ] where
  /-- The element of a face of a tetrahedron, for crossing it from this side. -/
  el : Fin (n + 1) × Fin 4 → Fin 4 → Γ
  /-- The potential of an edge of a tetrahedron. -/
  pot : Fin (n + 1) × Fin 4 → Sym2 (Fin 4) → Γ
  /-- Crossing a face multiplies the potentials of its edges by its element. -/
  flat : ∀ (x y : Fin (n + 1) × Fin 4) (f g : Fin 4) (σ : Fin 4 → Fin 4), ¬ w.Removed x →
    ¬ w.Removed y → w.diagram.Through cut (x, f) (y, g) σ → ∀ e : Sym2 (Fin 4), ¬ e.IsDiag →
      f ∉ e → pot x e * el x f = pot y (e.map σ)

/-- A walk round an edge, with the product of the elements of the faces it crosses. -/
inductive EdgeWalk (w : Word n) (el : Fin (n + 1) × Fin 4 → Fin 4 → Γ) (e : TetEdge n) :
    TetEdge n → Γ → Prop
  | refl : EdgeWalk w el e e 1
  | step {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4} {e' : Sym2 (Fin 4)} {m : Γ}
      (h : EdgeWalk w el e (x, e') m) (hx : ¬ w.Removed x) (hy : ¬ w.Removed y)
      (ht : w.diagram.Through cut (x, f) (y, g) σ) (he : ¬ e'.IsDiag) (hf : f ∉ e') :
      EdgeWalk w el e (y, e'.map σ) (m * el x f)

namespace EdgeWalk

variable {el : Fin (n + 1) × Fin 4 → Fin 4 → Γ}

theorem trans {e e' e'' : TetEdge n} {m m' : Γ} (h : w.EdgeWalk el e e' m)
    (h' : w.EdgeWalk el e' e'' m') : w.EdgeWalk el e e'' (m * m') := by
  induction h' with
  | refl => rw [mul_one]; exact h
  | step _ hx hy ht he hf ih => rw [← mul_assoc]; exact ih.step hx hy ht he hf

/-- Walks can be walked back, if crossing a face back gives the inverse element. -/
theorem symm (hback : ∀ (x y : Fin (n + 1) × Fin 4) (f g : Fin 4) (σ : Fin 4 → Fin 4),
      ¬ w.Removed x → ¬ w.Removed y → w.diagram.Through cut (x, f) (y, g) σ →
        σ f = g ∧ el y g = (el x f)⁻¹)
    {e e' : TetEdge n} {m : Γ} (h : w.EdgeWalk el e e' m) : w.EdgeWalk el e' e m⁻¹ := by
  induction h with
  | refl => rw [inv_one]; exact .refl
  | @step x y f g σ e' m _ hx hy ht he hf ih =>
    obtain ⟨τ, h1, h2⟩ := ht.symm
    obtain ⟨h3, h4⟩ := hback x y f g σ hx hy ht
    have hinj : Function.Injective σ := Function.LeftInverse.injective h2
    have hd : ¬ (e'.map σ).IsDiag := fun hd => he ((Sym2.isDiag_map hinj).1 hd)
    have hg : g ∉ e'.map σ := by
      rw [← h3, Sym2.mem_map]
      rintro ⟨a, ha, hab⟩
      exact hf (hinj hab ▸ ha)
    have s := (EdgeWalk.refl (w := w) (el := el) (e := (y, e'.map σ))).step hy hx h1 hd hg
    rw [Sym2.map_map, show τ ∘ σ = id from funext h2, Sym2.map_id, one_mul, h4] at s
    rw [mul_inv_rev]
    exact s.trans ih

end EdgeWalk

namespace FlatCocycle

/-- The product along a walk is the quotient of the potentials. -/
theorem walk_eq {c : w.FlatCocycle Γ} {e e' : TetEdge n} {m : Γ} (h : w.EdgeWalk c.el e e' m) :
    c.pot e.1 e.2 * m = c.pot e'.1 e'.2 := by
  induction h with
  | refl => exact mul_one _
  | step h hx hy ht he hf ih => rw [← mul_assoc, ih]; exact c.flat _ _ _ _ _ hx hy ht _ he hf

/-- **The product round each edge is `1`.** -/
theorem edge_walk {c : w.FlatCocycle Γ} {e : TetEdge n} {m : Γ} (h : w.EdgeWalk c.el e e m) :
    m = 1 :=
  mul_eq_left.1 (walk_eq h)

/-- **Potentials exist** as soon as crossing a face back gives the inverse element and the product round
each edge is `1`. So a flat cocycle is the same as elements of the faces with these two properties. -/
theorem exists_of_edge_walk (el : Fin (n + 1) × Fin 4 → Fin 4 → Γ)
    (hback : ∀ (x y : Fin (n + 1) × Fin 4) (f g : Fin 4) (σ : Fin 4 → Fin 4),
      ¬ w.Removed x → ¬ w.Removed y → w.diagram.Through cut (x, f) (y, g) σ →
        σ f = g ∧ el y g = (el x f)⁻¹)
    (hedge : ∀ e m, w.EdgeWalk el e e m → m = 1) : ∃ c : w.FlatCocycle Γ, c.el = el := by
  let R : Setoid (TetEdge n) := ⟨fun e e' => ∃ m, w.EdgeWalk el e e' m, fun _ => ⟨1, .refl⟩,
    fun ⟨m, h⟩ => ⟨m⁻¹, h.symm hback⟩, fun ⟨m, h⟩ ⟨m', h'⟩ => ⟨m * m', h.trans h'⟩⟩
  have hrep : ∀ e : TetEdge n, ∃ m, w.EdgeWalk el (Quotient.out (Quotient.mk R e)) e m := fun e =>
    Quotient.exact (Quotient.out_eq (Quotient.mk R e))
  choose pot hpot using hrep
  refine ⟨⟨el, fun x e => pot (x, e), fun x y f g σ hx hy ht e he hf => ?_⟩, rfl⟩
  have s1 := (hpot (x, e)).step hx hy ht he hf
  have hq : Quotient.mk R (y, e.map σ) = Quotient.mk R (x, e) :=
    Quotient.sound (R.symm ⟨_, EdgeWalk.refl.step hx hy ht he hf⟩)
  have s2 := hpot (y, e.map σ)
  rw [hq] at s2
  have := hedge _ _ (s1.trans (s2.symm hback))
  exact mul_inv_eq_one.1 this

end FlatCocycle

/-- The element of a face in the table of face pairings, given by the labels of the regions: `1`
where the path passes over the strand. -/
def dehnEl (w : Word n) (r : RegionLabels n Γ) (one : Fin (n + 1)) (x : Fin (n + 1) × Fin 4)
    (f : Fin 4) : Γ :=
  if x.2 = north (w.letter x.1) then if f = fb (w.letter x.1) then underN w r x.1 else 1
  else if x.2 = south (w.letter x.1) then
    if f = fb (w.letter x.1) then underS w r x.1
    else if x.1 = one ∧ f = fa (w.letter x.1) then underFirst w r one else 1
  else 1

section DehnEl

variable (r : RegionLabels n Γ)

theorem dehnEl_N_fb (i : Fin (n + 1)) : dehnEl w r one (w.N i) (fb (w.letter i)) = underN w r i := by
  rw [dehnEl, if_pos (show (w.N i).2 = north (w.letter (w.N i).1) from rfl)]
  exact if_pos rfl

theorem dehnEl_N_fa (i : Fin (n + 1)) : dehnEl w r one (w.N i) (fa (w.letter i)) = 1 := by
  have h : ∀ b, fa b ≠ fb b := by decide
  rw [dehnEl, if_pos (show (w.N i).2 = north (w.letter (w.N i).1) from rfl)]
  exact if_neg (h _)

theorem dehnEl_S (i : Fin (n + 1)) (f : Fin 4) : dehnEl w r one (w.S i) f =
    if f = fb (w.letter i) then underS w r i
    else if i = one ∧ f = fa (w.letter i) then underFirst w r one else 1 := by
  have h : ∀ b, south b ≠ north b := by decide
  rw [dehnEl, if_neg (show ¬ (w.S i).2 = north (w.letter (w.S i).1) from h _)]
  exact if_pos rfl

theorem dehnEl_S_fb (i : Fin (n + 1)) : dehnEl w r one (w.S i) (fb (w.letter i)) = underS w r i := by
  rw [dehnEl_S, if_pos rfl]

theorem dehnEl_S_first : dehnEl w r one (w.S one) (fa (w.letter one)) = underFirst w r one := by
  have h : ∀ b, fa b ≠ fb b := by decide
  rw [dehnEl_S, if_neg (h _), if_pos ⟨rfl, rfl⟩]

theorem dehnEl_S_middle (i : Fin (n + 1)) :
    dehnEl w r one (w.S i) 0 = 1 ∧ dehnEl w r one (w.S i) 1 = 1 := by
  have h : ∀ b, 0 ≠ fa b ∧ 0 ≠ fb b ∧ 1 ≠ fa b ∧ 1 ≠ fb b := by decide
  constructor
  · rw [dehnEl_S, if_neg (h _).2.1, if_neg fun e => (h _).1 e.2]
  · rw [dehnEl_S, if_neg (h _).2.2.2, if_neg fun e => (h _).2.2.1 e.2]

theorem dehnEl_I (i : Fin (n + 1)) (f : Fin 4) : dehnEl w r one (w.I i) f = 1 := by
  have h : ∀ b, inner b ≠ north b ∧ inner b ≠ south b := by decide
  rw [dehnEl, if_neg (show ¬ (w.I i).2 = north (w.letter (w.I i).1) from (h _).1),
    if_neg (show ¬ (w.I i).2 = south (w.letter (w.I i).1) from (h _).2)]

end DehnEl

/-- The potentials at a corner. -/
def dehnPot (w : Word n) (r : RegionLabels n Γ) (one p : Fin (n + 1)) (x : Fin (n + 1) × Fin 4) :
    Fin 4 → Fin 4 → Γ :=
  if x.2 = north (w.letter x.1) then potN w r one p (pr x.1) x.1
  else if x.2 = south (w.letter x.1) then potS w r one p x.1 (su x.1)
  else potI w r one p (pr x.1) x.1 (su x.1)

theorem dehnPot_N (r : RegionLabels n Γ) (i : Fin (n + 1)) :
    dehnPot w r one p (w.N i) = potN w r one p (pr i) i := if_pos rfl

theorem dehnPot_S (r : RegionLabels n Γ) (i : Fin (n + 1)) :
    dehnPot w r one p (w.S i) = potS w r one p i (su i) := by
  have h : ∀ b, south b ≠ north b := by decide
  rw [dehnPot, if_neg (show ¬ (w.S i).2 = north (w.letter (w.S i).1) from h _)]
  exact if_pos rfl

theorem dehnPot_I (r : RegionLabels n Γ) (i : Fin (n + 1)) :
    dehnPot w r one p (w.I i) = potI w r one p (pr i) i (su i) := by
  have h : ∀ b, inner b ≠ north b ∧ inner b ≠ south b := by decide
  rw [dehnPot, if_neg (show ¬ (w.I i).2 = north (w.letter (w.I i).1) from (h _).1),
    if_neg (show ¬ (w.I i).2 = south (w.letter (w.I i).1) from (h _).2)]
  rfl

theorem dehnPot_symm (r : RegionLabels n Γ) (x : Fin (n + 1) × Fin 4) (u v : Fin 4) :
    dehnPot w r one p x u v = dehnPot w r one p x v u := by
  unfold dehnPot potN potS potI
  split_ifs <;> exact sixEdges_symm _ _ _ _ _ _ _ _ _

/-- **Every face pairing of the table is compatible with the potentials.** -/
theorem Table.flat (h : w.Mixed one p) {r : RegionLabels n Γ} (hr : w.Dehn r)
    {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4} (t : w.Table one p x f y g σ) :
    Flat (dehnPot w r one p x) (dehnPot w r one p y) f σ (dehnEl w r one x f) := by
  have h01 : (0 : Fin (n + 1)) < one := h.zero_lt_one
  cases t with
  | north_inner a b =>
    rw [dehnPot_N, dehnPot_I, dehnEl_N_fa]
    exact (pot_round hr (h01.trans a) a.ne' b.ne).1
  | south_inner a b =>
    rw [dehnPot_S, dehnPot_I, dehnEl_S_fb]
    exact (pot_round hr (h01.trans a) a.ne' b.ne).2.1
  | north_south a b =>
    rw [dehnPot_N, dehnPot_S, dehnEl_N_fb]
    exact (pot_round hr (h01.trans a) a.ne' b.ne).2.2
  | middle_SN a b c d =>
    rw [dehnPot_S, dehnPot_N, su_of a, pr_of a, (dehnEl_S_middle r _).1]
    exact ((pot_middle a (h01.trans_le b) 0 0).1 d).1
  | middle_SI a b c d =>
    rw [dehnPot_S, dehnPot_I, su_of a, pr_of a, (dehnEl_S_middle r _).1]
    exact ((pot_middle a (h01.trans_le b) 0 _).2 d).1
  | middle_II a b c d =>
    rw [dehnPot_I, dehnPot_I, su_of a, pr_of a, dehnEl_I]
    exact ((pot_middle a (h01.trans b) _ _).1 d).2
  | middle_IN a b c d =>
    rw [dehnPot_I, dehnPot_N, su_of a, pr_of a, dehnEl_I]
    exact ((pot_middle a (h01.trans b) _ 0).2 d).2
  | outer a b c =>
    rw [dehnPot_S, dehnPot_N, (dehnEl_S_middle r _).2]
    exact pot_down a (h01.trans_le b) _ _
  | first_inner_I a b =>
    rw [dehnPot_S, dehnPot_I, su_of a, pr_of a, dehnEl_S_fb]
    exact (pot_first_inner h.one_val a _).1 b
  | first_inner_N a b =>
    rw [dehnPot_S, dehnPot_N, su_of a, pr_of a, dehnEl_S_fb]
    exact (pot_first_inner h.one_val a 0).2 b
  | last_inner_I a b =>
    rw [dehnPot_N, dehnPot_I, su_of a, pr_of a, dehnEl_N_fa]
    exact (pot_last_inner h.turn_pos a _).1 b
  | last_inner_S a b =>
    rw [dehnPot_N, dehnPot_S, su_of a, pr_of a, dehnEl_N_fa]
    exact (pot_last_inner h.turn_pos a 0).2 b
  | @first_outer t a b c =>
    rw [dehnPot_S, dehnPot_N, dehnEl_S_first]
    refine pot_first_outer hr h.one_val b (w.before_eq_zero fun m h2 h3 h4 => ?_) _ _
    have h5 : m ≠ one := by rintro rfl; exact b h4.symm
    have h6 : one < m := Fin.lt_def.2 (by
      have := Fin.lt_def.1 h2
      have h7 : m.val ≠ one.val := fun h => h5 (Fin.ext h)
      have := h.one_val
      rw [Fin.val_zero] at *; omega)
    exact absurd (c m h6 (by rw [h4]; exact b)) (not_le.2 h3)
  | last_outer =>
    rw [dehnPot_N, dehnPot_S, dehnEl_N_fb]
    exact pot_last_outer hr h.p_val h.turn_pos _ _

/-- **Dehn labellings give flat cocycles**: a labelling of the regions of the diagram that satisfies
Dehn's relations of the knot group gives a flat cocycle on the collapsed triangulation. -/
theorem exists_flatCocycle [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) {r : RegionLabels n Γ} (hr : w.Dehn r) :
    ∃ c : w.FlatCocycle Γ, ∀ x y f g σ, w.Table one p x f y g σ → c.el x f = dehnEl w r one x f := by
  have hn : 2 ≤ n := by
    have := h.p_val; have := h.one_val; have := Fin.lt_def.1 h.one_lt; omega
  -- Each face has one element, for the one kept face at the end of its path.
  have key : ∀ x f, ∃ m : Γ, (¬ w.Removed x → ∀ y g σ, ¬ w.Removed y →
      w.diagram.Through cut (x, f) (y, g) σ →
        Flat (dehnPot w r one p x) (dehnPot w r one p y) f σ m) ∧
      ∀ y g σ, w.Table one p x f y g σ → m = dehnEl w r one x f := by
    intro x f
    by_cases hx : w.Removed x
    · exact ⟨dehnEl w r one x f, fun hx' => absurd hx hx', fun _ _ _ _ => rfl⟩
    have huniq : ∀ {y y' : Fin (n + 1) × Fin 4} {g g' : Fin 4} {σ σ' : Fin 4 → Fin 4}, ¬ w.Removed y → ¬ w.Removed y' →
        w.diagram.Through cut (x, f) (y, g) σ → w.diagram.Through cut (x, f) (y', g') σ' →
        y = y' ∧ g = g' ∧ σ = σ' := by
      intro y y' g g' σ σ' h1 h2 h3 h4
      obtain ⟨h5, h6⟩ := Through.unique (p := (x, f)) (q := (y, g)) (q' := (y', g'))
        (w.collapsible hn) hx h1 h2 h3 h4
      exact ⟨congrArg Prod.fst h5, congrArg Prod.snd h5, h6⟩
    rcases exists_table h ((isTet_iff h x).2 hx) f with ⟨y, g, σ, t⟩ | ⟨y, g, σ, t⟩
    · refine ⟨dehnEl w r one x f, fun _ y' g' σ' hy' ht' => ?_, fun _ _ _ _ => rfl⟩
      obtain ⟨rfl, rfl, rfl⟩ := huniq ((isTet_iff h _).1 (t.row h).2.1) hy' (t.row h).2.2.1 ht'
      exact t.flat h hr
    · obtain ⟨τ, hτ1, hτ2⟩ := (t.row h).2.2.1.symm
      have hy := (isTet_iff h _).1 (t.row h).1
      have hinj : Function.Injective σ := Function.LeftInverse.injective hτ2
      have hsurj : Function.Surjective σ := Finite.injective_iff_surjective.1 hinj
      have hfl : Flat (dehnPot w r one p x) (dehnPot w r one p y) f τ (dehnEl w r one y g)⁻¹ := by
        intro u v huv hu hv
        obtain ⟨u', rfl⟩ := hsurj u
        obtain ⟨v', rfl⟩ := hsurj v
        have := t.flat h hr u' v' (fun e => huv (by rw [e]))
          (fun e => hu (by rw [e, t.map_face])) (fun e => hv (by rw [e, t.map_face]))
        dsimp only at this ⊢
        rw [hτ2, hτ2, ← this, mul_inv_cancel_right]
      by_cases hd : ∃ y' g' σ', w.Table one p x f y' g' σ'
      · obtain ⟨y', g', σ', t'⟩ := hd
        refine ⟨dehnEl w r one x f, fun _ y'' g'' σ'' hy'' ht'' => ?_, fun _ _ _ _ => rfl⟩
        obtain ⟨rfl, rfl, rfl⟩ :=
          huniq ((isTet_iff h _).1 (t'.row h).2.1) hy'' (t'.row h).2.2.1 ht''
        exact t'.flat h hr
      · refine ⟨(dehnEl w r one y g)⁻¹, fun _ y' g' σ' hy' ht' => ?_,
          fun y' g' σ' t' => absurd ⟨y', g', σ', t'⟩ hd⟩
        obtain ⟨rfl, rfl, rfl⟩ := huniq hy hy' hτ1 ht'
        exact hfl
  choose el hel1 hel2 using key
  refine ⟨⟨el, fun x => Sym2.lift ⟨dehnPot w r one p x, dehnPot_symm r x⟩, ?_⟩, fun x y f g σ t =>
    hel2 x f y g σ t⟩
  intro x y f g σ hx hy ht e
  induction e using Sym2.ind with
  | _ u v =>
    intro he hf
    rw [Sym2.mem_iff, not_or] at hf
    exact hel1 x f hx y g σ hy ht u v (fun e => he (Sym2.mk_isDiag_iff.2 e))
      (Ne.symm hf.1) (Ne.symm hf.2)

end Word

end QOU.Core.OctahedralGluing
