import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Ideal.SumIVolFaces
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.VolumeCocycle
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Symmetry
import QOU.Transcendental.HyperbolicVolume.Cocycle.VolGeodSimplexLtTop

/-!
# The cusps of a hyperbolic 3-manifold as ideal vertices

The ideal points of a system of cusps give ideal vertices of the geometry of `H³` (`CuspSystem.ideal`). For these,
the signed volume of a simplex with all vertices at the cusps is the signed volume of the ideal tetrahedron.

Archimedean step: T3 CuspSystem.vol_ideal
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree MathlibExt.OrderedConeCocycle

variable {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2} {pt : S → Option ℂ}
  {κ : S → ℝ}

/-- **Ideal points as ideal vertices**, for a group that acts through `SL₂(ℂ)`. -/def idealVertices (act : ∀ γ y, smulH (φ γ) y = γ • y) (hpt : ∀ γ c, pt (γ • c) = smulB (φ γ) (pt c)) : Hyperbolic.geom.Ideal H3.vol Γ S where
  b := fun c => liftB (pt c)
  ψ := LinearMap.fst ℝ ℝ (ℂ × ℝ) + (LinearMap.snd ℝ ℂ ℝ).comp (LinearMap.snd ℝ ℝ (ℂ × ℝ))
  ψ_L y := by
    show 0 < ‖y.z‖ ^ 2 + y.t ^ 2 + 1
    positivity
  ψ_b c := by
    show 0 < (liftB (pt c)).1 + (liftB (pt c)).2.2
    cases pt c with
    | none => simp [liftB]
    | some z => simp only [liftB]; positivity
  fin w := by
    let P : Fin 4 → H3 ⊕ Option ℂ := Sum.map id pt ∘ w
    refine ne_top_of_le_ne_top (vol_geodSimplex_lt_top P).ne (measure_mono ?_)
    rintro y ⟨r, hr, c, hc, e⟩
    refine ⟨fun i => r⁻¹ * c i, fun i => mul_nonneg (inv_nonneg.2 hr.le) (hc i), ?_⟩
    rw [show liftH y = r⁻¹ • r • liftH y by rw [smul_smul, inv_mul_cancel₀ hr.ne', one_smul]]
    refine (congrArg _ e).trans ?_
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_smul]
    congr 1
    show Sum.elim liftH (fun c => liftB (pt c)) (w i) = lift (Sum.map id pt (w i))
    cases w i <;> rfl
  symm γ := ⟨Hyperbolic.act (φ γ), fun y => act γ y, (Hyperbolic.sym (φ γ)).1⟩
  deg_smul γ w y := by
    have hr : ∀ x : H3 ⊕ S, ∃ r : ℝ, 0 < r ∧ Sum.elim liftH (fun c => liftB (pt c)) (γ • x) =
        r • hermAct (ent (φ γ)) (Sum.elim liftH (fun c => liftB (pt c)) x) := by
      rintro (y | c)
      · obtain ⟨r, hr, e⟩ := liftH_smulH (φ γ) y
        exact ⟨r, hr, (congrArg liftH (act γ y)).symm.trans e⟩
      · obtain ⟨r, hr, e⟩ := liftB_smulB (φ γ) (pt c)
        exact ⟨r, hr, (congrArg liftB (hpt γ c)).trans e⟩
    choose r hr hv using fun i => hr (w i)
    obtain ⟨s, hs, hy⟩ := liftH_smulH (φ γ) y
    have e := deg_smul_map (A := Hyperbolic.hermLin (φ γ)) (ω := Hyperbolic.volForm) (ω' := Hyperbolic.volForm)
      (Function.LeftInverse.injective (hermAct_inv_mul (φ γ))) one_pos
      (AlternatingMap.ext fun X => (det4_hermAct_SL (φ γ) X).trans (one_mul _).symm)
      (fun i => Sum.elim liftH (fun c => liftB (pt c)) (w i)) (liftH y) hr hs
    refine Eq.trans ?_ e
    show deg Hyperbolic.volForm (fun i => Sum.elim liftH (fun c => liftB (pt c)) (γ • w i)) (liftH (γ • y)) = _
    rw [← act, hy]
    congr 1
    funext i
    exact hv i

/-- **The cusps as ideal vertices.** -/
def CuspSystem.ideal (h : CuspSystem φ pt κ) : Hyperbolic.geom.Ideal H3.vol Γ S := idealVertices h.act h.toHoro.2.1

/-- **The signed volume of a simplex on the cusps** is that of the ideal tetrahedron. -/
theorem CuspSystem.vol_ideal (h : CuspSystem φ pt κ) (s : Fin 4 → S) :
    h.ideal.vol univ (Sum.inr ∘ s) = iVol (pt ∘ s) := by
  have hc : {y : H3 | liftH y ∈ cone (K := ℝ) (liftB ∘ pt ∘ s)} = idealTet (pt ∘ s) := by
    ext y
    constructor
    · rintro ⟨r, hr, c, hc, e⟩
      refine ⟨fun i => r⁻¹ * c i, fun i => mul_nonneg (inv_nonneg.2 hr.le) (hc i), ?_⟩
      rw [show liftH y = r⁻¹ • r • liftH y by rw [smul_smul, inv_mul_cancel₀ hr.ne', one_smul]]
      refine (congrArg _ e).trans ?_
      rw [Finset.smul_sum]
      exact Finset.sum_congr rfl fun i _ => smul_smul _ _ _
    · rintro ⟨c, hc, e⟩
      exact ⟨1, one_pos, c, hc, (one_smul ℝ _).trans e⟩
  by_cases hD : det4 (liftB ∘ pt ∘ s) = 0
  · have : ∀ y, h.ideal.dg (Sum.inr ∘ s) y = 0 := fun y =>
      congrFun (deg_of_apply_eq_zero (ω := Hyperbolic.geom.ω) (X := liftB ∘ pt ∘ s) hD) (liftH y)
    simp [Geom.Ideal.vol, this, iVol, hD]
  have e : (fun y => (h.ideal.dg (Sum.inr ∘ s) y : ℝ)) = (idealTet (pt ∘ s)).indicator
      fun _ => ((SignType.sign (det4 (liftB ∘ pt ∘ s)) : SignType) : ℝ) := by
    funext y
    rw [← hc]
    by_cases hy : liftH y ∈ cone (K := ℝ) (liftB ∘ pt ∘ s)
    · rw [Set.indicator_of_mem (by exact hy)]
      have : h.ideal.dg (Sum.inr ∘ s) y = ((SignType.sign (det4 (liftB ∘ pt ∘ s)) : SignType) : ℤ) :=
        deg_of_mem hy
      rw [this]
      rcases SignType.sign (det4 (liftB ∘ pt ∘ s)) with _ | _ | _ <;> simp
    · rw [Set.indicator_of_notMem (by exact hy)]
      have : h.ideal.dg (Sum.inr ∘ s) y = 0 := deg_of_notMem hy
      rw [this, Int.cast_zero]
  have hm : MeasurableSet (idealTet (pt ∘ s)) := by
    rw [← hc]
    haveI := Hyperbolic.geom.finiteDimensional
    have : {y : H3 | liftH y ∈ cone (K := ℝ) (liftB ∘ pt ∘ s)} = ⋂ i, {y | 0 ≤
        Hyperbolic.geom.ω (liftB ∘ pt ∘ s) * coord Hyperbolic.geom.ω (liftB ∘ pt ∘ s) (Hyperbolic.geom.L y) i} := by
      ext y; rw [mem_iInter]; exact mem_cone_iff Hyperbolic.geom.top hD
    rw [this]
    exact MeasurableSet.iInter fun i => (isClosed_le continuous_const
      (continuous_const.mul ((LinearMap.continuous_of_finiteDimensional
        (Hyperbolic.geom.ω.toMultilinearMap.toLinearMap (liftB ∘ pt ∘ s) i)).comp
          Hyperbolic.geom.ind.continuous))).measurableSet
  rw [Geom.Ideal.vol, e, Measure.restrict_univ, integral_indicator_const _ hm, smul_eq_mul, mul_comm]
  rfl

end QOU.HyperbolicVolume
