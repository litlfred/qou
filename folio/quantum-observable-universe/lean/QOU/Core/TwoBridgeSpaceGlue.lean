import QOU.Core.TetrahedraPotential
import QOU.Core.TwoBridgeKnotGroup

/-!
# QOU.Core.TwoBridgeSpaceGlue — the collapsed triangulation as a gluing of simplices

`Word.tetGlue w` is the collapsed triangulation of a 2-bridge word, as a gluing in the sense of
`QOU.Core.SimplexGluing`: its simplices are the tetrahedra that are kept, and two faces are glued when a
path through crushed tetrahedra leads from one to the other. Every flat cocycle on it has potentials on
the edges and triangles (`Word.exists_isPotential_tetGlue`), so it gives a covering space of the glued
space. Any group.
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

end Word

end QOU.Core.OctahedralGluing
