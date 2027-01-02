import QOU.Transcendental.MassTheory.FiveTwoFourTetrahedra.ShapePos

/-!
# The dihedral angles around the edges add up to `2π`

The products of the shape parameters around the edges are `1`, so each sum is a multiple of `2π`. All
angles are positive and those of one tetrahedron add up to `π`, which leaves only `2π`.

Archimedean step: T3 ff_angle_sums   the argument is a homomorphism to the circle
-/

namespace QOU.Archimedean.FiveTwoFourTetrahedra

open MeasureTheory Set
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyKnotGroups QOU.Core.RileyPoincareWords QOU.Core.FiveTwoFourTetrahedra
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare QOU.Archimedean.KnotComplementPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky
open QOU.Knot.FiveTwoVolume

attribute [local instance] mobiusAction

/-- The angle of the tetrahedron `i` at an edge label. -/
noncomputable def ffAngle (f : Fin 4 × Fin 3) : ℝ :=
  ![tetAngle₁ (ffShape u₀ f.1), tetAngle₂ (ffShape u₀ f.1), tetAngle₃ (ffShape u₀ f.1)] f.2

/-- **The angle sum around every edge is `2π`.** -/
theorem ff_angle_sums (r : Fin 8) :
    cycleSum ffGluing ffAngle (ffReps r) (ffPeriod r) = 2 * Real.pi := by
  have ht : 0 < (theta u₀).im := ffShape_im_pos 0
  have he : 0 < (eps u₀).im := ffShape_im_pos 1
  have nz : ∀ z : ℂ, 0 < z.im → z ≠ 0 := fun z h h0 => by rw [h0] at h; exact lt_irrefl _ h
  have hu := hu₀
  have a1 := arg_mem_Ioo_of_im_pos _ ht
  have a2 := arg_mem_Ioo_of_im_pos _ (tet_im_pos _ ht).1
  have a3 := arg_mem_Ioo_of_im_pos _ (tet_im_pos _ ht).2
  have b1 := arg_mem_Ioo_of_im_pos _ he
  have b2 := arg_mem_Ioo_of_im_pos _ (tet_im_pos _ he).1
  have b3 := arg_mem_Ioo_of_im_pos _ (tet_im_pos _ he).2
  have sa : tetAngle₁ (theta u₀) + tetAngle₂ (theta u₀) + tetAngle₃ (theta u₀) = Real.pi :=
    tetAngles_sum_eq_pi _ ht
  have sb : tetAngle₁ (eps u₀) + tetAngle₂ (eps u₀) + tetAngle₃ (eps u₀) = Real.pi :=
    tetAngles_sum_eq_pi _ he
  have p1 : eps u₀ * eps u₀ * (1 - 1 / theta u₀) = 1 := by
    have h : eps u₀ * eps u₀ * (theta u₀ - 1) = theta u₀ := by
      simp only [eps, theta]; linear_combination (-u₀^5 + 3*u₀^4 - 6*u₀^3 + 6*u₀^2 - 4*u₀ + 1) * hu
    field_simp [nz _ ht]; linear_combination h
  have p2 : theta u₀ * theta u₀ * (1 - 1 / theta u₀) * (1 - 1 / eps u₀) = -1 := by
    have h : theta u₀ * (theta u₀ - 1) * (eps u₀ - 1) = -eps u₀ := by
      simp only [eps, theta]; linear_combination (u₀^7 - 4*u₀^6 + 10*u₀^5 - 15*u₀^4 + 16*u₀^3 - 11*u₀^2 + 5*u₀ - 1) * hu
    field_simp [nz _ ht, nz _ he]; linear_combination h
  have n3 := nz _ (tet_im_pos _ ht).2
  have m3 := nz _ (tet_im_pos _ he).2
  have h1 : ((tetAngle₁ (eps u₀) + tetAngle₁ (eps u₀) + tetAngle₃ (theta u₀) : ℝ) : Real.Angle) = 0 := by
    have := congrArg (fun w => (Complex.arg w : Real.Angle)) p1
    try simp only at this
    rwa [Complex.arg_mul_coe_angle (mul_ne_zero (nz _ he) (nz _ he)) n3,
      Complex.arg_mul_coe_angle (nz _ he) (nz _ he), Complex.arg_one, Real.Angle.coe_zero,
      ← Real.Angle.coe_add, ← Real.Angle.coe_add] at this
  have h2 : ((tetAngle₁ (theta u₀) + tetAngle₁ (theta u₀) + tetAngle₃ (theta u₀) + tetAngle₃ (eps u₀) : ℝ) :
      Real.Angle) = (Real.pi : ℝ) := by
    have := congrArg (fun w => (Complex.arg w : Real.Angle)) p2
    try simp only at this
    rwa [Complex.arg_mul_coe_angle (mul_ne_zero (mul_ne_zero (nz _ ht) (nz _ ht)) n3) m3,
      Complex.arg_mul_coe_angle (mul_ne_zero (nz _ ht) (nz _ ht)) n3,
      Complex.arg_mul_coe_angle (nz _ ht) (nz _ ht), Complex.arg_neg_one,
      ← Real.Angle.coe_add, ← Real.Angle.coe_add, ← Real.Angle.coe_add] at this
  have hpi := Real.pi_pos
  change 0 < tetAngle₁ _ ∧ tetAngle₁ _ < _ at a1 b1
  change 0 < tetAngle₂ _ ∧ tetAngle₂ _ < _ at a2 b2
  change 0 < tetAngle₃ _ ∧ tetAngle₃ _ < _ at a3 b3
  have q1 : 2 * tetAngle₁ (eps u₀) + tetAngle₃ (theta u₀) = 2 * Real.pi := by
    obtain ⟨k, hk⟩ := Real.Angle.coe_eq_zero_iff.mp h1
    rw [zsmul_eq_mul] at hk
    have k0 : (0 : ℝ) < k := by
      refine pos_of_mul_pos_left (b := 2 * Real.pi) ?_ (by linarith); linarith
    have k2 : (k : ℝ) < 2 := lt_of_mul_lt_mul_right (a := 2 * Real.pi) (by linarith) (by linarith)
    have k1 : k = 1 := by
      have : (0 : ℤ) < k := by exact_mod_cast k0
      have : k < 2 := by exact_mod_cast k2
      omega
    rw [k1, Int.cast_one, one_mul] at hk; linarith
  have q2 : 2 * tetAngle₁ (theta u₀) + tetAngle₃ (theta u₀) + tetAngle₃ (eps u₀) = Real.pi := by
    obtain ⟨k, hk⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.mp h2
    have k0 : (-1 : ℝ) < k := lt_of_mul_lt_mul_left (a := 2 * Real.pi) (by linarith) (by linarith)
    have k2 : (k : ℝ) < 1 := lt_of_mul_lt_mul_left (a := 2 * Real.pi) (by linarith) (by linarith)
    have k1 : k = 0 := by
      have : (-1 : ℤ) < k := by exact_mod_cast k0
      have : k < 1 := by exact_mod_cast k2
      omega
    rw [k1, Int.cast_zero, mul_zero] at hk; linarith
  rw [cycleSum_eq]
  fin_cases r
  · change (((List.range 6).map fun m => edgeKey (ffGluing.next^[m] (ffReps 0))).map ffAngle).sum = _
    rw [ffGluing_keys_0]
    change tetAngle₁ (theta u₀) + (tetAngle₂ (eps u₀) + (tetAngle₃ (eps u₀) + (tetAngle₁ (eps u₀) + (tetAngle₂ (theta u₀) + (tetAngle₃ (theta u₀) + 0))))) = _
    linarith
  · change (((List.range 6).map fun m => edgeKey (ffGluing.next^[m] (ffReps 1))).map ffAngle).sum = _
    rw [ffGluing_keys_1]
    change tetAngle₂ (theta u₀) + (tetAngle₁ (eps u₀) + (tetAngle₃ (eps u₀) + (tetAngle₂ (eps u₀) + (tetAngle₁ (theta u₀) + (tetAngle₃ (theta u₀) + 0))))) = _
    linarith
  · change (((List.range 7).map fun m => edgeKey (ffGluing.next^[m] (ffReps 2))).map ffAngle).sum = _
    rw [ffGluing_keys_2]
    change tetAngle₃ (theta u₀) + (tetAngle₃ (eps u₀) + (tetAngle₁ (theta u₀) + (tetAngle₁ (theta u₀) + (tetAngle₁ (eps u₀) + (tetAngle₃ (eps u₀) + (tetAngle₂ (eps u₀) + 0)))))) = _
    linarith
  · change (((List.range 8).map fun m => edgeKey (ffGluing.next^[m] (ffReps 3))).map ffAngle).sum = _
    rw [ffGluing_keys_3]
    change tetAngle₃ (theta u₀) + (tetAngle₁ (theta u₀) + (tetAngle₃ (eps u₀) + (tetAngle₂ (theta u₀) + (tetAngle₂ (theta u₀) + (tetAngle₂ (eps u₀) + (tetAngle₂ (eps u₀) + (tetAngle₂ (theta u₀) + 0))))))) = _
    linarith
  · change (((List.range 8).map fun m => edgeKey (ffGluing.next^[m] (ffReps 4))).map ffAngle).sum = _
    rw [ffGluing_keys_4]
    change tetAngle₃ (theta u₀) + (tetAngle₂ (theta u₀) + (tetAngle₂ (eps u₀) + (tetAngle₂ (eps u₀) + (tetAngle₂ (theta u₀) + (tetAngle₂ (theta u₀) + (tetAngle₃ (eps u₀) + (tetAngle₁ (theta u₀) + 0))))))) = _
    linarith
  · change (((List.range 7).map fun m => edgeKey (ffGluing.next^[m] (ffReps 5))).map ffAngle).sum = _
    rw [ffGluing_keys_5]
    change tetAngle₁ (theta u₀) + (tetAngle₁ (theta u₀) + (tetAngle₃ (eps u₀) + (tetAngle₃ (theta u₀) + (tetAngle₂ (eps u₀) + (tetAngle₃ (eps u₀) + (tetAngle₁ (eps u₀) + 0)))))) = _
    linarith
  · change (((List.range 3).map fun m => edgeKey (ffGluing.next^[m] (ffReps 6))).map ffAngle).sum = _
    rw [ffGluing_keys_6]
    change tetAngle₁ (eps u₀) + (tetAngle₁ (eps u₀) + (tetAngle₃ (theta u₀) + 0)) = _
    linarith
  · change (((List.range 3).map fun m => edgeKey (ffGluing.next^[m] (ffReps 7))).map ffAngle).sum = _
    rw [ffGluing_keys_7]
    change tetAngle₁ (eps u₀) + (tetAngle₃ (theta u₀) + (tetAngle₁ (eps u₀) + 0)) = _
    linarith

end QOU.Archimedean.FiveTwoFourTetrahedra
