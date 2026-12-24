import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameVolume
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.SurfaceDerivative

/-!
# Schläfli's formula for truncated tetrahedra

When the dihedral angles `α` change, twice the volume changes at the rate `∑ₑ αₑ' log (e^{-lₑ})`,
where `lₑ` is the length of the edge `e` between the truncating planes.

Archimedean step: T3 hasDerivAt_twoVol

-- Ref: [milnor1994] J. Milnor, The Schläfli differential equality.
-/

set_option autoImplicit false

open MeasureTheory QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

/-- The cosines of the angles. -/
noncomputable def cosv (α : Fin 6 → ℝ) : Fin 6 → ℝ := fun e => Real.cos (α e)

/-- Twice the volume of the truncated tetrahedron with the angles `α`. -/
noncomputable def twoVol (α : Fin 6 → ℝ) : ℝ :=
  2 * (H3.vol (body (face (cosv α)) (vert (cosv α)))).toReal

theorem twoVol_eq {α : Fin 6 → ℝ} (h : IsAngles α) :
    twoVol α = orient (cosv α) * triangles (zpt (cosv α)) := by
  have hs : Signs (cosv α) := signs_cos h
  rw [← (two_mul_vol_frame hs).2, twoVol]
  linear_combination (-2 * (H3.vol (body (face (cosv α)) (vert (cosv α)))).toReal) * orient_sq hs

theorem orient_eventually {x : Fin 6 → ℝ} (h : Signs x) : ∀ᶠ y in 𝓝 x, orient y = orient x := by
  have hc : ContinuousAt (fun y => det4 (vert y)) x := by
    have hd : Continuous fun v : Fin 4 → ℝ × ℂ × ℝ => det4 v := by unfold det4 d4; fun_prop
    exact hd.continuousAt.comp (f := vert)
      (continuousAt_pi.2 fun i => (differentiableAt_vert h i).continuousAt)
  unfold orient
  rcases lt_or_gt_of_ne (det4_vert_ne_zero h) with h0 | h0
  · filter_upwards [hc.eventually_lt continuousAt_const h0] with y hy
    rw [sign_neg hy, sign_neg h0]
  · filter_upwards [continuousAt_const.eventually_lt hc h0] with y hy
    rw [sign_pos hy, sign_pos h0]

theorem IsAngles.lt_pi {α : Fin 6 → ℝ} (h : IsAngles α) (e : Fin 6) : α e < Real.pi := by
  have t0 : α 0 + α 1 + α 2 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 0
  have t1 : α 0 + α 4 + α 5 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 1
  have t2 : α 3 + α 1 + α 5 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 2
  have h0 := h.1 0; have h1 := h.1 1; have h2 := h.1 2
  have h3 := h.1 3; have h4 := h.1 4; have h5 := h.1 5
  fin_cases e <;> simp <;> linarith

/-- **Schläfli's formula** for truncated tetrahedra. -/
theorem hasDerivAt_twoVol {α : ℝ → Fin 6 → ℝ} {α' : Fin 6 → ℝ} {t : ℝ}
    (hα : ∀ e, HasDerivAt (fun τ => α τ e) (α' e) t) (hang : ∀ᶠ τ in 𝓝 t, IsAngles (α τ))
    (hpos : ∀ e, 0 < α t e) : HasDerivAt (fun τ => twoVol (α τ))
      (α' 0 * Real.log (expNeg (cosv (α t)) 0 1) + α' 1 * Real.log (expNeg (cosv (α t)) 0 2) +
        α' 2 * Real.log (expNeg (cosv (α t)) 0 3) + α' 5 * Real.log (expNeg (cosv (α t)) 1 2) +
        α' 4 * Real.log (expNeg (cosv (α t)) 1 3) + α' 3 * Real.log (expNeg (cosv (α t)) 2 3)) t := by
  have hA := hang.self_of_nhds
  have hS : Signs (cosv (α t)) := signs_cos hA
  have hSe : ∀ᶠ τ in 𝓝 t, Signs (cosv (α τ)) := hang.mono fun τ h => signs_cos h
  have hx : ∀ e, cosv (α t) e ^ 2 < 1 := fun e => by
    have h1 := Real.sin_pos_of_pos_of_lt_pi (hpos e) (hA.lt_pi e)
    have h2 := Real.sin_sq_add_cos_sq (α t e)
    have := pow_pos h1 2
    simp only [cosv]; linarith
  have hd : DifferentiableAt ℝ (fun τ => cosv (α τ)) t :=
    differentiableAt_pi.2 fun e => (hα e).cos.differentiableAt
  have hz : ∀ a : Fin 4 × Fin 4, a.1 ≠ a.2 → DifferentiableAt ℝ (fun τ => zpt (cosv (α τ)) a) t :=
    fun a ha => DifferentiableAt.comp (g := fun x => zpt x a) t (differentiableAt_zpt hS ha (hx _)) hd
  have hP : ∀ l, DifferentiableAt ℝ (fun τ => face (cosv (α τ)) l) t :=
    fun l => DifferentiableAt.comp (g := fun x => face x l) t (differentiableAt_face hS l) hd
  have hn : ∀ l a, a.1 ≠ a.2 → DifferentiableAt ℝ
      (fun τ => nu (face (cosv (α τ)) l) (zpt (cosv (α τ)) a)) t := fun l a ha =>
    ((Complex.ofRealCLM.differentiableAt.comp t (hP l).snd.snd).mul (hz a ha)).sub (hP l).snd.fst
  have key := hasDerivAt_surface (z := fun a τ => zpt (cosv (α τ)) a)
    (P := fun l τ => face (cosv (α τ)) l) (α := fun i j τ => α τ (ev i j))
    (α' := fun i j => α' (ev i j)) (g := gap (cosv (α t))) (orient_sq hS)
    (fun a ha => (hz a ha).hasDerivAt) (fun l a ha _ _ => (hn l a ha).hasDerivAt)
    (fun i j _ => hα _) (fun i j => by fin_cases i <;> fin_cases j <;> rfl)
    (fun l => hSe.mono fun τ h => Bf_face_self h l)
    (fun l a ha h1 h2 => hSe.mono fun τ h => Bf_face_zpt h ha h1 h2)
    (fun i j hij => by
      filter_upwards [hang, hd.continuousAt.eventually (orient_eventually hS)] with τ hτ ho
      have h1 : Real.sin (α τ (ev i j)) ^ 2 = 1 - cosv (α τ) (ev i j) ^ 2 := by
        rw [Real.sin_sq]; rfl
      have := nu_mul_conj_nu (signs_cos hτ) hij
        (Real.sin_nonneg_of_nonneg_of_le_pi (hτ.1 (ev i j)) (hτ.lt_pi _).le) h1
      rw [show orient (fun e => Real.cos (α τ e)) = orient (cosv (α t)) from ho] at this
      exact this)
    (fun a b ha hb hab => zpt_injective hS hx ha hb hab)
    (fun i j k hij hik hjk => len_zpt hS hx hij hik hjk)
  have he : (fun τ => twoVol (α τ)) =ᶠ[𝓝 t] fun τ => orient (cosv (α t)) *
      triangles (zpt (cosv (α τ))) := by
    filter_upwards [hang, hd.continuousAt.eventually (orient_eventually hS)] with τ hτ ho
    rw [twoVol_eq hτ, ho]
  refine ((key.const_mul (orient (cosv (α t)))).congr_of_eventuallyEq he).congr_deriv ?_
  rw [gap_add_gap hS (show (0 : Fin 4) ≠ 1 by decide),
    gap_add_gap hS (show (0 : Fin 4) ≠ 2 by decide),
    gap_add_gap hS (show (0 : Fin 4) ≠ 3 by decide),
    gap_add_gap hS (show (1 : Fin 4) ≠ 2 by decide),
    gap_add_gap hS (show (1 : Fin 4) ≠ 3 by decide),
    gap_add_gap hS (show (2 : Fin 4) ≠ 3 by decide), ← mul_assoc, ← sq, orient_sq hS, one_mul]
  rfl

end QOU.HyperbolicVolume.TruncatedTetrahedron
