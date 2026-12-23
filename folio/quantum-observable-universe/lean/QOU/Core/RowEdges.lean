import QOU.Core.RowTable

/-!
# QOU.Core.RowEdges — which edges of a row of crossings are swept over by a tetrahedron

`M k` is the triangulation of a surface before the flip `k` of a row of crossings, and `q k` the map of the
tetrahedron of that flip to the surface. `L` is a property of points of the surface that holds under every point
where a tetrahedron is thick, such as `0 < h` for the height `h`. The property then holds inside the triangles and
on every edge that is flipped or made by a flip. The other edges stay where they are.

* `edgeIn_step`, `crossing_edges`: which edges are the same before and after a flip, and a crossing.
* `row_inner`: `L` holds inside all triangles, at the first and at the last surface.
* `row_first`: the folding of the first surface exchanges the edges `lowFirst` and `highFirst`, and `L` holds on
  `highFirst`.
* `row_last`: if `L` also holds on `lowFirst`, and on the edge `midFirst` that is fixed by the first folding, then
  it holds on all edges of the last surface except `lowLast` and `midLast`.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

variable {R : Type*} [CommRing R] [LinearOrder R] {Z : Type*}

/-- `L` holds inside the edge `e` of the triangulation `ν`. -/
def EdgeIn (L : Z → Prop) (ν : Fin 4 → Point (Fin 3) R 2 → Z) (e : Fin 4 × Fin 3) : Prop :=
  ∀ a, a.coord e.2 = 0 → (∀ i, i ≠ e.2 → 0 < a.coord i) → L (ν e.1 a)

/-- `L` holds inside the triangle `s`. -/
def InnerIn (L : Z → Prop) (ν : Fin 4 → Point (Fin 3) R 2 → Z) (s : Fin 4) : Prop :=
  ∀ a, (∀ i, 0 < a.coord i) → L (ν s a)

variable {L : Z → Prop} {ν ν' : Fin 4 → Point (Fin 3) R 2 → Z}

theorem map_map_inv (a : Point (Fin 3) R 2) (σ : Equiv.Perm (Fin 3)) : (a.map σ⁻¹).map σ = a :=
  Point.ext (funext fun i => congrArg a.coord (σ.apply_symm_apply i))

/-- Two maps that agree on an edge. -/
theorem edgeIn_iff {e e' : Fin 4 × Fin 3} (σ : Equiv.Perm (Fin 3)) (hσ : σ e.2 = e'.2)
    (h : ∀ a, a.coord e.2 = 0 → ν' e.1 a = ν e'.1 (a.map σ)) : EdgeIn L ν' e ↔ EdgeIn L ν e' := by
  constructor
  · intro H a ha hi
    have h1 : (a.map σ⁻¹).coord e.2 = 0 := by
      change a.coord (σ e.2) = 0; rw [hσ]; exact ha
    have := H _ h1 fun i hne => by
      change 0 < a.coord (σ i)
      exact hi _ fun e' => hne (σ.injective (e'.trans hσ.symm))
    rwa [h _ h1, map_map_inv] at this
  · intro H a ha hi
    rw [h a ha]
    refine H _ (by rw [← hσ, map_coord]; exact ha) fun i hne => ?_
    refine hi _ fun e' => hne ?_
    rw [← hσ, ← e']; exact (σ.apply_symm_apply i).symm

/-- Renaming the vertices. -/
theorem edgeIn_map (ρ : Fin 4 → Equiv.Perm (Fin 3)) (e : Fin 4 × Fin 3) :
    EdgeIn L (fun s a => ν s (a.map (ρ s))) e ↔ EdgeIn L ν (e.1, ρ e.1 e.2) :=
  edgeIn_iff (e' := (e.1, ρ e.1 e.2)) (ρ e.1) rfl fun _ _ => rfl

theorem innerIn_map (ρ : Fin 4 → Equiv.Perm (Fin 3)) (s : Fin 4) :
    InnerIn L (fun s a => ν s (a.map (ρ s))) s ↔ InnerIn L ν s := by
  constructor
  · intro H a ha
    have := H (a.map (ρ s)⁻¹) fun i => ha _
    dsimp only at this
    rwa [map_map_inv] at this
  · intro H a ha
    exact H _ fun i => ha _

/-- The edge before the flip on which the edge `e` of the renamed surface after the flip lies; `none` for the new
diagonal. -/
def edgeBelow (f g : Fin 4) (ρ : Fin 4 → Equiv.Perm (Fin 3)) (e : Fin 4 × Fin 3) : Option (Fin 4 × Fin 3) :=
  if (e.1 = f ∨ e.1 = g) ∧ ρ e.1 e.2 = 2 then none
  else some ((Glue.down f g e.1 (ρ e.1 e.2)).1, (Glue.down f g e.1 (ρ e.1 e.2)).2 (ρ e.1 e.2))

variable [IsStrictOrderedRing R] {f g : Fin 4} {u : Point (Fin 4) R 2 → Z}

/-- **The edges before and after a flip.** -/
theorem edgeIn_step (h : FlipMaps f g u ν ν') (hfg : f ≠ g) (hL : ∀ p, 0 < thick p → L (u p))
    (ρ : Fin 4 → Equiv.Perm (Fin 3)) :
    (EdgeIn L ν (f, 2) ∧ EdgeIn L ν (g, 2)) ∧ (InnerIn L ν f ∧ InnerIn L ν g) ∧ (InnerIn L ν' f ∧ InnerIn L ν' g) ∧
      (∀ s, s ≠ f → s ≠ g → (InnerIn L ν' s ↔ InnerIn L ν s)) ∧
      ∀ e, (edgeBelow f g ρ e = none → EdgeIn L (fun s a => ν' s (a.map (ρ s))) e) ∧
        ∀ e', edgeBelow f g ρ e = some e' → (EdgeIn L (fun s a => ν' s (a.map (ρ s))) e ↔ EdgeIn L ν e') := by
  -- The faces are thick where the first two coordinates are positive.
  have t : ∀ a : Point (Fin 3) R 2, 0 < a.coord 0 → 0 < a.coord 1 → 0 < thick (face a) ∧
      0 < thick ((face a).map permB₂) ∧ 0 < thick ((face a).map permT₁) ∧ 0 < thick ((face a).map permT₀) := by
    intro a h0 h1
    have hm := lt_min h0 h1
    have h2 := a.nonneg 2
    unfold thick
    rw [face_coord, (face_coords a).1, (face_coords a).2.1, (face_coords a).2.2]
    have e1 : min (a.coord 2) 0 = 0 := min_eq_right h2
    have e2 : min 0 (a.coord 2) = 0 := min_eq_left h2
    refine ⟨?_, ?_, ?_, ?_⟩
    · change 0 < min (a.coord 0) (a.coord 1) + min (a.coord 2) 0; rw [e1, add_zero]; exact hm
    · change 0 < min (a.coord 0) (a.coord 1) + min 0 (a.coord 2); rw [e2, add_zero]; exact hm
    · change 0 < min (a.coord 2) 0 + min (a.coord 0) (a.coord 1); rw [e1, zero_add]; exact hm
    · change 0 < min 0 (a.coord 2) + min (a.coord 0) (a.coord 1); rw [e2, zero_add]; exact hm
  have n0 : (0 : Fin 3) ≠ 2 := by decide
  have n1 : (1 : Fin 3) ≠ 2 := by decide
  refine ⟨⟨fun a _ hi => ?_, fun a _ hi => ?_⟩, ⟨fun a hi => ?_, fun a hi => ?_⟩, ⟨fun a hi => ?_, fun a hi => ?_⟩,
    fun s hf hg => ?_, fun e => ⟨fun he => ?_, fun e' he => ?_⟩⟩
  · change L (ν f a); rw [h.bot_f]; exact hL _ (t a (hi 0 n0) (hi 1 n1)).1
  · change L (ν g a); rw [h.bot_g]; exact hL _ (t a (hi 0 n0) (hi 1 n1)).2.1
  · rw [h.bot_f]; exact hL _ (t a (hi 0) (hi 1)).1
  · rw [h.bot_g]; exact hL _ (t a (hi 0) (hi 1)).2.1
  · rw [h.top_f]; exact hL _ (t a (hi 0) (hi 1)).2.2.1
  · rw [h.top_g]; exact hL _ (t a (hi 0) (hi 1)).2.2.2
  · unfold InnerIn
    simp only [h.other s _ hf hg]
  · rw [edgeIn_map]
    unfold edgeBelow at he
    split at he
    next hd =>
      obtain ⟨hs, h2⟩ := hd
      rw [h2]
      intro a _ hi
      rcases hs with hs | hs
      · change L (ν' e.1 a); rw [hs, h.top_f]; exact hL _ (t a (hi 0 n0) (hi 1 n1)).2.2.1
      · change L (ν' e.1 a); rw [hs, h.top_g]; exact hL _ (t a (hi 0 n0) (hi 1 n1)).2.2.2
    next => exact absurd he (Option.some_ne_none _)
  · rw [edgeIn_map]
    unfold edgeBelow at he
    split at he
    next => exact absurd he.symm (Option.some_ne_none _)
    next hd =>
      obtain rfl := Option.some.inj he
      exact edgeIn_iff (e := (e.1, ρ e.1 e.2)) (Glue.down f g e.1 (ρ e.1 e.2)).2 rfl
        fun a ha => h.eq_down hfg hd ha

/-! ### A row of crossings -/

variable {ℓ : ℕ → Bool} {P : ℕ} {M : ℕ → Fin 4 → Point (Fin 3) R 2 → Z} {q : ℕ → Point (Fin 4) R 2 → Z}

/-- The edge before a crossing with the letter `b` on which an edge after the crossing lies; `none` for an edge
made by one of the three flips. -/
def crossingBelow (b : Bool) (e : Fin 4 × Fin 3) : Option (Fin 4 × Fin 3) :=
  (edgeBelow (Glue.blockF b 2) (Glue.blockG b 2) (Glue.blockρ b 2) e).bind fun e =>
    (edgeBelow (Glue.blockF b 1) (Glue.blockG b 1) (Glue.blockρ b 1) e).bind
      (edgeBelow (Glue.blockF b 0) (Glue.blockG b 0) (Glue.blockρ b 0))

/-- **The edges before and after a crossing.** -/
theorem crossing_step (hF : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
      FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (q k) (rowNu ℓ M k) (M (k + 1)))
    (hL : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) → ∀ p, 0 < thick p → L (q k p)) {m : ℕ} (hm : 1 ≤ m) (hP : m + 1 < P) :
    (EdgeIn L (rowNu ℓ M (3 * m)) (Glue.blockF (ℓ (m + 1)) 0, 2) ∧
      EdgeIn L (rowNu ℓ M (3 * m)) (Glue.blockG (ℓ (m + 1)) 0, 2)) ∧
    ∀ e, (crossingBelow (ℓ (m + 1)) e = none → EdgeIn L (rowNu ℓ M (3 * (m + 1))) e) ∧
      ∀ e₀, crossingBelow (ℓ (m + 1)) e = some e₀ →
        (EdgeIn L (rowNu ℓ M (3 * (m + 1))) e ↔ EdgeIn L (rowNu ℓ M (3 * m)) e₀) := by
  obtain ⟨f0, g0, -, -, r1, r2⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) m 0
  obtain ⟨f1, g1, -, -, -, -⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) m 1
  obtain ⟨f2, g2, -, -, -, -⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) m 2
  obtain ⟨-, -, -, r3, -, -⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) (m + 1) 0
  have n := fun k => (Glue.row_flip ℓ k).1
  have s0 := edgeIn_step (hF (3 * m + 0) (by omega) (by omega)) (n _) (hL _ (by omega) (by omega))
    (Glue.rowρ ℓ (3 * m + 1))
  have s1 := edgeIn_step (hF (3 * m + 1) (by omega) (by omega)) (n _) (hL _ (by omega) (by omega))
    (Glue.rowρ ℓ (3 * m + 2))
  have s2 := edgeIn_step (hF (3 * m + 2) (by omega) (by omega)) (n _) (hL _ (by omega) (by omega))
    (Glue.rowρ ℓ (3 * (m + 1)))
  have old := s0.1
  replace s0 := s0.2.2.2.2
  replace s1 := s1.2.2.2.2
  replace s2 := s2.2.2.2.2
  rw [show Glue.rowF ℓ (3 * m + 0) = _ from f0, show Glue.rowG ℓ (3 * m + 0) = _ from g0] at old s0
  rw [show Glue.rowF ℓ (3 * m + 1) = _ from f1, show Glue.rowG ℓ (3 * m + 1) = _ from g1] at s1
  rw [show Glue.rowF ℓ (3 * m + 2) = _ from f2, show Glue.rowG ℓ (3 * m + 2) = _ from g2] at s2
  rw [r1] at s0
  rw [r2] at s1
  rw [r3] at s2
  have b1 : rowNu ℓ M (3 * (m + 1)) = fun s a => M (3 * m + 2 + 1) s (a.map (Glue.blockρ (ℓ (m + 1)) 2 s)) := by
    unfold rowNu; rw [r3]; rfl
  have b2 : rowNu ℓ M (3 * m + 2) = fun s a => M (3 * m + 1 + 1) s (a.map (Glue.blockρ (ℓ (m + 1)) 1 s)) := by
    unfold rowNu; rw [r2]
  have b3 : rowNu ℓ M (3 * m + 1) = fun s a => M (3 * m + 0 + 1) s (a.map (Glue.blockρ (ℓ (m + 1)) 0 s)) := by
    unfold rowNu; rw [r1]
  refine ⟨old, fun e => ?_⟩
  unfold crossingBelow
  rcases h2 : edgeBelow (Glue.blockF (ℓ (m + 1)) 2) (Glue.blockG (ℓ (m + 1)) 2) (Glue.blockρ (ℓ (m + 1)) 2) e
    with _ | e₂
  · refine ⟨fun _ => ?_, fun e₀ h => absurd h.symm (Option.some_ne_none _)⟩
    rw [b1]; exact (s2 e).1 h2
  rw [Option.bind_some, b1, (s2 e).2 e₂ h2, b2]
  rcases h1 : edgeBelow (Glue.blockF (ℓ (m + 1)) 1) (Glue.blockG (ℓ (m + 1)) 1) (Glue.blockρ (ℓ (m + 1)) 1) e₂
    with _ | e₁
  · exact ⟨fun _ => (s1 e₂).1 h1, fun e₀ h => absurd h.symm (Option.some_ne_none _)⟩
  rw [Option.bind_some, (s1 e₂).2 e₁ h1, b3]
  exact s0 e₁

/-- `L` holds on both sides of an edge that is glued from two. -/
def Both (L : Z → Prop) (ν : Fin 4 → Point (Fin 3) R 2 → Z) (e : (Fin 4 × Fin 3) × (Fin 4 × Fin 3)) : Prop :=
  EdgeIn L ν e.1 ∧ EdgeIn L ν e.2

/-- The six edges of `Glue.chain`, but the one between the triangles `1` and `2` that no folding needs. -/
def chainEdge (j : Fin 5) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) :=
  ![((0, 0), (0, 1)), ((0, 2), (1, 2)), ((1, 0), (2, 1)), ((2, 2), (3, 2)), ((3, 0), (3, 1))] j

/-- The edge of the first surface that the folding exchanges with `highFirst`. -/
def lowFirst (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) :=
  if b then ((2, 1), (3, 0)) else ((0, 1), (1, 0))

@[inherit_doc lowFirst]
def highFirst (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) :=
  if b then ((0, 2), (1, 1)) else ((2, 1), (3, 2))

/-- The edge of the first surface that is fixed by the folding. -/
def midFirst (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) :=
  if b then ((1, 2), (2, 2)) else ((0, 2), (2, 2))

/-- The edge of the last surface that the folding exchanges with `highLast`. -/
def lowLast (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) :=
  if b then ((2, 1), (3, 1)) else ((0, 1), (1, 1))

@[inherit_doc lowLast]
def highLast (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) :=
  if b then ((0, 2), (1, 2)) else ((2, 2), (3, 2))

/-- The edge of the last surface that is fixed by the folding. -/
def midLast (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) :=
  if b then ((1, 1), (2, 0)) else ((0, 0), (2, 0))

/-- What `exists_open_pair` and `exists_open_fixed` need: a folding `φ`, `τ` of the surface `E` exchanges the edges
`low` and `high`, with their triangles, and fixes the edge `mid`. -/
def FoldEdges (E : Glue (Fin 4) (Fin 3)) (φ : Fin 4 → Fin 4) (τ : Fin 4 → Equiv.Perm (Fin 3))
    (low high mid : (Fin 4 × Fin 3) × (Fin 4 × Fin 3)) : Prop :=
  (∀ s, φ (φ s) = s ∧ τ (φ s) = (τ s)⁻¹) ∧
  (∃ s₀ k₀ s₁ σ, low = ((s₀, k₀), (s₁, σ k₀)) ∧ s₀ ≠ s₁ ∧ E s₀ k₀ s₁ σ ∧
    (∀ s, (φ s = s₀ ∨ φ s = s₁) ↔ ¬(s = s₀ ∨ s = s₁)) ∧
    E (φ s₀) (τ s₀ k₀) (φ s₁) (τ s₁ * σ * (τ s₀)⁻¹) ∧
    (high.1 = (φ s₀, τ s₀ k₀) ∨ high.2 = (φ s₀, τ s₀ k₀))) ∧
  ∃ s₀ k₀, mid = ((s₀, k₀), (φ s₀, τ s₀ k₀)) ∧ s₀ ≠ φ s₀ ∧ E s₀ k₀ (φ s₀) (τ s₀)

theorem foldEdges_first (b : Bool) : FoldEdges (Glue.ofFun (Glue.block₂ b)) (foldφ₀ b) (foldτ₀ b) (lowFirst b)
    (highFirst b) (midFirst b) := by
  cases b
  · exact ⟨by decide, ⟨0, 1, 1, (finRotate 3)⁻¹, by decide, by decide, by decide, by decide, by decide, by decide⟩,
      0, 2, by decide, by decide, by decide⟩
  · exact ⟨by decide, ⟨2, 1, 3, (finRotate 3)⁻¹, by decide, by decide, by decide, by decide, by decide, by decide⟩,
      1, 2, by decide, by decide, by decide⟩

theorem foldEdges_last (b : Bool) : FoldEdges (Glue.ofFun (Glue.block₁ b)) (foldφ₁ b) (foldτ₁ b) (lowLast b)
    (highLast b) (midLast b) := by
  cases b
  · exact ⟨by decide, ⟨0, 1, 1, 1, by decide, by decide, by decide, by decide, by decide, by decide⟩,
      0, 0, by decide, by decide, by decide⟩
  · exact ⟨by decide, ⟨2, 1, 3, 1, by decide, by decide, by decide, by decide, by decide, by decide⟩,
      1, 1, by decide, by decide, by decide⟩

omit [IsStrictOrderedRing R] in
/-- The two sides of an edge. -/
theorem edgeIn_glue {E : Glue (Fin 4) (Fin 3)} (hE : Respects R E ν) {s k s' σ} (e : E s k s' σ) :
    EdgeIn L ν (s, k) ↔ EdgeIn L ν (s', σ k) :=
  edgeIn_iff (e := (s, k)) (e' := (s', σ k)) σ rfl fun a ha => hE _ _ _ _ e a ha

section Row

variable (hF : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
      FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (q k) (rowNu ℓ M k) (M (k + 1)))
  (hL : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) → ∀ p, 0 < thick p → L (q k p))
include hF hL

/-- The table of `crossingBelow`. -/
theorem crossing_edges {m : ℕ} (hm : 1 ≤ m) (hP : m + 1 < P) :
    (ℓ (m + 1) = false → Both L (rowNu ℓ M (3 * m)) (chainEdge 1) ∧
      (Both L (rowNu ℓ M (3 * m)) (chainEdge 2) → Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 0)) ∧
      Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 1) ∧ Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 2) ∧
      (Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 3) ↔ Both L (rowNu ℓ M (3 * m)) (chainEdge 3)) ∧
      (Both L (rowNu ℓ M (3 * m)) (chainEdge 4) → Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 4))) ∧
    (ℓ (m + 1) = true → Both L (rowNu ℓ M (3 * m)) (chainEdge 3) ∧
      (Both L (rowNu ℓ M (3 * m)) (chainEdge 0) → Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 0)) ∧
      (Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 1) ↔ Both L (rowNu ℓ M (3 * m)) (chainEdge 1)) ∧
      Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 2) ∧ Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 3) ∧
      (Both L (rowNu ℓ M (3 * m)) (chainEdge 2) → Both L (rowNu ℓ M (3 * (m + 1))) (chainEdge 4))) := by
  obtain ⟨old, h⟩ := crossing_step hF hL hm hP
  constructor <;> intro hb <;> rw [hb] at old h
  · exact ⟨old, fun H => ⟨((h _).2 (2, 1) (by decide)).2 H.2, ((h _).2 (1, 0) (by decide)).2 H.1⟩,
      ⟨(h _).1 (by decide), (h _).1 (by decide)⟩, ⟨(h _).1 (by decide), (h _).1 (by decide)⟩,
      and_congr ((h _).2 (2, 2) (by decide)) ((h _).2 (3, 2) (by decide)),
      fun H => ⟨((h _).2 (3, 0) (by decide)).2 H.1, ((h _).2 (3, 1) (by decide)).2 H.2⟩⟩
  · exact ⟨⟨old.2, old.1⟩,
      fun H => ⟨((h _).2 (0, 0) (by decide)).2 H.1, ((h _).2 (0, 1) (by decide)).2 H.2⟩,
      and_congr ((h _).2 (0, 2) (by decide)) ((h _).2 (1, 2) (by decide)),
      ⟨(h _).1 (by decide), (h _).1 (by decide)⟩, ⟨(h _).1 (by decide), (h _).1 (by decide)⟩,
      fun H => ⟨((h _).2 (2, 1) (by decide)).2 H.2, ((h _).2 (1, 0) (by decide)).2 H.1⟩⟩

/-- The edges before and after the first flip. -/
theorem first_edges (hP : 2 ≤ P) :
    (ℓ 1 = false → (Both L (M 2) (lowFirst (ℓ 1)) → Both L (rowNu ℓ M (3 * 1)) (chainEdge 0)) ∧
      Both L (rowNu ℓ M (3 * 1)) (chainEdge 1) ∧
      (Both L (M 2) (midFirst (ℓ 1)) → Both L (rowNu ℓ M (3 * 1)) (chainEdge 2)) ∧
      (Both L (rowNu ℓ M (3 * 1)) (chainEdge 3) ↔ Both L (M 2) (highFirst (ℓ 1)))) ∧
    (ℓ 1 = true → (Both L (M 2) (lowFirst (ℓ 1)) → Both L (rowNu ℓ M (3 * 1)) (chainEdge 4)) ∧
      Both L (rowNu ℓ M (3 * 1)) (chainEdge 3) ∧
      (Both L (M 2) (midFirst (ℓ 1)) → Both L (rowNu ℓ M (3 * 1)) (chainEdge 2)) ∧
      (Both L (rowNu ℓ M (3 * 1)) (chainEdge 1) ↔ Both L (M 2) (highFirst (ℓ 1)))) := by
  obtain ⟨f2, g2, -, -, -, r2⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) 0 2
  obtain ⟨-, -, -, r3, -, -⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) 1 0
  have h := (edgeIn_step (hF 2 le_rfl (by omega)) (Glue.row_flip ℓ 2).1 (hL 2 le_rfl (by omega))
    (Glue.rowρ ℓ (3 * 1))).2.2.2.2
  rw [show Glue.rowF ℓ 2 = _ from f2, show Glue.rowG ℓ 2 = _ from g2, r3] at h
  have b1 : rowNu ℓ M (3 * 1) = fun s a => M (2 + 1) s (a.map (Glue.blockρ (ℓ 1) 2 s)) := by
    unfold rowNu; rw [r3]
  have b2 : ∀ e, EdgeIn L (rowNu ℓ M 2) e ↔ EdgeIn L (M 2) (e.1, Glue.blockρ (ℓ 1) 1 e.1 e.2) := fun e => by
    unfold rowNu; rw [show Glue.rowρ ℓ 2 = _ from r2]; exact edgeIn_map _ _
  replace h : ∀ e, (edgeBelow (Glue.blockF (ℓ 1) 2) (Glue.blockG (ℓ 1) 2) (Glue.blockρ (ℓ 1) 2) e = none →
      EdgeIn L (rowNu ℓ M (3 * 1)) e) ∧ ∀ e', (edgeBelow (Glue.blockF (ℓ 1) 2) (Glue.blockG (ℓ 1) 2)
        (Glue.blockρ (ℓ 1) 2) e).map (fun e => (e.1, Glue.blockρ (ℓ 1) 1 e.1 e.2)) = some e' →
          (EdgeIn L (rowNu ℓ M (3 * 1)) e ↔ EdgeIn L (M 2) e') := fun e => by
    rw [b1]
    refine ⟨(h e).1, fun e' he => ?_⟩
    obtain ⟨e₂, h1, h2⟩ := Option.map_eq_some_iff.1 he
    rw [(h e).2 e₂ h1, b2, h2]
  constructor <;> intro hb <;> rw [hb] at h ⊢
  · exact ⟨fun H => ⟨((h _).2 (0, 1) (by decide)).2 H.1, ((h _).2 (1, 0) (by decide)).2 H.2⟩,
      ⟨(h _).1 (by decide), (h _).1 (by decide)⟩,
      fun H => ⟨((h _).2 (0, 2) (by decide)).2 H.1, ((h _).2 (2, 2) (by decide)).2 H.2⟩,
      and_congr ((h _).2 (2, 1) (by decide)) ((h _).2 (3, 2) (by decide))⟩
  · exact ⟨fun H => ⟨((h _).2 (3, 0) (by decide)).2 H.2, ((h _).2 (2, 1) (by decide)).2 H.1⟩,
      ⟨(h _).1 (by decide), (h _).1 (by decide)⟩,
      fun H => ⟨((h _).2 (1, 2) (by decide)).2 H.1, ((h _).2 (2, 2) (by decide)).2 H.2⟩,
      and_congr ((h _).2 (0, 2) (by decide)) ((h _).2 (1, 1) (by decide))⟩

/-- **The first folding exchanges `lowFirst` with an edge that is swept over.** -/
theorem row_first (hP : 2 ≤ P) (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1) : Both L (M 2) (highFirst (ℓ 1)) := by
  obtain ⟨n, rfl⟩ : ∃ n, P = n + 2 := ⟨P - 2, by omega⟩
  have hn : 3 * (n + 2 - 1) = 3 * (n + 1) := by omega
  -- The flip after the last crossing in the row.
  have last := (edgeIn_step (hF (3 * (n + 1)) (by omega) (by omega)) (Glue.row_flip ℓ _).1
    (hL _ (by omega) (by omega)) 1).1
  obtain ⟨f0, g0, -⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) (n + 1) 0
  rw [show Glue.rowF ℓ (3 * (n + 1)) = _ from f0, show Glue.rowG ℓ (3 * (n + 1)) = _ from g0] at last
  -- Downwards from a crossing with the other letter.
  have key : ∀ m, 1 ≤ m → m ≤ n + 1 → (∃ t, m < t ∧ t ≤ n + 2 ∧ ℓ t ≠ ℓ 1) →
      Both L (rowNu ℓ M (3 * m)) (chainEdge (if ℓ 1 then 1 else 3)) := by
    intro m h1 h2
    induction hd : n + 1 - m generalizing m with
    | zero =>
      rintro ⟨t, t1, t2, t3⟩
      obtain rfl : m = n + 1 := by omega
      obtain rfl : t = n + 1 + 1 := by omega
      cases hb : ℓ 1
      · have : ℓ (n + 1 + 1) = true := by rw [hb] at t3; exact Bool.eq_true_of_not_eq_false t3
        rw [this] at last; exact ⟨last.2, last.1⟩
      · have : ℓ (n + 1 + 1) = false := by rw [hb] at t3; exact Bool.eq_false_of_not_eq_true t3
        rw [this] at last; exact last
    | succ d ih =>
      rintro ⟨t, t1, t2, t3⟩
      obtain ⟨c1, c2⟩ := crossing_edges hF hL (m := m) h1 (by omega)
      by_cases hm : ℓ (m + 1) = ℓ 1
      · have t4 : m + 1 < t := lt_of_le_of_ne t1 fun e => t3 (by rw [← e]; exact hm)
        have := ih (m + 1) (by omega) (by omega) (by omega) ⟨t, t4, t2, t3⟩
        cases hb : ℓ 1 <;> rw [hb] at this hm
        · exact (c1 hm).2.2.2.2.1.1 this
        · exact (c2 hm).2.2.1.1 this
      · cases hb : ℓ 1 <;> rw [hb] at hm
        · exact (c2 (Bool.eq_true_of_not_eq_false hm)).1
        · exact (c1 (Bool.eq_false_of_not_eq_true hm)).1
  obtain ⟨t, t1, t2, t3⟩ := hmix
  have := key 1 le_rfl (by omega) ⟨t, t1, t2, t3⟩
  obtain ⟨c1, c2⟩ := first_edges hF hL hP
  cases hb : ℓ 1 <;> rw [hb] at this
  · rw [← hb]; exact (c1 hb).2.2.2.1 this
  · rw [← hb]; exact (c2 hb).2.2.2.1 this

/-- **The edges of the last surface.** -/
theorem row_last (hP : 2 ≤ P) (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1) (hlow : Both L (M 2) (lowFirst (ℓ 1)))
    (hmid : Both L (M 2) (midFirst (ℓ 1))) (e : Fin 4 × Fin 3)
    (h1 : e ≠ (lowLast (ℓ P)).1) (h2 : e ≠ (lowLast (ℓ P)).2) (h3 : e ≠ (midLast (ℓ P)).1)
    (h4 : e ≠ (midLast (ℓ P)).2) : EdgeIn L (M (3 * (P - 1) + 1)) e := by
  have hhigh := row_first hF hL hP hmix
  obtain ⟨n, rfl⟩ : ∃ n, P = n + 2 := ⟨P - 2, by omega⟩
  -- What holds between two crossings.
  have key : ∀ m, 1 ≤ m → m ≤ n + 1 → Both L (rowNu ℓ M (3 * m)) (chainEdge 1) ∧
      Both L (rowNu ℓ M (3 * m)) (chainEdge 2) ∧ Both L (rowNu ℓ M (3 * m)) (chainEdge 3) ∧
      ((ℓ 1 = false ∨ ∃ t, 1 < t ∧ t ≤ m ∧ ℓ t ≠ ℓ 1) → Both L (rowNu ℓ M (3 * m)) (chainEdge 0)) ∧
      ((ℓ 1 = true ∨ ∃ t, 1 < t ∧ t ≤ m ∧ ℓ t ≠ ℓ 1) → Both L (rowNu ℓ M (3 * m)) (chainEdge 4)) := by
    intro m h1
    induction m, h1 using Nat.le_induction with
    | base =>
      intro _
      obtain ⟨c1, c2⟩ := first_edges hF hL hP
      cases hb : ℓ 1
      · obtain ⟨a1, a2, a3, a4⟩ := c1 hb
        refine ⟨a2, a3 hmid, a4.2 hhigh, fun _ => a1 hlow, ?_⟩
        rintro (h | ⟨t, t1, t2, -⟩)
        · exact absurd h (by decide)
        · omega
      · obtain ⟨a1, a2, a3, a4⟩ := c2 hb
        refine ⟨a4.2 hhigh, a3 hmid, a2, ?_, fun _ => a1 hlow⟩
        rintro (h | ⟨t, t1, t2, -⟩)
        · exact absurd h (by decide)
        · omega
    | succ m hm ih =>
      intro hm'
      obtain ⟨b1, b2, b3, b0, b4⟩ := ih (by omega)
      obtain ⟨c1, c2⟩ := crossing_edges hF hL (m := m) hm (by omega)
      -- A crossing with the other letter among the first `m + 1`.
      have split : (∃ t, 1 < t ∧ t ≤ m + 1 ∧ ℓ t ≠ ℓ 1) → ℓ (m + 1) ≠ ℓ 1 ∨ ∃ t, 1 < t ∧ t ≤ m ∧ ℓ t ≠ ℓ 1 := by
        rintro ⟨t, t1, t2, t3⟩
        rcases t2.eq_or_lt with rfl | h
        · exact .inl t3
        · exact .inr ⟨t, t1, by omega, t3⟩
      cases hl : ℓ (m + 1)
      · obtain ⟨-, a0, a1, a2, a3, a4⟩ := c1 hl
        refine ⟨a1, a2, a3.2 b3, fun _ => a0 b2, fun h => a4 (b4 ?_)⟩
        rcases h with h | h
        · exact .inl h
        · rcases split h with h | h
          · left; rw [hl] at h; exact Bool.eq_true_of_not_eq_false h.symm
          · exact .inr h
      · obtain ⟨-, a0, a1, a2, a3, a4⟩ := c2 hl
        refine ⟨a1.2 b1, a2, a3, fun h => a0 (b0 ?_), fun _ => a4 b2⟩
        rcases h with h | h
        · exact .inl h
        · rcases split h with h | h
          · left; rw [hl] at h; exact Bool.eq_false_of_not_eq_true h.symm
          · exact .inr h
  obtain ⟨b1, b2, b3, b0, b4⟩ := key (n + 1) (by omega) le_rfl
  have hf : ℓ (n + 2) = false → Both L (rowNu ℓ M (3 * (n + 1))) (chainEdge 4) := fun h => b4 (by
    cases hb : ℓ 1
    · obtain ⟨t, t1, t2, t3⟩ := hmix
      refine .inr ⟨t, t1, ?_, by rw [← hb]; exact t3⟩
      have : t ≠ n + 2 := fun e => t3 (by rw [e, h, hb])
      omega
    · exact .inl rfl)
  have ht : ℓ (n + 2) = true → Both L (rowNu ℓ M (3 * (n + 1))) (chainEdge 0) := fun h => b0 (by
    cases hb : ℓ 1
    · exact .inl rfl
    · obtain ⟨t, t1, t2, t3⟩ := hmix
      refine .inr ⟨t, t1, ?_, by rw [← hb]; exact t3⟩
      have : t ≠ n + 2 := fun e => t3 (by rw [e, h, hb])
      omega)
  have h := (edgeIn_step (hF (3 * (n + 1)) (by omega) (by omega)) (Glue.row_flip ℓ _).1
    (hL _ (by omega) (by omega)) 1).2.2.2.2 e
  obtain ⟨f0, g0, -⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) (n + 1) 0
  rw [show Glue.rowF ℓ (3 * (n + 1)) = _ from f0, show Glue.rowG ℓ (3 * (n + 1)) = _ from g0, edgeIn_map] at h
  change EdgeIn L (M (3 * (n + 1) + 1)) e
  replace h : (edgeBelow (Glue.blockF (ℓ (n + 2)) 0) (Glue.blockG (ℓ (n + 2)) 0) 1 e = none →
      EdgeIn L (M (3 * (n + 1) + 1)) e) ∧ ∀ e', edgeBelow (Glue.blockF (ℓ (n + 2)) 0)
        (Glue.blockG (ℓ (n + 2)) 0) 1 e = some e' → EdgeIn L (rowNu ℓ M (3 * (n + 1))) e' →
          EdgeIn L (M (3 * (n + 1) + 1)) e := ⟨h.1, fun e' he => (h.2 e' he).2⟩
  -- The edge before the last flip is one of the five, unless it is excluded.
  have tab : ∀ (b : Bool) (e : Fin 4 × Fin 3), e ≠ (lowLast b).1 → e ≠ (lowLast b).2 → e ≠ (midLast b).1 →
      e ≠ (midLast b).2 → edgeBelow (Glue.blockF b 0) (Glue.blockG b 0) 1 e = none ∨
        ∃ j : Fin 5, j ≠ (if b then 4 else 0) ∧ (edgeBelow (Glue.blockF b 0) (Glue.blockG b 0) 1 e =
          some (chainEdge j).1 ∨ edgeBelow (Glue.blockF b 0) (Glue.blockG b 0) 1 e = some (chainEdge j).2) := by
    decide
  have all : ∀ j : Fin 5, j ≠ (if ℓ (n + 2) then 4 else 0) → Both L (rowNu ℓ M (3 * (n + 1))) (chainEdge j) := by
    intro j hj
    fin_cases j
    · cases hb : ℓ (n + 2)
      · rw [hb] at hj; exact absurd rfl hj
      · exact ht hb
    · exact b1
    · exact b2
    · exact b3
    · cases hb : ℓ (n + 2)
      · exact hf hb
      · rw [hb] at hj; exact absurd rfl hj
  rcases tab _ e h1 h2 h3 h4 with h' | ⟨j, hj, h' | h'⟩
  · exact h.1 h'
  · exact h.2 _ h' (all j hj).1
  · exact h.2 _ h' (all j hj).2

/-- **`L` holds inside all triangles**, of the first and of the last surface. -/
theorem row_inner (hP : 2 ≤ P) (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1) (s : Fin 4) :
    InnerIn L (M 2) s ∧ InnerIn L (M (3 * (P - 1) + 1)) s := by
  have step := fun k h1 h2 => edgeIn_step (hF k h1 h2) (Glue.row_flip ℓ k).1 (hL k h1 h2) 1
  -- The interior of a triangle stays the same as long as the triangle is not used.
  have one : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) → (InnerIn L (M k) s ↔ InnerIn L (M (k + 1)) s) := by
    intro k h1 h2
    obtain ⟨-, i1, i2, i3, -⟩ := step k h1 h2
    unfold rowNu at i1 i3
    by_cases hf : s = Glue.rowF ℓ k
    · rw [hf]; exact iff_of_true ((innerIn_map _ _).1 i1.1) i2.1
    · by_cases hg : s = Glue.rowG ℓ k
      · rw [hg]; exact iff_of_true ((innerIn_map _ _).1 i1.2) i2.2
      · rw [i3 s hf hg, innerIn_map]
  have two : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) + 1 → (InnerIn L (M 2) s ↔ InnerIn L (M k) s) := by
    intro k h1
    induction k, h1 using Nat.le_induction with
    | base => exact fun _ => Iff.rfl
    | succ k hk ih => exact fun h => (ih (by omega)).trans (one k hk (by omega))
  -- Every triangle is used.
  have used : ∃ k, 2 ≤ k ∧ k ≤ 3 * (P - 1) ∧ (s = Glue.rowF ℓ k ∨ s = Glue.rowG ℓ k) := by
    have key : ∀ (b b' : Bool) (s : Fin 4), b' ≠ b → (s = Glue.blockF b 2 ∨ s = Glue.blockG b 2) ∨
      s = Glue.blockF b' 0 ∨ s = Glue.blockG b' 0 := by decide
    obtain ⟨j, j1, j2, j3⟩ := hmix
    have hd := fun k r => row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) k r
    rcases key (ℓ 1) (ℓ j) s j3 with hs | hs
    · obtain ⟨a, b, -⟩ := hd 0 2
      exact ⟨3 * 0 + (2 : Fin 3).val, le_rfl, by change 2 ≤ _; omega, by rw [a, b]; exact hs⟩
    · obtain ⟨a, b, -⟩ := hd (j - 1) 0
      rw [Nat.sub_add_cancel (by omega)] at a b
      exact ⟨3 * (j - 1) + (0 : Fin 3).val, by change 2 ≤ 3 * (j - 1); omega,
        by change 3 * (j - 1) ≤ _; omega, by rw [a, b]; exact hs⟩
  obtain ⟨k, h1, h2, hs⟩ := used
  have hk : InnerIn L (M (k + 1)) s := by
    obtain ⟨-, -, i2, -⟩ := step k h1 h2
    rcases hs with rfl | rfl
    · exact i2.1
    · exact i2.2
  have h0 := (two (k + 1) (by omega) (by omega)).2 hk
  exact ⟨h0, (two _ (by omega) le_rfl).1 h0⟩

end Row

end QOU.Core.SimplexGluing
