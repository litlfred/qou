import BraidKnotOctonion.Topology.OneLoop.ZeroTwoTriangulationInvariant

/-!
# Closed curves under a 0–2 move

`IsZeroTwo.exists_loop`: every closed normal curve in the link of the cusp before a 0–2 move has a corresponding one
after the move (`SameCurveOpen`). Where the curve crosses one of the two opened faces, the new curve goes through both
new tetrahedra, with two turns around the same outer edge (`passage`).

`IsZeroTwo.exists_triangulationValue_iff`: the 1-loop invariants of the two triangulations have the same values.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

/-! ### The passage through the two new tetrahedra -/

/-- The gluing of the two new tetrahedra to each other. -/
def pillowCross (d : LocalSide 2) : LocalSide 2 := (1 - d.1, mirror d.2)

/-- The condition of `SameCurveOpen` for a list of corners in the two new tetrahedra. -/
def OpenCorners (L : List (LocalSide 2 × Bool)) : Prop :=
  2 * (cornersRow L 0 0 - cornersRow L 0 1) + (cornersRow L 0 1 + cornersRow L 1 2) = 0 ∧
    cornersRow L 1 0 = cornersRow L 0 0 - cornersRow L 0 1 + cornersRow L 1 2 ∧
    cornersRow L 1 1 = cornersRow L 0 2 - cornersRow L 0 1 + cornersRow L 1 2

instance (L : List (LocalSide 2 × Bool)) : Decidable (OpenCorners L) := inferInstanceAs (Decidable (_ ∧ _))

/-- The turn that leads from an outer face to a face between the two new tetrahedra. -/
def IsPassage (d : LocalSide 2) (b : Bool) : Prop :=
  staysInside pillowCross (fun f => f = 0 ∨ f = 1) d b [b] ∧
    lastExit pillowCross d b [b] = (1 - d.1, mirror d.2) ∧
    (∀ p ∈ corners pillowCross d b [b], p.1.2.1 ≠ p.1.2.2) ∧ OpenCorners (corners pillowCross d b [b])

instance (d : LocalSide 2) (b : Bool) : Decidable (IsPassage d b) := inferInstanceAs (Decidable (_ ∧ _))

theorem passage : ∀ d : LocalSide 2, d.2.1 ≠ d.2.2 → d.2.2 = 2 ∨ d.2.2 = 3 → ∃ b, IsPassage d b := by
  decide +kernel

/-! ### The curve after the move -/

section Curve

variable {n n' : ℕ} {K : Type*} [Fintype K]

/-- The curves without corners correspond. -/
theorem SameCurveOpen.zero (j : K → Fin n) (j' : K ⊕ Fin 2 → Fin n') : SameCurveOpen j j' 0 0 :=
  ⟨0, 0, 0, 0, by simp, fun k q => by simp [cornerRow_zero], fun i q => by simp [cornerRow_zero]⟩

theorem SameCurveOpen.add {j : K → Fin n} {j' : K ⊕ Fin 2 → Fin n'} {y z : Side n → ℤ} {y' z' : Side n' → ℤ}
    (h : SameCurveOpen j j' y y') (h' : SameCurveOpen j j' z z') : SameCurveOpen j j' (y + z) (y' + z') := by
  obtain ⟨α, β, a, b, h0, h1, h2⟩ := h
  obtain ⟨α', β', a', b', h0', h1', h2'⟩ := h'
  refine ⟨α + α', β + β', a + a', b + b', ?_, fun k q => ?_, fun i q => ?_⟩
  · simp only [Pi.add_apply, sum_add_distrib]
    linarith
  · rw [cornerRow_add, cornerRow_add, h1, h1', Pi.add_apply]
    ring
  · rw [cornerRow_add, h2, h2', Pi.add_apply]
    split_ifs <;> ring

variable {G : Gluing n} {G' : Gluing n'} {j : K ≃ Fin n} {j' : K ⊕ Fin 2 ≃ Fin n'}

/-- A corner of a tetrahedron of `K`. -/
theorem sameCurveOpen_single (a : K × Fin 4 × Fin 4) (ha : a.2.1 ≠ a.2.2) (r : ℤ) :
    SameCurveOpen j j' (Pi.single (keptOld j a) r) (Pi.single (keptNew j' a) r) := by
  refine ⟨0, 0, 0, 0, by simp, fun k q => ?_, fun i q => ?_⟩
  · refine (cornerRow_single ha r _ q).trans (Eq.trans ?_ (add_zero _).symm)
    refine Eq.trans ?_ (cornerRow_single ha r _ q).symm
    refine if_congr (and_congr_left' ?_) rfl rfl
    exact ⟨fun e => by rw [Sum.inl_injective (j'.injective e)], fun e => by rw [j.injective e]⟩
  · refine (cornerRow_single ha r _ q).trans ((if_neg fun e => ?_).trans (by simp))
    exact Sum.inl_ne_inr (j'.injective e.1)

/-- A passage through the two new tetrahedra. -/
theorem sameCurveOpen_cornersFun {L : List (LocalSide 2 × Bool)} (hL : ∀ p ∈ L, p.1.2.1 ≠ p.1.2.2)
    (h : OpenCorners L) : SameCurveOpen j j' 0 (cornersFun (fun i => j' (.inr i)) L) := by
  have hj' : Function.Injective fun i => j' (.inr i) := j'.injective.comp Sum.inr_injective
  obtain ⟨h0, h1, h2⟩ := h
  refine ⟨cornersRow L 0 0 - cornersRow L 0 1, Sum.elim 0 ![cornersRow L 0 1, cornersRow L 1 2], 0,
    cornersRow L 0 2 - cornersRow L 0 1, ?_, fun k q => ?_, fun i q => ?_⟩
  · simpa [Fintype.sum_sum_type, Fin.sum_univ_two] using h0
  · rw [cornerRow_cornersFun_of_notMem hL (fun i e => Sum.inr_ne_inl (j'.injective e)), cornerRow_zero]
    simp
  · rw [cornerRow_cornersFun (g := fun i => j' (.inr i)) hj' hL i q]
    fin_cases i <;> fin_cases q <;> simp [h1, h2]

namespace IsZeroTwo

/-- **The path after the move**, for a path before the move. -/
theorem exists_path (h : IsZeroTwo G G' j j') (hG : G.WellFormed) (hG' : G'.WellFormed) (w : List Bool) :
    ∀ a : K × Fin 4 × Fin 4, a.2.1 ≠ a.2.2 → ∃ (w' : List Bool) (b : K × Fin 4 × Fin 4),
      run G (keptOld j a) w = keptOld j b ∧ run G' (keptNew j' a) w' = keptNew j' b ∧
        SameCurveOpen j j' (turns G (keptOld j a) w) (turns G' (keptNew j' a) w') := by
  induction w with
  | nil => exact fun a _ => ⟨[], a, rfl, rfl, SameCurveOpen.zero _ _⟩
  | cons β w ih =>
    intro a ha
    let a₁ := fun b : Bool => (a.1, a.2.1, if b then rotFace a.2.1 a.2.2 else rotFace a.2.1 (rotFace a.2.1 a.2.2))
    have x0 : ∀ b, exitSide b (keptOld j a) = keptOld j (a₁ b) := by rintro (_ | _) <;> rfl
    have x1 : ∀ b, exitSide b (keptNew j' a) = keptNew j' (a₁ b) := by rintro (_ | _) <;> rfl
    have hne : ∀ b, (a₁ b).2.1 ≠ (a₁ b).2.2 := fun b => by
      have := exitSide_ne b (d := keptOld j a) ha
      rwa [x0] at this
    obtain ⟨b, e, e'⟩ := h.cross_kept hG' (a₁ β)
    have hb : b.2.1 ≠ b.2.2 := by
      have := cross_ne hG (d := keptOld j (a₁ β)) (hne β)
      rwa [e] at this
    have s1 : step G β (keptOld j a) = keptOld j b := by rw [step, x0, e]
    obtain ⟨w', b', r1, r2, r3⟩ := ih b hb
    rcases e' with e' | ⟨i, d, hd, e1, e2⟩
    · have s2 : step G' β (keptNew j' a) = keptNew j' b := by rw [step, x1, e']
      refine ⟨β :: w', b', by rw [run, s1, r1], by rw [run, s2, r2], ?_⟩
      rw [turns, turns, s1, s2, x0, x1]
      exact (sameCurveOpen_single _ (hne _) _).add r3
    · have s2 : step G' β (keptNew j' a) = pillow j' i d := by rw [step, x1, e1]
      have hd' : d.1 ≠ d.2 := by
        have := cross_ne hG' (d := keptNew j' (a₁ β)) (hne β)
        rwa [e1] at this
      obtain ⟨c, p1, p2, p3, p4⟩ := passage (i, d) hd' hd
      obtain ⟨q1, q2⟩ := run_globalSide (G := G') (g := fun i => j' (.inr i)) (cr := pillowCross)
        (fun d hd => h.inner d.1 d.2 (of_decide_eq_true hd)) [c] (i, d) c p1
      have q1' : run G' (pillow j' i d) (c :: [c]) = keptNew j' b := by
        refine q1.trans ?_
        rw [p2]
        exact e2
      refine ⟨β :: ((c :: [c]) ++ w'), b', by rw [run, s1, r1], by rw [run, s2, run_append, q1', r2], ?_⟩
      rw [turns, turns, s1, s2, x0, x1, turns_append, q1', ← zero_add (turns G (keptOld j b) w)]
      refine (sameCurveOpen_single _ (hne _) _).add (SameCurveOpen.add ?_ r3)
      have := sameCurveOpen_cornersFun (n := n) (j := j) (j' := j') p3 p4
      rw [← q2] at this
      exact this

/-- **Every closed normal curve has a corresponding one after the move.** -/
theorem exists_loop (h : IsZeroTwo G G' j j') (hG : G.WellFormed) (hG' : G'.WellFormed) (L : Loop G) :
    ∃ L' : Loop G', SameCurveOpen j j' L.count L'.count := by
  obtain ⟨d, w, hd, hw⟩ := L
  obtain ⟨a, rfl⟩ := exists_keptOld (j := j) d
  obtain ⟨w', b, r1, r2, r3⟩ := h.exists_path hG hG' w a hd
  obtain rfl := keptOld_injective (hw.symm.trans r1)
  exact ⟨⟨keptNew j' a, w', hd, r2⟩, r3⟩

section Equations

open IsTwoThree (prod_row cornerRow)

variable {A : Type*} [CommRing A] {T : Triangulation n} {T' : Triangulation n'} {x : Fin n × Fin 3 → Aˣ}
  {x' : Fin n' × Fin 3 → Aˣ}

/-- **A solution after the move gives one before the move.** -/
theorem solves_edges (h : IsZeroTwo T.gluing T'.gluing j j') (hx' : OneLoop.IsShape x')
    (hK : ∀ k q, x' (j' (.inl k), q) = x (j k, q)) (he : ∀ I, Solves x' (edgeRow T' I)) :
    ∀ I, Solves x (edgeRow T I) := by
  obtain ⟨e, d, hd⟩ := h.exists_edgeData
  exact (hd.solves_edges_iff hK (h.zeroTwo_of_solves hx' he) (he _)).2 he

/-- **The equation of the curve** holds after the move exactly when it holds before the move. -/
theorem solves_curve_iff (hx' : OneLoop.IsShape x') (hK : ∀ k q, x' (j' (.inl k), q) = x (j k, q))
    (hw : ZeroTwo fun i q => x' (j' (.inr i), q)) {L : Loop T.gluing} {L' : Loop T'.gluing}
    (hL : SameCurveOpen j j' L.count L'.count) : Solves x (curveRow T L) ↔ Solves x' (curveRow T' L') := by
  obtain ⟨α, β, a, b, hαβ, h1, h2⟩ := hL
  let B : K ⊕ Fin 2 → Fin 3 → ℤ := Sum.elim (fun k q => curveRow T L (j k, q)) fun i q =>
    if q = 0 then α else if (i = 0 ↔ q = 1) then a else b
  have hB : ∀ c q, curveRow T' L' (j' c, q) = B c q + β c := by
    rintro (k | i) q
    exacts [h1 k q, h2 i q]
  have e1 : ∀ c, ∏ q, x' (j' c, q) ^ β c = (-1) ^ β c := fun c => by
    rw [prod_zpow, Fin.prod_univ_three, mul_assoc]
    exact congrArg (· ^ β c) (isShape_of hx' (j' c)).prod
  have e2 : ∏ c, ((-1 : Aˣ)) ^ β c = 1 := by
    rw [prod_zpow_sum, show ∑ c, β c = 2 * -α by linarith, zpow_mul, zpow_ofNat, neg_one_sq, one_zpow]
  have e3 : ∏ i : Fin 2, ∏ q, x' (j' (.inr i), q) ^ B (.inr i) q = 1 := by
    obtain ⟨o1, o2⟩ := hw.outer
    have o0 := hw.axis
    simp only [B, Fin.prod_univ_two, Fin.prod_univ_three, Sum.elim_inr, if_true, one_ne_zero, if_false, zero_ne_one,
      Fin.reduceEq, iff_true, iff_false, true_iff, false_iff, not_true, not_false_iff]
    calc _ = (x' (j' (.inr 0), 0) * x' (j' (.inr 1), 0)) ^ α * (x' (j' (.inr 0), 1) * x' (j' (.inr 1), 2)) ^ a *
          (x' (j' (.inr 0), 2) * x' (j' (.inr 1), 1)) ^ b := by
          simp only [mul_zpow]
          ac_rfl
      _ = 1 := by rw [o0, o1, o2, one_zpow, one_zpow, one_zpow, one_mul, one_mul]
  have e4 : ∏ p, x' p ^ curveRow T' L' p = ∏ p, x p ^ curveRow T L p := by
    rw [prod_row j', prod_row j]
    simp only [gluingProd, hB, zpow_add, prod_mul_distrib, e1, e2, mul_one]
    rw [Fintype.prod_sum_type, e3, mul_one]
    exact prod_congr rfl fun k _ => prod_congr rfl fun q _ => by rw [hK]; rfl
  rw [Solves, Solves, e4]

/-- **The 1-loop invariant of an ideal triangulation under a 0–2 move.** For every closed curve `L` before the move
there is a curve `L'` after the move such that the 1-loop invariants have the same values, up to the sign. -/
theorem exists_triangulationValue_iff [DecidableEq K] (h : IsZeroTwo T.gluing T'.gluing j j')
    (hx : OneLoop.IsShape x) (hx' : OneLoop.IsShape x') (he : ∀ I, Solves x' (edgeRow T' I))
    (hK : ∀ k q, x' (j' (.inl k), q) = x (j k, q)) (L : Loop T.gluing) :
    ∃ L' : Loop T'.gluing, SameCurveOpen j j' L.count L'.count ∧
      (Solves x (curveRow T L) ↔ Solves x' (curveRow T' L')) ∧ ∀ (I₀ : Fin n) (I₁ : Fin n') (v : A),
      TriangulationValue T x L I₀ v ↔ TriangulationValue T' x' L' I₁ v := by
  obtain ⟨L', hL⟩ := h.exists_loop T.wellFormed T'.wellFormed L
  exact ⟨L', hL, solves_curve_iff hx' hK (h.zeroTwo_of_solves hx' he) hL,
    h.triangulationValue_iff hx hx' he hK hL⟩

end Equations

end IsZeroTwo

end Curve

end OneLoopTorsion
