import BraidKnotOctonion.Topology.OneLoop.TwoThreeTriangulationCurve

/-!
# The 1-loop invariant under a new numbering of an ideal triangulation

`IsRelabel G G' κ ρ r` says that the face pairings `G` and `G'` differ only by the numbers of the tetrahedra (`κ`)
and of the vertices of each tetrahedron (`ρ`, even permutations). The pairs of opposite edges of the tetrahedron `i`
are then rotated by `r i`.

`IsRelabel.triangulationValue_iff`: the 1-loop invariants have the same values.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

variable {n n' : ℕ}

/-- The map of the sides that belongs to a new numbering. -/
def relabelSide (κ : Fin n' ≃ Fin n) (ρ : Fin n' → Equiv.Perm (Fin 4)) (s : Side n') : Side n :=
  (κ s.1, ρ s.1 s.2.1, ρ s.1 s.2.2)

/-- **The face pairings `G` and `G'` differ by a new numbering.** -/
structure IsRelabel (G : Gluing n) (G' : Gluing n') (κ : Fin n' ≃ Fin n) (ρ : Fin n' → Equiv.Perm (Fin 4))
    (r : Fin n' → Fin 3) : Prop where
  even : ∀ i, Equiv.Perm.sign (ρ i) = 1
  rotation : ∀ i v w, v ≠ w → edgeLabel (ρ i v) (ρ i w) = edgeLabel v w + r i
  cross : ∀ s, cross G (relabelSide κ ρ s) = relabelSide κ ρ (cross G' s)

/-- Every even permutation rotates the pairs of opposite edges. -/
theorem exists_rotation : ∀ ρ : Equiv.Perm (Fin 4), Equiv.Perm.sign ρ = 1 →
    ∃ r : Fin 3, ∀ v w, v ≠ w → edgeLabel (ρ v) (ρ w) = edgeLabel v w + r := by decide +kernel

theorem rotFace_even : ∀ ρ : Equiv.Perm (Fin 4), Equiv.Perm.sign ρ = 1 →
    ∀ v f, v ≠ f → rotFace (ρ v) (ρ f) = ρ (rotFace v f) := by decide +kernel

/-- The first edge of a pair of opposite edges. -/
def pairFst (q : Fin 3) : Fin 4 × Fin 4 := (0, q.succ)

/-- The second edge of a pair of opposite edges. -/
def pairSnd : Fin 3 → Fin 4 × Fin 4 := ![(2, 3), (1, 3), (1, 2)]

/-- The same edge, up to the direction. -/
def SameEdge (d c : Fin 4 × Fin 4) : Prop := d = c ∨ d = (c.2, c.1)

instance (d c : Fin 4 × Fin 4) : Decidable (SameEdge d c) := inferInstanceAs (Decidable (_ ∨ _))

theorem sameEdge_pair : ∀ (ρ : Equiv.Perm (Fin 4)) (r : Fin 3),
    (∀ v w, v ≠ w → edgeLabel (ρ v) (ρ w) = edgeLabel v w + r) → ∀ q,
      (SameEdge (ρ (pairFst q).1, ρ (pairFst q).2) (pairFst (q + r)) ∧
        SameEdge (ρ (pairSnd q).1, ρ (pairSnd q).2) (pairSnd (q + r))) ∨
      (SameEdge (ρ (pairFst q).1, ρ (pairFst q).2) (pairSnd (q + r)) ∧
        SameEdge (ρ (pairSnd q).1, ρ (pairSnd q).2) (pairFst (q + r))) := by decide +kernel

theorem pairSum_eq {W : Type*} [AddCommGroup W] (F : Side n → W) (i : Fin n) (q : Fin 3) :
    pairSum F (i, q) = F (i, pairFst q) + F (i, pairSnd q) := by
  fin_cases q <;> rfl

namespace IsRelabel

variable {G : Gluing n} {G' : Gluing n'} {κ : Fin n' ≃ Fin n} {ρ : Fin n' → Equiv.Perm (Fin 4)} {r : Fin n' → Fin 3}

theorem relabelSide_injective : Function.Injective (relabelSide κ ρ) := by
  rintro ⟨i, v, w⟩ ⟨i', v', w'⟩ e
  obtain rfl : i = i' := κ.injective (congrArg Prod.fst e)
  have e1 : ρ i v = ρ i v' := congrArg (fun s : Side n => s.2.1) e
  have e2 : ρ i w = ρ i w' := congrArg (fun s : Side n => s.2.2) e
  rw [(ρ i).injective e1, (ρ i).injective e2]

theorem relabelSide_surjective : Function.Surjective (relabelSide κ ρ) := fun ⟨i, v, w⟩ =>
  ⟨(κ.symm i, (ρ (κ.symm i)).symm v, (ρ (κ.symm i)).symm w), by simp [relabelSide]⟩

theorem relabelSide_ne {s : Side n'} : (relabelSide κ ρ s).2.1 ≠ (relabelSide κ ρ s).2.2 ↔ s.2.1 ≠ s.2.2 :=
  (ρ s.1).injective.ne_iff

/-- The row of a function on the edges. -/
theorem pairSum_relabel (h : IsRelabel G G' κ ρ r) {W : Type*} [AddCommGroup W] {F : Side n → W}
    (hF : ∀ s, F (OneLoop.flip s) = F s) (i : Fin n') (q : Fin 3) :
    pairSum (fun s => F (relabelSide κ ρ s)) (i, q) = pairSum F (κ i, q + r i) := by
  have key : ∀ d c : Fin 4 × Fin 4, SameEdge d c → F (κ i, d) = F (κ i, c) := by
    rintro d c (rfl | rfl)
    exacts [rfl, hF (κ i, c)]
  rw [pairSum_eq, pairSum_eq]
  rcases sameEdge_pair (ρ i) (r i) (h.rotation i) q with ⟨e1, e2⟩ | ⟨e1, e2⟩
  · exact congrArg₂ (· + ·) (key _ _ e1) (key _ _ e2)
  · exact (congrArg₂ (· + ·) (key _ _ e1) (key _ _ e2)).trans (add_comm _ _)

theorem rot_relabelSide (h : IsRelabel G G' κ ρ r) {s : Side n'} (hs : s.2.1 ≠ s.2.2) :
    rot (relabelSide κ ρ s) = relabelSide κ ρ (rot s) :=
  Prod.ext rfl (Prod.ext rfl (rotFace_even (ρ s.1) (h.even s.1) _ _ hs))

theorem exitSide_relabelSide (h : IsRelabel G G' κ ρ r) (b : Bool) {s : Side n'} (hs : s.2.1 ≠ s.2.2) :
    exitSide b (relabelSide κ ρ s) = relabelSide κ ρ (exitSide b s) := by
  cases b
  · change rot (rot _) = relabelSide κ ρ (rot (rot s))
    rw [h.rot_relabelSide hs, h.rot_relabelSide (rot_ne hs)]
  · exact h.rot_relabelSide hs

/-- A path with the new numbers. -/
theorem run_relabelSide (h : IsRelabel G G' κ ρ r) (hG' : G'.WellFormed) (w : List Bool) {s : Side n'}
    (hs : s.2.1 ≠ s.2.2) : run G (relabelSide κ ρ s) w = relabelSide κ ρ (run G' s w) ∧
      ∀ c, turns G (relabelSide κ ρ s) w (relabelSide κ ρ c) = turns G' s w c := by
  induction w generalizing s with
  | nil => exact ⟨rfl, fun _ => rfl⟩
  | cons b w ih =>
    have e1 : step G b (relabelSide κ ρ s) = relabelSide κ ρ (step G' b s) := by
      rw [step, h.exitSide_relabelSide b hs, h.cross, step]
    obtain ⟨i1, i2⟩ := ih (step_ne hG' b hs)
    refine ⟨by rw [run, run, e1, i1], fun c => ?_⟩
    rw [turns, turns, e1, Pi.add_apply, Pi.add_apply, i2, h.exitSide_relabelSide _ hs, Pi.single_apply,
      Pi.single_apply]
    exact congrArg (· + _) (if_congr relabelSide_injective.eq_iff rfl rfl)

/-- **Every closed curve, with the new numbers.** -/
theorem exists_loop (h : IsRelabel G G' κ ρ r) (hG' : G'.WellFormed) (L : Loop G) :
    ∃ L' : Loop G', ∀ s, L.count (relabelSide κ ρ s) = L'.count s := by
  obtain ⟨d, w, hd, hw⟩ := L
  obtain ⟨s, rfl⟩ := relabelSide_surjective (κ := κ) (ρ := ρ) d
  have hs := relabelSide_ne.1 hd
  obtain ⟨h1, h2⟩ := h.run_relabelSide hG' w hs
  exact ⟨⟨s, w, hs, relabelSide_injective (h1.symm.trans hw)⟩, h2⟩

variable {T : Triangulation n} {T' : Triangulation n'}

/-- The numbers of the edges. -/
theorem exists_edgeEquiv (h : IsRelabel T.gluing T'.gluing κ ρ r) :
    ∃ ε : Fin n' ≃ Fin n, ∀ s, s.2.1 ≠ s.2.2 → ε (T'.edge s) = T.edge (relabelSide κ ρ s) := by
  have hX : IsEdgeFun T'.gluing fun s => T.edge (relabelSide κ ρ s) := by
    refine ⟨fun s => T.edgeFun.flip (relabelSide κ ρ s), fun s hs => ?_⟩
    have e1 : relabelSide κ ρ (around T'.gluing s) = around T.gluing (relabelSide κ ρ s) := by
      rw [around, around, h.rot_relabelSide hs, h.cross, h.rot_relabelSide (cross_ne T'.wellFormed (rot_ne hs))]
    rw [e1]
    exact T.edgeFun.around _ (relabelSide_ne.2 hs)
  choose c hc hc' using T'.edge_surjective
  let ε : Fin n' → Fin n := fun I => T.edge (relabelSide κ ρ (c I))
  have h1 : ∀ s, s.2.1 ≠ s.2.2 → ε (T'.edge s) = T.edge (relabelSide κ ρ s) := fun s hs =>
    edgeFun_congr T' hX (hc _) hs (hc' _)
  have hs : Function.Surjective ε := fun I => by
    obtain ⟨d, hd, rfl⟩ := T.edge_surjective I
    obtain ⟨s, rfl⟩ := relabelSide_surjective (κ := κ) (ρ := ρ) d
    exact ⟨T'.edge s, h1 s (relabelSide_ne.1 hd)⟩
  exact ⟨Equiv.ofBijective ε ((Fintype.bijective_iff_surjective_and_card ε).2 ⟨hs, Fintype.card_congr κ⟩), h1⟩

/-- **The 1-loop invariant does not depend on the numbering.** -/
theorem triangulationValue_iff {A : Type*} [CommRing A] (h : IsRelabel T.gluing T'.gluing κ ρ r)
    {x : Fin n × Fin 3 → Aˣ} {x' : Fin n' × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) (hx' : OneLoop.IsShape x')
    (hxx : ∀ i q, x' (i, q) = x (κ i, q + r i)) {L : Loop T.gluing} {L' : Loop T'.gluing}
    (hL : ∀ s, L.count (relabelSide κ ρ s) = L'.count s) (I₀ : Fin n) (I₁ : Fin n') (v : A) :
    TriangulationValue T x L I₀ v ↔ TriangulationValue T' x' L' I₁ v := by
  obtain ⟨ε, hε⟩ := h.exists_edgeEquiv
  rw [triangulationValue_omitted T' hx' L' I₁ (ε.symm I₀)]
  have hA := isValue_relabel_iff (N := fun I => patternOf (OneLoop.row T I₀ L I)) (c := edgeValue I₀)
    (s := fun i q => x (i, q)) (σ := Equiv.refl _) κ ε (Equiv.refl _ : Fin n' ≃ Fin n') (v := v)
  have hB := isValue_rotate (N := fun I i => patternOf (OneLoop.row T I₀ L (ε I)) (κ i))
    (c := fun I => edgeValue I₀ (ε I)) (s := fun i q => x (κ i, q)) (σ := (Equiv.refl _ : Fin n' ≃ Fin n'))
    (fun i => isShape_of hx (κ i)) r (v := v)
  refine hA.symm.trans (hB.symm.trans (iff_of_eq ?_))
  have e1 : (fun (I i : Fin n') (q : Fin 3) => patternOf (OneLoop.row T I₀ L (ε I)) (κ i) (q + r i)) =
      fun I => patternOf (OneLoop.row T' (ε.symm I₀) L' I) := by
    funext I i q
    change OneLoop.row T I₀ L (ε I) (κ i, q + r i) = OneLoop.row T' (ε.symm I₀) L' I (i, q)
    unfold OneLoop.row
    by_cases hI : ε I = I₀
    · rw [if_pos hI, if_pos ((Equiv.eq_symm_apply ε).2 hI), curveRow, ← h.pairSum_relabel fun s => add_comm _ _]
      refine congrArg (fun F => pairSum F (i, q)) (funext fun s => ?_)
      exact congrArg₂ (· + ·) (hL s) (hL (OneLoop.flip s))
    · rw [if_neg hI, if_neg fun e => hI ((Equiv.eq_symm_apply ε).1 e), edgeRow,
        ← h.pairSum_relabel fun s => by rw [T.edgeFun.flip]]
      have key : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → (if T.edge (relabelSide κ ρ (i, d)) = ε I then (1 : ℤ) else 0) =
          if T'.edge (i, d) = I then 1 else 0 := fun d hd =>
        if_congr (by rw [← hε (i, d) hd, ε.injective.eq_iff]) rfl rfl
      have n1 : ∀ q, (pairFst q).1 ≠ (pairFst q).2 ∧ (pairSnd q).1 ≠ (pairSnd q).2 := by decide
      rw [edgeRow, pairSum_eq, pairSum_eq]
      exact congrArg₂ (· + ·) (key _ (n1 q).1) (key _ (n1 q).2)
  have e2 : (fun I => edgeValue I₀ (ε I)) = edgeValue (ε.symm I₀) := funext fun I =>
    if_congr (Equiv.eq_symm_apply ε).symm rfl rfl
  have e3 : (fun (i : Fin n') (q : Fin 3) => x (κ i, q + r i)) = fun i q => x' (i, q) :=
    funext fun i => funext fun q => (hxx i q).symm
  rw [TriangulationValue, ← e1, ← e2, ← e3]

end IsRelabel

end OneLoopTorsion
