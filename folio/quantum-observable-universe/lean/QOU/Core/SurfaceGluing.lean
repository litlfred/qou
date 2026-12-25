import QOU.Core.TriangleFlip

/-!
# QOU.Core.SurfaceGluing — closed triangulated surfaces as gluings of triangles, and their flips

A closed surface is a gluing `E : Glue S (Fin 3)` of triangles in which every edge is glued to exactly one
other edge (`Glue.IsSurf`). `Glue.relab` renames the vertices of the triangles, and `Glue.flip E f g` is the
surface after the edge between the triangles `f` and `g`, the one opposite `2` in both, is replaced by the
other diagonal.

* `Glue.IsSurf.relab`, `Glue.IsSurf.flip`: these are closed surfaces again.
* `Glue.IsSurf.isMarked`: a closed surface is a triangulation in the sense of `IsMarked`.
* `Glue.IsSurf.rel_of_eq`: in a triangulation that respects `E`, only points glued by `E` coincide.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {S : Type*}

namespace Glue

/-- **A closed surface**: every edge is glued to exactly one other edge. -/
structure IsSurf (E : Glue S (Fin 3)) : Prop where
  symm : ∀ {s k s' σ}, E s k s' σ → E s' (σ k) s σ⁻¹
  unique : ∀ {s k s' s'' σ τ}, E s k s' σ → E s k s'' τ → s' = s'' ∧ σ = τ
  total : ∀ s k, ∃ s' σ, E s k s' σ
  ne : ∀ {s k s' σ}, E s k s' σ → (s', σ k) ≠ (s, k)

/-- The surface with the vertices of the triangle `s` renamed by `ρ s`. -/
def relab (E : Glue S (Fin 3)) (ρ : S → Equiv.Perm (Fin 3)) : Glue S (Fin 3) := fun s k s' σ =>
  E s (ρ s k) s' (ρ s' * σ * (ρ s)⁻¹)

theorem IsSurf.relab {E : Glue S (Fin 3)} (h : IsSurf E) (ρ : S → Equiv.Perm (Fin 3)) :
    IsSurf (E.relab ρ) where
  symm {s k s' σ} e := by
    have e := h.symm e
    have h1 : (ρ s' * σ * (ρ s)⁻¹) (ρ s k) = ρ s' (σ k) :=
      congrArg (fun x => ρ s' (σ x)) ((ρ s).symm_apply_apply k)
    rw [h1] at e
    change E _ _ _ (ρ s * σ⁻¹ * (ρ s')⁻¹)
    rwa [show ρ s * σ⁻¹ * (ρ s')⁻¹ = (ρ s' * σ * (ρ s)⁻¹)⁻¹ by group]
  unique e e' := by
    obtain ⟨rfl, h2⟩ := h.unique e e'
    exact ⟨rfl, mul_left_cancel (mul_right_cancel h2)⟩
  total s k := by
    obtain ⟨s', σ, e⟩ := h.total s (ρ s k)
    refine ⟨s', (ρ s')⁻¹ * σ * ρ s, ?_⟩
    change E _ _ _ (ρ s' * ((ρ s')⁻¹ * σ * ρ s) * (ρ s)⁻¹)
    rwa [show ρ s' * ((ρ s')⁻¹ * σ * ρ s) * (ρ s)⁻¹ = σ by group]
  ne {s k s' σ} e heq := by
    obtain ⟨rfl, h2⟩ := Prod.mk.inj heq
    refine h.ne e (Prod.ext rfl ?_)
    change ρ s' (σ ((ρ s')⁻¹ (ρ s' k))) = ρ s' k
    rw [Equiv.Perm.inv_def, Equiv.symm_apply_apply, h2]

/-- The old edge on which an outer edge of a new triangle lies. -/
def down [DecidableEq S] (f g s : S) (k : Fin 3) : S × Equiv.Perm (Fin 3) :=
  if s = f then (if k = 0 then (g, finRotate 3) else (f, Equiv.swap 0 2))
  else if s = g then (if k = 0 then (g, Equiv.swap 1 2) else (f, (finRotate 3)⁻¹))
  else (s, 1)

/-- The diagonal: the edge opposite `2` in `f` and in `g`. -/
def Diag (f g s : S) (k : Fin 3) : Prop := (s = f ∨ s = g) ∧ k = 2

/-- **The surface after the flip** of the edge between `f` and `g`. -/
def flip [DecidableEq S] (E : Glue S (Fin 3)) (f g : S) : Glue S (Fin 3) := fun s k s' σ =>
  (k = 2 ∧ σ = 1 ∧ ((s = f ∧ s' = g) ∨ (s = g ∧ s' = f))) ∨
  (¬Diag f g s k ∧ ¬Diag f g s' (σ k) ∧
    E (down f g s k).1 ((down f g s k).2 k) (down f g s' (σ k)).1
      ((down f g s' (σ k)).2 * σ * (down f g s k).2⁻¹))

variable [DecidableEq S] {E : Glue S (Fin 3)} {f g : S}

/-- The outer edges of the two new triangles are the outer edges of the two old ones. -/
theorem down_inj (hfg : f ≠ g) {s s' : S} {k k' : Fin 3} (h : ¬Diag f g s k) (h' : ¬Diag f g s' k')
    (h1 : (down f g s k).1 = (down f g s' k').1)
    (h2 : (down f g s k).2 k = (down f g s' k').2 k') : s = s' ∧ k = k' := by
  have hk : ∀ {k : Fin 3}, k ≠ 2 → k = 0 ∨ k = 1 := by decide
  have a0 : (finRotate 3) 0 = 1 := by decide
  have a1 : (Equiv.swap (0 : Fin 3) 2) 1 = 1 := by decide
  have a2 : (Equiv.swap (1 : Fin 3) 2) 0 = 0 := by decide
  have a3 : (finRotate 3)⁻¹ 1 = 0 := by decide
  have h10 : (1 : Fin 3) ≠ 0 := by decide
  unfold down at h1 h2
  by_cases hf : s = f
  · have hk1 := hk fun e => h ⟨.inl hf, e⟩
    by_cases hf' : s' = f
    · have hk2 := hk fun e => h' ⟨.inl hf', e⟩
      refine ⟨hf.trans hf'.symm, ?_⟩
      rcases hk1 with rfl | rfl <;> rcases hk2 with rfl | rfl
      · rfl
      · simp [hf, hf', hfg.symm] at h1
      · simp [hf, hf', hfg] at h1
      · rfl
    · by_cases hg' : s' = g
      · have hk2 := hk fun e => h' ⟨.inr hg', e⟩
        rcases hk1 with rfl | rfl <;> rcases hk2 with rfl | rfl
        · simp only [hf, hg', if_true, if_neg hfg.symm] at h2
          exact absurd (a0.symm.trans (h2.trans a2)) h10
        · simp [hf, hg', hfg.symm] at h1
        · simp [hf, hg', hfg.symm, hfg] at h1
        · simp only [hf, hg', if_true, if_neg hfg.symm, if_neg h10] at h2
          exact absurd (a1.symm.trans (h2.trans a3)) h10
      · rcases hk1 with rfl | rfl
        · simp only [hf, if_true, if_neg hf', if_neg hg'] at h1; exact absurd h1.symm hg'
        · simp only [hf, if_true, if_neg hf', if_neg hg', if_neg h10] at h1; exact absurd h1.symm hf'
  · by_cases hg : s = g
    · have hk1 := hk fun e => h ⟨.inr hg, e⟩
      by_cases hf' : s' = f
      · have hk2 := hk fun e => h' ⟨.inl hf', e⟩
        rcases hk1 with rfl | rfl <;> rcases hk2 with rfl | rfl
        · simp only [hg, hf', if_true, if_neg hfg.symm] at h2
          exact absurd (a0.symm.trans (h2.symm.trans a2)) h10
        · simp [hg, hf', hfg.symm] at h1
        · simp [hg, hf', hfg.symm, hfg] at h1
        · simp only [hg, hf', if_true, if_neg hfg.symm, if_neg h10] at h2
          exact absurd (a1.symm.trans (h2.symm.trans a3)) h10
      · by_cases hg' : s' = g
        · have hk2 := hk fun e => h' ⟨.inr hg', e⟩
          refine ⟨hg.trans hg'.symm, ?_⟩
          rcases hk1 with rfl | rfl <;> rcases hk2 with rfl | rfl
          · rfl
          · simp [hg, hg', hfg.symm] at h1
          · simp [hg, hg', hfg.symm, hfg] at h1
          · rfl
        · rcases hk1 with rfl | rfl
          · simp only [hg, if_true, if_neg hfg.symm, if_neg hf', if_neg hg'] at h1
            exact absurd h1.symm hg'
          · simp only [hg, if_true, if_neg hfg.symm, if_neg hf', if_neg hg', if_neg h10] at h1
            exact absurd h1.symm hf'
    · by_cases hf' : s' = f
      · have hk2 := hk fun e => h' ⟨.inl hf', e⟩
        rcases hk2 with rfl | rfl
        · simp only [hf', if_true, if_neg hf, if_neg hg] at h1; exact absurd h1 hg
        · simp only [hf', if_true, if_neg hf, if_neg hg, if_neg h10] at h1; exact absurd h1 hf
      · by_cases hg' : s' = g
        · have hk2 := hk fun e => h' ⟨.inr hg', e⟩
          rcases hk2 with rfl | rfl
          · simp only [hg', if_true, if_neg hfg.symm, if_neg hf, if_neg hg] at h1; exact absurd h1 hg
          · simp only [hg', if_true, if_neg hfg.symm, if_neg hf, if_neg hg, if_neg h10] at h1
            exact absurd h1 hf
        · simp only [if_neg hf, if_neg hg, if_neg hf', if_neg hg'] at h1 h2
          exact ⟨h1, h2⟩

/-- Every outer edge of the two old triangles carries an outer edge of a new one, and `down` leads to no
diagonal. -/
theorem exists_down (hfg : f ≠ g) :
    (∀ s k, ¬Diag f g s k → ∃ s' k', ¬Diag f g s' k' ∧ (down f g s' k').1 = s ∧
      (down f g s' k').2 k' = k) ∧
    ∀ s k, ¬Diag f g s k → ¬Diag f g (down f g s k).1 ((down f g s k).2 k) := by
  have hk : ∀ {k : Fin 3}, k ≠ 2 → k = 0 ∨ k = 1 := by decide
  have h10 : (1 : Fin 3) ≠ 0 := by decide
  constructor
  · intro s k h
    by_cases hf : s = f
    · rcases hk fun e => h ⟨.inl hf, e⟩ with rfl | rfl
      · refine ⟨g, 1, fun h => absurd h.2 (by decide), ?_⟩
        simp only [down, if_neg hfg.symm, if_true, if_neg h10]
        exact ⟨hf.symm, by decide⟩
      · refine ⟨f, 1, fun h => absurd h.2 (by decide), ?_⟩
        simp only [down, if_true, if_neg h10]
        exact ⟨hf.symm, by decide⟩
    · by_cases hg : s = g
      · rcases hk fun e => h ⟨.inr hg, e⟩ with rfl | rfl
        · refine ⟨g, 0, fun h => absurd h.2 (by decide), ?_⟩
          simp only [down, if_neg hfg.symm, if_true]
          exact ⟨hg.symm, by decide⟩
        · refine ⟨f, 0, fun h => absurd h.2 (by decide), ?_⟩
          simp only [down, if_true]
          exact ⟨hg.symm, by decide⟩
      · refine ⟨s, k, h, ?_⟩
        simp only [down, if_neg hf, if_neg hg]
        exact ⟨trivial, rfl⟩
  · intro s k h
    by_cases hf : s = f
    · rcases hk fun e => h ⟨.inl hf, e⟩ with rfl | rfl
      · simp only [down, hf, if_true]; exact fun h => absurd h.2 (by decide)
      · simp only [down, hf, if_true, if_neg h10]; exact fun h => absurd h.2 (by decide)
    · by_cases hg : s = g
      · rcases hk fun e => h ⟨.inr hg, e⟩ with rfl | rfl
        · simp only [down, hg, if_true, if_neg hfg.symm]; exact fun h => absurd h.2 (by decide)
        · simp only [down, hg, if_true, if_neg hfg.symm, if_neg h10]
          exact fun h => absurd h.2 (by decide)
      · simp only [down, if_neg hf, if_neg hg]
        exact fun h' => h h'

/-- **The flipped surface is a closed surface.** -/
theorem IsSurf.flip (h : IsSurf E) (hfg : f ≠ g) (hd : E f 2 g 1) : IsSurf (E.flip f g) where
  symm {s k s' σ} e := by
    rcases e with ⟨hk, hσ, e⟩ | ⟨h1, h2, e⟩
    · subst hk hσ
      exact .inl ⟨rfl, inv_one, e.symm.imp And.symm And.symm⟩
    · have hk : σ⁻¹ (σ k) = k := σ.symm_apply_apply k
      refine .inr ⟨h2, by rwa [hk], ?_⟩
      have e := h.symm e
      rw [hk]
      convert e using 1
      · exact (congrArg (fun x => (down f g s' (σ k)).2 (σ x))
          ((down f g s k).2.symm_apply_apply k)).symm
      · simp only [mul_inv_rev, inv_inv, mul_assoc]
  unique {s k s' s'' σ τ} e e' := by
    have hns : ∀ {s s' : S} {k : Fin 3}, k = 2 → ((s = f ∧ s' = g) ∨ (s = g ∧ s' = f)) → Diag f g s k :=
      fun h1 h2 => ⟨h2.imp And.left And.left, h1⟩
    rcases e with ⟨hk, hσ, e⟩ | ⟨h1, h2, e⟩ <;> rcases e' with ⟨hk', hσ', e'⟩ | ⟨h1', h2', e'⟩
    · refine ⟨?_, hσ.trans hσ'.symm⟩
      rcases e with ⟨a, b⟩ | ⟨a, b⟩ <;> rcases e' with ⟨a', b'⟩ | ⟨a', b'⟩
      · exact b.trans b'.symm
      · exact absurd (a.symm.trans a') hfg
      · exact absurd (a'.symm.trans a) hfg
      · exact b.trans b'.symm
    · exact absurd (hns hk e) h1'
    · exact absurd (hns hk' e') h1
    · obtain ⟨a, b⟩ := h.unique e e'
      have b := mul_right_cancel b
      have hk : σ k = τ k ∧ s' = s'' := by
        have := down_inj hfg h2 h2' a (Equiv.congr_fun b k)
        exact ⟨this.2, this.1⟩
      obtain ⟨hk, rfl⟩ := hk
      rw [hk] at b
      exact ⟨rfl, mul_left_cancel b⟩
  total s k := by
    by_cases hs : Diag f g s k
    · obtain ⟨hs | hs, hk⟩ := hs
      · exact ⟨g, 1, .inl ⟨hk, rfl, .inl ⟨hs, rfl⟩⟩⟩
      · exact ⟨f, 1, .inl ⟨hk, rfl, .inr ⟨hs, rfl⟩⟩⟩
    · obtain ⟨s₁, σ₁, e⟩ := h.total (down f g s k).1 ((down f g s k).2 k)
      have hn : ¬Diag f g s₁ (σ₁ ((down f g s k).2 k)) := fun hn => by
        have e' := h.symm e
        have hd' : E g 2 f 1 := h.symm hd
        have := (exists_down hfg).2 s k hs
        obtain ⟨hn | hn, h2⟩ := hn
        · rw [hn, h2] at e'
          obtain ⟨a, b⟩ := h.unique e' hd
          refine this ⟨.inr a, ?_⟩
          have h3 : σ₁⁻¹ (σ₁ ((down f g s k).2 k)) = (down f g s k).2 k := σ₁.symm_apply_apply _
          rw [b, h2] at h3
          exact h3.symm
        · rw [hn, h2] at e'
          obtain ⟨a, b⟩ := h.unique e' hd'
          refine this ⟨.inl a, ?_⟩
          have h3 : σ₁⁻¹ (σ₁ ((down f g s k).2 k)) = (down f g s k).2 k := σ₁.symm_apply_apply _
          rw [b, h2] at h3
          exact h3.symm
      obtain ⟨s', k', h1, h2, h3⟩ := (exists_down hfg).1 _ _ hn
      let σ := (down f g s' k').2⁻¹ * σ₁ * (down f g s k).2
      have hσ : σ k = k' := (down f g s' k').2.symm_apply_eq.2 h3.symm
      refine ⟨s', σ, .inr ⟨hs, by rwa [hσ], ?_⟩⟩
      rw [hσ, h2]
      rwa [show (down f g s' k').2 * σ * (down f g s k).2⁻¹ = σ₁ by
        change (down f g s' k').2 * ((down f g s' k').2⁻¹ * σ₁ * (down f g s k).2) *
          (down f g s k).2⁻¹ = σ₁
        group]
  ne {s k s' σ} e heq := by
    obtain ⟨h1, h2⟩ := Prod.mk.inj heq
    rcases e with ⟨-, -, e⟩ | ⟨-, -, e⟩
    · rcases e with ⟨a, b⟩ | ⟨a, b⟩
      · exact hfg (a.symm.trans (h1.symm.trans b))
      · exact hfg (b.symm.trans (h1.trans a))
    · refine h.ne e (Prod.ext (by rw [h1, h2]) ?_)
      change (down f g s' (σ k)).2 (σ ((down f g s k).2⁻¹ ((down f g s k).2 k))) = _
      rw [Equiv.Perm.inv_def, Equiv.symm_apply_apply, h1, h2]

end Glue

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- A point of a triangle that is not a vertex has at most one zero coordinate. -/
theorem Point.zero_unique {a : Point (Fin 3) R 2} {j k : Fin 3} (hj : a.coord j = 0)
    (hk : a.coord k = 0) : j = k := by
  by_contra h
  have h1 : (Finset.univ.filter fun i => a.coord i ≠ 0) ⊆ {j, k}ᶜ := fun i hi => by
    rw [Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton]
    rintro (rfl | rfl)
    · exact (Finset.mem_filter.1 hi).2 hj
    · exact (Finset.mem_filter.1 hi).2 hk
  have h2 := a.card.trans (Finset.card_le_card h1)
  rw [Finset.card_compl, Finset.card_pair h] at h2
  exact absurd h2 (by decide)

/-- `μ` respects the gluing `E`. -/
def Respects {X : Type*} (R : Type*) [CommRing R] [LinearOrder R] (E : Glue S (Fin 3))
    (μ : S → Point (Fin 3) R 2 → X) : Prop :=
  ∀ s k s' σ, E s k s' σ → ∀ a : Point (Fin 3) R 2, a.coord k = 0 → μ s a = μ s' (a.map σ)

/-- Glued points go to the same point. -/
theorem Respects.of_rel {X : Type*} {E : Glue S (Fin 3)} {μ : S → Point (Fin 3) R 2 → X}
    (h : Respects R E μ) {u v : S × Point (Fin 3) R 2} (huv : Glue.Rel E u v) : μ u.1 u.2 = μ v.1 v.2 := by
  induction huv with
  | rel u v h' =>
    obtain ⟨hE, hk⟩ := h'
    exact h _ _ _ _ hE _ hk
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

/-- Renaming the vertices of the triangles. -/
theorem respects_relab {X : Type*} {E : Glue S (Fin 3)} {μ : S → Point (Fin 3) R 2 → X}
    (ρ : S → Equiv.Perm (Fin 3)) :
    Respects R (E.relab ρ) (fun s a => μ s (a.map (ρ s))) ↔ Respects R E μ := by
  constructor
  · intro h s k s' σ e a ha
    have hk : ρ s ((ρ s)⁻¹ k) = k := (ρ s).apply_symm_apply k
    have := h s ((ρ s)⁻¹ k) s' ((ρ s')⁻¹ * σ * ρ s) (by
      change E _ _ _ (ρ s' * ((ρ s')⁻¹ * σ * ρ s) * (ρ s)⁻¹)
      rw [hk]
      rwa [show ρ s' * ((ρ s')⁻¹ * σ * ρ s) * (ρ s)⁻¹ = σ by group]) (a.map (ρ s)⁻¹) (by
        change a.coord (ρ s ((ρ s)⁻¹ k)) = 0
        rw [hk]; exact ha)
    convert this using 1
    · exact congrArg _ (Point.ext (funext fun i => congrArg a.coord ((ρ s).apply_symm_apply i).symm))
    · refine congrArg _ (Point.ext (funext fun i => congrArg a.coord ?_))
      change σ⁻¹ i = (ρ s * ((ρ s')⁻¹ * σ * ρ s)⁻¹ * (ρ s')⁻¹) i
      exact Equiv.congr_fun (by group) i
  · intro h s k s' σ e a ha
    refine (h _ _ _ _ e (a.map (ρ s)) ((map_coord _ _ _).trans ha)).trans ?_
    refine congrArg _ (Point.ext (funext fun i => congrArg a.coord ?_))
    change ((ρ s)⁻¹ * (ρ s' * σ * (ρ s)⁻¹)⁻¹) i = (σ⁻¹ * (ρ s')⁻¹) i
    exact Equiv.congr_fun (by group) i

theorem IsMarked.relab {Z : Type*} {μ : S → Point (Fin 3) R 2 → Z} (h : IsMarked μ)
    (ρ : S → Equiv.Perm (Fin 3)) : IsMarked fun s a => μ s (a.map (ρ s)) := by
  have inj : ∀ s {a a' : Point (Fin 3) R 2}, a.map (ρ s) = a'.map (ρ s) → a = a' := fun s a a' e =>
    Point.ext (funext fun i => by
      have := congrFun (congrArg coord e) (ρ s i)
      rwa [map_coord, map_coord] at this)
  refine ⟨fun {s s' a a'} ha e => ?_, fun u v w huv huw => ?_, fun z => ?_⟩
  · obtain ⟨rfl, h2⟩ := h.one (a := a.map (ρ s)) (fun i => ha _) e
    exact ⟨rfl, inj s h2⟩
  · have key : ∀ {u v : S × Point (Fin 3) R 2}, (u.1, u.2.map (ρ u.1)) = (v.1, v.2.map (ρ v.1)) →
        u = v := by
      rintro ⟨s, a⟩ ⟨s', a'⟩ e
      obtain ⟨h1, h2⟩ := Prod.mk.inj e
      dsimp only at h1 h2
      subst h1
      rw [inj s h2]
    exact (h.two (u.1, u.2.map (ρ u.1)) (v.1, v.2.map (ρ v.1)) (w.1, w.2.map (ρ w.1)) huv huw).imp key
      (Or.imp key key)
  · obtain ⟨s, a, rfl⟩ := h.surj z
    exact ⟨s, a.map (ρ s)⁻¹, congrArg _ (Point.ext (funext fun i =>
      congrArg a.coord ((ρ s).apply_symm_apply i)))⟩

namespace Glue.IsSurf

variable {E : Glue S (Fin 3)}

/-- At most two points of a closed surface are glued to each other. -/
theorem rel (h : IsSurf E) {u v : S × Point (Fin 3) R 2} (huv : Rel E u v) :
    u = v ∨ ∃ k σ, E u.1 k v.1 σ ∧ u.2.coord k = 0 ∧ v.2 = u.2.map σ := by
  induction huv with
  | rel u v h =>
    obtain ⟨hE, hk⟩ := h
    exact .inr ⟨_, _, hE, hk, rfl⟩
  | refl u => exact .inl rfl
  | symm u v _ ih =>
    rcases ih with rfl | ⟨k, σ, hE, hk, hv⟩
    · exact .inl rfl
    · refine .inr ⟨σ k, σ⁻¹, h.symm hE, by rw [hv, map_coord]; exact hk, ?_⟩
      rw [hv]
      exact Point.ext (funext fun i => congrArg u.2.coord (σ.symm_apply_apply i).symm)
  | trans u v w _ _ ih ih' =>
    rcases ih with rfl | ⟨k, σ, hE, hk, hv⟩
    · exact ih'
    · rcases ih' with rfl | ⟨k', σ', hE', hk', hw⟩
      · exact .inr ⟨k, σ, hE, hk, hv⟩
      · have hk1 : v.2.coord (σ k) = 0 := by rw [hv, map_coord]; exact hk
        have e := Point.zero_unique hk1 hk'
        rw [← e] at hE'
        obtain ⟨h1, h2⟩ := h.unique (h.symm hE) hE'
        refine .inl (Prod.ext h1 ?_)
        rw [hw, ← h2, hv]
        exact Point.ext (funext fun i => congrArg u.2.coord (σ.symm_apply_apply i).symm)

/-- **A closed surface is triangulated by its triangles.** -/
theorem isMarked (h : IsSurf E) {Z : Type*} {μ : S → Point (Fin 3) R 2 → Z}
    (hμ : ∀ s a s' a', μ s a = μ s' a' ↔ Rel E (s, a) (s', a')) (hs : ∀ z, ∃ s a, μ s a = z) :
    IsMarked μ where
  one {s s' a a'} ha e := by
    rcases h.rel ((hμ _ _ _ _).1 e) with e | ⟨k, σ, -, hk, -⟩
    · exact Prod.mk.inj e
    · exact absurd hk (ha k)
  two u v w huv huw := by
    rcases h.rel ((hμ u.1 u.2 v.1 v.2).1 huv) with e | ⟨k, σ, hE, hk, hv⟩
    · exact .inl e
    · rcases h.rel ((hμ u.1 u.2 w.1 w.2).1 huw) with e | ⟨k', σ', hE', hk', hw⟩
      · exact .inr (.inl e)
      · obtain rfl := Point.zero_unique hk hk'
        obtain ⟨h1, h2⟩ := h.unique hE hE'
        exact .inr (.inr (Prod.ext h1 (by rw [hv, hw, h2])))
  surj := hs

/-- **Only glued points coincide** in a triangulation that respects the gluing. -/
theorem rel_of_eq (h : IsSurf E) {Z : Type*} {μ : S → Point (Fin 3) R 2 → Z} (hμ : IsMarked μ)
    (hE : Respects R E μ) {s s' : S} {a a' : Point (Fin 3) R 2} (e : μ s a = μ s' a') :
    Rel E (s, a) (s', a') := by
  by_cases ha : ∃ k, a.coord k = 0
  · obtain ⟨k, hk⟩ := ha
    obtain ⟨s₁, σ, hs⟩ := h.total s k
    have hst : Rel E (s, a) (s₁, a.map σ) := Relation.EqvGen.rel _ _ (.mk hs hk)
    rcases hμ.two (s, a) (s₁, a.map σ) (s', a') (hE _ _ _ _ hs a hk) e with h1 | h1 | h1
    · obtain ⟨h1, h2⟩ := Prod.mk.inj h1
      refine absurd (Prod.ext h1.symm ?_) (h.ne hs)
      refine Point.zero_unique (a := a) ?_ hk
      exact (congrFun (congrArg coord h2) (σ k)).trans ((map_coord _ _ _).trans hk)
    · rw [h1]; exact Rel.refl _
    · rw [← h1]; exact hst
  · obtain ⟨rfl, rfl⟩ := hμ.one (fun k hk => ha ⟨k, hk⟩) e
    exact Rel.refl _

end Glue.IsSurf

/-- **Maps before and after a flip.** `ν` is a map on the triangles of a surface, `ν'` one on the triangles
after the flip, and `u` is a map on the tetrahedron between them. -/
structure FlipMaps [IsStrictOrderedRing R] {X : Type*} (f g : S) (u : Point (Fin 4) R 2 → X)
    (ν ν' : S → Point (Fin 3) R 2 → X) : Prop where
  bot_f : ∀ a, ν f a = u (face a)
  bot_g : ∀ a, ν g a = u ((face a).map permB₂)
  top_f : ∀ a, ν' f a = u ((face a).map permT₁)
  top_g : ∀ a, ν' g a = u ((face a).map permT₀)
  other : ∀ s a, s ≠ f → s ≠ g → ν' s a = ν s a

namespace FlipMaps

variable [IsStrictOrderedRing R] [DecidableEq S] {X : Type*} {f g : S} {u : Point (Fin 4) R 2 → X}
  {ν ν' : S → Point (Fin 3) R 2 → X} {E : Glue S (Fin 3)}

/-- The outer edges stay where they are. -/
theorem eq_down (h : FlipMaps f g u ν ν') (hfg : f ≠ g) {s : S} {k : Fin 3} (hs : ¬Glue.Diag f g s k)
    {a : Point (Fin 3) R 2} (ha : a.coord k = 0) :
    ν' s a = ν (Glue.down f g s k).1 (a.map (Glue.down f g s k).2) := by
  have hk : ∀ {k : Fin 3}, k ≠ 2 → k = 0 ∨ k = 1 := by decide
  have h10 : (1 : Fin 3) ≠ 0 := by decide
  by_cases hf : s = f
  · subst hf
    rcases hk fun e => hs ⟨.inl rfl, e⟩ with rfl | rfl
    · simp only [Glue.down, if_true]
      rw [h.top_f, h.bot_g]
      refine congrArg u (Point.ext ?_)
      rw [(face_coords a).2.1, (face_coords _).1]
      funext i
      fin_cases i
      · rfl
      · exact ha.symm
      · exact ha
      · rfl
    · simp only [Glue.down, if_true, if_neg h10]
      rw [h.top_f, h.bot_f]
      refine congrArg u (Point.ext ?_)
      rw [(face_coords a).2.1, face_coord]
      funext i
      fin_cases i
      · rfl
      · exact ha.symm
      · rfl
      · exact ha
  · by_cases hg : s = g
    · subst hg
      rcases hk fun e => hs ⟨.inr rfl, e⟩ with rfl | rfl
      · simp only [Glue.down, if_neg hf, if_true]
        rw [h.top_g, h.bot_g]
        refine congrArg u (Point.ext ?_)
        rw [(face_coords a).2.2, (face_coords _).1]
        funext i
        fin_cases i
        · exact ha.symm
        · rfl
        · exact ha
        · rfl
      · simp only [Glue.down, if_neg hf, if_true, if_neg h10]
        rw [h.top_g, h.bot_f]
        refine congrArg u (Point.ext ?_)
        rw [(face_coords a).2.2, face_coord]
        funext i
        fin_cases i
        · exact ha.symm
        · rfl
        · rfl
        · exact ha
    · simp only [Glue.down, if_neg hf, if_neg hg]
      exact h.other s a hf hg

theorem diag_eq (a : Point (Fin 3) R 2) (ha : a.coord 2 = 0) :
    face a = (face a).map permB₂ ∧ (face a).map permT₁ = (face a).map permT₀ := by
  constructor
  · refine Point.ext ?_
    rw [face_coord, (face_coords a).1, ha]
  · refine Point.ext ?_
    rw [(face_coords a).2.1, (face_coords a).2.2, ha]

/-- **Going up**: the new triangles respect the flipped surface when the old ones respect the old one. -/
theorem up (h : FlipMaps f g u ν ν') (hfg : f ≠ g) (hE : Respects R E ν) :
    Respects R (E.flip f g) ν' := by
  rintro s k s' σ (⟨rfl, rfl, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨h1, h2, e⟩) a ha
  · change _ = ν' _ a
    rw [h.top_f, h.top_g, (diag_eq a ha).2]
  · change _ = ν' _ a
    rw [h.top_f, h.top_g, (diag_eq a ha).2]
  · rw [h.eq_down hfg h1 ha, h.eq_down hfg h2 (a := a.map σ) ((map_coord _ _ _).trans ha),
      hE _ _ _ _ e _ ((map_coord _ _ _).trans ha)]
    refine congrArg _ (Point.ext (funext fun i => congrArg a.coord ?_))
    change (Glue.down f g s k).2⁻¹ (((Glue.down f g s' (σ k)).2 * σ * (Glue.down f g s k).2⁻¹)⁻¹ i) =
      σ⁻¹ ((Glue.down f g s' (σ k)).2⁻¹ i)
    rw [← Equiv.Perm.mul_apply, ← Equiv.Perm.mul_apply]
    exact Equiv.congr_fun (by group) i

/-- **Going down**: the old triangles respect the old surface when the new ones respect the new one. The
flipped edge lies in the tetrahedron, and every other edge is still an edge. -/
theorem below (h : FlipMaps f g u ν ν') (hfg : f ≠ g) (hS : E.IsSurf) (hd : E f 2 g 1)
    (hE : Respects R (E.flip f g) ν') : Respects R E ν := by
  intro s k s' σ e a ha
  have hdf : ∀ a : Point (Fin 3) R 2, a.coord 2 = 0 → ν f a = ν g a := fun a ha => by
    rw [h.bot_f, h.bot_g, ← (diag_eq a ha).1]
  by_cases hs : Glue.Diag f g s k
  · obtain ⟨rfl | rfl, rfl⟩ := hs
    · obtain ⟨rfl, rfl⟩ := hS.unique e hd
      exact hdf a ha
    · obtain ⟨rfl, rfl⟩ := hS.unique e (hS.symm hd)
      exact (hdf a ha).symm
  · by_cases hs' : Glue.Diag f g s' (σ k)
    · refine absurd ?_ hs
      have e' := hS.symm e
      have hk : σ⁻¹ (σ k) = k := σ.symm_apply_apply k
      obtain ⟨rfl | rfl, h2⟩ := hs'
      · rw [h2] at e' hk
        obtain ⟨rfl, h3⟩ := hS.unique e' hd
        rw [h3] at hk
        exact ⟨.inr rfl, hk.symm⟩
      · rw [h2] at e' hk
        obtain ⟨rfl, h3⟩ := hS.unique e' (hS.symm hd)
        rw [h3] at hk
        exact ⟨.inl rfl, hk.symm⟩
    · obtain ⟨t, j, h1, h2, h3⟩ := (Glue.exists_down hfg).1 s k hs
      obtain ⟨t', j', h1', h2', h3'⟩ := (Glue.exists_down hfg).1 _ _ hs'
      let ρ := (Glue.down f g t j).2
      let ρ' := (Glue.down f g t' j').2
      let τ := ρ'⁻¹ * σ * ρ
      have hτ : τ j = j' := by
        change ρ'⁻¹ (σ (ρ j)) = j'
        rw [show ρ j = k from h3]
        exact ρ'.symm_apply_eq.2 h3'.symm
      have hE' : E.flip f g t j t' τ := .inr ⟨h1, by rwa [hτ], by
        rw [hτ, h2, h2', h3]
        rwa [show (Glue.down f g t' j').2 * τ * (Glue.down f g t j).2⁻¹ = σ by
          change ρ' * (ρ'⁻¹ * σ * ρ) * ρ⁻¹ = σ
          group]⟩
      let b := a.map ρ⁻¹
      have hb : b.coord j = 0 := by
        change a.coord (ρ j) = 0
        rw [show ρ j = k from h3]; exact ha
      have e1 := h.eq_down hfg h1 hb
      have e2 := h.eq_down hfg h1' (a := b.map τ) (by rw [← hτ, map_coord]; exact hb)
      have e3 := hE _ _ _ _ hE' b hb
      rw [e1, e2, h2, h2'] at e3
      convert e3 using 1
      · exact congrArg _ (Point.ext (funext fun i =>
          congrArg a.coord (ρ.apply_symm_apply i).symm))
      · refine congrArg _ (Point.ext (funext fun i => congrArg a.coord ?_))
        change σ⁻¹ i = ρ (τ⁻¹ (ρ'⁻¹ i))
        rw [← Equiv.Perm.mul_apply, ← Equiv.Perm.mul_apply]
        exact Equiv.congr_fun (by change _ = ρ * (ρ'⁻¹ * σ * ρ)⁻¹ * ρ'⁻¹; group) i

end FlipMaps

end QOU.Core.SimplexGluing
