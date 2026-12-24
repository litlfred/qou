import BraidKnotOctonion.OneLoop.Rows

/-!
# The rows of the gluing equations are isotropic

`pairSum T (i, c)` is the sum of `T` over the two opposite edges with the label `c` in the
tetrahedron `i`. The symplectic form `form H K` depends on `H` and `K` only up to multiples of `(1,
1, 1)` at each tetrahedron.

`form_eq_zero`: the row of a function on the edges is orthogonal to the row of a function on the
edges plus a turning function. In the terms of Neumann and Zagier: the rows of the edges and of one
closed curve span an isotropic subspace.

*Proof.* The form of one tetrahedron is a sum over its four faces (`sum_faceTerm`). The term of a
face changes its sign when the face is seen from the other side (`faceTerm_partner`), because the
gluing reverses the orientation of the face.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §2.3 and Appendix A.
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R]

/-- The sum over the two opposite edges with one label. -/
def pairSum {W : Type*} [AddCommGroup W] (T : Side n → W) (p : Fin n × Fin 3) : W :=
  ![T (p.1, 0, 1) + T (p.1, 2, 3), T (p.1, 0, 2) + T (p.1, 1, 3), T (p.1, 0, 3) + T (p.1, 1, 2)] p.2

/-- The symplectic form of the tetrahedra. -/
def form (H K : Fin n × Fin 3 → R) : R :=
  ∑ i, ((H (i, 0) - H (i, 1)) * (K (i, 2) - K (i, 1)) -
    (H (i, 2) - H (i, 1)) * (K (i, 0) - K (i, 1)))

/-- The contribution of the face `f` of the tetrahedron `i`, with its vertices listed from `a`. -/
def faceTerm (X X' y : Side n → R) (i : Fin n) (f a : Fin 4) : R :=
  let b := rotFace f a
  let c := rotFace f b
  X (i, a, b) * (X' (i, b, c) - X' (i, c, a) + diff y (i, c, f) - diff y (i, a,
      f) - diff y (i, b, f)) +
    X (i, b, c) * (X' (i, c, a) - X' (i, a, b) + diff y (i, a, f) - diff y (i, b,
        f) - diff y (i, c, f)) +
    X (i, c, a) * (X' (i, a, b) - X' (i, b, c) + diff y (i, b, f) - diff y (i, c,
        f) - diff y (i, a, f))

theorem faceTerm_rot (X X' y : Side n → R) (i : Fin n) (f a : Fin 4) :
    faceTerm X X' y i f (rotFace f a) = faceTerm X X' y i f a := by
  simp only [faceTerm, rotFace_rotFace_rotFace]
  ring

theorem faceTerm_eq (X X' y : Side n → R) (i : Fin n) (f a a' : Fin 4) (ha : f ≠ a) (ha' : f ≠ a') :
    faceTerm X X' y i f a = faceTerm X X' y i f a' := by
  have h4 : ∀ v k k' : Fin 4, v ≠ k → v ≠ k' →
      k' = k ∨ k' = rotFace v k ∨ k' = rotFace v (rotFace v k) := by decide
  rcases h4 f a a' ha ha' with rfl | rfl | rfl
  · rfl
  · exact (faceTerm_rot ..).symm
  · rw [faceTerm_rot, faceTerm_rot]

theorem IsEdgeFun.partner {S : Type*} {X : Side n → S} (hX : IsEdgeFun G X) (h : G.WellFormed)
    (i : Fin n) {f a b : Fin 4} (ha : f ≠ a) (hb : f ≠ b) (hab : a ≠ b) :
    X ((G.partner i f).1, G.perm i f a, G.perm i f b) = X (i, a, b) := by
  have h4 : ∀ f a b : Fin 4, f ≠ a → f ≠ b → a ≠ b → b = rotFace a f ∨ b =
      rotFace a (rotFace a f) := by
    decide
  rcases h4 f a b ha hb hab with rfl | rfl
  · have := hX.rot_rot_cross h (e := (i, a, f)) ha.symm
    rwa [OneLoop.rot_rot_cross h (e := (i, a, f)) ha.symm] at this
  · have := hX.rot_cross (e := (i, a, f)) ha.symm
    rwa [OneLoop.rot_cross h (e := (i, a, f)) ha.symm] at this

/-- The term of a face changes its sign when the face is seen from the other side. -/
theorem faceTerm_partner (h : G.WellFormed) {X X' y : Side n → R} (hX : IsEdgeFun G X)
    (hX' : IsEdgeFun G X') (hy : IsTurning G y) (i : Fin n) {f a : Fin 4} (ha : f ≠ a) :
    faceTerm X X' y (G.partner i f).1 (G.perm i f f) (G.perm i f a) = -faceTerm X X' y i f a := by
  have hr : ∀ f a : Fin 4, f ≠ a → f ≠ rotFace f a ∧ f ≠ rotFace f (rotFace f a) ∧
      a ≠ rotFace f a ∧ rotFace f a ≠ rotFace f (rotFace f a) ∧ rotFace f (rotFace f a) ≠ a := by
          decide
  obtain ⟨hb, hc, hab, hbc, hca⟩ := hr f a ha
  have e1 : rotFace (G.perm i f f) (G.perm i f a) = G.perm i f (rotFace f (rotFace f a)) :=
    rotFace_perm h i f f a ha
  have e2 : rotFace (G.perm i f f) (G.perm i f (rotFace f (rotFace f a))) =
      G.perm i f (rotFace f a) := by
    rw [rotFace_perm h i f f _ hc, rotFace_rotFace_rotFace]
  have hd : ∀ v, v ≠ f → diff y ((G.partner i f).1, G.perm i f v, G.perm i f f) =
      -diff y (i, v, f) :=
    fun v hv => hy (i, v, f) hv
  simp only [faceTerm, e1, e2]
  rw [hX.partner h i ha hc hca.symm, hX.partner h i hc hb hbc.symm, hX.partner h i hb ha hab.symm,
    hX'.partner h i ha hc hca.symm, hX'.partner h i hc hb hbc.symm, hX'.partner h i hb ha hab.symm,
    hd a ha.symm, hd _ hb.symm, hd _ hc.symm]
  have s : ∀ a b, X (i, a, b) = X (i, b, a) := fun a b => hX.flip (i, b, a)
  have s' : ∀ a b, X' (i, a, b) = X' (i, b, a) := fun a b => hX'.flip (i, b, a)
  rw [s a (rotFace f (rotFace f a)), s (rotFace f (rotFace f a)) (rotFace f a), s (rotFace f a) a,
    s' a (rotFace f (rotFace f a)), s' (rotFace f (rotFace f a)) (rotFace f a), s' (rotFace f a) a]
  ring

/-- The form of a tetrahedron is the sum of the terms of its faces. -/
theorem sum_faceTerm {X X' : Side n → R} (hX : IsEdgeFun G X) (hX' : IsEdgeFun G X') (y : Side n →
    R)
    (i : Fin n) :
    (pairSum X (i, 0) - pairSum X (i, 1)) *
        (pairSum (total X' y) (i, 2) - pairSum (total X' y) (i, 1)) -
      (pairSum X (i, 2) - pairSum X (i, 1)) *
        (pairSum (total X' y) (i, 0) - pairSum (total X' y) (i, 1)) =
    ∑ f, faceTerm X X' y i f (f + 1) := by
  have s : ∀ a b, X (i, a, b) = X (i, b, a) := fun a b => hX.flip (i, b, a)
  have s' : ∀ a b, X' (i, a, b) = X' (i, b, a) := fun a b => hX'.flip (i, b, a)
  have e1 := s 1 0
  have e2 := s 2 0
  have e3 := s 3 0
  have e4 := s 2 1
  have e5 := s 3 1
  have e6 := s 3 2
  have g1 := s' 1 0
  have g2 := s' 2 0
  have g3 := s' 3 0
  have g4 := s' 2 1
  have g5 := s' 3 1
  have g6 := s' 3 2
  rw [Fin.sum_univ_four]
  simp only [faceTerm, pairSum, total, flip, diff, rot, rotFace, Fin.isValue, Fin.reduceAdd,
      zero_add,
    Matrix.cons_val, e1, e2, e3, e4, e5, e6, g1, g2, g3, g4, g5, g6]
  ring

/-- **The rows are isotropic.** -/
theorem form_eq_zero (h2 : ∀ r : R, r + r = 0 → r = 0) (h : G.WellFormed) {X X' y : Side n → R}
    (hX : IsEdgeFun G X) (hX' : IsEdgeFun G X') (hy : IsTurning G y) :
    form (pairSum X) (pairSum (total X' y)) = 0 := by
  have hs : ∀ f : Fin 4, f ≠ f + 1 := by decide
  let F : Fin n × Fin 4 → R := fun p => faceTerm X X' y p.1 p.2 (p.2 + 1)
  have e1 : form (pairSum X) (pairSum (total X' y)) = ∑ p, F p := by
    rw [form, Fintype.sum_prod_type]
    exact sum_congr rfl fun i _ => sum_faceTerm hX hX' y i
  have hinv : Function.Involutive fun p : Fin n × Fin 4 => G.partner p.1 p.2 := fun p => h.2.1 p.1
      p.2
  have e2 : ∀ p, F (G.partner p.1 p.2) = -F p := by
    rintro ⟨i, f⟩
    have hf : G.perm i f f = (G.partner i f).2 := h.2.2.1 i f
    have hne : (G.partner i f).2 ≠ G.perm i f (f + 1) := fun e =>
      hs f (Function.LeftInverse.injective (h.2.2.2.1 i f) (hf.trans e))
    change faceTerm X X' y (G.partner i f).1 (G.partner i f).2 ((G.partner i f).2 + 1) = _
    rw [faceTerm_eq X X' y _ _ _ _ (hs _) hne, ← hf]
    exact faceTerm_partner h hX hX' hy i (hs f)
  refine h2 _ ?_
  have e3 : ∑ p : Fin n × Fin 4, F (G.partner p.1 p.2) = ∑ p, F p := hinv.bijective.sum_comp F
  rw [e1]
  nth_rw 1 [← e3]
  rw [← sum_add_distrib]
  exact sum_eq_zero fun p _ => by rw [e2, neg_add_cancel]

end OneLoop
