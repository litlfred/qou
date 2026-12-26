import QOU.Core.SimplexGluingRestrict

/-!
# QOU.Core.SimplexGluingFlip — gluing a tetrahedron on along two adjacent free faces

`F` is a set of free faces of a gluing. `Glue.IsSurface G F` says that the free faces fit together to a
surface: a point inside a free face lies on no other free face, and at most two free faces meet in a point
that is not a vertex.

`Glue.Flip` describes a tetrahedron `n` glued on along two free faces that already meet in the edge along
which they meet in `n`. Then nothing else is glued (`Flip.rel`), the inside of the two faces is covered by `n`
only (`Flip.inner`), and the new free faces fit together to a surface again (`Flip.isSurface`).
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing.Glue

open Point

variable {T T' : Type*} (R : Type*) [CommRing R] [LinearOrder R]

/-- **The free faces fit together to a surface.** A point on a free face is a triple `(t, f, p)`. -/
structure IsSurface {I : Type*} [Fintype I] [DecidableEq I] (G : Glue T I) (F : Set (T × I)) :
    Prop where
  one : ∀ (u v : T × I × Point I R 2), (u.1, u.2.1) ∈ F → (v.1, v.2.1) ∈ F →
    u.2.2.coord u.2.1 = 0 → v.2.2.coord v.2.1 = 0 → Rel G (u.1, u.2.2) (v.1, v.2.2) →
      (∀ i, i ≠ u.2.1 → u.2.2.coord i ≠ 0) → u = v
  two : ∀ (u v w : T × I × Point I R 2), (u.1, u.2.1) ∈ F → (v.1, v.2.1) ∈ F → (w.1, w.2.1) ∈ F →
    u.2.2.coord u.2.1 = 0 → v.2.2.coord v.2.1 = 0 → w.2.2.coord w.2.1 = 0 →
      Rel G (u.1, u.2.2) (v.1, v.2.2) → Rel G (u.1, u.2.2) (w.1, w.2.2) → u = v ∨ u = w ∨ v = w

/-- **A tetrahedron `n` glued on along two adjacent free faces.** Its vertices are numbered by `α`: it is
glued along the faces opposite `α 2` and `α 3`, and the faces opposite `α 0` and `α 1` are free. -/
structure Flip (G : Glue T' (Fin 4)) (ι : T → T') (F : Set (T × Fin 4)) (n : T')
    (α : Equiv.Perm (Fin 4)) (t₂ t₃ : T) (ρ₂ ρ₃ : Equiv.Perm (Fin 4)) : Prop where
  inj : Function.Injective ι
  all : ∀ t, (∃ s, ι s = t) ∨ t = n
  new : ∀ s, ι s ≠ n
  symm : ∀ {t k t' σ}, G t k t' σ → G t' (σ k) t σ⁻¹
  unique : ∀ {t k t' t'' σ τ}, G t k t' σ → G t k t'' τ → t' = t'' ∧ σ = τ
  free₀ : ∀ t σ, ¬G n (α 0) t σ
  free₁ : ∀ t σ, ¬G n (α 1) t σ
  glue₂ : G n (α 2) (ι t₂) ρ₂
  glue₃ : G n (α 3) (ι t₃) ρ₃
  mem₂ : (t₂, ρ₂ (α 2)) ∈ F
  mem₃ : (t₃, ρ₃ (α 3)) ∈ F
  ne : (t₂, ρ₂ (α 2)) ≠ (t₃, ρ₃ (α 3))
  edge : ∀ p : Point (Fin 4) R 2, p.coord (α 2) = 0 → p.coord (α 3) = 0 →
    Rel (G.comap ι) (t₂, p.map ρ₂) (t₃, p.map ρ₃)

/-- The free faces after the flip. -/
def flipFaces (ι : T → T') (F : Set (T × Fin 4)) (n : T') (α : Equiv.Perm (Fin 4)) (t₂ t₃ : T)
    (ρ₂ ρ₃ : Equiv.Perm (Fin 4)) : Set (T' × Fin 4) :=
  {x | (∃ s, ι s = x.1 ∧ (s, x.2) ∈ F ∧ (s, x.2) ≠ (t₂, ρ₂ (α 2)) ∧ (s, x.2) ≠ (t₃, ρ₃ (α 3))) ∨
    x.1 = n ∧ (x.2 = α 0 ∨ x.2 = α 1)}

namespace Flip

variable {R} {G : Glue T' (Fin 4)} {ι : T → T'} {F : Set (T × Fin 4)} {n : T'}
  {α : Equiv.Perm (Fin 4)} {t₂ t₃ : T} {ρ₂ ρ₃ : Equiv.Perm (Fin 4)}

/-- What `n` is directly glued to. -/
theorem linked (h : Flip R G ι F n α t₂ t₃ ρ₂ ρ₃) {p : Point (Fin 4) R 2}
    {a : T × Point (Fin 4) R 2} (hl : Step G (ι a.1, a.2) (n, p) ∨ Step G (n, p) (ι a.1, a.2)) :
    (p.coord (α 2) = 0 ∧ a = (t₂, p.map ρ₂)) ∨ (p.coord (α 3) = 0 ∧ a = (t₃, p.map ρ₃)) := by
  have key : ∀ k t σ, G n k (ι t) σ → p.coord k = 0 → a = (t, p.map σ) →
      (p.coord (α 2) = 0 ∧ a = (t₂, p.map ρ₂)) ∨ (p.coord (α 3) = 0 ∧ a = (t₃, p.map ρ₃)) := by
    intro k t σ hG hk ha
    have h4 : ∀ j : Fin 4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
    obtain ⟨j, rfl⟩ := α.surjective k
    rcases h4 j with rfl | rfl | rfl | rfl
    · exact absurd hG (h.free₀ _ _)
    · exact absurd hG (h.free₁ _ _)
    · obtain ⟨e1, e2⟩ := h.unique hG h.glue₂
      exact .inl ⟨hk, by rw [ha, h.inj e1, e2]⟩
    · obtain ⟨e1, e2⟩ := h.unique hG h.glue₃
      exact .inr ⟨hk, by rw [ha, h.inj e1, e2]⟩
  obtain ⟨t, q⟩ := a
  rcases hl with hl | hl
  · generalize hu : (ι t, q) = u at hl
    generalize hv : (n, p) = v at hl
    obtain ⟨hG, hk⟩ := hl
    rename_i t0 t1 k σ r
    obtain ⟨e1, e2⟩ := Prod.mk.inj hu
    obtain ⟨e3, e4⟩ := Prod.mk.inj hv
    subst e1; subst e2; subst e3
    have e5 : q = p.map σ⁻¹ := by
      rw [e4]; exact Point.ext (funext fun i => (congrArg q.coord (σ.symm_apply_apply i)).symm)
    refine key (σ k) t σ⁻¹ (h.symm hG) ?_ (by rw [e5])
    rw [e4, map_coord]; exact hk
  · generalize hu : (n, p) = u at hl
    generalize hv : (ι t, q) = v at hl
    obtain ⟨hG, hk⟩ := hl
    rename_i t0 t1 k σ r
    obtain ⟨e1, e2⟩ := Prod.mk.inj hu
    obtain ⟨e3, e4⟩ := Prod.mk.inj hv
    subst e1; subst e2; subst e3
    exact key k t σ hG hk (by rw [e4])

/-- `n` is directly glued as said. -/
theorem step₂ (h : Flip R G ι F n α t₂ t₃ ρ₂ ρ₃) {p : Point (Fin 4) R 2} (hp : p.coord (α 2) = 0) :
    Rel G (n, p) (ι t₂, p.map ρ₂) := .rel _ _ (.mk h.glue₂ hp)

@[inherit_doc step₂]
theorem step₃ (h : Flip R G ι F n α t₂ t₃ ρ₂ ρ₃) {p : Point (Fin 4) R 2} (hp : p.coord (α 3) = 0) :
    Rel G (n, p) (ι t₃, p.map ρ₃) := .rel _ _ (.mk h.glue₃ hp)

/-- **Nothing else is glued by `n`.** -/
theorem rel (h : Flip R G ι F n α t₂ t₃ ρ₂ ρ₃) :
    (∀ x y : T × Point (Fin 4) R 2, Rel G (ι x.1, x.2) (ι y.1, y.2) → Rel (G.comap ι) x y) ∧
    (∀ p (y : T × Point (Fin 4) R 2), Rel G (n, p) (ι y.1, y.2) →
      p.coord (α 2) = 0 ∨ p.coord (α 3) = 0) ∧
    ∀ p p' : Point (Fin 4) R 2, Rel G (n, p) (n, p') →
      p = p' ∨ p.coord (α 2) = 0 ∨ p.coord (α 3) = 0 := by
  have hn : ∀ k σ, ¬G n k n σ := by
    intro k σ hG
    have h4 : ∀ j : Fin 4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
    obtain ⟨j, rfl⟩ := α.surjective k
    rcases h4 j with rfl | rfl | rfl | rfl
    · exact h.free₀ _ _ hG
    · exact h.free₁ _ _ hG
    · exact h.new _ (h.unique hG h.glue₂).1.symm
    · exact h.new _ (h.unique hG h.glue₃).1.symm
  obtain ⟨a1, a2, a3⟩ := rel_comap (R := R) (c := 2) h.inj h.all h.new hn (fun p a a' ha ha' => by
    rcases h.linked ha with ⟨h2, rfl⟩ | ⟨h3, rfl⟩ <;> rcases h.linked ha' with ⟨h2', rfl⟩ | ⟨h3', rfl⟩
    · exact Rel.refl _
    · exact h.edge p h2 h3'
    · exact (h.edge p h2' h3).symm
    · exact Rel.refl _)
  refine ⟨a1, fun p y hy => ?_, fun p p' hp => (a3 p p' hp).imp_right fun ⟨a, ha⟩ => ?_⟩
  · obtain ⟨a, ha, -⟩ := a2 p y hy
    exact (h.linked ha).imp And.left And.left
  · exact (h.linked ha).imp And.left And.left

/-- A point that is not a vertex has at most two zero coordinates. -/
theorem not_three (p : Point (Fin 4) R 2)
    (α : Equiv.Perm (Fin 4)) {i j k : Fin 4} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hi : p.coord (α i) = 0) (hj : p.coord (α j) = 0) (hk : p.coord (α k) = 0) : False := by
  have h1 : (Finset.univ.filter fun i => p.coord i ≠ 0) ⊆ {α i, α j, α k}ᶜ := by
    intro x hx
    rw [Finset.mem_compl]
    intro hx'
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx'
    rcases hx' with rfl | rfl | rfl
    · exact (Finset.mem_filter.1 hx).2 hi
    · exact (Finset.mem_filter.1 hx).2 hj
    · exact (Finset.mem_filter.1 hx).2 hk
  have h2 := p.card.trans (Finset.card_le_card h1)
  rw [Finset.card_compl, Finset.card_eq_three.2 ⟨_, _, _, fun h => hij (α.injective h),
    fun h => hik (α.injective h), fun h => hjk (α.injective h), rfl⟩] at h2
  exact absurd h2 (by decide)

/-- **The inside of the two faces is covered by `n` only.** -/
theorem inner (h : Flip R G ι F n α t₂ t₃ ρ₂ ρ₃) (hF : IsSurface R (G.comap ι) F)
    {p : Point (Fin 4) R 2} (hp : p.coord (α 2) = 0 ∨ p.coord (α 3) = 0) (h0 : p.coord (α 0) ≠ 0)
    (h1 : p.coord (α 1) ≠ 0) :
    (∀ u : T × Fin 4 × Point (Fin 4) R 2, (u.1, u.2.1) ∈ F → u.2.2.coord u.2.1 = 0 →
      Rel G (n, p) (ι u.1, u.2.2) → u = (t₂, ρ₂ (α 2), p.map ρ₂) ∧ p.coord (α 2) = 0 ∨
        u = (t₃, ρ₃ (α 3), p.map ρ₃) ∧ p.coord (α 3) = 0) ∧
    ∀ p' : Point (Fin 4) R 2, p'.coord (α 2) = 0 ∨ p'.coord (α 3) = 0 → Rel G (n, p) (n, p') →
      p = p' := by
  have h4 : ∀ j : Fin 4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
  have part : ∀ u : T × Fin 4 × Point (Fin 4) R 2, (u.1, u.2.1) ∈ F → u.2.2.coord u.2.1 = 0 →
      Rel G (n, p) (ι u.1, u.2.2) → u = (t₂, ρ₂ (α 2), p.map ρ₂) ∧ p.coord (α 2) = 0 ∨
        u = (t₃, ρ₃ (α 3), p.map ρ₃) ∧ p.coord (α 3) = 0 := by
    intro u hu hu0 hr
    have r2 : p.coord (α 2) = 0 → Rel (G.comap ι) (t₂, p.map ρ₂) (u.1, u.2.2) := fun hp2 =>
      h.rel.1 (t₂, p.map ρ₂) (u.1, u.2.2) ((h.step₂ hp2).symm.trans hr)
    have r3 : p.coord (α 3) = 0 → Rel (G.comap ι) (t₃, p.map ρ₃) (u.1, u.2.2) := fun hp3 =>
      h.rel.1 (t₃, p.map ρ₃) (u.1, u.2.2) ((h.step₃ hp3).symm.trans hr)
    by_cases hp2 : p.coord (α 2) = 0 <;> by_cases hp3 : p.coord (α 3) = 0
    · rcases hF.two (t₂, ρ₂ (α 2), p.map ρ₂) (t₃, ρ₃ (α 3), p.map ρ₃) u h.mem₂ h.mem₃ hu
        ((map_coord _ _ _).trans hp2) ((map_coord _ _ _).trans hp3) hu0 (h.edge p hp2 hp3)
        (r2 hp2) with e | e | e
      · exact absurd (congrArg (fun x => (x.1, x.2.1)) e) h.ne
      · exact .inl ⟨e.symm, hp2⟩
      · exact .inr ⟨e.symm, hp3⟩
    · refine .inl ⟨(hF.one (t₂, ρ₂ (α 2), p.map ρ₂) u h.mem₂ hu ((map_coord _ _ _).trans hp2) hu0
        (r2 hp2) fun i hi => ?_).symm, hp2⟩
      obtain ⟨j, rfl⟩ := (α.trans ρ₂).surjective i
      change (p.map ρ₂).coord (ρ₂ (α j)) ≠ 0
      rw [map_coord]
      rcases h4 j with rfl | rfl | rfl | rfl
      · exact h0
      · exact h1
      · exact absurd rfl hi
      · exact hp3
    · refine .inr ⟨(hF.one (t₃, ρ₃ (α 3), p.map ρ₃) u h.mem₃ hu ((map_coord _ _ _).trans hp3) hu0
        (r3 hp3) fun i hi => ?_).symm, hp3⟩
      obtain ⟨j, rfl⟩ := (α.trans ρ₃).surjective i
      change (p.map ρ₃).coord (ρ₃ (α j)) ≠ 0
      rw [map_coord]
      rcases h4 j with rfl | rfl | rfl | rfl
      · exact h0
      · exact h1
      · exact hp2
      · exact absurd rfl hi
    · exact absurd hp (not_or.2 ⟨hp2, hp3⟩)
  refine ⟨part, fun p' hp' hr => ?_⟩
  have minj : ∀ {ρ : Equiv.Perm (Fin 4)} {q q' : Point (Fin 4) R 2}, q.map ρ = q'.map ρ → q = q' := by
    intro ρ q q' e
    refine Point.ext (funext fun i => ?_)
    rw [← map_coord ρ q, ← map_coord ρ q', e]
  rcases hp' with hp' | hp'
  · rcases part (t₂, ρ₂ (α 2), p'.map ρ₂) h.mem₂ ((map_coord _ _ _).trans hp')
      (hr.trans (h.step₂ hp')) with ⟨e, -⟩ | ⟨e, -⟩
    · exact minj (congrArg (fun x => x.2.2) e).symm
    · exact absurd (congrArg (fun x => (x.1, x.2.1)) e) h.ne
  · rcases part (t₃, ρ₃ (α 3), p'.map ρ₃) h.mem₃ ((map_coord _ _ _).trans hp')
      (hr.trans (h.step₃ hp')) with ⟨e, -⟩ | ⟨e, -⟩
    · exact absurd (congrArg (fun x => (x.1, x.2.1)) e).symm h.ne
    · exact minj (congrArg (fun x => x.2.2) e).symm

/-- **After the flip the free faces fit together to a surface again.** -/
theorem isSurface (h : Flip R G ι F n α t₂ t₃ ρ₂ ρ₃) (hF : IsSurface R (G.comap ι) F) :
    IsSurface R G (flipFaces ι F n α t₂ t₃ ρ₂ ρ₃) := by
  -- The free point before the flip, for a point that is glued to another simplex.
  let P : T' × Fin 4 × Point (Fin 4) R 2 → T × Fin 4 × Point (Fin 4) R 2 → Prop := fun u a =>
    (a.1, a.2.1) ∈ F ∧ a.2.2.coord a.2.1 = 0 ∧ Rel G (u.1, u.2.2) (ι a.1, a.2.2) ∧
      ((ι a.1 = u.1 ∧ a.2 = u.2 ∧ (a.1, a.2.1) ≠ (t₂, ρ₂ (α 2)) ∧ (a.1, a.2.1) ≠ (t₃, ρ₃ (α 3))) ∨
        (u.1 = n ∧ (u.2.1 = α 0 ∨ u.2.1 = α 1) ∧ u.2.2.coord u.2.1 = 0 ∧
          ((u.2.2.coord (α 2) = 0 ∧ a = (t₂, ρ₂ (α 2), u.2.2.map ρ₂)) ∨
            (u.2.2.coord (α 3) = 0 ∧ a = (t₃, ρ₃ (α 3), u.2.2.map ρ₃)))))
  have minj : ∀ {ρ : Equiv.Perm (Fin 4)} {q q' : Point (Fin 4) R 2}, q.map ρ = q'.map ρ → q = q' := by
    intro ρ q q' e
    refine Point.ext (funext fun i => ?_)
    rw [← map_coord ρ q, ← map_coord ρ q', e]
  have hP : ∀ u : T' × Fin 4 × Point (Fin 4) R 2, (u.1, u.2.1) ∈ flipFaces ι F n α t₂ t₃ ρ₂ ρ₃ →
      u.2.2.coord u.2.1 = 0 → (∃ a, P u a) ∨
        (u.1 = n ∧ (u.2.1 = α 0 ∨ u.2.1 = α 1) ∧ u.2.2.coord (α 2) ≠ 0 ∧ u.2.2.coord (α 3) ≠ 0) := by
    rintro ⟨t, f, p⟩ (⟨s, rfl, hs, hs2, hs3⟩ | ⟨rfl, hf⟩) h0
    · exact .inl ⟨(s, f, p), hs, h0, Rel.refl _, .inl ⟨rfl, rfl, hs2, hs3⟩⟩
    · by_cases hp2 : p.coord (α 2) = 0
      · exact .inl ⟨(t₂, ρ₂ (α 2), p.map ρ₂), h.mem₂, (map_coord _ _ _).trans hp2, h.step₂ hp2,
          .inr ⟨rfl, hf, h0, .inl ⟨hp2, rfl⟩⟩⟩
      · by_cases hp3 : p.coord (α 3) = 0
        · exact .inl ⟨(t₃, ρ₃ (α 3), p.map ρ₃), h.mem₃, (map_coord _ _ _).trans hp3, h.step₃ hp3,
            .inr ⟨rfl, hf, h0, .inr ⟨hp3, rfl⟩⟩⟩
        · exact .inr ⟨rfl, hf, hp2, hp3⟩
  have hinj : ∀ u v a, P u a → P v a → u = v := by
    rintro ⟨t, f, p⟩ ⟨t', f', p'⟩ a ⟨-, -, -, hu⟩ ⟨-, -, -, hv⟩
    -- Two free points of `n` on the same side of the square are equal.
    have two : ∀ {k : Fin 4}, k = 2 ∨ k = 3 → (f = α 0 ∨ f = α 1) → (f' = α 0 ∨ f' = α 1) →
        p.coord f = 0 → p.coord f' = 0 → p.coord (α k) = 0 → f = f' := by
      rintro k (rfl | rfl) (rfl | rfl) (rfl | rfl) a b c <;> first
        | rfl
        | exact (not_three p α (by decide) (by decide) (by decide) a b c).elim
    rcases hu with ⟨e1, e2, e3, e4⟩ | ⟨e1, hf, h0, hu⟩ <;>
      rcases hv with ⟨e1', e2', e3', e4'⟩ | ⟨e1', hf', h0', hv⟩
    · exact Prod.ext (e1.symm.trans e1') (e2.symm.trans e2')
    · rcases hv with ⟨-, rfl⟩ | ⟨-, rfl⟩
      · exact absurd rfl e3
      · exact absurd rfl e4
    · rcases hu with ⟨-, rfl⟩ | ⟨-, rfl⟩
      · exact absurd rfl e3'
      · exact absurd rfl e4'
    · dsimp only at e1 e1' hf hf' h0 h0' hu hv
      subst e1; subst e1'
      rcases hu with ⟨h2, rfl⟩ | ⟨h2, rfl⟩ <;> rcases hv with ⟨h2', e⟩ | ⟨h2', e⟩
      · have := minj (congrArg (fun x => x.2.2) e); subst this
        rw [two (.inl rfl) hf hf' h0 h0' h2]
      · exact absurd (congrArg (fun x => (x.1, x.2.1)) e) h.ne
      · exact absurd (congrArg (fun x => (x.1, x.2.1)) e).symm h.ne
      · have := minj (congrArg (fun x => x.2.2) e); subst this
        rw [two (.inr rfl) hf hf' h0 h0' h2]
  -- The points of `n` that are glued to nothing.
  have hiso : ∀ (u v : T' × Fin 4 × Point (Fin 4) R 2),
      (v.1, v.2.1) ∈ flipFaces ι F n α t₂ t₃ ρ₂ ρ₃ → Rel G (u.1, u.2.2) (v.1, v.2.2) → u.1 = n →
      u.2.2.coord (α 2) ≠ 0 → u.2.2.coord (α 3) ≠ 0 →
        v.1 = n ∧ (v.2.1 = α 0 ∨ v.2.1 = α 1) ∧ v.2.2 = u.2.2 := by
    rintro ⟨t, f, p⟩ ⟨t', f', p'⟩ hv hr h1 h2 h3
    dsimp only at h1 h2 h3 hr
    subst h1
    rcases hv with ⟨s, rfl, -⟩ | ⟨h1, hf'⟩
    · rcases h.rel.2.1 p (s, p') hr with e | e
      · exact absurd e h2
      · exact absurd e h3
    · dsimp only at h1 hf'
      subst h1
      rcases h.rel.2.2 p p' hr with e | e | e
      · exact ⟨rfl, hf', e.symm⟩
      · exact absurd e h2
      · exact absurd e h3
  have hPr : ∀ {u v a b}, P u a → P v b → Rel G (u.1, u.2.2) (v.1, v.2.2) →
      Rel (G.comap ι) (a.1, a.2.2) (b.1, b.2.2) := fun {u v a b} ha hb hr =>
    h.rel.1 (a.1, a.2.2) (b.1, b.2.2) ((ha.2.2.1.symm.trans hr).trans hb.2.2.1)
  constructor
  · intro u v hu hv hu0 hv0 hr hint
    rcases hP u hu hu0 with ⟨a, ha⟩ | ⟨h1, hf, h2, h3⟩
    · rcases hP v hv hv0 with ⟨b, hb⟩ | ⟨h1, -, h2, h3⟩
      · rcases ha.2.2.2 with ⟨e1, e2, -, -⟩ | ⟨-, hf, -, hs⟩
        · have : a = b := hF.one a b ha.1 hb.1 ha.2.1 hb.2.1 (hPr ha hb hr) (by rw [e2]; exact hint)
          exact hinj u v a ha (this ▸ hb)
        · refine absurd (hs.imp And.left And.left) (not_or.2 ⟨hint _ ?_, hint _ ?_⟩) <;>
            rcases hf with e | e <;> rw [e] <;> exact fun h => absurd (α.injective h) (by decide)
      · obtain ⟨e1, e2, e3⟩ := hiso v u hu hr.symm h1 h2 h3
        rcases ha.2.2.2 with ⟨e, -⟩ | ⟨-, -, -, hs⟩
        · exact absurd (e.trans e1) (h.new _)
        · rw [e3] at hs
          rcases hs with ⟨e, -⟩ | ⟨e, -⟩
          · exact absurd e h2
          · exact absurd e h3
    · obtain ⟨e1, e2, e3⟩ := hiso u v hv hr h1 h2 h3
      have : v.2.1 = u.2.1 := by
        by_contra hne
        exact hint _ hne (e3 ▸ hv0)
      exact Prod.ext (h1.trans e1.symm) (Prod.ext this.symm e3.symm)
  · intro u v w hu hv hw hu0 hv0 hw0 huv huw
    rcases hP u hu hu0 with ⟨a, ha⟩ | ⟨h1, hf, h2, h3⟩
    · have good : ∀ v : T' × Fin 4 × Point (Fin 4) R 2,
          (v.1, v.2.1) ∈ flipFaces ι F n α t₂ t₃ ρ₂ ρ₃ → v.2.2.coord v.2.1 = 0 →
          Rel G (u.1, u.2.2) (v.1, v.2.2) → ∃ b, P v b := by
        intro v hv hv0 hr
        refine (hP v hv hv0).resolve_right fun ⟨h1, _, h2, h3⟩ => ?_
        obtain ⟨e1, e2, e3⟩ := hiso v u hu hr.symm h1 h2 h3
        rcases ha.2.2.2 with ⟨e, -⟩ | ⟨-, -, -, hs⟩
        · exact absurd (e.trans e1) (h.new _)
        · rw [e3] at hs
          rcases hs with ⟨e, -⟩ | ⟨e, -⟩
          · exact absurd e h2
          · exact absurd e h3
      obtain ⟨b, hb⟩ := good v hv hv0 huv
      obtain ⟨d, hd⟩ := good w hw hw0 huw
      rcases hF.two a b d ha.1 hb.1 hd.1 ha.2.1 hb.2.1 hd.2.1 (hPr ha hb huv) (hPr ha hd huw) with
        e | e | e
      · exact .inl (hinj u v a ha (e ▸ hb))
      · exact .inr (.inl (hinj u w a ha (e ▸ hd)))
      · exact .inr (.inr (hinj v w b hb (e ▸ hd)))
    · obtain ⟨e1, e2, e3⟩ := hiso u v hv huv h1 h2 h3
      obtain ⟨d1, d2, d3⟩ := hiso u w hw huw h1 h2 h3
      have mk : ∀ x y : T' × Fin 4 × Point (Fin 4) R 2, x.1 = n → y.1 = n → x.2.1 = y.2.1 →
          x.2.2 = y.2.2 → x = y := fun x y a b c d => Prod.ext (a.trans b.symm) (Prod.ext c d)
      rcases hf with f1 | f1 <;> rcases e2 with f2 | f2 <;> rcases d2 with f3 | f3 <;> first
        | exact .inl (mk _ _ h1 e1 (f1.trans f2.symm) e3.symm)
        | exact .inr (.inl (mk _ _ h1 d1 (f1.trans f3.symm) d3.symm))
        | exact .inr (.inr (mk _ _ e1 d1 (f2.trans f3.symm) (e3.trans d3.symm)))

end Flip

end QOU.Core.SimplexGluing.Glue
