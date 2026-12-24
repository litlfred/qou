import QOU.Core.SimplexGluing

/-!
# QOU.Core.SimplexGluingRestrict — taking away one simplex of a gluing

`G.comap ι` is the gluing of the simplices `ι t` only, for an injective `ι : T → T'`. If all simplices but `n`
are of this form, two points of such simplices may be glued through `n`. `Glue.rel_comap` says when nothing
is lost: any two points glued directly to the same point of `n` must be glued already without `n`. This is
the case when `n` is glued on along two faces that meet in an edge, if that edge was one edge before.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing.Glue

open Point

variable {T T' I R : Type*} [Fintype I] [DecidableEq I] [CommRing R] [LinearOrder R] {c : ℕ}

omit [Fintype I] [DecidableEq I] in
/-- The gluing of the simplices `ι t` only. -/
def comap (G : Glue T' I) (ι : T → T') : Glue T I := fun t k t' σ => G (ι t) k (ι t') σ

variable {G : Glue T' I} {ι : T → T'}

/-- What is glued in a part is glued. -/
theorem Rel.of_comap {x y : T × Point I R c} (h : Rel (G.comap ι) x y) :
    Rel G (ι x.1, x.2) (ι y.1, y.2) := by
  induction h with
  | rel _ _ h => obtain ⟨hG, hk⟩ := h; exact .rel _ _ (.mk hG hk)
  | refl => exact Rel.refl _
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

/-- **Taking away one simplex.** The points of the other simplices glued to a point `(n, p)` are those
glued without `n` to a point that is directly glued to `(n, p)`. -/
theorem rel_comap (hι : Function.Injective ι) {n : T'} (hA : ∀ t, (∃ s, ι s = t) ∨ t = n)
    (hA' : ∀ s, ι s ≠ n) (hn : ∀ k σ, ¬G n k n σ)
    (hE : ∀ (p : Point I R c) (a a' : T × Point I R c),
      (Step G (ι a.1, a.2) (n, p) ∨ Step G (n, p) (ι a.1, a.2)) →
      (Step G (ι a'.1, a'.2) (n, p) ∨ Step G (n, p) (ι a'.1, a'.2)) → Rel (G.comap ι) a a') :
    (∀ x y : T × Point I R c, Rel G (ι x.1, x.2) (ι y.1, y.2) → Rel (G.comap ι) x y) ∧
    (∀ p (y : T × Point I R c), Rel G (n, p) (ι y.1, y.2) → ∃ a : T × Point I R c,
      (Step G (ι a.1, a.2) (n, p) ∨ Step G (n, p) (ι a.1, a.2)) ∧ Rel (G.comap ι) a y) ∧
    ∀ p p' : Point I R c, Rel G (n, p) (n, p') → p = p' ∨ ∃ a : T × Point I R c,
      (Step G (ι a.1, a.2) (n, p) ∨ Step G (n, p) (ι a.1, a.2)) := by
  -- The points that a point stands for.
  let S : T' × Point I R c → Set (T × Point I R c) := fun z =>
    {a | (∃ s, ι s = z.1 ∧ Rel (G.comap ι) (s, z.2) a) ∨ (z.1 = n ∧ ∃ a₀ : T × Point I R c,
      (Step G (ι a₀.1, a₀.2) z ∨ Step G z (ι a₀.1, a₀.2)) ∧ Rel (G.comap ι) a₀ a)}
  have hAA : ∀ {u v : T' × Point I R c}, (Step G u v ∨ Step G v u) → ∀ {s s' : T}, ι s = u.1 →
      ι s' = v.1 → Rel (G.comap ι) (s, u.2) (s', v.2) := by
    have : ∀ {u v : T' × Point I R c}, Step G u v → ∀ {s s' : T}, ι s = u.1 → ι s' = v.1 →
        Rel (G.comap ι) (s, u.2) (s', v.2) := by
      intro u v h s s' hu hv
      obtain ⟨hG, hk⟩ := h
      dsimp only at hu hv
      subst hu; subst hv
      exact .rel _ _ (.mk (G := G.comap ι) hG hk)
    rintro u v (h | h) s s' hu hv
    · exact this h hu hv
    · exact (this h hv hu).symm
  have hnn : ∀ {u v : T' × Point I R c}, (Step G u v ∨ Step G v u) → ¬(u.1 = n ∧ v.1 = n) := by
    have : ∀ {u v : T' × Point I R c}, Step G u v → ¬(u.1 = n ∧ v.1 = n) := by
      rintro _ _ ⟨hG, -⟩ ⟨h1, h2⟩
      dsimp only at h1 h2
      subst h1; subst h2
      exact hn _ _ hG
    rintro u v (h | h)
    · exact this h
    · exact fun ⟨h1, h2⟩ => this h ⟨h2, h1⟩
  have key : ∀ {u v : T' × Point I R c}, (Step G u v ∨ Step G v u) → S u ⊆ S v := by
    intro u v hl a ha
    rcases ha with ⟨s, hu, ha⟩ | ⟨hu, a₀, h₀, ha⟩
    · rcases hA v.1 with ⟨s', hv⟩ | hv
      · exact .inl ⟨s', hv, (hAA hl hu hv).symm.trans ha⟩
      · exact .inr ⟨hv, (s, u.2), by rw [hu]; exact hl, ha⟩
    · obtain ⟨s', hv⟩ := (hA v.1).resolve_right fun h => hnn hl ⟨hu, h⟩
      refine .inl ⟨s', hv, Rel.trans ?_ ha⟩
      obtain ⟨u1, u2⟩ := u
      dsimp only at hu
      subst hu
      exact hE u2 (s', v.2) a₀ (by rw [hv]; exact hl.symm) h₀
  have hS : ∀ {z w}, Rel G z w → S z = S w := by
    intro z w h
    induction h with
    | rel _ _ h => exact (key (.inl h)).antisymm (key (.inr h))
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ih' => exact ih.trans ih'
  have hy : ∀ y : T × Point I R c, y ∈ S (ι y.1, y.2) := fun y => .inl ⟨y.1, rfl, Rel.refl _⟩
  refine ⟨fun x y h => ?_, fun p y h => ?_, fun p p' h => ?_⟩
  · rcases (hS h).symm ▸ hy y with ⟨s, hs, h⟩ | ⟨h, _⟩
    · obtain rfl := hι hs; exact h
    · exact absurd h (hA' _)
  · rcases (hS h).symm ▸ hy y with ⟨s, hs, _⟩ | ⟨_, h⟩
    · exact absurd hs (hA' _)
    · exact h
  · -- A point of `n` that is not glued directly to another simplex is glued to nothing.
    by_contra hne
    rw [not_or] at hne
    have : ∀ {z w : T' × Point I R c}, Rel G z w → (z = (n, p) ↔ w = (n, p)) := by
      have hst : ∀ {u v : T' × Point I R c}, (Step G u v ∨ Step G v u) → u ≠ (n, p) := by
        rintro u v hl rfl
        obtain ⟨s', hv⟩ := (hA v.1).resolve_right fun h => hnn hl ⟨rfl, h⟩
        exact hne.2 ⟨(s', v.2), by rw [hv]; exact hl.symm⟩
      intro z w h
      induction h with
      | rel _ _ h => exact iff_of_false (hst (.inl h)) (hst (.inr h))
      | refl => rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih ih' => exact ih.trans ih'
    exact hne.1 (congrArg Prod.snd ((this h).1 rfl)).symm

end QOU.Core.SimplexGluing.Glue
