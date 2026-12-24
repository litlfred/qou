import QOU.Core.TetrahedraPotential
import QOU.Core.TwoBridgeKnotGroup

/-!
# QOU.Core.TwoBridgeSpaceGlue — the collapsed triangulation as a gluing of simplices

`Word.tetGlue w` is the collapsed triangulation of a 2-bridge word, as a gluing in the sense of
`QOU.Core.SimplexGluing`: its simplices are the tetrahedra that are kept, and two faces are glued when a
path through crushed tetrahedra leads from one to the other. Every flat cocycle on it has potentials on
the edges and triangles (`Word.exists_isPotential_tetGlue`), so it gives a covering space of the glued
space, and conversely (`Word.exists_flat_of_isPotential`). The triangulation is connected
(`Word.eqvGen_linked`). Any group.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing QOU.Core.SimplexGluing Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {Γ : Type*} [Group Γ]

/-- The two faces of a face pairing in the table have different numbers. -/
theorem Table.face_ne {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4}
    (t : w.Table one p x f y g σ) : f ≠ g := by
  have s1 : ∀ b, fa b ≠ fb b := by decide
  have s2 : ∀ b, fb b ≠ 1 := by decide
  have s3 : ∀ b, fa b ≠ 0 := by decide
  cases t <;> first | exact s1 _ | exact (s1 _).symm | exact s2 _ | exact s3 _ | decide

/-- **The collapsed triangulation** as a gluing of simplices. -/
def tetGlue (w : Word n) : Glue {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x} (Fin 4) :=
  fun x f y σ => w.diagram.Through cut (x.1, f) (y.1, σ f) σ

variable [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]

/-- Every glued pair of faces is in the table, in one direction or the other. -/
theorem table_of_through (h : w.Mixed one p) {x y : Fin (n + 1) × Fin 4} {f g : Fin 4}
    {σ : Fin 4 → Fin 4} (hx : ¬ w.Removed x) (hy : ¬ w.Removed y)
    (ht : w.diagram.Through cut (x, f) (y, g) σ) :
    w.Table one p x f y g σ ∨ ∃ τ, w.Table one p y g x f τ ∧ ∀ m, σ (τ m) = m := by
  have hn : 2 ≤ n := by
    have := h.p_val; have := h.one_val; have := Fin.lt_def.1 h.one_lt; omega
  rcases exists_table h ((isTet_iff h x).2 hx) f with ⟨y', g', σ', t⟩ | ⟨y', g', σ', t⟩
  · obtain ⟨e1, rfl⟩ := Through.unique (p := (x, f)) (q := (y, g)) (q' := (y', g'))
      (w.collapsible hn) hx hy ((isTet_iff h y').1 (t.row h).2.1) ht (t.row h).2.2.1
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e1
    exact .inl t
  · obtain ⟨τ, h1, h2⟩ := (t.row h).2.2.1.symm
    obtain ⟨e1, rfl⟩ := Through.unique (p := (x, f)) (q := (y, g)) (q' := (y', g'))
      (w.collapsible hn) hx hy ((isTet_iff h y').1 (t.row h).1) ht h1
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e1
    exact .inr ⟨σ', t, h2⟩

/-- **A flat cocycle has potentials on the edges and triangles.** -/
theorem exists_isPotential_tetGlue (h : w.Mixed one p) (c : w.FlatCocycle Γ) :
    ∃ pot, Glue.IsPotential w.tetGlue 2 (fun x f => c.el x.1 f) pot := by
  have hn : 2 ≤ n := by
    have := h.p_val; have := h.one_val; have := Fin.lt_def.1 h.one_lt; omega
  refine Glue.exists_isPotential (fun x e => c.pot x.1 e) ?_ ?_ ?_ ?_
  · exact fun x f y σ ht e he hf => c.flat _ _ _ _ _ x.2 y.2 ht e he hf
  · intro x f y σ ht
    constructor
    · obtain ⟨τ, h1, h2⟩ := Through.symm ht
      have h3 : ⇑σ⁻¹ = τ := funext fun m => by
        have := h2 (σ.symm m)
        rw [σ.apply_symm_apply] at this
        exact this.symm
      refine ⟨σ⁻¹, ?_, σ.symm_apply_apply f⟩
      change w.diagram.Through cut (y.1, σ f) (x.1, σ.symm (σ f)) ⇑σ⁻¹
      rw [h3, σ.symm_apply_apply]
      exact h1
    · rcases table_of_through h x.2 y.2 ht with t | ⟨τ, t, -⟩
      · exact FlatCocycle.el_back h c t
      · rw [FlatCocycle.el_back h c t, inv_inv]
  · intro x f y y' σ τ h1 h2
    obtain ⟨e1, e2⟩ := Through.unique (p := (x.1, f)) (q := (y.1, σ f)) (q' := (y'.1, τ f))
      (w.collapsible hn) x.2 y.2 y'.2 h1 h2
    exact ⟨Subtype.ext (congrArg Prod.fst e1), Equiv.coe_fn_injective e2⟩
  · intro x f y σ ht e
    have e2 : σ f = f := congrArg Prod.snd e
    rcases table_of_through h x.2 y.2 ht with t | ⟨τ, t, -⟩
    · exact t.face_ne e2.symm
    · exact t.face_ne e2

/-! ### The triangulation is connected, and flat cocycles on it -/

/-- Two tetrahedra with a common glued face. -/
def Linked (w : Word n) (x y : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}) : Prop :=
  ∃ k σ, w.tetGlue x k y σ

omit [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] in
theorem linked_of_table (h : w.Mixed one p) {x y : Fin (n + 1) × Fin 4} {f g : Fin 4}
    {σ : Fin 4 → Fin 4} (t : w.Table one p x f y g σ) :
    w.Linked ⟨x, (isTet_iff h x).1 (t.row h).1⟩ ⟨y, (isTet_iff h y).1 (t.row h).2.1⟩ := by
  obtain ⟨τ, -, hτ⟩ := (t.row h).2.2.1.symm
  have hb : Function.Bijective σ :=
    Finite.injective_iff_bijective.1 (Function.LeftInverse.injective hτ)
  refine ⟨f, Equiv.ofBijective σ hb, ?_⟩
  change w.diagram.Through cut (x, f) (y, σ f) σ
  rw [t.map_face]
  exact (t.row h).2.2.1

omit [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] in
/-- **The triangulation is connected.** -/
theorem eqvGen_linked (h : w.Mixed one p) (h1 : ¬ w.Removed (w.S one))
    (x : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}) :
    Relation.EqvGen w.Linked ⟨w.S one, h1⟩ x := by
  -- The statement for a corner, whatever the proof that it is kept.
  let P : Fin (n + 1) × Fin 4 → Prop := fun y =>
    ∀ hy : ¬ w.Removed y, Relation.EqvGen w.Linked ⟨w.S one, h1⟩ ⟨y, hy⟩
  have fwd : ∀ {x y f g σ}, w.Table one p x f y g σ → P x → P y := fun t hx _ =>
    (hx ((isTet_iff h _).1 (t.row h).1)).trans _ _ _ (.rel _ _ (linked_of_table h t))
  have bwd : ∀ {x y f g σ}, w.Table one p x f y g σ → P y → P x := fun t hy _ =>
    (hy ((isTet_iff h _).1 (t.row h).2.1)).trans _ _ _ (.symm _ _ (.rel _ _ (linked_of_table h t)))
  have hone : P (w.S one) := fun _ => .refl _
  have h1v := h.one_val
  have hpv := h.p_val
  -- All three corners of the crossings strictly between, by induction.
  have mid : ∀ m : ℕ, ∀ i : Fin (n + 1), i.val = m → one < i → i < p →
      P (w.N i) ∧ P (w.S i) ∧ P (w.I i) := by
    intro m
    induction m with
    | zero => intro i hi h2 _; have := Fin.lt_def.1 h2; omega
    | succ m ih =>
      intro i hi h2 h3
      have h2' := Fin.lt_def.1 h2
      have h3' := Fin.lt_def.1 h3
      let j : Fin (n + 1) := ⟨m, by omega⟩
      have hj : j.val + 1 = i.val := hi.symm
      have hSj : P (w.S j) ∧ one ≤ j := by
        by_cases e : j = one
        · rw [e]; exact ⟨hone, le_rfl⟩
        · have hlt : one < j := lt_of_le_of_ne (Fin.le_def.2 (by omega)) (Ne.symm e)
          exact ⟨(ih j rfl hlt (Fin.lt_def.2 (by omega))).2.1, hlt.le⟩
      have hor : P (w.N i) ∨ P (w.I i) := by
        by_cases e : w.letter i = w.letter j
        · exact .inl (fwd (.middle_SN hj hSj.2 h3.le e) hSj.1)
        · exact .inr (fwd (.middle_SI hj hSj.2 h3 e) hSj.1)
      have hN : P (w.N i) := hor.elim id fun hI => bwd (.north_inner h2 h3) hI
      exact ⟨hN, fwd (.north_south h2 h3) hN, fwd (.north_inner h2 h3) hN⟩
  have last : P (w.N p) := by
    have hop := Fin.lt_def.1 h.one_lt
    let j : Fin (n + 1) := ⟨p.val - 1, by omega⟩
    have hj : j.val + 1 = p.val := by change p.val - 1 + 1 = _; omega
    by_cases e : j = one
    · by_cases e' : w.letter p = w.letter j
      · exact fwd (.middle_SN hj e.ge le_rfl e') (by rw [e]; exact hone)
      · rw [e] at hj e'
        exact fwd (.first_inner_N hj e') hone
    · have hlt : one < j := lt_of_le_of_ne (Fin.le_def.2 (by omega)) (Ne.symm e)
      obtain ⟨-, hS, hI⟩ := mid _ j rfl hlt (Fin.lt_def.2 (by omega))
      by_cases e' : w.letter p = w.letter j
      · exact fwd (.middle_SN hj hlt.le le_rfl e') hS
      · exact fwd (.middle_IN hj hlt le_rfl e') hI
  obtain ⟨x, hx⟩ := x
  rcases (isTet_iff h x).2 hx with ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩
  · rcases b.eq_or_lt with rfl | b
    · exact last hx
    · exact (mid _ i rfl a b).1 hx
  · rcases a.eq_or_lt with rfl | a
    · exact hone hx
    · exact (mid _ i rfl a b).2.1 hx
  · exact (mid _ i rfl a b).2.2 hx

/-- **Each face is glued to at most one other.** -/
theorem tetGlue_unique (h : w.Mixed one p) (x : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x})
    (f : Fin 4) (y y' : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}) (σ τ : Equiv.Perm (Fin 4))
    (h1 : w.tetGlue x f y σ) (h2 : w.tetGlue x f y' τ) : y = y' ∧ σ = τ := by
  have hn : 2 ≤ n := by
    have := h.p_val; have := h.one_val; have := Fin.lt_def.1 h.one_lt; omega
  obtain ⟨e1, e2⟩ := Through.unique (p := (x.1, f)) (q := (y.1, σ f)) (q' := (y'.1, τ f))
    (w.collapsible hn) x.2 y.2 y'.2 h1 h2
  exact ⟨Subtype.ext (congrArg Prod.fst e1), Equiv.coe_fn_injective e2⟩

/-- **A cocycle with potentials on the gluing of simplices is a flat cocycle.** -/
theorem exists_flat_of_isPotential (h : w.Mixed one p)
    (el : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x} → Fin 4 → Γ)
    {pot : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x} → Finset (Fin 4) → Γ}
    (hpot : Glue.IsPotential w.tetGlue 2 el pot) :
    ∃ c : w.FlatCocycle Γ, ∀ (x : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}) f,
      c.el x.1 f = el x f := by
  have h1 : ∀ x f, ∃ g : Γ, ∀ hx : ¬ w.Removed x, g = el ⟨x, hx⟩ f := fun x f => by
    by_cases hx : w.Removed x
    · exact ⟨1, fun hx' => absurd hx hx'⟩
    · exact ⟨el ⟨x, hx⟩ f, fun _ => rfl⟩
  have h2 : ∀ x (e : Sym2 (Fin 4)), ∃ g : Γ, ∀ hx : ¬ w.Removed x, g = pot ⟨x, hx⟩ e.toFinset :=
    fun x e => by
      by_cases hx : w.Removed x
      · exact ⟨1, fun hx' => absurd hx hx'⟩
      · exact ⟨pot ⟨x, hx⟩ e.toFinset, fun _ => rfl⟩
  choose el' h1 using h1
  choose pot' h2 using h2
  refine ⟨⟨el', pot', fun x y f g σ hx hy ht e he hf => ?_⟩, fun x f => h1 x.1 f x.2⟩
  obtain ⟨τ, -, hτ⟩ := ht.symm
  have hb : Function.Bijective σ :=
    Finite.injective_iff_bijective.1 (Function.LeftInverse.injective hτ)
  have hg : σ f = g := by
    rcases table_of_through h hx hy ht with t | ⟨ρ, t, hρ⟩
    · exact t.map_face
    · rw [← t.map_face]; exact hρ g
  have hG : w.tetGlue ⟨x, hx⟩ f ⟨y, hy⟩ (Equiv.ofBijective σ hb) := by
    change w.diagram.Through cut (x, f) (y, σ f) σ
    rw [hg]; exact ht
  rw [h1 x f hx, h2 x e hx, h2 y _ hy]
  have hcard : e.toFinset.card = 2 := (show ∀ e : Sym2 (Fin 4), ¬ e.IsDiag →
    e.toFinset.card = 2 by decide) e he
  rw [hpot _ _ _ _ hG e.toFinset hcard.ge (fun hm => hf (Sym2.mem_toFinset.1 hm))]
  congr 1
  ext i
  rw [Finset.mem_map_equiv, Sym2.mem_toFinset, Sym2.mem_toFinset, Sym2.mem_map]
  constructor
  · exact fun hi => ⟨_, hi, (Equiv.ofBijective σ hb).apply_symm_apply i⟩
  · rintro ⟨a, ha, rfl⟩
    rwa [show σ a = Equiv.ofBijective σ hb a from rfl, Equiv.symm_apply_apply]

end Word

end QOU.Core.OctahedralGluing
