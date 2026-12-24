import QOU.Transcendental.FluidDynamics.TripleLinking.Twist

/-!
# The cyclic permutation of the three coordinates

The degree of a map of the 3-torus does not change under the cyclic permutation of the coordinates (`IsDegree.shift`), and the permutation takes the
characteristic map of `X, Y, Z` to that of `Y, Z, X`.

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The cyclic permutation of the coordinates. -/
def sh (x : E3) : E3 := fun i => x (i + 2)

lemma contDiff_sh {n : WithTop ℕ∞} : ContDiff ℝ n sh := contDiff_pi.2 fun i => contDiff_apply ℝ ℝ (i + 2)

lemma sh_add_single (x : E3) (i : Fin 3) : sh (x + Pi.single i 1) = sh x + Pi.single (i + 1) 1 := by
  ext j; fin_cases i <;> fin_cases j <;> simp [sh]

lemma isPer_sh {A : Type*} {G : E3 → A} (h : IsPer G) : IsPer fun x => G (sh x) := fun x i => by
  simp only [sh_add_single]; exact h _ _

lemma pDer_sh {G : E3 → ℍ[ℝ]} (h : ContDiff ℝ 1 G) (i : Fin 3) (x : E3) : pDer (fun x => G (sh x)) i x = pDer G (i + 1) (sh x) := by
  let L : E3 →L[ℝ] E3 := ContinuousLinearMap.pi fun i => ContinuousLinearMap.proj (i + 2)
  have d : HasFDerivAt sh L x := L.hasFDerivAt
  have e := (h.differentiable le_rfl (sh x)).hasFDerivAt.comp x d
  have s : L (Pi.single i 1) = Pi.single (i + 1) 1 := by
    have := sh_add_single 0 i
    rwa [zero_add, show sh 0 = 0 from rfl, zero_add] at this
  have e' : fderiv ℝ (fun x => G (sh x)) x = (fderiv ℝ G (sh x)).comp L := e.fderiv
  rw [pDer, pDer, e', ContinuousLinearMap.comp_apply, s]

lemma sphDeg_sh {G : E3 → ℍ[ℝ]} (h : ContDiff ℝ 1 G) : sphDeg (fun x => G (sh x)) = sphDeg G := by
  have h' : ContDiff ℝ 1 fun x => G (sh x) := h.comp contDiff_sh
  have e : ∀ x, volPull (fun x => G (sh x)) x = volPull G (sh x) := fun x => by
    rw [volPull_cyc G 1]
    simp only [volPull, logL, pDer_sh h]; rfl
  rw [sphDeg, sphDeg, integral_cube_split (continuous_volPull h') 2, integral_cube_split (continuous_volPull h) 0]
  simp only [e]
  congr 2; ext s; congr 1; ext y; congr 1
  ext j; fin_cases j <;> rfl

lemma UMap.sh {w : E3 → ℍ[ℝ]} (h : UMap w) : UMap fun x => w (sh x) :=
  ⟨h.cont.comp (contDiff_sh (n := 0)).continuous, isPer_sh h.per, fun _ => h.unit _⟩

/-- **The degree does not change under the cyclic permutation.** -/
theorem IsDegree.shift {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {w : E3 → ℍ[ℝ]} (h : UMap w) : D (fun x => w (TripleLinking.sh x)) = D w := by
  obtain ⟨g, cg, ug, H⟩ := h.exists_smooth
  have cs : Continuous TripleLinking.sh := (contDiff_sh (n := 0)).continuous
  have e : D (fun x => w (TripleLinking.sh x)) = D fun x => g (TripleLinking.sh x) := by
    obtain ⟨H, cH, pH, uH, H0, H1⟩ := H
    exact hD.htp ⟨fun q => H (q.1, TripleLinking.sh q.2), cH.comp (continuous_fst.prodMk (cs.comp continuous_snd)), fun t => isPer_sh (pH t), fun _ => uH _, fun _ => H0 _, fun _ => H1 _⟩
  rw [e, hD.htp H]
  have a := hD.smooth ug cg
  have b := hD.smooth ug.sh (cg.comp contDiff_sh)
  rw [sphDeg_sh cg, ← a] at b
  exact_mod_cast b

lemma Tw.shift {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {n : ℤ} (h : Tw D G G' n) :
    Tw D (fun x => G (sh x)) (fun x => G' (sh x)) n := by
  obtain ⟨w, hw, rfl, H, cH, pH, uH, H0, H1⟩ := h
  have cs : Continuous sh := (contDiff_sh (n := 0)).continuous
  exact ⟨_, hw.sh, hD.shift hw, fun q => H (q.1, sh q.2), cH.comp (continuous_fst.prodMk (cs.comp continuous_snd)), fun t => isPer_sh (pH t),
    fun _ => uH _, fun _ => H0 _, fun _ => H1 _⟩

lemma charQ_sh (X Y Z : ℝ → S3) : (fun x => charQ X Y Z (sh x)) = charQ Y Z X := funext fun x => by
  show qI (charMap (X (x 2)) (Y (x 0)) (Z (x 1))) = qI (charMap (Y (x 0)) (Z (x 1)) (X (x 2)))
  rw [charMap_cyc (X (x 2)) (Y (x 0)) (Z (x 1))]

end QOU.TripleLinking
