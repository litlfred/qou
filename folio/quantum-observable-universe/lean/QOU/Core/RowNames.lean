import QOU.Core.SurfaceBlock

/-!
# QOU.Core.RowNames — the tetrahedra of one crossing, and what they are glued to

A crossing with the letter `b` consists of three tetrahedra, north, inner and south, that are glued on by the
three flips of `chain_block`, with the vertices numbered by `cornerPerm b`. `TopMaps` says that a map on the
triangles after a flip is given by the tetrahedron on the two new triangles, and unchanged on the others.

* `row_top`: after the three flips the four triangles are the faces `1`, `0` of the south tetrahedron, the face
  `0` of the inner one, and the triangle `3` from before.
* `row_bottom`: the three tetrahedra fit onto the surfaces exactly when the first three triangles are the faces
  `0`, `1` of the north tetrahedron and the face `1` of the inner one, and the three tetrahedra are glued to
  each other as in the table of a 2-bridge word.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Y S : Type*}

/-- The triangles after a flip: two are the top of the tetrahedron, the others are unchanged. -/
structure TopMaps (f g : S) (u : Point (Fin 4) R 2 → Y) (ν ν' : S → Point (Fin 3) R 2 → Y) : Prop where
  top_f : ∀ a, ν' f a = u ((face a).map permT₁)
  top_g : ∀ a, ν' g a = u ((face a).map permT₀)
  other : ∀ s a, s ≠ f → s ≠ g → ν' s a = ν s a

/-- The vertices of the north, the inner and the south tetrahedron. -/
def cornerPerm (b : Bool) (j : Fin 3) : Equiv.Perm (Fin 4) :=
  ![permT₀,
    if b then ⟨![2, 0, 3, 1], ![1, 3, 0, 2], by decide, by decide⟩
      else ⟨![3, 0, 2, 1], ![1, 3, 2, 0], by decide, by decide⟩,
    if b then Equiv.swap 2 3 else Equiv.swap 0 1] j

/-- The triangles counted from the end where the flips are made. -/
def slot (b : Bool) (s : Fin 4) : Fin 4 := if b then Fin.rev s else s

variable {b : Bool} {uN uI uS : Point (Fin 4) R 2 → Y} {C W₁ W₂ W₃ : Fin 4 → Point (Fin 3) R 2 → Y}

/-- **The triangles after the three flips.** -/
theorem row_top
    (h₁ : TopMaps (Glue.blockF b 0) (Glue.blockG b 0) (fun p => uN (p.map (cornerPerm b 0))) C W₁)
    (h₂ : TopMaps (Glue.blockF b 1) (Glue.blockG b 1) (fun p => uI (p.map (cornerPerm b 1)))
      (fun s a => W₁ s (a.map (Glue.blockρ b 0 s))) W₂)
    (h₃ : TopMaps (Glue.blockF b 2) (Glue.blockG b 2) (fun p => uS (p.map (cornerPerm b 2)))
      (fun s a => W₂ s (a.map (Glue.blockρ b 1 s))) W₃) (a : Point (Fin 3) R 2) :
    W₃ (slot b 0) (a.map (Glue.blockρ b 2 (slot b 0))) = uS ((face a).map permT₁) ∧
    W₃ (slot b 1) (a.map (Glue.blockρ b 2 (slot b 1))) = uS ((face a).map permT₀) ∧
    W₃ (slot b 2) (a.map (Glue.blockρ b 2 (slot b 2))) = uI ((face a).map permT₀) ∧
    W₃ (slot b 3) (a.map (Glue.blockρ b 2 (slot b 3))) = C (slot b 3) a := by
  cases b
  · refine ⟨?_, ?_, ?_, ?_⟩
    · refine (h₃.top_g _).trans (congrArg uS (Point.ext (funext fun i => ?_)))
      fin_cases i <;> rfl
    · refine (h₃.top_f _).trans (congrArg uS (Point.ext (funext fun i => ?_)))
      fin_cases i <;> rfl
    · refine (h₃.other 2 _ (by decide) (by decide)).trans ((h₂.top_f _).trans
        (congrArg uI (Point.ext (funext fun i => ?_))))
      fin_cases i <;> rfl
    · refine (h₃.other 3 _ (by decide) (by decide)).trans ((h₂.other 3 _ (by decide) (by decide)).trans
        ((h₁.other 3 _ (by decide) (by decide)).trans (congrArg (C 3) (Point.ext (funext fun i => ?_)))))
      fin_cases i <;> rfl
  · refine ⟨?_, ?_, ?_, ?_⟩
    · refine (h₃.top_f _).trans (congrArg uS (Point.ext (funext fun i => ?_)))
      fin_cases i <;> rfl
    · refine (h₃.top_g _).trans (congrArg uS (Point.ext (funext fun i => ?_)))
      fin_cases i <;> rfl
    · refine (h₃.other 1 _ (by decide) (by decide)).trans ((h₂.top_f _).trans
        (congrArg uI (Point.ext (funext fun i => ?_))))
      fin_cases i <;> rfl
    · refine (h₃.other 0 _ (by decide) (by decide)).trans ((h₂.other 0 _ (by decide) (by decide)).trans
        ((h₁.other 0 _ (by decide) (by decide)).trans (congrArg (C 0) (Point.ext (funext fun i => ?_)))))
      fin_cases i <;> rfl

/-- Every point of a face of the tetrahedron comes from the triangle. -/
theorem exists_face_map (σ : Equiv.Perm (Fin 4)) (x : Point (Fin 4) R 2) (h : x.coord (σ 3) = 0) :
    ∃ a, (face a).map σ = x := by
  obtain ⟨a, ha⟩ := exists_face (x.map σ⁻¹) h
  exact ⟨a, by rw [ha]; exact Point.ext (funext fun i => congrArg x.coord (σ.apply_symm_apply i))⟩

/-- **What the three tetrahedra are glued to.** -/
theorem row_bottom
    (h₁ : TopMaps (Glue.blockF b 0) (Glue.blockG b 0) (fun p => uN (p.map (cornerPerm b 0))) C W₁)
    (h₂ : TopMaps (Glue.blockF b 1) (Glue.blockG b 1) (fun p => uI (p.map (cornerPerm b 1)))
      (fun s a => W₁ s (a.map (Glue.blockρ b 0 s))) W₂)
    (h₃ : TopMaps (Glue.blockF b 2) (Glue.blockG b 2) (fun p => uS (p.map (cornerPerm b 2)))
      (fun s a => W₂ s (a.map (Glue.blockρ b 1 s))) W₃) :
    (FlipMaps (Glue.blockF b 0) (Glue.blockG b 0) (fun p => uN (p.map (cornerPerm b 0))) C W₁ ∧
      FlipMaps (Glue.blockF b 1) (Glue.blockG b 1) (fun p => uI (p.map (cornerPerm b 1)))
        (fun s a => W₁ s (a.map (Glue.blockρ b 0 s))) W₂ ∧
      FlipMaps (Glue.blockF b 2) (Glue.blockG b 2) (fun p => uS (p.map (cornerPerm b 2)))
        (fun s a => W₂ s (a.map (Glue.blockρ b 1 s))) W₃) ↔
    (∀ a, C (slot b 0) a = uN ((face a).map permT₀)) ∧
    (∀ a, C (slot b 1) a = uN ((face a).map permT₁)) ∧
    (∀ a, C (slot b 2) a = uI ((face a).map permT₁)) ∧
    (∀ x : Point (Fin 4) R 2, x.coord (if b then 2 else 3) = 0 → uN x = uI (x.map (Equiv.swap 2 3))) ∧
    (∀ x : Point (Fin 4) R 2, x.coord (if b then 3 else 2) = 0 → uN x = uS (x.map (Equiv.swap 2 3))) ∧
    ∀ x : Point (Fin 4) R 2, x.coord (if b then 2 else 3) = 0 → uI x = uS (x.map (Equiv.swap 2 3)) := by
  -- The two maps of a face given by the flips, compared with the two maps of the table.
  have key : ∀ {v w : Point (Fin 4) R 2 → Y} (σ τ : Equiv.Perm (Fin 4)) (j : Fin 4), σ 3 = j →
      (∀ a : Point (Fin 3) R 2, (face a).map τ = ((face a).map σ).map (Equiv.swap 2 3)) →
        ((∀ a, v ((face a).map σ) = w ((face a).map τ)) ↔
          ∀ x : Point (Fin 4) R 2, x.coord j = 0 → v x = w (x.map (Equiv.swap 2 3))) := by
    intro v w σ τ j hj hτ
    refine ⟨fun h x hx => ?_, fun h a => ?_⟩
    · obtain ⟨a, rfl⟩ := exists_face_map σ x (hj ▸ hx)
      rw [← hτ]; exact h a
    · rw [hτ]; exact h _ (by rw [← hj, map_coord]; rfl)
  -- Renaming the vertices of a triangle changes nothing.
  have ren : ∀ {v w : Point (Fin 3) R 2 → Y} (σ : Equiv.Perm (Fin 3)),
      (∀ a : Point (Fin 3) R 2, v (a.map σ) = w (a.map σ)) ↔ ∀ a, v a = w a := by
    refine fun {v w} σ => ⟨fun h a => ?_, fun h a => h _⟩
    have e : (a.map σ⁻¹).map σ = a := Point.ext (funext fun i => congrArg a.coord (σ.apply_symm_apply i))
    rw [← e]; exact h _
  cases b
  · have b0 : (∀ a, C 0 a = uN ((face a).map (cornerPerm false 0))) ↔ ∀ a, C 0 a = uN ((face a).map permT₀) :=
      forall_congr' fun a => iff_of_eq (congrArg₂ Eq rfl (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
    have b1 : (∀ a, C 1 a = uN (((face a).map permB₂).map (cornerPerm false 0))) ↔ ∀ a, C 1 a = uN ((face a).map permT₁) :=
      forall_congr' fun a => iff_of_eq (congrArg₂ Eq rfl (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
    have b2 : (∀ a, W₁ 2 (a.map (Glue.blockρ false 0 2)) = uI ((face a).map (cornerPerm false 1))) ↔ ∀ a, C 2 a = uI ((face a).map permT₁) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (h₁.other 2 _ (by decide) (by decide))
        (congrArg uI (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (ren (v := C 2) (w := fun a => uI ((face a).map permT₁)) (finRotate 3))
    have b3 : (∀ a, W₁ 0 (a.map (Glue.blockρ false 0 0)) = uI (((face a).map permB₂).map (cornerPerm false 1))) ↔
        ∀ x : Point (Fin 4) R 2, x.coord 3 = 0 → uN x = uI (x.map (Equiv.swap 2 3)) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq ((h₁.top_f _).trans
        (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
        (congrArg uI (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (key (Equiv.swap 1 2 * Equiv.swap 0 1)
        (Equiv.swap 2 3 * Equiv.swap 1 2 * Equiv.swap 0 1)
        3 rfl fun a => Point.ext (funext fun i => by fin_cases i <;> rfl))
    have b4 : (∀ a, W₂ 1 (a.map (Glue.blockρ false 1 1)) = uS ((face a).map (cornerPerm false 2))) ↔
        ∀ x : Point (Fin 4) R 2, x.coord 2 = 0 → uN x = uS (x.map (Equiv.swap 2 3)) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (((h₂.other 1 _ (by decide) (by decide)).trans (h₁.top_g _)).trans
        (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
        (congrArg uS (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (key (Equiv.swap 2 3 * Equiv.swap 0 1)
        (Equiv.swap 0 1)
        2 rfl fun a => Point.ext (funext fun i => by fin_cases i <;> rfl))
    have b5 : (∀ a, W₂ 0 (a.map (Glue.blockρ false 1 0)) = uS (((face a).map permB₂).map (cornerPerm false 2))) ↔
        ∀ x : Point (Fin 4) R 2, x.coord 3 = 0 → uI x = uS (x.map (Equiv.swap 2 3)) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq ((h₂.top_g _).trans
        (congrArg uI (Point.ext (funext fun i => by fin_cases i <;> rfl))))
        (congrArg uS (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (key (Equiv.swap 0 1)
        (Equiv.swap 2 3 * Equiv.swap 0 1)
        3 rfl fun a => Point.ext (funext fun i => by fin_cases i <;> rfl))
    constructor
    · rintro ⟨f₁, f₂, f₃⟩
      exact ⟨b0.1 f₁.bot_f, b1.1 f₁.bot_g, b2.1 f₂.bot_f, b3.1 f₂.bot_g, b4.1 f₃.bot_f, b5.1 f₃.bot_g⟩
    · rintro ⟨e₁, e₂, e₃, e₄, e₅, e₆⟩
      exact ⟨⟨b0.2 e₁, b1.2 e₂, h₁.top_f, h₁.top_g, h₁.other⟩,
        ⟨b2.2 e₃, b3.2 e₄, h₂.top_f, h₂.top_g, h₂.other⟩,
        ⟨b4.2 e₅, b5.2 e₆, h₃.top_f, h₃.top_g, h₃.other⟩⟩
  · have b0 : (∀ a, C 3 a = uN ((face a).map (cornerPerm true 0))) ↔ ∀ a, C 3 a = uN ((face a).map permT₀) :=
      forall_congr' fun a => iff_of_eq (congrArg₂ Eq rfl (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
    have b1 : (∀ a, C 2 a = uN (((face a).map permB₂).map (cornerPerm true 0))) ↔ ∀ a, C 2 a = uN ((face a).map permT₁) :=
      forall_congr' fun a => iff_of_eq (congrArg₂ Eq rfl (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
    have b2 : (∀ a, W₁ 1 (a.map (Glue.blockρ true 0 1)) = uI ((face a).map (cornerPerm true 1))) ↔ ∀ a, C 1 a = uI ((face a).map permT₁) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (h₁.other 1 _ (by decide) (by decide))
        (congrArg uI (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (ren (v := C 1) (w := fun a => uI ((face a).map permT₁)) (Equiv.swap 1 2))
    have b3 : (∀ a, W₁ 2 (a.map (Glue.blockρ true 0 2)) = uI (((face a).map permB₂).map (cornerPerm true 1))) ↔
        ∀ x : Point (Fin 4) R 2, x.coord 2 = 0 → uN x = uI (x.map (Equiv.swap 2 3)) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq ((h₁.top_g _).trans
        (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
        (congrArg uI (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (key (Equiv.swap 2 3 * Equiv.swap 1 2 * Equiv.swap 0 1)
        (Equiv.swap 1 2 * Equiv.swap 0 1)
        2 rfl fun a => Point.ext (funext fun i => by fin_cases i <;> rfl))
    have b4 : (∀ a, W₂ 3 (a.map (Glue.blockρ true 1 3)) = uS ((face a).map (cornerPerm true 2))) ↔
        ∀ x : Point (Fin 4) R 2, x.coord 3 = 0 → uN x = uS (x.map (Equiv.swap 2 3)) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq (((h₂.other 3 _ (by decide) (by decide)).trans (h₁.top_f _)).trans
        (congrArg uN (Point.ext (funext fun i => by fin_cases i <;> rfl))))
        (congrArg uS (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (key 1
        (Equiv.swap 2 3)
        3 rfl fun a => Point.ext (funext fun i => by fin_cases i <;> rfl))
    have b5 : (∀ a, W₂ 2 (a.map (Glue.blockρ true 1 2)) = uS (((face a).map permB₂).map (cornerPerm true 2))) ↔
        ∀ x : Point (Fin 4) R 2, x.coord 2 = 0 → uI x = uS (x.map (Equiv.swap 2 3)) :=
      (forall_congr' fun a => iff_of_eq (congrArg₂ Eq ((h₂.top_g _).trans
        (congrArg uI (Point.ext (funext fun i => by fin_cases i <;> rfl))))
        (congrArg uS (Point.ext (funext fun i => by fin_cases i <;> rfl))))).trans
      (key (Equiv.swap 2 3)
        1
        2 rfl fun a => Point.ext (funext fun i => by fin_cases i <;> rfl))
    constructor
    · rintro ⟨f₁, f₂, f₃⟩
      exact ⟨b0.1 f₁.bot_f, b1.1 f₁.bot_g, b2.1 f₂.bot_f, b3.1 f₂.bot_g, b4.1 f₃.bot_f, b5.1 f₃.bot_g⟩
    · rintro ⟨e₁, e₂, e₃, e₄, e₅, e₆⟩
      exact ⟨⟨b0.2 e₁, b1.2 e₂, h₁.top_f, h₁.top_g, h₁.other⟩,
        ⟨b2.2 e₃, b3.2 e₄, h₂.top_f, h₂.top_g, h₂.other⟩,
        ⟨b4.2 e₅, b5.2 e₆, h₃.top_f, h₃.top_g, h₃.other⟩⟩

end QOU.Core.SimplexGluing
