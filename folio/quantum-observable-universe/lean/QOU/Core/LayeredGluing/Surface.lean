import QOU.Core.FigureEightTable
import QOU.Core.LayeredGluing.Basic
import QOU.Core.SurfaceBlock
import QOU.Core.SurfaceReindex

/-!
# The surfaces between the layers of a cyclic word

Below each layer of `layered σ w` there is a sphere with four punctures made of four triangles: the triangles `0`, `1` are the faces `3`, `2` of the
tetrahedron `0`, and the triangles `2`, `3` are those of the tetrahedron `1`. The table `base` holds the gluing of their edges. An edge has the
slope `a`, `b` or `d = a + b`, see `slope`.

* `base_isSurf`, `base_flips`: `base` is a closed surface. After the two flips of a layer with the letter `L` it is `base` again, if the triangle
  `s` gets the name `slot L s` and its vertices are renamed by `name L s`.
* `lower u`, `middle u`, `upper u`: the triangles of the surface below a layer, between its two flips, and above it, in the image of the two
  tetrahedra under the maps `u 0`, `u 1`.
* `respects_layered_iff`: maps of the tetrahedra respect the pairings of `layered σ w` when the triangles above each layer are those below the
  next one.
* `respects_base`: if the word has both letters, then the triangles below the last layer respect `base`. The edges of the slope `d` are glued by
  the tetrahedron above them, and each of the other edges was created by the last flip of its slope.
* `carry`: an edge of the slope `a` or `b` stays in the next surface. It has the slope `d` there when the letter flips the other
  two edges of its slope next, and otherwise it keeps its slope.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.SimplexGluing QOU.Core.SimplexGluing.Point

/-! ### The tables -/

/-- The edges of the four triangles below a layer. -/
def baseFun : Fin 4 → Fin 3 → Fin 4 × Equiv.Perm (Fin 3) :=
  ![![(2, Equiv.swap 1 2), (3, (finRotate 3)⁻¹), (1, 1)], ![(2, finRotate 3), (3, Equiv.swap 0 2), (0, 1)],
    ![(0, Equiv.swap 1 2), (1, (finRotate 3)⁻¹), (3, 1)], ![(0, finRotate 3), (1, Equiv.swap 0 2), (2, 1)]]

/-- **The surface below a layer.** -/
def base : Glue (Fin 4) (Fin 3) := Glue.ofFun baseFun

/-- The slope of an edge. -/
def slope : Fin 4 → Fin 3 → Slope := ![![.a, .b, .d], ![.b, .a, .d], ![.a, .b, .d], ![.b, .a, .d]]

/-- The new name of a triangle above a layer, as a triangle below the next one. -/
def slot (L : Bool) : Equiv.Perm (Fin 4) := bif L then finRotate 4 else Equiv.swap 1 2

/-- The new names of its vertices. -/
def name (L : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  bif L then ![finRotate 3, (finRotate 3)⁻¹, finRotate 3, (finRotate 3)⁻¹]
  else ![Equiv.swap 0 2, finRotate 3, (finRotate 3)⁻¹, Equiv.swap 1 2]

/-- The edges of the triangles above a layer. -/
def nextFun (L : Bool) (s : Fin 4) (k : Fin 3) : Fin 4 × Equiv.Perm (Fin 3) :=
  let x := baseFun (slot L s) (name L s k)
  ((slot L).symm x.1, (name L ((slot L).symm x.1))⁻¹ * x.2 * name L s)

theorem ofFun_isSurf {S : Type*} {e : S → Fin 3 → S × Equiv.Perm (Fin 3)} (h : ∀ s k, e (e s k).1 ((e s k).2 k) = (s, (e s k).2⁻¹))
    (h' : ∀ s k, ((e s k).1, (e s k).2 k) ≠ (s, k)) : (Glue.ofFun e).IsSurf where
  symm {s k s' σ} i := by
    have := h s k
    rwa [show e s k = (s', σ) from i] at this
  unique i i' := Prod.mk.inj ((i : e _ _ = _).symm.trans i')
  total s k := ⟨_, _, rfl⟩
  ne {s k s' σ} i := by
    have := h' s k
    rwa [show e s k = (s', σ) from i] at this

/-- It is a closed surface. -/
theorem base_isSurf : base.IsSurf := ofFun_isSurf (by decide) (by decide)

instance (s k s' σ) : Decidable (base s k s' σ) := inferInstanceAs (Decidable (baseFun s k = (s', σ)))

instance {S : Type*} (E : Glue S (Fin 3)) [∀ s k s' σ, Decidable (E s k s' σ)] (π : Equiv.Perm S) (s k s' σ) :
    Decidable (E.reindex π s k s' σ) := inferInstanceAs (Decidable (E _ _ _ _))

/-- **After the two flips of a layer the surface is the same again**, up to the names. -/
theorem base_flips (L : Bool) : base 0 2 1 1 ∧ base.flip 0 1 2 2 3 1 ∧
    (base.flip 0 1).flip 2 3 = Glue.ofFun (nextFun L) ∧ (base.reindex (slot L)).relab (name L) = Glue.ofFun (nextFun L) := by
  have h1 : base 0 2 1 1 := by decide
  have h2 : base.flip 0 1 2 2 3 1 := by decide
  exact ⟨h1, h2, ((base_isSurf.flip (by decide) h1).flip (by decide) h2).eq_ofFun ((by decide : ∀ L s k,
      (base.flip 0 1).flip 2 3 s k (nextFun L s k).1 (nextFun L s k).2) L),
    ((base_isSurf.reindex _).relab _).eq_ofFun ((by decide : ∀ L s k,
      (base.reindex (slot L)).relab (name L) s k (nextFun L s k).1 (nextFun L s k).2) L)⟩

/-- The edges of `base` with the slope `a` if `x` holds, those with the slope `b` if `y` holds, and those with the slope `d` if `z` holds. -/
def part (x y z : Bool) : Glue (Fin 4) (Fin 3) := fun s k s' σ =>
  baseFun s k = (s', σ) ∧ ((x = true ∧ slope s k = .a) ∨ (y = true ∧ slope s k = .b) ∨ (z = true ∧ slope s k = .d))

instance (x y z s k s' σ) : Decidable (part x y z s k s' σ) := inferInstanceAs (Decidable (_ ∧ _))

theorem part_flips (x y L : Bool) {s : Fin 4} {k : Fin 3} {s' : Fin 4} {σ : Equiv.Perm (Fin 3)}
    (h : ((part (x || !L) (y || L) false).reindex (slot L)).relab (name L) s k s' σ) : ((part x y true).flip 0 1).flip 2 3 s k s' σ := by
  have h1 : (base.reindex (slot L)).relab (name L) s k s' σ := h.1
  rw [(base_flips L).2.2.2] at h1
  have key : ∀ (x y L : Bool) (s : Fin 4) (k : Fin 3),
      ((part (x || !L) (y || L) false).reindex (slot L)).relab (name L) s k (nextFun L s k).1 (nextFun L s k).2 →
      ((part x y true).flip 0 1).flip 2 3 s k (nextFun L s k).1 (nextFun L s k).2 := by decide
  have := key x y L s k
  rw [show nextFun L s k = (s', σ) from h1] at this
  exact this h

/-! ### The triangles of a layer -/

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Y : Type*}

/-- The tetrahedron to which a triangle belongs. -/
def half : Fin 4 → Fin 2 := ![0, 0, 1, 1]

/-- The position of a triangle below. -/
def lowP : Fin 4 → Equiv.Perm (Fin 4) := ![1, permB₂, 1, permB₂]

/-- The position of a triangle above. -/
def upP : Fin 4 → Equiv.Perm (Fin 4) := ![permT₁, permT₀, permT₁, permT₀]

/-- The triangles below a layer. -/
def lower (u : Fin 2 → Point (Fin 4) R 2 → Y) (s : Fin 4) (a : Point (Fin 3) R 2) : Y := u (half s) ((face a).map (lowP s))

/-- The triangles above a layer. -/
def upper (u : Fin 2 → Point (Fin 4) R 2 → Y) (s : Fin 4) (a : Point (Fin 3) R 2) : Y := u (half s) ((face a).map (upP s))

/-- The triangles between the two flips of a layer. -/
def middle (u : Fin 2 → Point (Fin 4) R 2 → Y) (s : Fin 4) : Point (Fin 3) R 2 → Y := if half s = 0 then upper u s else lower u s

theorem flipMaps_layer (u : Fin 2 → Point (Fin 4) R 2 → Y) :
    FlipMaps 0 1 (u 0) (lower u) (middle u) ∧ FlipMaps 2 3 (u 1) (middle u) (upper u) := by
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  refine ⟨⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun s a h h' => ?_⟩,
    ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun s a h h' => ?_⟩⟩
  · rcases four s with rfl | rfl | rfl | rfl
    · exact absurd rfl h
    · exact absurd rfl h'
    · rfl
    · rfl
  · rcases four s with rfl | rfl | rfl | rfl
    · rfl
    · rfl
    · exact absurd rfl h
    · exact absurd rfl h'

/-- The flips determine the triangles. -/
theorem eq_of_flipMaps {u : Fin 2 → Point (Fin 4) R 2 → Y} {V₀ V₁ V₂ : Fin 4 → Point (Fin 3) R 2 → Y}
    (h : FlipMaps 0 1 (u 0) V₀ V₁) (h' : FlipMaps 2 3 (u 1) V₁ V₂) (s : Fin 4) (a : Point (Fin 3) R 2) :
    V₀ s a = lower u s a ∧ V₂ s a = upper u s a := by
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  rcases four s with rfl | rfl | rfl | rfl
  · exact ⟨h.bot_f a, (h'.other 0 a (by decide) (by decide)).trans (h.top_f a)⟩
  · exact ⟨h.bot_g a, (h'.other 1 a (by decide) (by decide)).trans (h.top_g a)⟩
  · exact ⟨(h.other 2 a (by decide) (by decide)).symm.trans (h'.bot_f a), h'.top_f a⟩
  · exact ⟨(h.other 3 a (by decide) (by decide)).symm.trans (h'.bot_g a), h'.top_g a⟩

/-- The triangles above a layer with the letter `L` are the triangles below the next one. -/
def Stacked (L : Bool) (u u' : Fin 2 → Point (Fin 4) R 2 → Y) : Prop :=
  ∀ s a, upper u s a = lower u' (slot L s) (a.map (name L s))

/-! ### The pairings of the faces -/

/-- A bijection of the vertices of a face, for the tetrahedron. -/
def ext₄ (κ : Equiv.Perm (Fin 3)) : Equiv.Perm (Fin 4) :=
  ⟨Fin.lastCases 3 fun i => (κ i).castSucc, Fin.lastCases 3 fun i => (κ.symm i).castSucc, by revert κ; decide, by revert κ; decide⟩

theorem face_map (a : Point (Fin 3) R 2) (κ : Equiv.Perm (Fin 3)) : face (a.map κ) = (face a).map (ext₄ κ) := by
  refine Point.ext (funext fun i => ?_)
  revert i
  refine Fin.lastCases rfl fun i => ?_
  have h : ∀ (b : Point (Fin 3) R 2) (i : Fin 3), (face b).coord i.castSucc = b.coord i := fun b i => by fin_cases i <;> rfl
  rw [h]
  refine Eq.trans ?_ (congrArg (face a).coord ((by decide : ∀ (κ : Equiv.Perm (Fin 3)) i, (κ.symm i).castSucc = (ext₄ κ).symm i.castSucc) κ i))
  rw [h]; rfl

theorem exists_face_map {p : Point (Fin 4) R 2} (T : Equiv.Perm (Fin 4)) (h : p.coord (T 3) = 0) : ∃ a, (face a).map T = p := by
  obtain ⟨a, ha⟩ := exists_face (p.map T⁻¹) h
  exact ⟨a, by rw [ha]; exact Point.ext (funext fun i => congrArg p.coord (T.apply_symm_apply i))⟩

/-- The map of the vertices from a face above to the face on it. -/
def crossP (L : Bool) (s : Fin 4) : Equiv.Perm (Fin 4) := lowP (slot L s) * ext₄ (name L s) * (upP s)⁻¹

theorem cross_eq : ∀ (L : Bool) (s : Fin 4), (cross L (half s) (upP s 3)).1 = half (slot L s) ∧
    (∀ v, (cross L (half s) (upP s 3)).2 v = crossP L s v) ∧ crossP L s (upP s 3) = lowP (slot L s) 3 ∧
    (cross L (half (slot L s)) (lowP (slot L s) 3)).1 = half s ∧
    ∀ v, (cross L (half (slot L s)) (lowP (slot L s) 3)).2 v = (crossP L s)⁻¹ v := by decide

theorem crossP_map (L : Bool) (s : Fin 4) (a : Point (Fin 3) R 2) :
    ((face a).map (upP s)).map (crossP L s) = (face (a.map (name L s))).map (lowP (slot L s)) := by
  rw [face_map]
  refine Point.ext (funext fun i => congrArg (face a).coord ?_)
  change ((upP s)⁻¹ * (crossP L s)⁻¹) i = ((ext₄ (name L s))⁻¹ * (lowP (slot L s))⁻¹) i
  exact Equiv.congr_fun (by rw [crossP]; group) i

/-- **Maps of the tetrahedra respect the pairings of the word when the layers fit together.** -/
theorem respects_layered_iff {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {u : Fin (m * 2) → Point (Fin 4) R 2 → Y} :
    (∀ t k t' τ, Glue.ofGluing (layered σ w) t k t' τ → ∀ p : Point (Fin 4) R 2, p.coord k = 0 → u t p = u t' (p.map τ)) ↔
      ∀ i, Stacked (w i) (fun c => u (cell i c)) fun c => u (cell (σ i) c) := by
  have top : ∀ s : Fin 4, isTop (upP s 3) = true ∧ isTop (lowP s 3) = false := by decide
  constructor
  · intro h i s a
    obtain ⟨h1, h2, -⟩ := cross_eq (w i) s
    have ht := (top s).1
    refine (h (cell i (half s)) (upP s 3) (cell (σ i) (half (slot (w i) s))) (crossP (w i) s) ⟨?_, ?_⟩ _
      (map_coord (upP s) (face a) 3)).trans (by rw [crossP_map]; rfl)
    · rw [partner_cell, beyond, letter, ht]; exact congrArg (cell (σ i)) h1
    · rw [perm_cell, letter, ht]; exact h2
  · rintro h t k t' τ ⟨h1, h2⟩ p hp
    obtain ⟨i, c, rfl⟩ := exists_cell t
    rcases hk : isTop k with - | -
    · obtain ⟨s', rfl, rfl⟩ := (by decide : ∀ (c : Fin 2) (k : Fin 4), isTop k = false → ∃ s, half s = c ∧ lowP s 3 = k) c k hk
      obtain ⟨j, rfl⟩ := σ.surjective i
      obtain ⟨s, rfl⟩ := (slot (w j)).surjective s'
      obtain ⟨-, -, -, h3, h4⟩ := cross_eq (w j) s
      rw [partner_cell, beyond, letter, hk] at h1
      rw [perm_cell, letter, hk] at h2
      simp only [cond_false, σ.symm_apply_apply] at h1 h2
      obtain rfl : τ = (crossP (w j) s)⁻¹ := Equiv.ext fun v => (h2 v).symm.trans (h4 v)
      rw [← h1, h3]
      obtain ⟨b, rfl⟩ := exists_face_map _ hp
      have e := h j s (b.map (name (w j) s)⁻¹)
      have hb : (b.map (name (w j) s)⁻¹).map (name (w j) s) = b :=
        Point.ext (funext fun i => congrArg b.coord ((name (w j) s).apply_symm_apply i))
      have hc := crossP_map (w j) s (b.map (name (w j) s)⁻¹)
      rw [hb] at e hc
      refine e.symm.trans (congrArg (u _) ?_)
      rw [← hc]
      exact Point.ext (funext fun i => congrArg _ (((crossP (w j) s).symm_apply_apply i).symm))
    · obtain ⟨s, rfl, rfl⟩ := (by decide : ∀ (c : Fin 2) (k : Fin 4), isTop k = true → ∃ s, half s = c ∧ upP s 3 = k) c k hk
      obtain ⟨h3, h4, -⟩ := cross_eq (w i) s
      rw [partner_cell, beyond, letter, hk] at h1
      rw [perm_cell, letter, hk] at h2
      obtain rfl : τ = crossP (w i) s := Equiv.ext fun v => (h2 v).symm.trans (h4 v)
      rw [← h1]
      obtain ⟨a, rfl⟩ := exists_face_map _ hp
      rw [crossP_map]
      exact (h i s a).trans (congrArg (fun c => u (cell (σ i) c) _) h3.symm)

/-! ### The edges -/

/-- The edges of the slope `d` are glued by the tetrahedron above them. -/
theorem respects_part (u : Fin 2 → Point (Fin 4) R 2 → Y) : Respects R (part false false true) (lower u) := by
  rintro s k s' σ ⟨h, h'⟩ a ha
  have hd : slope s k = .d := by simpa using h'
  obtain rfl := (by decide : ∀ s k, slope s k = .d → k = 2) s k hd
  have e := (FlipMaps.diag_eq a ha).1
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  rcases four s with rfl | rfl | rfl | rfl <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
  · exact congrArg (u 0) e
  · exact congrArg (u 0) e.symm
  · exact congrArg (u 1) e
  · exact congrArg (u 1) e.symm

/-- The edges that are glued below a layer are glued above it, and so are those of the flipped slope, if the edges of the slope `d` are glued. -/
theorem respects_next_of {L x y : Bool} {u : Fin 2 → Point (Fin 4) R 2 → Y} {V : Fin 4 → Point (Fin 3) R 2 → Y}
    (h : ∀ s a, upper u s a = V (slot L s) (a.map (name L s))) (hu : Respects R (part x y true) (lower u)) (hd : Respects R (part false false true) V) :
    Respects R (part (x || !L) (y || L) true) V := by
  have h2 := (flipMaps_layer u).2.up (by decide) ((flipMaps_layer u).1.up (by decide) hu)
  have h3 : Respects R (((part (x || !L) (y || L) false).reindex (slot L)).relab (name L)) fun s (a : Point (Fin 3) R 2) =>
      V (slot L s) (a.map (name L s)) := fun s k s' σ e a ha => by
    refine (h s a).symm.trans (Eq.trans ?_ (h s' _))
    exact h2 _ _ _ _ (part_flips x y L e) a ha
  have h4 := ((respects_relab (name L)).1 h3).reindex (slot L).symm
  rintro s k s' σ ⟨e, he⟩ a ha
  rcases or_assoc.2 he with he | he
  swap
  · exact hd _ _ _ _ ⟨e, .inr (.inr he)⟩ a ha
  have := h4 s k s' σ (by
    change part _ _ _ (slot L ((slot L).symm s)) _ (slot L ((slot L).symm s')) _
    rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply]
    exact ⟨e, or_assoc.1 (.inl he)⟩) a ha
  simpa only [Equiv.apply_symm_apply] using this

/-- The edges that are glued below a layer are glued below the next one, and so are those of the flipped slope. -/
theorem respects_next {L x y : Bool} {u u' : Fin 2 → Point (Fin 4) R 2 → Y} (h : Stacked L u u') (hu : Respects R (part x y true) (lower u)) :
    Respects R (part (x || !L) (y || L) true) (lower u') := respects_next_of h hu (respects_part u')

/-- **Below the last layer all edges are glued**, if both letters occur. -/
theorem respects_base {m : ℕ} {w : ℕ → Bool} {u : ℕ → Fin 2 → Point (Fin 4) R 2 → Y} (h : ∀ i < m, Stacked (w i) (u i) (u (i + 1)))
    (h0 : ∃ i < m, w i = false) (h1 : ∃ i < m, w i = true) : Respects R base (lower (u m)) := by
  have key : ∀ i ≤ m, ∃ x y, Respects R (part x y true) (lower (u i)) ∧ ((∃ j < i, w j = false) → x = true) ∧
      ((∃ j < i, w j = true) → y = true) := by
    intro i
    induction i with
    | zero => exact fun _ => ⟨_, _, respects_part _, fun ⟨j, hj, _⟩ => absurd hj (Nat.not_lt_zero j),
        fun ⟨j, hj, _⟩ => absurd hj (Nat.not_lt_zero j)⟩
    | succ i ih =>
      intro hi
      obtain ⟨x, y, hr, hx, hy⟩ := ih (Nat.le_of_succ_le hi)
      refine ⟨_, _, respects_next (h i hi) hr, ?_, ?_⟩
      · rintro ⟨j, hj, hw⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
        · rw [hx ⟨j, hj, hw⟩, Bool.true_or]
        · rw [hw, Bool.not_false, Bool.or_true]
      · rintro ⟨j, hj, hw⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
        · rw [hy ⟨j, hj, hw⟩, Bool.true_or]
        · rw [hw, Bool.or_true]
  obtain ⟨x, y, hr, hx, hy⟩ := key m le_rfl
  obtain rfl := hx h0
  obtain rfl := hy h1
  exact fun s k s' σ e a ha => hr s k s' σ ⟨e, (by decide : ∀ s k, (true = true ∧ slope s k = .a) ∨
    (true = true ∧ slope s k = .b) ∨ (true = true ∧ slope s k = .d)) s k⟩ a ha

/-- A point that is not on an edge of the slope `a` or `b` is under the inside of the tetrahedron. -/
theorem thick_pos {a : Point (Fin 3) R 2} (h0 : a.coord 0 ≠ 0) (h1 : a.coord 1 ≠ 0) (s : Fin 4) : 0 < thick ((face a).map (lowP s)) := by
  have h : 0 < min (a.coord 0) (a.coord 1) := lt_min ((a.nonneg 0).lt_of_ne' h0) ((a.nonneg 1).lt_of_ne' h1)
  have h2 := a.nonneg 2
  rcases (by decide : ∀ s, lowP s = 1 ∨ lowP s = permB₂) s with e | e <;> rw [e]
  · change 0 < min (a.coord 0) (a.coord 1) + min (a.coord 2) 0
    rw [min_eq_right h2, add_zero]; exact h
  · rw [thick, (face_coords a).1]
    change 0 < min (a.coord 0) (a.coord 1) + min 0 (a.coord 2)
    rw [min_eq_left h2, add_zero]; exact h

/-- The triangle above the tetrahedron that has the edge `k` of the triangle `s` below it. -/
def rise (s : Fin 4) (k : Fin 3) : Fin 4 × Equiv.Perm (Fin 3) :=
  (![![1, 0, 0], ![1, 0, 0], ![3, 2, 2], ![3, 2, 2]] s k,
    ![![finRotate 3, Equiv.swap 0 2, 1], ![Equiv.swap 1 2, (finRotate 3)⁻¹, 1],
      ![finRotate 3, Equiv.swap 0 2, 1], ![Equiv.swap 1 2, (finRotate 3)⁻¹, 1]] s k)

theorem lower_eq_upper (u : Fin 2 → Point (Fin 4) R 2 → Y) {s : Fin 4} {k : Fin 3} (hk : k ≠ 2) {a : Point (Fin 3) R 2}
    (ha : a.coord k = 0) : lower u s a = upper u (rise s k).1 (a.map (rise s k).2) := by
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  have e0 : a.coord 0 = 0 → face a = (face (a.map (finRotate 3))).map permT₀ ∧
      (face a).map permB₂ = (face (a.map (Equiv.swap 1 2))).map permT₀ := fun h => by
    constructor <;> refine Point.ext (funext fun i => ?_) <;> fin_cases i <;> first | rfl | exact h | exact h.symm
  have e1 : a.coord 1 = 0 → face a = (face (a.map (Equiv.swap 0 2))).map permT₁ ∧
      (face a).map permB₂ = (face (a.map (finRotate 3)⁻¹)).map permT₁ := fun h => by
    constructor <;> refine Point.ext (funext fun i => ?_) <;> fin_cases i <;> first | rfl | exact h | exact h.symm
  rcases (by decide : ∀ k : Fin 3, k ≠ 2 → k = 0 ∨ k = 1) k hk with rfl | rfl
  · obtain ⟨h1, h2⟩ := e0 ha
    rcases four s with rfl | rfl | rfl | rfl
    · exact congrArg (u 0) h1
    · exact congrArg (u 0) h2
    · exact congrArg (u 1) h1
    · exact congrArg (u 1) h2
  · obtain ⟨h1, h2⟩ := e1 ha
    rcases four s with rfl | rfl | rfl | rfl
    · exact congrArg (u 0) h1
    · exact congrArg (u 0) h2
    · exact congrArg (u 1) h1
    · exact congrArg (u 1) h2

/-- The slope that a letter flips next to `d`. -/
def flipped (L : Bool) : Slope := bif L then .b else .a

/-- **An edge of the slope `a` or `b` stays in the next surface** `V`, with the slope `d` or with the same slope. -/
theorem carry {L : Bool} {u : Fin 2 → Point (Fin 4) R 2 → Y} {V : Fin 4 → Point (Fin 3) R 2 → Y}
    (h : ∀ s a, upper u s a = V (slot L s) (a.map (name L s))) {s : Fin 4} {k : Fin 3} (hk : k ≠ 2) {a : Point (Fin 3) R 2} (ha : a.coord k = 0) :
    ∃ (s' : Fin 4) (b : Point (Fin 3) R 2), V s' b = lower u s a ∧ ((slope s k = flipped L ∧ b.coord 0 ≠ 0 ∧ b.coord 1 ≠ 0) ∨
      (slope s k ≠ flipped L ∧ ∃ k', k' ≠ 2 ∧ b.coord k' = 0 ∧ slope s' k' = slope s k)) := by
  let ρ := name L (rise s k).1 * (rise s k).2
  refine ⟨slot L (rise s k).1, a.map ρ, ((lower_eq_upper u hk ha).trans (h _ _)).symm, ?_⟩
  have hb : (a.map ρ).coord (ρ k) = 0 := (map_coord _ _ _).trans ha
  rcases (by decide : ∀ L s k, k ≠ 2 → (slope s k = flipped L ∧ (name L (rise s k).1 * (rise s k).2) k = 2) ∨
    (slope s k ≠ flipped L ∧ (name L (rise s k).1 * (rise s k).2) k ≠ 2 ∧
      slope (slot L (rise s k).1) ((name L (rise s k).1 * (rise s k).2) k) = slope s k)) L s k hk with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
  · rw [show ρ k = 2 from h2] at hb
    exact .inl ⟨h1, fun h0 => absurd (Point.zero_unique hb h0) (by decide), fun h0 => absurd (Point.zero_unique hb h0) (by decide)⟩
  · exact .inr ⟨h1, _, h2, hb, h3⟩

end QOU.Core.LayeredGluing
