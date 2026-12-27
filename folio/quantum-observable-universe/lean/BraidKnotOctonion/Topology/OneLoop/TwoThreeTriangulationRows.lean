import BraidKnotOctonion.Topology.OneLoop.TwoThreeTriangulation

/-!
# The gluing equations under a 2–3 move on an ideal triangulation

The rows of the edges before and after the move (`edgeRow_old`, `edgeRow_new`) are the ones of `twoPattern` and
`threePattern`. For a closed curve that crosses the outer faces in the same way before and after the move, the row
is the one of the pattern, up to multiples of the axis and of the angle sums (`exists_curveRow_new`).
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

variable {n n' : ℕ} {K : Type*}

namespace IsTwoThree

section Edges

variable {T : Triangulation n} {T' : Triangulation n'} {j : K ⊕ Fin 2 ≃ Fin n} {j' : K ⊕ Fin 3 ≃ Fin n'}

/-- `1` if the edge of the side is `I`. -/
def atEdge (T : Triangulation n) (I : Fin n) (s : Side n) : ℤ := if T.edge s = I then 1 else 0

variable (T j) in
/-- The row of an edge at the tetrahedra of `K`. -/
def restRow (I : Fin n) (k : K) (q : Fin 3) : ℤ := edgeRow T I (j (.inl k), q)

variable (T j) in
/-- The row of an edge at the equator. -/
def equatorRow (I : Fin n) (l : Fin 3) : ℤ := atEdge T I (j (.inr 0), (l + 1).succ, (l + 2).succ)

variable (T j) in
/-- The row of an edge at the edges between an apex and the equator. -/
def apexRow (I : Fin n) (i : Fin 2) (l : Fin 3) : ℤ := atEdge T I (j (.inr i), 0, (idx i l).succ)

theorem edgeRow_old (h : IsTwoThree T.gluing T'.gluing j j') (I : Fin n) (a : K ⊕ Fin 2) (q : Fin 3) :
    edgeRow T I (j a, q) = twoPattern (restRow T j) (equatorRow T j) (apexRow T j) I a q := by
  rcases a with k | i
  · rfl
  · have f : ∀ (i : Fin 2) (a b : Fin 4), T.edge (j (.inr i), b, a) = T.edge (j (.inr i), a, b) :=
      fun i a b => T.edgeFun.flip (j (.inr i), a, b)
    have e0 : T.edge (j (.inr 0), 2, 3) = T.edge (j (.inr 1), 3, 2) := (h.inner_edge T.edgeFun 0).symm
    have e1 : T.edge (j (.inr 0), 3, 1) = T.edge (j (.inr 1), 2, 1) := (h.inner_edge T.edgeFun 1).symm
    have e2 : T.edge (j (.inr 0), 1, 2) = T.edge (j (.inr 1), 1, 3) := (h.inner_edge T.edgeFun 2).symm
    refine Eq.trans ?_ (add_comm _ _)
    have c := fun {J J' : Fin n} (e : J = J') => congrArg (fun J => if J = I then (1 : ℤ) else 0) e
    fin_cases i <;> fin_cases q
    · rfl
    · exact congrArg₂ (· + ·) rfl (c (f 0 3 1))
    · rfl
    · exact congrArg₂ (· + ·) rfl (c (e0.trans (f 1 2 3)).symm)
    · exact congrArg₂ (· + ·) rfl (c e2.symm)
    · exact congrArg₂ (· + ·) rfl (c (e1.trans (f 1 1 2)).symm)

theorem edgeRow_lift {φ : Fin n' ≃ Option (Fin n)}
    (hφ : ∀ c, c.2.1 ≠ c.2.2 → φ (T'.edge c) = lift j j' T.edge c) (o : Option (Fin n)) (a : K ⊕ Fin 3)
    (q : Fin 3) : edgeRow T' (φ.symm o) (j' a, q) =
      ![(if liftTable j T.edge a 0 1 = o then 1 else 0) + if liftTable j T.edge a 2 3 = o then 1 else 0,
        (if liftTable j T.edge a 0 2 = o then 1 else 0) + if liftTable j T.edge a 1 3 = o then 1 else 0,
        (if liftTable j T.edge a 0 3 = o then 1 else 0) + if liftTable j T.edge a 1 2 = o then 1 else 0] q := by
  have key : ∀ v w : Fin 4, v ≠ w → (if T'.edge (j' a, v, w) = φ.symm o then (1 : ℤ) else 0) =
      if liftTable j T.edge a v w = o then 1 else 0 := fun v w hvw => by
    refine if_congr ?_ rfl rfl
    rw [Equiv.eq_symm_apply, hφ _ hvw, lift_apply]
  have k01 := key 0 1 (by decide)
  have k23 := key 2 3 (by decide)
  have k02 := key 0 2 (by decide)
  have k13 := key 1 3 (by decide)
  have k03 := key 0 3 (by decide)
  have k12 := key 1 2 (by decide)
  fin_cases q
  · exact congrArg₂ (· + ·) k01 k23
  · exact congrArg₂ (· + ·) k02 k13
  · exact congrArg₂ (· + ·) k03 k12

/-- **The rows of the edges after the move.** -/
theorem edgeRow_new {φ : Fin n' ≃ Option (Fin n)}
    (hφ : ∀ c, c.2.1 ≠ c.2.2 → φ (T'.edge c) = lift j j' T.edge c) (o : Option (Fin n)) (a : K ⊕ Fin 3)
    (q : Fin 3) : edgeRow T' (φ.symm o) (j' a, q) =
      threePattern (restRow T j) (equatorRow T j) (apexRow T j) o a q := by
  rw [edgeRow_lift hφ]
  rcases a with k | l
  · rcases o with _ | I
    · simp [liftTable, threePattern]
      fin_cases q <;> rfl
    · simp only [liftTable, Option.some.injEq]
      fin_cases q <;> rfl
  · rcases o with _ | I
    · fin_cases q <;> simp [liftTable, threePattern]
    · fin_cases q <;> simp [liftTable, threePattern, equatorRow, apexRow, atEdge]

end Edges

section Curve

variable {G : Gluing n} {G' : Gluing n'} {j : K ⊕ Fin 2 ≃ Fin n} {j' : K ⊕ Fin 3 ≃ Fin n'}

/-- The row of a function on the corners. -/
def cornerRow (y : Side n → ℤ) (p : Fin n × Fin 3) : ℤ := pairSum (fun s => y s + y (OneLoop.flip s)) p

/-- The linear algebra of `exists_cornerRow_new`: the corners of the bipyramid before (`B`) and after (`W`) the
    move. -/
theorem corner_table (B : Fin 2 → Fin 4 → Fin 4 → ℤ) (W : Fin 3 → Fin 4 → Fin 4 → ℤ)
    (o000 : W 0 0 3 - W 0 0 2 = B 0 0 3 - B 0 0 2)
    (o002 : W 0 2 0 - W 0 2 3 = B 0 2 0 - B 0 2 3)
    (o003 : W 0 3 2 - W 0 3 0 = B 0 3 2 - B 0 3 0)
    (o010 : W 1 0 3 - W 1 0 2 = B 0 0 1 - B 0 0 3)
    (o012 : W 1 2 0 - W 1 2 3 = B 0 3 0 - B 0 3 1)
    (o013 : W 1 3 2 - W 1 3 0 = B 0 1 3 - B 0 1 0)
    (o020 : W 2 0 3 - W 2 0 2 = B 0 0 2 - B 0 0 1)
    (o022 : W 2 2 0 - W 2 2 3 = B 0 1 0 - B 0 1 2)
    (o023 : W 2 3 2 - W 2 3 0 = B 0 2 1 - B 0 2 0)
    (o100 : W 0 1 2 - W 0 1 3 = B 1 0 3 - B 1 0 2)
    (o102 : W 0 2 3 - W 0 2 1 = B 1 3 2 - B 1 3 0)
    (o103 : W 0 3 1 - W 0 3 2 = B 1 2 0 - B 1 2 3)
    (o110 : W 1 1 2 - W 1 1 3 = B 1 0 2 - B 1 0 1)
    (o112 : W 1 2 3 - W 1 2 1 = B 1 2 1 - B 1 2 0)
    (o113 : W 1 3 1 - W 1 3 2 = B 1 1 0 - B 1 1 2)
    (o120 : W 2 1 2 - W 2 1 3 = B 1 0 1 - B 1 0 3)
    (o122 : W 2 2 3 - W 2 2 1 = B 1 1 3 - B 1 1 0)
    (o123 : W 2 3 1 - W 2 3 2 = B 1 3 0 - B 1 3 1)
    (x00 : W 1 0 2 - W 1 0 1 = -(W 0 0 1 - W 0 0 3))
    (x01 : W 1 1 0 - W 1 1 2 = -(W 0 1 3 - W 0 1 0))
    (x03 : W 1 2 1 - W 1 2 0 = -(W 0 3 0 - W 0 3 1))
    (x10 : W 2 0 2 - W 2 0 1 = -(W 1 0 1 - W 1 0 3))
    (x11 : W 2 1 0 - W 2 1 2 = -(W 1 1 3 - W 1 1 0))
    (x13 : W 2 2 1 - W 2 2 0 = -(W 1 3 0 - W 1 3 1))
    (x20 : W 0 0 2 - W 0 0 1 = -(W 2 0 1 - W 2 0 3))
    (x21 : W 0 1 0 - W 0 1 2 = -(W 2 1 3 - W 2 1 0))
    (x23 : W 0 2 1 - W 0 2 0 = -(W 2 3 0 - W 2 3 1)) :
    ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) =
        0 +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 1 +
          ((W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) - ((B 0 0 2 + B 0 2 0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2
              0 + (B 1 1 3 + B 1 3 1))))) ∧
    ((W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) =
        ((B 0 0 2 + B 0 2 0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 0 +
          ((W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) - ((B 0 0 2 + B 0 2 0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2
              0 + (B 1 1 3 + B 1 3 1))))) ∧
    ((W 0 0 3 + W 0 3 0 + (W 0 1 2 + W 0 2 1)) =
        ((B 0 0 3 + B 0 3 0 + (B 0 1 2 + B 0 2 1)) + (B 1 0 3 + B 1 3 0 + (B 1 1 2 + B 1 2 1))) +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 0 +
          ((W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) - ((B 0 0 2 + B 0 2 0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2
              0 + (B 1 1 3 + B 1 3 1))))) ∧
    ((W 1 0 1 + W 1 1 0 + (W 1 2 3 + W 1 3 2)) =
        0 +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 1 +
          ((W 1 0 2 + W 1 2 0 + (W 1 1 3 + W 1 3 1)) - ((B 0 0 3 + B 0 3 0 + (B 0 1 2 + B 0 2 1)) + (B 1 0 1 + B 1 1
              0 + (B 1 2 3 + B 1 3 2))))) ∧
    ((W 1 0 2 + W 1 2 0 + (W 1 1 3 + W 1 3 1)) =
        ((B 0 0 3 + B 0 3 0 + (B 0 1 2 + B 0 2 1)) + (B 1 0 1 + B 1 1 0 + (B 1 2 3 + B 1 3 2))) +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 0 +
          ((W 1 0 2 + W 1 2 0 + (W 1 1 3 + W 1 3 1)) - ((B 0 0 3 + B 0 3 0 + (B 0 1 2 + B 0 2 1)) + (B 1 0 1 + B 1 1
              0 + (B 1 2 3 + B 1 3 2))))) ∧
    ((W 1 0 3 + W 1 3 0 + (W 1 1 2 + W 1 2 1)) =
        ((B 0 0 1 + B 0 1 0 + (B 0 2 3 + B 0 3 2)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 0 +
          ((W 1 0 2 + W 1 2 0 + (W 1 1 3 + W 1 3 1)) - ((B 0 0 3 + B 0 3 0 + (B 0 1 2 + B 0 2 1)) + (B 1 0 1 + B 1 1
              0 + (B 1 2 3 + B 1 3 2))))) ∧
    ((W 2 0 1 + W 2 1 0 + (W 2 2 3 + W 2 3 2)) =
        0 +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 1 +
          ((W 2 0 2 + W 2 2 0 + (W 2 1 3 + W 2 3 1)) - ((B 0 0 1 + B 0 1 0 + (B 0 2 3 + B 0 3 2)) + (B 1 0 3 + B 1 3
              0 + (B 1 1 2 + B 1 2 1))))) ∧
    ((W 2 0 2 + W 2 2 0 + (W 2 1 3 + W 2 3 1)) =
        ((B 0 0 1 + B 0 1 0 + (B 0 2 3 + B 0 3 2)) + (B 1 0 3 + B 1 3 0 + (B 1 1 2 + B 1 2 1))) +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 0 +
          ((W 2 0 2 + W 2 2 0 + (W 2 1 3 + W 2 3 1)) - ((B 0 0 1 + B 0 1 0 + (B 0 2 3 + B 0 3 2)) + (B 1 0 3 + B 1 3
              0 + (B 1 1 2 + B 1 2 1))))) ∧
    ((W 2 0 3 + W 2 3 0 + (W 2 1 2 + W 2 2 1)) =
        ((B 0 0 2 + B 0 2 0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 1 + B 1 1 0 + (B 1 2 3 + B 1 3 2))) +
          ((W 0 0 1 + W 0 1 0 + (W 0 2 3 + W 0 3 2)) - (W 0 0 2 + W 0 2 0 + (W 0 1 3 + W 0 3 1)) + (B 0 0 2 + B 0 2
              0 + (B 0 1 3 + B 0 3 1)) + (B 1 0 2 + B 1 2 0 + (B 1 1 3 + B 1 3 1))) * 0 +
          ((W 2 0 2 + W 2 2 0 + (W 2 1 3 + W 2 3 1)) - ((B 0 0 1 + B 0 1 0 + (B 0 2 3 + B 0 3 2)) + (B 1 0 3 + B 1 3
              0 + (B 1 1 2 + B 1 2 1))))) :=
  ⟨by linear_combination 0,
    by linear_combination 0,
    by linear_combination (1) * o000 + (1) * o012 + (-1) * o013 + (-1) * o022 + (1) * o023 + (1) * o100 + (1) * o112
        + (-1) * o113 + (-1) * o122 + (1) * o123 + (1) * x03 + (-1) * x13 + (1) * x23,
    by linear_combination (-1) * o000 + (-1) * o012 + (1) * o013 + (1) * o022 + (-1) * o023 + (-1) * o102 + (1) *
        o103 + (1) * o110 + (1) * o122 + (-1) * o123 + (-1) * x00 + (1) * x01 + (1) * x13 + (-1) * x23,
    by linear_combination 0,
    by linear_combination (-1) * o002 + (1) * o003 + (1) * o010 + (1) * o022 + (-1) * o023 + (-1) * o102 + (1) *
        o103 + (1) * o110 + (1) * o122 + (-1) * o123 + (1) * x03 + (1) * x13 + (-1) * x23,
    by linear_combination (-1) * o000 + (1) * o002 + (-1) * o003 + (-1) * o010 + (-1) * o012 + (1) * o013 + (1) *
        o110 + (-1) * o112 + (1) * o113 + (1) * o120 + (1) * o122 + (-1) * o123 + (-1) * x00 + (1) * x01 + (-1) *
        x03 + (-1) * x10 + (1) * x11 + (1) * x13,
    by linear_combination 0,
    by linear_combination (1) * o002 + (-1) * o003 + (-1) * o012 + (1) * o013 + (1) * o020 + (1) * o102 + (-1) *
        o103 + (-1) * o112 + (1) * o113 + (1) * o120 + (-1) * x03 + (1) * x13 + (1) * x23⟩

/-- **The row of a turning function after the move**, when it has the same differences along the outer sides. -/
theorem exists_cornerRow_new (h : IsTwoThree G G' j j') {y : Side n → ℤ} {y' : Side n' → ℤ}
    (hy' : IsTurning G' y')
    (hs : ∀ a u, (oldSide j a u).2.1 ≠ (oldSide j a u).2.2 → diff y' (newSide j' a u) = diff y (oldSide j a u)) :
    ∃ (α : ℤ) (β : K ⊕ Fin 3 → ℤ), ∀ a q, cornerRow y' (j' a, q) =
      threePattern (fun (_ : Unit) k q => cornerRow y (j (.inl k), q)) (fun _ _ => 0)
        (fun _ i l => cornerRow y (j (.inr i), idx i l)) (some ()) a q +
        α * threePattern (E := Unit) (fun _ _ _ => 0) (fun _ _ => 0) (fun _ _ _ => 0) none a q + β a := by
  let R := cornerRow y
  let R' := cornerRow y'
  refine ⟨R' (j' (.inr 0), 0) - R' (j' (.inr 0), 1) + R (j (.inr 0), 1) + R (j (.inr 1), 1),
    Sum.elim (fun k => R' (j' (.inl k), 0) - R (j (.inl k), 0)) fun l => R' (j' (.inr l), 1) -
      (R (j (.inr 0), l + 1) + R (j (.inr 1), idx 1 (l + 2))), ?_⟩
  rintro (k | l) q
  · have k1 := fun f u (hu : u ≠ f) => hs (.inl (k, f)) u hu
    have a01 := k1 0 1 (by decide)
    have a02 := k1 0 2 (by decide)
    have a03 := k1 0 3 (by decide)
    have a10 := k1 1 0 (by decide)
    have a12 := k1 1 2 (by decide)
    have a13 := k1 1 3 (by decide)
    have a20 := k1 2 0 (by decide)
    have a21 := k1 2 1 (by decide)
    have a23 := k1 2 3 (by decide)
    have a30 := k1 3 0 (by decide)
    have a31 := k1 3 1 (by decide)
    have a32 := k1 3 2 (by decide)
    simp only [diff, rot, rotFace, newSide, oldSide, Matrix.cons_val, Fin.isValue] at a01 a02 a03
    simp only [diff, rot, rotFace, newSide, oldSide, Matrix.cons_val, Fin.isValue] at a10 a12 a13
    simp only [diff, rot, rotFace, newSide, oldSide, Matrix.cons_val, Fin.isValue] at a20 a21 a23
    simp only [diff, rot, rotFace, newSide, oldSide, Matrix.cons_val, Fin.isValue] at a30 a31 a32
    fin_cases q <;> simp [threePattern, R, R', cornerRow, pairSum, OneLoop.flip] <;> linarith
  · have o0 := fun l u (hu : newVertex 0 u ≠ newVertex 0 1) =>
      hs (.inr (0, l)) u ((oldSide_ne_iff (j := j) (j' := j') (.inr (0, l)) u).2 hu)
    have o1 := fun l u (hu : newVertex 1 u ≠ newVertex 1 1) =>
      hs (.inr (1, l)) u ((oldSide_ne_iff (j := j) (j' := j') (.inr (1, l)) u).2 hu)
    have ax := fun l v (hv : v ≠ (2 : Fin 4)) => hy' (j' (.inr l), v, 2) hv
    simp only [h.axis] at ax
    let W : Fin 3 → Fin 4 → Fin 4 → ℤ := fun l v w => y' (j' (.inr l), v, w)
    let B : Fin 2 → Fin 4 → Fin 4 → ℤ := fun i v w => y (j (.inr i), v, w)
    obtain ⟨g0, g1, g2, g3, g4, g5, g6, g7, g8⟩ := corner_table B W
      (o0 0 0 (by decide)) (o0 0 2 (by decide)) (o0 0 3 (by decide)) (o0 1 0 (by decide)) (o0 1 2 (by decide)) (o0 1
          3 (by decide)) (o0 2 0 (by decide)) (o0 2 2 (by decide)) (o0 2 3 (by decide)) (o1 0 0 (by decide)) (o1 0 2
          (by decide)) (o1 0 3 (by decide)) (o1 1 0 (by decide)) (o1 1 2 (by decide)) (o1 1 3 (by decide)) (o1 2 0
          (by decide)) (o1 2 2 (by decide)) (o1 2 3 (by decide)) (ax 0 0 (by decide)) (ax 0 1 (by decide)) (ax 0 3
          (by decide)) (ax 1 0 (by decide)) (ax 1 1 (by decide)) (ax 1 3 (by decide)) (ax 2 0 (by decide)) (ax 2 1
          (by decide)) (ax 2 3 (by decide))
    fin_cases l <;> fin_cases q
    · exact g0
    · exact g1
    · exact g2
    · exact g3
    · exact g4
    · exact g5
    · exact g6
    · exact g7
    · exact g8

end Curve

end IsTwoThree

end OneLoopTorsion
