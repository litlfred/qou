import QOU.Transcendental.HyperbolicVolume.Cusped.NearIdealPoint
import QOU.Transcendental.HyperbolicVolume.Cusped.IVolNear
import QOU.Transcendental.HyperbolicVolume.Cusped.HoroSmulH
import QOU.Transcendental.HyperbolicVolume.Cusped.Covolume
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolSymmetry
import QOU.Transcendental.HyperbolicVolume.Smearing.Reflection
import QOU.Transcendental.HyperbolicVolume.Smearing.RegularPoints
import QOU.Transcendental.HyperbolicVolume.Smearing.Action
import QOU.Transcendental.MathlibExt.CuspSmearing.Estimate

/-!
# Smeared tetrahedra have almost maximal ideal volume

Take the tetrahedron on the points `(b, s)` over the vertices `b` of the regular ideal tetrahedron. If
these points are close to horoballs in which the point `(0, 1)` is not deep, the centres of the horoballs
are close to the vertices, so the volume of the ideal tetrahedron on the centres is close to `v₃`. As the
volume is invariant, this holds for all images of the tetrahedron under `SL₂(ℂ)`.

Archimedean step: T3 cuspidal_iVol
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex Set Filter Topology QOU.FluidDynamics MathlibExt.CuspChains

/-- The null vector of an ideal point is determined up to scale. -/
theorem liftB_smul_injective {r r' : ℝ} (hr : r ≠ 0) {b b' : Option ℂ}
    (h : r • liftB b = r' • liftB b') : b = b' := by
  by_contra hne
  have h1 := Bf_liftB_pos hne
  have h2 : r * Bf (liftB b') (liftB b) = r' * Bf (liftB b') (liftB b') := by
    rw [← Bf_smul_right, ← Bf_smul_right, h]
  rw [Bf_self, Q_liftB, mul_zero, Bf_comm] at h2
  exact mul_ne_zero hr h1.ne' h2

/-- **The volume of ideal tetrahedra is approached by smeared tetrahedra.** -/
theorem cuspidal_iVol {S : Type} (pt : S → Option ℂ) {κ : S → ℝ} (hκ : ∀ c, 0 < κ c) :
    Cuspidal SL2 (fun c => horo (κ c • liftB (pt c))) basePt (Equiv.swap (2 : Fin 4) 3)
      (fun s => iVol (pt ∘ s)) (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  intro V₀ hV₀ C r
  have hw : ωReg ^ 2 = ωReg - 1 := by
    have hs : ((Real.sqrt 3 : ℝ) : ℂ) ^ 2 = 3 := by
      rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
    rw [ω_eq]; push_cast
    linear_combination (1 / 4 : ℂ) * hs * I ^ 2 + (3 / 4 : ℂ) * I_sq
  let F : (Fin 4 → ℂ) → Fin 4 → ℝ × ℂ × ℝ := fun x i => liftB (some (x i))
  have hF : Continuous F := by
    show Continuous fun x : Fin 4 → ℂ => fun i => ((‖x i‖ ^ 2, x i, 1) : ℝ × ℂ × ℝ)
    fun_prop
  have h0 : F (regV ωReg) = regE ωReg := by
    funext i; simp [F, regE, liftB, Complex.normSq_eq_norm_sq]
  have h1 := eventually_le_iVol hw ω_im hV₀ (by rw [← blochD_ω_eq_Cl_2]; exact blochD_ω_pos)
  rw [← h0] at h1
  obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff_ball.1 (hF.continuousAt.eventually h1)
  obtain ⟨s, h2, hs⟩ := ((eventually_all.2 fun i : Fin 4 => eventually_near (regV ωReg i) hε C r).and
    self_mem_nhdsWithin).exists
  have hs : 0 < s := hs
  have hc : ∀ i : Fin 4, conjH (regP ωReg s hs i) = regP ωReg s hs (Equiv.swap 2 3 i) :=
    fun i => H3.ext (conj_regV hw i) rfl
  refine ⟨regP ωReg s hs, fun i => ?_, fun g t ht => ?_⟩
  · obtain ⟨g, hg⟩ := exists_smulH_conjH fun j => conjH (regP ωReg s hs (i.succAbove j))
    refine ⟨g, fun j hj => ?_⟩
    obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hj
    have h1 := hg j
    have h2 : conjH (conjH (regP ωReg s hs (i.succAbove j))) = regP ωReg s hs (i.succAbove j) :=
      H3.ext (Complex.conj_conj _) rfl
    rw [h2, hc] at h1
    exact h1
  · -- move back by `g`
    have key : ∀ i, ∃ ζ, smulB g⁻¹ (pt (t i)) = some ζ ∧ ‖ζ - regV ωReg i‖ < ε := fun i => by
      obtain ⟨q, hq, h⟩ := liftB_smulB g⁻¹ (pt (t i))
      have e : hermAct (ent g⁻¹) (κ (t i) • liftB (pt (t i))) =
          (κ (t i) * q⁻¹) • liftB (smulB g⁻¹ (pt (t i))) := by
        rw [hermAct_smul, h, smul_smul, mul_assoc, inv_mul_cancel₀ hq.ne', mul_one]
      have hh : ∀ y : H3, horo ((κ (t i) * q⁻¹) • liftB (smulB g⁻¹ (pt (t i)))) y =
          horo (κ (t i) • liftB (pt (t i))) (g • y) := fun y => by
        rw [← e, ← horo_smulH g⁻¹ _ (g • y)]
        exact congrArg _ (inv_smul_smul g y).symm
      exact h2 i hs _ _ (mul_pos (hκ _) (inv_pos.2 hq)) ((hh _).trans_le (ht i).1)
        ((ht i).2.trans_eq (hh _).symm)
    choose ζ hζ hζ' using key
    have h3 := hb ζ (by
      rw [Metric.mem_ball, dist_pi_lt_iff hε]
      exact fun i => by rw [dist_eq_norm]; exact hζ' i) (fun i => some (ζ i)) rfl
    have h4 : (fun i => some (ζ i)) = smulB g⁻¹ ∘ (pt ∘ t) := funext fun i => (hζ i).symm
    rwa [h4, (iVol_symmetry _).2.1] at h3

end QOU.HyperbolicVolume
