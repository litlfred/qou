import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceSub
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.EdgeTerm

/-!
# The Chern–Simons density over a labelled simplex

Let `β` be a frame on a tetrahedron, and label its vertices by linear forms on `ℂ²` that do not vanish on the second column of `β`. Then the
integral of the density over the tetrahedron is minus the Rogers dilogarithm of the four labels, plus the alternating sum of a term of each
face, modulo `π²`. The term of a face depends only on the restriction of the frame to the face and on the labels of its vertices. So in a
closed manifold the terms of the faces cancel.

Archimedean step: T3 integral_density_simplex
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- The second column. -/
def col (g : SL2C) : Fin 2 → ℂ := ![g 0 1, g 1 1]

/-- The determinants of the labels. -/
def labelP (x : A → Fin 2 → ℂ) (a b : A) : ℂ := x a 0 * x b 1 - x a 1 * x b 0

/-- **The term of a face** with the labels `a, b, d`, modulo `π²`. -/
noncomputable def faceTerm (x : A → Fin 2 → ℂ) (c : A → A → ℂ) (B : (Fin 2 → ℝ) → SL2C) (l : A → (Fin 2 → ℝ) → ℂ) (a b d : A) : CModPiSq :=
  cls (faceInt B (l a) - edgeInt (l a) (l b)) + coneTerm x c (col (B ![0, 1])) (fun i => l i ![0, 1]) a b d

/-- The data on a labelled simplex: a frame, and logarithms of the four linear forms on its second column and of the determinants. -/
structure IsLabelled (x : A → Fin 2 → ℂ) (c : A → A → ℂ) (β : (Fin 3 → ℝ) → SL2C) (l : A → (Fin 3 → ℝ) → ℂ) (a : Fin 4 → A)
    (U : Set (Fin 3 → ℝ)) : Prop where
  isOpen : IsOpen U
  subset : corner ℝ 3 ⊆ U
  smooth : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U
  smooth_log : ∀ i, ContDiffOn ℝ 2 (l (a i)) U
  log : ∀ i, ∀ q ∈ U, columnForm (x (a i)) β q ≠ 0 ∧ Complex.exp (2 * l (a i) q) = columnForm (x (a i)) β q ^ 2
  pair : ∀ i j, i < j → IsLogPair (labelP x) c (a i) (a j)

/-- **The density over a labelled simplex.** -/
theorem integral_density_simplex {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {β : (Fin 3 → ℝ) → SL2C} {l : A → (Fin 3 → ℝ) → ℂ} {a : Fin 4 → A}
    {U : Set (Fin 3 → ℝ)} (h : IsLabelled x c β l a U) :
    cls (∫ p in corner ℝ 3, density β p) = faceTerm x c (fun r => β (face 0 r)) (fun i r => l i (face 0 r)) (a 1) (a 2) (a 3) -
      faceTerm x c (fun r => β (face 1 r)) (fun i r => l i (face 1 r)) (a 0) (a 2) (a 3) +
      faceTerm x c (fun r => β (face 2 r)) (fun i r => l i (face 2 r)) (a 0) (a 1) (a 3) -
      faceTerm x c (fun r => β (face 3 r)) (fun i r => l i (face 3 r)) (a 0) (a 1) (a 2) - rogQuad (labelP x) c (a 0) (a 1) (a 2) (a 3) := by
  have hU := h.isOpen
  have h1 := integral_density_faces hU h.subset h.smooth (fun q hq => (h.log 0 q hq).1) (h.smooth_log 0) fun q hq => (h.log 0 q hq).2
  have h2 := faceInt_sub hU h.subset h.smooth (fun q hq => (h.log 0 q hq).1) (fun q hq => (h.log 1 q hq).1) (h.smooth_log 0) (h.smooth_log 1)
    (fun q hq => (h.log 0 q hq).2) fun q hq => (h.log 1 q hq).2
  -- the edge from the vertex 2 to the vertex 3
  let φ : ℝ → Fin 3 → ℝ := fun t => face 1 ![1 - t, t]
  have hφd : ContDiff ℝ 2 φ := contDiff_pi.2 fun j => by
    fin_cases j
    exacts [contDiff_const, contDiff_const.sub contDiff_id, contDiff_id]
  have hφS : ∀ t ∈ Icc (0 : ℝ) 1, φ t ∈ corner ℝ 3 := fun t ht => face_mem 1
    ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩
  have hV : IsOpen (φ ⁻¹' U) := hU.preimage hφd.continuous
  have hset : ∀ i ∈ ({a 0, a 1, a 2} : Set A), ∃ k, i = a k := fun i hi => by
    rcases hi with rfl | rfl | rfl
    exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]
  have hl1 : ∀ i ∈ ({a 0, a 1, a 2} : Set A), ContDiffOn ℝ 1 (fun t => l i (φ t)) (φ ⁻¹' U) := fun i hi => by
    obtain ⟨k, rfl⟩ := hset i hi
    exact ((h.smooth_log k).comp hφd.contDiffOn fun t ht => ht).of_le (by norm_num)
  have hβd : ∀ i j, ∀ t ∈ φ ⁻¹' U, DifferentiableAt ℝ (fun t => β (φ t) i j) t := fun i j t ht =>
    ((((h.smooth i j).comp hφd.contDiffOn fun t ht => ht).contDiffAt (hV.mem_nhds ht)).differentiableAt (by norm_num))
  have h3 := integral_edge (x := x) (c := c) (e := fun t => col (β (φ t))) (L := fun i t => l i (φ t)) (a := a 0) (b := a 1) (d := a 2) hV
    (fun t ht => h.subset (hφS t ht)) (fun i t ht => by fin_cases i <;> [exact hβd 0 1 t ht; exact hβd 1 1 t ht]) hl1 (fun i hi t ht => by
      obtain ⟨k, rfl⟩ := hset i hi
      exact h.log k _ ht) (h.pair 0 1 (by decide)) (h.pair 0 2 (by decide)) (h.pair 1 2 (by decide))
  have hθ : ∀ i ∈ ({a 0, a 1, a 2} : Set A), ∀ j ∈ ({a 0, a 1, a 2} : Set A),
      IntervalIntegrable (theta (fun t => l i (φ t)) fun t => l j (φ t)) volume 0 1 := fun i hi j hj => by
    have k1 := (hl1 i hi).continuousOn_deriv_of_isOpen hV le_rfl
    have k2 := (hl1 j hj).continuousOn_deriv_of_isOpen hV le_rfl
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le zero_le_one]
    exact ((((hl1 i hi).continuousOn.mul k2).sub ((hl1 j hj).continuousOn.mul k1)).div_const 2).mono fun t ht => h.subset (hφS t ht)
  have m0 : a 0 ∈ ({a 0, a 1, a 2} : Set A) := by simp
  have m1 : a 1 ∈ ({a 0, a 1, a 2} : Set A) := by simp
  have m2 : a 2 ∈ ({a 0, a 1, a 2} : Set A) := by simp
  rw [intervalIntegral.integral_add ((hθ _ m0 _ m1).sub (hθ _ m0 _ m2)) (hθ _ m1 _ m2), intervalIntegral.integral_sub (hθ _ m0 _ m1) (hθ _ m0 _ m2)] at h3
  -- the vertex 3
  let v : Fin 3 → ℝ := ![0, 0, 1]
  have hv : v ∈ U := h.subset (by
    refine ⟨fun j => by fin_cases j <;> simp [v], by simp [v, Fin.sum_univ_three]⟩)
  have g0 : face 0 ![0, 1] = v := by funext j; fin_cases j <;> simp [face, v]
  have g1 : face 1 ![0, 1] = v := by funext j; fin_cases j <;> simp [face, v]
  have g2 : face 2 ![0, 1] = v := by funext j; fin_cases j <;> simp [face, v]
  have p1 : φ 1 = v := by funext j; fin_cases j <;> simp [face, v, φ]
  have p0 : φ 0 = face 3 ![0, 1] := by funext j; fin_cases j <;> simp [face, φ]
  have g3 : ∀ t : ℝ, face 0 ![1 - t, t] = face 1 ![1 - t, t] := fun t => by funext j; fin_cases j <;> simp [face]
  have five := rogQuad_five_term (p := coneP x (col (β v))) (c := coneC c fun i => l i v) (i := none) (j := some (a 0)) (k := some (a 1))
    (l := some (a 2)) (m := some (a 3)) (h.log 0 v hv) (h.log 1 v hv) (h.log 2 v hv) (h.log 3 v hv) (h.pair 0 1 (by decide))
    (h.pair 0 2 (by decide)) (h.pair 0 3 (by decide)) (h.pair 1 2 (by decide)) (h.pair 1 3 (by decide)) (h.pair 2 3 (by decide))
    (by simp only [Plucker, coneP]; ring) (by simp only [Plucker, coneP]; ring) (by simp only [Plucker, coneP]; ring)
  have hR : rogQuad (coneP x (col (β v))) (coneC c fun i => l i v) (some (a 0)) (some (a 1)) (some (a 2)) (some (a 3)) =
    rogQuad (labelP x) c (a 0) (a 1) (a 2) (a 3) := rfl
  have hpair : pairSum c (fun i => l i v) (a 1) (a 2) (a 3) - pairSum c (fun i => l i v) (a 0) (a 2) (a 3) + pairSum c (fun i => l i v) (a 0) (a 1) (a 3) -
      pairSum c (fun i => l i v) (a 0) (a 1) (a 2) = 0 := by simp only [pairSum]; ring
  have hpair' := congrArg cls hpair
  simp only [map_add, map_sub, map_zero] at hpair'
  rw [hR] at five
  simp only [p1, p0] at h3
  have h4 : ∫ p in corner ℝ 3, density β p = faceInt (fun r => β (face 0 r)) (fun r => l (a 1) (face 0 r)) +
      (edgeInt (fun r => l (a 0) (face 1 r)) (fun r => l (a 1) (face 1 r)) - edgeInt (fun r => l (a 0) (face 2 r)) (fun r => l (a 1) (face 2 r)) +
        edgeInt (fun r => l (a 0) (face 3 r)) (fun r => l (a 1) (face 3 r))) - faceInt (fun r => β (face 1 r)) (fun r => l (a 0) (face 1 r)) +
      faceInt (fun r => β (face 2 r)) (fun r => l (a 0) (face 2 r)) - faceInt (fun r => β (face 3 r)) (fun r => l (a 0) (face 3 r)) := by
    rw [h1]; linear_combination h2
  change cls (edgeInt (fun r => l (a 0) (face 1 r)) (fun r => l (a 1) (face 1 r)) - edgeInt (fun r => l (a 0) (face 1 r)) (fun r => l (a 2) (face 1 r)) +
    edgeInt (fun r => l (a 1) (face 1 r)) (fun r => l (a 2) (face 1 r))) = _ at h3
  have h5 : edgeInt (fun r => l (a 1) (face 0 r)) (fun r => l (a 2) (face 0 r)) = edgeInt (fun r => l (a 1) (face 1 r)) (fun r => l (a 2) (face 1 r)) := by
    simp only [edgeInt, g3]
  rw [h4]
  simp only [faceTerm, g0, g1, g2, h5]
  simp only [coneTerm, map_add, map_sub] at h3 ⊢
  linear_combination (norm := abel) h3 + five - hpair'

end QOU.HyperbolicVolume.Neumann
