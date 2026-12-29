import QOU.Core.LayeredGluing.Bend

/-!
# The slope of the volume in the directions of the layers

The angles of a layer depend linearly on the numbers of the layer and of its two neighbours. Let `S i j` be the logarithm of the sine of the angle `j` of
the layer `i`. The slope of the volume in the direction `v` is `-∑ S i j * v i j`, where `v i j` is the change of the angle. Collected by the
layers this is `∑ v k * layerSlope k` (`sum_layerSlope`). The slope `layerSlope k` contains the sines of the layers `k - 1`, `k` and `k + 1`.

Also here: the angles do not change if the word is read backwards (`layerAngle_reverse`), and if the letters are exchanged then the last two angles are
exchanged (`layerAngle_not`).

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 6.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

variable {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {R : Type*} [CommRing R]

/-- One of the two terms of `layerSlope`, for the letter `q` between the layer and its neighbour. -/
def slopeTerm (q : Bool) (g g' : R) : R := bif q then g' else g - g'

/-- **The slope of the volume** in the direction of the layer `k`, from the logarithms `S` of the sines of the angles. -/
def layerSlope (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (S : Fin m → Fin 3 → R) (k : Fin m) : R :=
  2 * (S k 0 - S k 2) - slopeTerm (w (σ.symm k)) (S k 1 - S k 2) (S (σ.symm k) 1 - S (σ.symm k) 2) -
    slopeTerm (w k) (S k 1 - S k 2) (S (σ k) 1 - S (σ k) 2)

/-- The last two angles of a layer. -/
theorem layerAngle_eq (π : R) (W : Fin m → R) (i : Fin m) : layerAngle σ w π W i 0 = π - 2 * W i ∧
    layerAngle σ w π W i 1 = slopeTerm (w (σ.symm i)) (W i) (W (σ.symm i)) + slopeTerm (w i) (W i) (W (σ i)) ∧
    layerAngle σ w π W i 2 = 2 * W i - (slopeTerm (w (σ.symm i)) (W i) (W (σ.symm i)) + slopeTerm (w i) (W i) (W (σ i))) := by
  refine ⟨rfl, ?_, ?_⟩ <;> cases h : w (σ.symm i) <;> cases h' : w i <;> simp [layerAngle, bendAngle, upBend, lowBend, slopeTerm, h, h'] <;> ring

theorem layerAngle_add (π : R) (W v : Fin m → R) (t : R) (i : Fin m) (j : Fin 3) :
    layerAngle σ w π (W + t • v) i j = layerAngle σ w π W i j + t * layerAngle σ w 0 v i j := by
  fin_cases j <;> cases h : w (σ.symm i) <;> cases h' : w i <;> simp [layerAngle, bendAngle, upBend, lowBend, h, h'] <;> ring

/-- **The slope in a direction** is the sum of the slopes of the layers. -/
theorem sum_layerSlope (S : Fin m → Fin 3 → R) (v : Fin m → R) :
    ∑ i, ∑ j, -S i j * layerAngle σ w 0 v i j = ∑ k, v k * layerSlope σ w S k := by
  let G : Fin m → R := fun i => S i 1 - S i 2
  let c : Bool → R := fun q => bif q then 1 else -1
  let d : Bool → R := fun q => bif q then 0 else 1
  have hT : ∀ q (x y : R), slopeTerm q x y = d q * x + c q * y := fun q x y => by cases q <;> simp [slopeTerm, c, d]; ring
  have e1 : ∀ i, ∑ j, -S i j * layerAngle σ w 0 v i j = 2 * (S i 0 - S i 2) * v i - G i * (d (w (σ.symm i)) * v i + d (w i) * v i) -
      c (w (σ.symm i)) * G i * v (σ.symm i) - c (w i) * G i * v (σ i) := fun i => by
    obtain ⟨h0, h1, h2⟩ := layerAngle_eq (σ := σ) (w := w) (0 : R) v i
    rw [Fin.sum_univ_three, h0, h1, h2, hT, hT]
    ring
  have e2 : ∀ k, v k * layerSlope σ w S k = 2 * (S k 0 - S k 2) * v k - G k * (d (w (σ.symm k)) * v k + d (w k) * v k) -
      c (w (σ.symm k)) * G (σ.symm k) * v k - c (w k) * G (σ k) * v k := fun k => by
    rw [layerSlope, hT, hT]
    ring
  have e3 : ∑ i, c (w (σ.symm i)) * G i * v (σ.symm i) = ∑ k, c (w k) * G (σ k) * v k := by
    rw [← Equiv.sum_comp σ]
    simp
  have e4 : ∑ i, c (w i) * G i * v (σ i) = ∑ k, c (w (σ.symm k)) * G (σ.symm k) * v k := by
    rw [← Equiv.sum_comp σ.symm]
    simp
  simp only [e1, e2, Finset.sum_sub_distrib, e3, e4]
  ring

/-- **The word read backwards** has the same angles. -/
theorem layerAngle_reverse (π : R) (W : Fin m → R) (i : Fin m) :
    layerAngle σ.symm (fun i => w (σ.symm i)) π W i = layerAngle σ w π W i := by
  obtain ⟨a0, a1, a2⟩ := layerAngle_eq (σ := σ) (w := w) π W i
  obtain ⟨b0, b1, b2⟩ := layerAngle_eq (σ := σ.symm) (w := fun i => w (σ.symm i)) π W i
  simp only [Equiv.symm_symm, Equiv.symm_apply_apply] at b1 b2
  funext j
  fin_cases j
  · exact b0.trans a0.symm
  · show layerAngle σ.symm _ π W i 1 = layerAngle σ w π W i 1
    rw [a1, b1, add_comm]
  · show layerAngle σ.symm _ π W i 2 = layerAngle σ w π W i 2
    rw [a2, b2, add_comm (slopeTerm (w i) _ _)]

/-- **The word with the letters exchanged** has the same angles, but the last two are exchanged. -/
theorem layerAngle_not (π : R) (W : Fin m → R) (i : Fin m) : layerAngle σ (fun i => !w i) π W i 0 = layerAngle σ w π W i 0 ∧
    layerAngle σ (fun i => !w i) π W i 1 = layerAngle σ w π W i 2 ∧ layerAngle σ (fun i => !w i) π W i 2 = layerAngle σ w π W i 1 := by
  refine ⟨rfl, ?_, ?_⟩ <;> cases h : w (σ.symm i) <;> cases h' : w i <;> simp [layerAngle, bendAngle, upBend, lowBend, h, h']

/-- **The mirror image**: the word read backwards with the letters exchanged has the same angles, but the last two are exchanged. -/
theorem layerAngle_mirror (π : R) (W : Fin m → R) (i : Fin m) :
    layerAngle σ.symm (fun i => !w (σ.symm i)) π W i 0 = layerAngle σ w π W i 0 ∧
    layerAngle σ.symm (fun i => !w (σ.symm i)) π W i 1 = layerAngle σ w π W i 2 ∧
    layerAngle σ.symm (fun i => !w (σ.symm i)) π W i 2 = layerAngle σ w π W i 1 := by
  have h := layerAngle_not (σ := σ.symm) (w := fun i => w (σ.symm i)) π W i
  rwa [layerAngle_reverse] at h

/-- The slopes of the mirror image. -/
theorem layerSlope_mirror {S S' : Fin m → Fin 3 → R} (h : ∀ i, S' i 0 = S i 0 ∧ S' i 1 = S i 2 ∧ S' i 2 = S i 1) (k : Fin m) :
    layerSlope σ.symm (fun i => !w (σ.symm i)) S' k = layerSlope σ w S k := by
  simp only [layerSlope, h, Equiv.symm_symm, Equiv.symm_apply_apply]
  cases w k <;> cases w (σ.symm k) <;> simp [slopeTerm] <;> ring

end QOU.Core.LayeredGluing
