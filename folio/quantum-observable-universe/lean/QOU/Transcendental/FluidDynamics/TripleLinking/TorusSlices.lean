import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori

`HasDegs G p`: the continuous map `G` is homotopic to a continuously differentiable map with the degrees `p`. The degree of
`exp (2π (a·x) G)` is `2 (a·p)` (`HasDegs.degree`), and the restriction to a coordinate torus keeps the degree there (`HasDegs.slice`).

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Two maps of the 3-torus into the unit imaginary quaternions are homotopic. -/
def IHtp (G G' : E3 → ℍ[ℝ]) : Prop :=
  ∃ H : ℝ × E3 → ℍ[ℝ], Continuous H ∧ (∀ t, IsPer fun x => H (t, x)) ∧ (∀ q, IsUI (H q)) ∧ (∀ x, H (0, x) = G x) ∧ ∀ x, H (1, x) = G' x

/-- The continuous map `G` of the 3-torus into the 2-sphere has the degrees `p` on the coordinate tori. -/
def HasDegs (G : E3 → ℍ[ℝ]) (p : Fin 3 → ℤ) : Prop := ∃ g, SphMap g p ∧ IHtp G g

lemma SphMap.isUI {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : SphMap G p) (x : E3) : IsUI (G x) := ⟨h.im x, h.unit x⟩

lemma IHtp.refl {G : E3 → ℍ[ℝ]} (hc : Continuous G) (hp : IsPer G) (h : ∀ x, IsUI (G x)) : IHtp G G :=
  ⟨fun q => G q.2, hc.comp continuous_snd, fun _ => hp, fun _ => h _, fun _ => rfl, fun _ => rfl⟩

lemma SphMap.hasDegs {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : SphMap G p) : HasDegs G p := ⟨G, h, IHtp.refl h.smooth.continuous h.per h.isUI⟩

lemma continuous_expMap (a : Fin 3 → ℤ) {Y : Type*} [TopologicalSpace Y] {x : Y → E3} {G : Y → ℍ[ℝ]} (hx : Continuous x) (hG : Continuous G) :
    Continuous fun y => circ (cos (linAng a (x y))) (sin (linAng a (x y))) (G y) := by
  have c := (contDiff_linAng a).continuous.comp hx
  exact ((continuous_cos.comp c).smul continuous_const).add ((continuous_sin.comp c).smul hG)

lemma uMap_expMap (a : Fin 3 → ℤ) {G : E3 → ℍ[ℝ]} (hc : Continuous G) (hp : IsPer G) (h : ∀ x, IsUI (G x)) : UMap (expMap a G) :=
  ⟨continuous_expMap a continuous_id hc, per_expMap a hp, fun x => norm_circ (h x).im (h x).unit (cos_sq_add_sin_sq _)⟩

/-- **The degree of `exp (2π (a·x) G)`.** -/
theorem HasDegs.degree {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : HasDegs G p) (a : Fin 3 → ℤ) :
    D (expMap a G) = 2 * ∑ i, a i * p i := by
  obtain ⟨g, hg, H, cH, pH, uH, H0, H1⟩ := h
  have e : D (expMap a G) = D (expMap a g) := hD.htp ⟨fun q => circ (cos (linAng a q.2)) (sin (linAng a q.2)) (H q), continuous_expMap a continuous_snd cH,
    fun t => per_expMap a (pH t), fun q => norm_circ (uH q).im (uH q).unit (cos_sq_add_sin_sq _), fun x => by simp only [H0]; rfl, fun x => by simp only [H1]; rfl⟩
  have s := hD.smooth (uMap_expMap a hg.smooth.continuous hg.per hg.isUI) (contDiff_expMap a hg.smooth)
  rw [sphDeg_expMap hg] at s
  rw [e]; exact_mod_cast s

/-- The map that puts the coordinate `i` equal to `0`. -/
def zeroAt (i : Fin 3) (x : E3) : E3 := Function.update x i 0

lemma zeroAt_eq (i : Fin 3) (x : E3) : zeroAt i x = x - x i • (Pi.single i 1 : E3) := by
  ext j
  rcases eq_or_ne j i with rfl | h
  · simp [zeroAt]
  · simp [zeroAt, h]

lemma contDiff_zeroAt {n : WithTop ℕ∞} (i : Fin 3) : ContDiff ℝ n (zeroAt i) := by
  rw [funext (zeroAt_eq i)]
  exact contDiff_id.sub ((contDiff_apply ℝ ℝ i).smul contDiff_const)

lemma isPer_zeroAt {A : Type*} {G : E3 → A} (h : IsPer G) (i : Fin 3) : IsPer fun x => G (zeroAt i x) := fun x j => by
  rcases eq_or_ne j i with rfl | hj
  · show G (zeroAt j _) = _
    congr 1; ext k
    rcases eq_or_ne k j with rfl | hk
    · simp [zeroAt]
    · simp [zeroAt, hk]
  · have : zeroAt i (x + Pi.single j 1) = zeroAt i x + Pi.single j 1 := by
      ext k
      rcases eq_or_ne k i with rfl | hk
      · simp [zeroAt, hj.symm]
      · simp [zeroAt, hk]
    show G (zeroAt i _) = _
    rw [this, h]

lemma pDer_zeroAt {G : E3 → ℍ[ℝ]} (h : ContDiff ℝ 1 G) (i j : Fin 3) (x : E3) :
    pDer (fun x => G (zeroAt i x)) j x = if j = i then 0 else pDer G j (zeroAt i x) := by
  have d : HasFDerivAt (zeroAt i) (ContinuousLinearMap.id ℝ E3 - (ContinuousLinearMap.proj i : E3 →L[ℝ] ℝ).smulRight (Pi.single i (1 : ℝ) : E3)) x := by
    rw [funext (zeroAt_eq i)]
    exact (hasFDerivAt_id x).sub ((ContinuousLinearMap.proj i : E3 →L[ℝ] ℝ).smulRight (Pi.single i (1 : ℝ) : E3)).hasFDerivAt
  have := ((h.differentiable le_rfl _).hasFDerivAt.comp x d).fderiv
  rw [pDer, show fderiv ℝ (fun x => G (zeroAt i x)) x = _ from this, ContinuousLinearMap.comp_apply]
  split_ifs with hj
  · subst hj; simp
  · simp [pDer, Ne.symm hj]

/-- **The restriction to a coordinate torus.** -/
lemma SphMap.slice_zeroAt {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : SphMap G p) (i : Fin 3) : SphMap (fun x => G (zeroAt i x)) (Pi.single i (p i)) := by
  refine ⟨h.smooth.comp (contDiff_zeroAt i), isPer_zeroAt h.per i, fun x => h.unit _, fun x => h.im _, fun j s => ?_⟩
  rcases eq_or_ne j i with rfl | hj
  · rw [Pi.single_eq_same, ← h.slice j 0]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    have e : zeroAt j (j.insertNth s y) = j.insertNth 0 y := by
      ext k
      refine Fin.succAboveCases j ?_ (fun k => ?_) k
      · simp [zeroAt]
      · simp [zeroAt, Fin.succAbove_ne]
    simp only [pDer_zeroAt h.smooth, e]
    rw [if_neg (by fin_cases j <;> decide), if_neg (by fin_cases j <;> decide)]
  · rw [Pi.single_eq_of_ne hj, Int.cast_zero, mul_zero]
    refine integral_eq_zero_of_ae (Eventually.of_forall fun y => ?_)
    simp only [pDer_zeroAt h.smooth]
    have : j + 1 = i ∨ j + 2 = i := by revert hj; revert i j; decide
    rcases this with e | e
    · rw [if_pos e]; simp [vol3]
    · rw [if_pos e]; simp [vol3]

lemma HasDegs.slice {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : HasDegs G p) (i : Fin 3) : HasDegs (fun x => G (zeroAt i x)) (Pi.single i (p i)) := by
  obtain ⟨g, hg, H, cH, pH, uH, H0, H1⟩ := h
  exact ⟨_, hg.slice_zeroAt i, fun q => H (q.1, zeroAt i q.2), cH.comp (continuous_fst.prodMk ((contDiff_zeroAt (n := 0) i).continuous.comp continuous_snd)),
    fun t => isPer_zeroAt (pH t) i, fun q => uH _, fun x => H0 _, fun x => H1 _⟩

end QOU.TripleLinking
