import QOU.Core.AngledGluingWalk

/-!
# Triangles and quadrilaterals in a tetrahedron

A set of edges of a tetrahedron that meets every face in none or two of its edges consists of the
edges cut by a triangle or by a quadrilateral. Here it is a table `B k l`, for the edge in which the
faces `k` and `l` meet. The corners of the piece are ordered pairs `(k, l)` with `B k l`; it has a
side in each of the faces `k` and `l`.

* `other B k l`: the other corner of the side in the face `k`.
* `dirSign B k l`: the direction of that side in the boundary of the face.
* `half B k l`: one of the two ways to go around the piece.
* `prod_half`: signs `τ` on the corners with product `1` around every vertex of the tetrahedron,
  compared with `dirSign` along the piece.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

/-- The table meets every face in none or two edges. -/
def IsPiece (B : Fin 4 → Fin 4 → Bool) : Prop :=
  (∀ k, B k k = false) ∧ (∀ k l, B k l = B l k) ∧
    ∀ k l, B k l = true → B k (rotFace k (rotFace k l)) = !B k (rotFace k l)

instance (B : Fin 4 → Fin 4 → Bool) : Decidable (IsPiece B) := by
  unfold IsPiece
  infer_instance

/-- The other corner of the side in the face `k`. -/
def other (B : Fin 4 → Fin 4 → Bool) (k l : Fin 4) : Fin 4 :=
  if B k (rotFace k l) then rotFace k l else rotFace k (rotFace k l)

/-- The direction of the side in the face `k` that starts at the corner `(k, l)`. -/
def dirSign (B : Fin 4 → Fin 4 → Bool) (k l : Fin 4) : ℤˣ := if B k (rotFace k l) then 1 else -1

/-- One of the two ways to go around the piece. -/
def half (B : Fin 4 → Fin 4 → Bool) (k l : Fin 4) : Bool :=
  if !B 0 1 && !B 2 3 then ![2, 3, 1, 0] k == l
  else if !B 0 2 && !B 1 3 then ![1, 2, 3, 0] k == l
  else if !B 0 3 && !B 1 2 then ![1, 3, 0, 2] k == l
  else B k (rotFace k l)

/-- The table with given entries. -/
def table {α : Type*} (d : α) (f : α → α) (a b c x y z : α) : Fin 4 → Fin 4 → α :=
  ![![d, a, b, c], ![f a, d, x, y], ![f b, f x, d, z], ![f c, f y, f z, d]]

theorem eq_table {α : Type*} {d : α} {f : α → α} {B : Fin 4 → Fin 4 → α} (h0 : ∀ k, B k k = d)
    (h1 : ∀ k l, k ≠ l → B l k = f (B k l)) :
    B = table d f (B 0 1) (B 0 2) (B 0 3) (B 1 2) (B 1 3) (B 2 3) := by
  have h2 : ∀ k l, k < l → B l k = f (B k l) := fun k l h => h1 k l h.ne
  ext k l
  fin_cases k <;> fin_cases l <;> first
    | exact h0 _
    | rfl
    | exact h2 _ _ (by decide)

private theorem piece_aux : ∀ a b c x y z : Bool, IsPiece (table false id a b c x y z) →
    ∀ k l, table false id a b c x y z k l = true →
      table false id a b c x y z k (other (table false id a b c x y z) k l) = true ∧
      other (table false id a b c x y z) k (other (table false id a b c x y z) k l) = l ∧
      dirSign (table false id a b c x y z) k (other (table false id a b c x y z) k l) =
        -dirSign (table false id a b c x y z) k l ∧
      half (table false id a b c x y z) l k = !half (table false id a b c x y z) k l ∧
      half (table false id a b c x y z) k (other (table false id a b c x y z) k l) =
        !half (table false id a b c x y z) k l := by decide +kernel

theorem IsPiece.eq_table {B : Fin 4 → Fin 4 → Bool} (h : IsPiece B) :
    B = table false id (B 0 1) (B 0 2) (B 0 3) (B 1 2) (B 1 3) (B 2 3) :=
  AngledGluing.eq_table h.1 fun k l _ => h.2.1 l k

theorem IsPiece.corner {B : Fin 4 → Fin 4 → Bool} (h : IsPiece B) {k l : Fin 4}
    (hk : B k l = true) : B k (other B k l) = true ∧ other B k (other B k l) = l ∧
      dirSign B k (other B k l) = -dirSign B k l ∧ half B l k = !half B k l ∧
      half B k (other B k l) = !half B k l := by
  have e := h.eq_table
  rw [e] at h hk ⊢
  exact piece_aux _ _ _ _ _ _ h k l hk

/-- One step around the piece. -/
def pieceStep (B : Fin 4 → Fin 4 → Bool) (c : Fin 4 × Fin 4) : Fin 4 × Fin 4 :=
  (c.2, other B c.2 c.1)

private theorem connected_aux : ∀ a b c x y z : Bool, IsPiece (table false id a b c x y z) →
    ∀ k l k' l' : Fin 4, table false id a b c x y z k l = true →
      table false id a b c x y z k' l' = true → half (table false id a b c x y z) k l = true →
      half (table false id a b c x y z) k' l' = true →
      ∃ m : Fin 4, (pieceStep (table false id a b c x y z))^[m.1] (k, l) = (k', l') := by
  decide +kernel

/-- There is only one piece. -/
theorem IsPiece.connected {B : Fin 4 → Fin 4 → Bool} (h : IsPiece B) {k l k' l' : Fin 4}
    (hu : B k l = true) (hv : B k' l' = true) (hu' : half B k l = true)
    (hv' : half B k' l' = true) : ∃ m : ℕ, (pieceStep B)^[m] (k, l) = (k', l') := by
  have e := h.eq_table
  rw [e] at h hu hv hu' hv' ⊢
  obtain ⟨m, hm⟩ := connected_aux _ _ _ _ _ _ h k l k' l' hu hv hu' hv'
  exact ⟨m, hm⟩

private theorem prod_aux : ∀ a b c x y z : Bool, IsPiece (table false id a b c x y z) →
    (∃ k l : Fin 4, table false id a b c x y z k l = true) →
    ∀ a' b' c' x' y' z' : ℤˣ, a' * y' * -c' = 1 → b' * -x' * -a' = 1 → c' * -z' * -b' = 1 →
      x' * z' * -y' = 1 →
      ∏ u : Fin 4 × Fin 4, (if table false id a b c x y z u.1 u.2 = true ∧
        half (table false id a b c x y z) u.1 u.2 = true then
          -(table 1 Neg.neg a' b' c' x' y' z' u.1 u.2 *
            dirSign (table false id a b c x y z) u.1 u.2) else 1) = -1 := by decide +kernel

/-- **The signs around a piece.** -/
theorem IsPiece.prod_half {B : Fin 4 → Fin 4 → Bool} (h : IsPiece B) {k l : Fin 4}
    (hk : B k l = true) {τ : Fin 4 → Fin 4 → ℤˣ} (h1 : ∀ k l, k ≠ l → τ l k = -τ k l)
    (h2 : ∀ k l, k ≠ l → τ k l * τ l (rotFace k l) * τ (rotFace k l) k = 1) :
    ∏ u : Fin 4 × Fin 4, (if B u.1 u.2 = true ∧ half B u.1 u.2 = true then
      -(τ u.1 u.2 * dirSign B u.1 u.2) else 1) = -1 := by
  let σ : Fin 4 → Fin 4 → ℤˣ := fun k l => if k = l then 1 else τ k l
  have hσ : σ = table 1 Neg.neg (τ 0 1) (τ 0 2) (τ 0 3) (τ 1 2) (τ 1 3) (τ 2 3) :=
    AngledGluing.eq_table (fun k => if_pos rfl) fun k l hkl => by
      simp only [σ, if_neg hkl, if_neg hkl.symm, h1 k l hkl]
  have e := h.eq_table
  have key := prod_aux _ _ _ _ _ _ (e ▸ h) ⟨k, l, e ▸ hk⟩ (τ 0 1) (τ 0 2) (τ 0 3) (τ 1 2) (τ 1 3)
    (τ 2 3) (by rw [← h1 0 3 (by decide)]; exact h2 0 1 (by decide))
    (by rw [← h1 1 2 (by decide), ← h1 0 1 (by decide)]; exact h2 0 2 (by decide))
    (by rw [← h1 2 3 (by decide), ← h1 0 2 (by decide)]; exact h2 0 3 (by decide))
    (by rw [← h1 1 3 (by decide)]; exact h2 1 2 (by decide))
  rw [← e, ← hσ] at key
  rw [← key]
  refine Finset.prod_congr rfl fun u _ => ?_
  by_cases hu : B u.1 u.2 = true ∧ half B u.1 u.2 = true
  · have : u.1 ≠ u.2 := fun e => by
      have := h.1 u.1
      rw [← e, this] at hu
      exact absurd hu.1 (by decide)
    simp only [if_pos hu, σ, if_neg this]
  · simp only [if_neg hu]

end QOU.Core.AngledGluing
