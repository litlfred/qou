import BraidKnotOctonion.Topology.OneLoop.ZeroTwoTriangulation
import BraidKnotOctonion.Topology.OneLoop.TwoThreeTriangulationCurve

/-!
# The gluing equations under a 0–2 move on an ideal triangulation

* `IsZeroTwo.exists_edgeData`: the rows of the edges before and after the move are the ones of `closedPattern` and
  `openPattern`.
* `IsZeroTwo.zeroTwo_of_solves`: for a solution after the move the two new tetrahedra have inverse shape parameters.
* `IsZeroTwo.solves_edges`: a solution after the move gives one before the move.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

namespace IsZeroTwo

open IsTwoThree (atEdge cornerRow prod_row)

variable {n n' : ℕ} {K : Type*} {T : Triangulation n} {T' : Triangulation n'} {j : K ≃ Fin n}
  {j' : K ⊕ Fin 2 ≃ Fin n'}

variable (T' j') in
/-- The row of an edge at the outer edges `02`, `13` of the first new tetrahedron. -/
def outerX (I : Fin n') : ℤ := atEdge T' I (pillow j' 0 (0, 2)) + atEdge T' I (pillow j' 0 (1, 3))

variable (T' j') in
/-- The row of an edge at the outer edges `03`, `12` of the first new tetrahedron. -/
def outerY (I : Fin n') : ℤ := atEdge T' I (pillow j' 0 (0, 3)) + atEdge T' I (pillow j' 0 (1, 2))

theorem atEdge_mirror (h : IsZeroTwo T.gluing T'.gluing j j') (I : Fin n') (i : Fin 2) (d : Fin 4 × Fin 4)
    (hd : d.1 ≠ d.2) (hr : ¬ IsRim d) :
    atEdge T' I (pillow j' (1 - i) (mirror d)) = atEdge T' I (pillow j' i d) := by
  rw [atEdge, atEdge, h.edgeFun_mirror T'.edgeFun i d hd hr]

/-- **The row of an edge at the two new tetrahedra.** -/
theorem edgeRow_pillow (h : IsZeroTwo T.gluing T'.gluing j j') (I : Fin n') (i : Fin 2) (q : Fin 3) :
    edgeRow T' I (j' (.inr i), q) =
      if q = 0 then atEdge T' I (pillow j' i (0, 1)) + atEdge T' I (pillow j' 0 (2, 3))
      else if (i = 0 ↔ q = 1) then outerX T' j' I else outerY T' j' I := by
  have f : ∀ i a b, atEdge T' I (pillow j' i (b, a)) = atEdge T' I (pillow j' i (a, b)) := fun i a b => by
    rw [atEdge, atEdge]
    exact congrArg (fun J => if J = I then (1 : ℤ) else 0) (T'.edgeFun.flip (pillow j' i (a, b)))
  have m := fun d hd hr => h.atEdge_mirror I 0 d hd hr
  have m23 : atEdge T' I (pillow j' 1 (2, 3)) = atEdge T' I (pillow j' 0 (2, 3)) :=
    (m (3, 2) (by decide) (by decide)).trans (f 0 2 3)
  have m02 : atEdge T' I (pillow j' 1 (0, 2)) = atEdge T' I (pillow j' 0 (0, 3)) := m (0, 3) (by decide) (by decide)
  have m13 : atEdge T' I (pillow j' 1 (1, 3)) = atEdge T' I (pillow j' 0 (1, 2)) := m (1, 2) (by decide) (by decide)
  have m03 : atEdge T' I (pillow j' 1 (0, 3)) = atEdge T' I (pillow j' 0 (0, 2)) := m (0, 2) (by decide) (by decide)
  have m12 : atEdge T' I (pillow j' 1 (1, 2)) = atEdge T' I (pillow j' 0 (1, 3)) := m (1, 3) (by decide) (by decide)
  have r0 : edgeRow T' I (j' (.inr i), 0) =
      atEdge T' I (pillow j' i (0, 1)) + atEdge T' I (pillow j' i (2, 3)) := rfl
  have r1 : edgeRow T' I (j' (.inr i), 1) =
      atEdge T' I (pillow j' i (0, 2)) + atEdge T' I (pillow j' i (1, 3)) := rfl
  have r2 : edgeRow T' I (j' (.inr i), 2) =
      atEdge T' I (pillow j' i (0, 3)) + atEdge T' I (pillow j' i (1, 2)) := rfl
  fin_cases q
  · refine r0.trans ?_
    fin_cases i
    · rfl
    · exact congrArg _ m23
  · refine r1.trans ?_
    fin_cases i
    · rfl
    · exact congrArg₂ _ m02 m13
  · refine r2.trans ?_
    fin_cases i
    · rfl
    · exact congrArg₂ _ m03 m12

/-- **The rows of the edges before and after a 0–2 move.** The edge `e` is the one that the move divides, and `d`
numbers the edges after the move: the new edge, the two halves of `e`, and the other edges. -/
structure EdgeData (T : Triangulation n) (T' : Triangulation n') (j : K ≃ Fin n) (j' : K ⊕ Fin 2 ≃ Fin n')
    (e : Fin n) (d : Option (Option (Option {I : Fin n // I ≠ e})) ≃ Fin n') : Prop where
  /-- The new edge. -/
  axis : ∀ b q, edgeRow T' (d none) (j' b, q) = Sum.elim (fun _ => 0) (fun _ => if q = 0 then 1 else 0) b
  /-- The first half of the divided edge, at the new tetrahedra. -/
  first : ∀ i q, edgeRow T' (d (some none)) (j' (.inr i), q) = if q = 0 then (if i = 0 then 1 else 0)
    else if (i = 0 ↔ q = 1) then outerX T' j' (d (some none)) else outerY T' j' (d (some none))
  /-- The second half of the divided edge, at the new tetrahedra. -/
  second : ∀ i q, edgeRow T' (d (some (some none))) (j' (.inr i), q) = if q = 0 then (if i = 0 then 0 else 1)
    else if (i = 0 ↔ q = 1) then outerX T' j' (d (some (some none))) else outerY T' j' (d (some (some none)))
  /-- The other edges, at the new tetrahedra. -/
  other : ∀ I i q, edgeRow T' (d (some (some (some I)))) (j' (.inr i), q) = if q = 0 then 0
    else if (i = 0 ↔ q = 1) then outerX T' j' (d (some (some (some I))))
      else outerY T' j' (d (some (some (some I))))
  /-- The divided edge, at the tetrahedra of `K`. -/
  divided : ∀ k q, edgeRow T e (j k, q) =
    edgeRow T' (d (some none)) (j' (.inl k), q) + edgeRow T' (d (some (some none))) (j' (.inl k), q)
  /-- The other edges, at the tetrahedra of `K`. -/
  same : ∀ (I : {I : Fin n // I ≠ e}) k q, edgeRow T I (j k, q) = edgeRow T' (d (some (some (some I)))) (j' (.inl k), q)

theorem edgeRow_of_atEdge {I : Fin n} {F : Fin n' → ℤ} {k : K} (q : Fin 3)
    (h : ∀ v w : Fin 4, v ≠ w → atEdge T I (keptOld j (k, v, w)) = F (T'.edge (keptNew j' (k, v, w)))) :
    edgeRow T I (j k, q) = pairSum (fun s => F (T'.edge s)) (j' (.inl k), q) := by
  fin_cases q
  · exact congrArg₂ (· + ·) (h 0 1 (by decide)) (h 2 3 (by decide))
  · exact congrArg₂ (· + ·) (h 0 2 (by decide)) (h 1 3 (by decide))
  · exact congrArg₂ (· + ·) (h 0 3 (by decide)) (h 1 2 (by decide))

theorem exists_edgeData [Fintype K] (h : IsZeroTwo T.gluing T'.gluing j j') : ∃ e d, EdgeData T T' j j' e d := by
  obtain ⟨hPZ, hQZ, hPQ, ψ, hinj, hrange, hψ⟩ := h.exists_edgeMap
  set Z := T'.edge (pillow j' 0 (2, 3)) with hZ
  set P := T'.edge (pillow j' 0 (0, 1)) with hP
  set Q := T'.edge (pillow j' 1 (0, 1)) with hQ
  obtain ⟨e, he⟩ := (hrange P).2 ⟨hPZ, hPQ⟩
  have hψZ : ∀ I, ψ I ≠ Z := fun I => ((hrange _).1 ⟨I, rfl⟩).1
  have hψQ : ∀ I, ψ I ≠ Q := fun I => ((hrange _).1 ⟨I, rfl⟩).2
  have hψP : ∀ I, I ≠ e → ψ I ≠ P := fun I hI e1 => hI (hinj (e1.trans he.symm))
  let g : Option (Option (Option {I : Fin n // I ≠ e})) → Fin n' := fun o =>
    o.elim Z fun o => o.elim P fun o => o.elim Q fun I => ψ I
  have hg : Function.Bijective g := by
    constructor
    · rintro (_ | _ | _ | I) (_ | _ | _ | J) e1
      · rfl
      · exact absurd e1.symm hPZ
      · exact absurd e1.symm hQZ
      · exact absurd e1.symm (hψZ _)
      · exact absurd e1 hPZ
      · rfl
      · exact absurd e1 hPQ
      · exact absurd e1.symm (hψP _ J.2)
      · exact absurd e1 hQZ
      · exact absurd e1.symm hPQ
      · rfl
      · exact absurd e1.symm (hψQ _)
      · exact absurd e1 (hψZ _)
      · exact absurd e1 (hψP _ I.2)
      · exact absurd e1 (hψQ _)
      · rw [Subtype.ext (hinj e1)]
    · intro I
      by_cases h1 : I = Z
      · exact ⟨none, h1.symm⟩
      by_cases h2 : I = Q
      · exact ⟨some (some none), h2.symm⟩
      obtain ⟨J, rfl⟩ := (hrange I).2 ⟨h1, h2⟩
      by_cases h3 : J = e
      · exact ⟨some none, by rw [h3, he]; rfl⟩
      · exact ⟨some (some (some ⟨J, h3⟩)), rfl⟩
  have a01 : ∀ I (i : Fin 2), atEdge T' I (pillow j' i (0, 1)) = if i = 0 then (if P = I then 1 else 0)
      else if Q = I then 1 else 0 := fun I i => by fin_cases i <;> rfl
  have a23 : ∀ I, atEdge T' I (pillow j' 0 (2, 3)) = if Z = I then 1 else 0 := fun _ => rfl
  -- The other values at the outer edges of the new tetrahedra.
  have hout : outerX T' j' Z = 0 ∧ outerY T' j' Z = 0 := by
    obtain ⟨X, hX, -, x2⟩ := h.exists_axisFun T'.wellFormed
    have hx : X (pillow j' 0 (2, 3)) := (x2 _ _).2 (Or.inl rfl)
    have key : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → ¬ IsAxis d → atEdge T' Z (pillow j' 0 d) = 0 := fun d hd hax =>
      if_neg fun e => hax ((x2 0 d).1 (by
        rw [edgeFun_congr T' hX (c := pillow j' 0 d) (c' := pillow j' 0 (2, 3)) hd (by
          change (2 : Fin 4) ≠ 3; decide) e]
        exact hx))
    constructor
    · rw [outerX, key _ (by decide) (by decide), key _ (by decide) (by decide), add_zero]
    · rw [outerY, key _ (by decide) (by decide), key _ (by decide) (by decide), add_zero]
  refine ⟨e, Equiv.ofBijective g hg, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · rintro (k | i) q
    · obtain ⟨X, hX, x1, x2⟩ := h.exists_axisFun T'.wellFormed
      have hx : X (pillow j' 0 (2, 3)) := (x2 _ _).2 (Or.inl rfl)
      have key : ∀ v w : Fin 4, v ≠ w → atEdge T' Z (keptNew j' (k, v, w)) = 0 := fun v w hvw =>
        if_neg fun e => x1 (k, v, w) (by
          rw [edgeFun_congr T' hX (c := keptNew j' (k, v, w)) (c' := pillow j' 0 (2, 3)) hvw (by
            change (2 : Fin 4) ≠ 3; decide) e]
          exact hx)
      fin_cases q
      · exact congrArg₂ (· + ·) (key 0 1 (by decide)) (key 2 3 (by decide))
      · exact congrArg₂ (· + ·) (key 0 2 (by decide)) (key 1 3 (by decide))
      · exact congrArg₂ (· + ·) (key 0 3 (by decide)) (key 1 2 (by decide))
    · refine (h.edgeRow_pillow Z i q).trans ?_
      rw [a01, a23, hout.1, hout.2, if_neg hPZ, if_neg hQZ, if_pos rfl]
      simp
  · intro i q
    refine (h.edgeRow_pillow P i q).trans ?_
    rw [a01, a23, if_pos rfl, if_neg hPQ.symm, if_neg hPZ.symm, add_zero]
    rfl
  · intro i q
    refine (h.edgeRow_pillow Q i q).trans ?_
    rw [a01, a23, if_pos rfl, if_neg hPQ, if_neg hQZ.symm, add_zero]
    rfl
  · intro I i q
    refine (h.edgeRow_pillow (ψ I) i q).trans ?_
    rw [a01, a23, if_neg (hψP _ I.2).symm, if_neg (hψQ _).symm, if_neg (hψZ _).symm, ite_self, add_zero]
    rfl
  · intro k q
    refine (edgeRow_of_atEdge (j := j) (j' := j') (T' := T')
      (F := fun J => (if J = P then 1 else 0) + if J = Q then 1 else 0) q fun v w hvw => ?_).trans ?_
    · have h1 := hψ (k, v, w) hvw
      refine (if_congr (hinj.eq_iff.symm.trans (iff_of_eq (congrArg₂ Eq h1 he))) rfl rfl).trans ?_
      beta_reduce
      by_cases h2 : T'.edge (keptNew j' (k, v, w)) = Q
      · rw [if_pos h2, if_pos rfl, h2, if_neg hPQ.symm, if_pos rfl, zero_add]
      · rw [if_neg h2, if_neg h2, add_zero]
    · exact pairSum_add _ _ _
  · intro I k q
    refine edgeRow_of_atEdge (j := j) (j' := j') (T' := T') (F := fun J => if J = ψ I then 1 else 0) q
      fun v w hvw => ?_
    have h1 := hψ (k, v, w) hvw
    refine (if_congr (hinj.eq_iff.symm.trans (iff_of_eq (congrArg (· = _) h1))) rfl rfl).trans ?_
    beta_reduce
    by_cases h2 : T'.edge (keptNew j' (k, v, w)) = Q
    · rw [if_pos h2, if_neg (hψP _ I.2).symm, h2, if_neg (hψQ _).symm]
    · rw [if_neg h2]

section Equations

variable {A : Type*} [CommRing A] {x : Fin n × Fin 3 → Aˣ} {x' : Fin n' × Fin 3 → Aˣ} {e : Fin n}
  {d : Option (Option (Option {I : Fin n // I ≠ e})) ≃ Fin n'}

/-- The rows of the edges after the move are the ones of `openPattern`. -/
theorem EdgeData.openPattern_eq (h : EdgeData T T' j j' e d) (o : Option (Option (Option {I : Fin n // I ≠ e}))) :
    (fun b q => edgeRow T' (d o) (j' b, q)) = openPattern
      (fun (I : {I : Fin n // I ≠ e}) k q => edgeRow T I (j k, q))
      (fun k q => edgeRow T' (d (some none)) (j' (.inl k), q))
      (fun k q => edgeRow T' (d (some (some none))) (j' (.inl k), q)) (fun o => outerX T' j' (d (some o)))
      (fun o => outerY T' j' (d (some o))) o := by
  funext b q
  rcases o with _ | _ | _ | I
  · rw [h.axis]
    rcases b with k | i <;> rfl
  · rcases b with k | i
    exacts [rfl, h.first i q]
  · rcases b with k | i
    exacts [rfl, h.second i q]
  · rcases b with k | i
    exacts [(h.same I k q).symm, h.other I i q]

theorem EdgeData.closedPattern_eq (h : EdgeData T T' j j' e d) :
    (fun k q => edgeRow T e (j k, q)) = closedPattern (fun (I : {I : Fin n // I ≠ e}) k q => edgeRow T I (j k, q))
      (fun k q => edgeRow T' (d (some none)) (j' (.inl k), q))
      (fun k q => edgeRow T' (d (some (some none))) (j' (.inl k), q)) none :=
  funext fun k => funext fun q => h.divided k q

theorem withShapes_eq (hK : ∀ k q, x' (j' (.inl k), q) = x (j k, q)) : (fun b q => x' (j' b, q)) =
    withShapes (fun k q => x (j k, q)) fun i q => x' (j' (.inr i), q) := by
  funext b q
  rcases b with k | i
  exacts [hK k q, rfl]

variable [Fintype K]

/-- **For a solution the two new tetrahedra have inverse shape parameters.** -/
theorem zeroTwo_of_solves (h : IsZeroTwo T.gluing T'.gluing j j') (hx' : OneLoop.IsShape x')
    (he : ∀ I, Solves x' (edgeRow T' I)) : ZeroTwo fun i q => x' (j' (.inr i), q) := by
  obtain ⟨e, d, hd⟩ := h.exists_edgeData
  refine ⟨fun i => isShape_of hx' _, ?_⟩
  have h1 := (prod_row (x := x') j' (edgeRow T' (d none))).symm.trans (he (d none))
  simp only [gluingProd, hd.axis] at h1
  rw [Fintype.prod_sum_type] at h1
  simpa [Fin.prod_univ_three] using h1

theorem half_iff {H : Type*} [CommGroup H] {a b w w' : H} (h : a * w = 1) (hw : w * w' = 1) :
    a * b = 1 ↔ b * w' = 1 := by
  rw [eq_inv_of_mul_eq_one_left h, eq_inv_of_mul_eq_one_right hw, mul_comm]

/-- **The gluing equations of the edges.** When the parameters of the new tetrahedra are inverse and the equation of
one half of the divided edge holds, the equations hold after the move exactly when they hold before it. -/
theorem EdgeData.solves_edges_iff (h : EdgeData T T' j j' e d) (hK : ∀ k q, x' (j' (.inl k), q) = x (j k, q))
    (hw : ZeroTwo fun i q => x' (j' (.inr i), q)) (hP : Solves x' (edgeRow T' (d (some none)))) :
    (∀ I, Solves x (edgeRow T I)) ↔ ∀ I, Solves x' (edgeRow T' I) := by
  let s : K → Fin 3 → Aˣ := fun k q => x (j k, q)
  let N : {I : Fin n // I ≠ e} → K → Fin 3 → ℤ := fun I k q => edgeRow T I (j k, q)
  let P : K → Fin 3 → ℤ := fun k q => edgeRow T' (d (some none)) (j' (.inl k), q)
  let Q : K → Fin 3 → ℤ := fun k q => edgeRow T' (d (some (some none))) (j' (.inl k), q)
  have h1 := fun o => (prod_row (x := x') j' (edgeRow T' (d o))).trans
    ((congrArg₂ gluingProd (withShapes_eq hK) (h.openPattern_eq o)).trans (gluingProd_open N P Q _ _ s hw o))
  have h2 : ∏ p, x p ^ edgeRow T e p = gluingProd s P * gluingProd s Q := (prod_row (x := x) j (edgeRow T e)).trans
    ((congrArg (gluingProd s) h.closedPattern_eq).trans (gluingProd_closed N P Q s))
  have h3 : ∀ I : {I : Fin n // I ≠ e}, ∏ p, x' p ^ edgeRow T' (d (some (some (some I)))) p =
      ∏ p, x p ^ edgeRow T I p := fun I => (h1 _).trans (prod_row (x := x) j (edgeRow T I)).symm
  have p1 : gluingProd s P * _ = 1 := (h1 (some none)).symm.trans hP
  constructor
  · intro hx I'
    obtain ⟨o, rfl⟩ := d.surjective I'
    rcases o with _ | _ | _ | I
    · exact h1 none
    · exact hP
    · refine (h1 _).trans ?_
      exact (half_iff p1 hw.axis).1 (h2.symm.trans (hx e))
    · exact (h3 I).trans (hx I)
  · intro hx I
    by_cases hI : I = e
    · subst hI
      have p2 : gluingProd s Q * _ = 1 := (h1 (some (some none))).symm.trans (hx _)
      exact h2.trans ((half_iff p1 hw.axis).2 p2)
    · exact (h3 ⟨I, hI⟩).symm.trans (hx _)

end Equations

end IsZeroTwo

end OneLoopTorsion
