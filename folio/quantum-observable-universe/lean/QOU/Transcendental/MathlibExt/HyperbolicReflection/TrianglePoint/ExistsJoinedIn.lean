import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import MathlibExt.HyperbolicReflection.Triangle
import Mathlib.Topology.Compactness.Compact
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.IsCompact

/-!
# Hyperbolic triangles in the upper half-plane

Archimedean step: T3 `exists_joinedIn`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber

variable {n : Fin 3 → Form} {P : Fin 3 → ℍ} (h : IsTriangle n P)
include h

omit h in
/-- An open set and a region cut out by wall functions: near points are joined by the geodesic. -/
theorem exists_joinedIn {ι : Type*} (n : ι → Form) {Ω : Set ℍ} (hΩ : IsOpen Ω) {t : ℍ}
    (ht : t ∈ Ω ∩ chamber fun i => wall (n i)) :
    ∃ δ > 0, ∀ t' ∈ chamber fun i => wall (n i), dist t t' < δ →
      JoinedIn (Ω ∩ chamber fun i => wall (n i)) t t' := by
  let I := unitInterval
  have hc : ∀ (s : I) (t' : ℍ), 0 < (1 - s : ℝ) * qc t + s * qc t' := by
    intro s t'
    have h0 := s.2.1
    have h1 := s.2.2
    have := qc_pos t
    have := qc_pos t'
    rcases h0.eq_or_lt with h2 | h2
    · rw [← h2]; simpa
    · have := mul_nonneg (sub_nonneg.2 h1) (qc_pos t).le
      have := mul_pos h2 (qc_pos t')
      linarith
  have hd : ∀ (s : I) (t' : ℍ), 0 < ((1 - s : ℝ) * qa t + s * qa t') *
      ((1 - s : ℝ) * qc t + s * qc t') - ((1 - s : ℝ) * qb t + s * qb t') ^ 2 := by
    intro s t'
    have h0 := s.2.1
    have h1 := s.2.2
    have h2 := Real.one_le_cosh (dist t t')
    have h3 := mul_nonneg (mul_nonneg (sub_nonneg.2 h1) h0) (sub_nonneg.2 h2)
    have h4 : ((1 - s : ℝ) * qa t + s * qa t') * ((1 - s : ℝ) * qc t + s * qc t') -
        ((1 - s : ℝ) * qb t + s * qb t') ^ 2 =
        1 + 2 * ((1 - s) * s * (Real.cosh (dist t t') - 1)) := by
      linear_combination (1 - s : ℝ) ^ 2 * disc_eq t + (s : ℝ) ^ 2 * disc_eq t' -
        (1 - s : ℝ) * s * cosh_eq t t'
    rw [h4]; linarith
  let Φ : I × ℍ → ℍ := fun p => toPoint _ _ _ (hc p.1 p.2) (hd p.1 p.2)
  have hqc : Continuous qc := UpperHalfPlane.continuous_im.inv₀ fun z => z.im_pos.ne'
  have hqb : Continuous qb :=
    UpperHalfPlane.continuous_re.div UpperHalfPlane.continuous_im fun z => z.im_pos.ne'
  have hqa : Continuous qa := by
    refine Continuous.div ?_ UpperHalfPlane.continuous_im fun z => z.im_pos.ne'
    exact (UpperHalfPlane.continuous_re.pow 2).add (UpperHalfPlane.continuous_im.pow 2)
  have hs : Continuous fun p : I × ℍ => (p.1 : ℝ) := continuous_subtype_val.comp continuous_fst
  have hΦ : Continuous Φ := by
    refine Continuous.subtype_mk ?_ _
    have c1 : Continuous fun p : I × ℍ => (1 - p.1 : ℝ) * qa t + p.1 * qa p.2 := by fun_prop
    have c2 : Continuous fun p : I × ℍ => (1 - p.1 : ℝ) * qb t + p.1 * qb p.2 := by fun_prop
    have c3 : Continuous fun p : I × ℍ => (1 - p.1 : ℝ) * qc t + p.1 * qc p.2 := by fun_prop
    exact Complex.equivRealProdCLM.symm.continuous.comp ((c2.div c3 fun p => (hc _ _).ne').prodMk
      (((c1.mul c3).sub (c2.pow 2)).sqrt.div c3 fun p => (hc _ _).ne'))
  have hpt : ∀ {a b c : ℝ} (hc : 0 < c) (hd : 0 < a * c - b ^ 2) (z : ℍ), a = qa z → b = qb z →
      c = qc z → toPoint a b c hc hd = z := by
    rintro a b c hc hd z rfl rfl rfl
    have := z.im_pos
    refine UpperHalfPlane.ext (Complex.ext ?_ ?_)
    · change qb z / qc z = z.re
      simp only [qb, qc]; field_simp
    · change Real.sqrt _ / qc z = z.im
      rw [disc_eq, Real.sqrt_one, qc, one_div, inv_inv]
  have e0 : ∀ s : I, Φ (s, t) = t := fun s => hpt _ _ t (by ring) (by ring) (by ring)
  have e1 : ∀ t', Φ (0, t') = t := fun t' => hpt _ _ t (by simp) (by simp) (by simp)
  have e2 : ∀ t', Φ (1, t') = t' := fun t' => hpt _ _ t' (by simp) (by simp) (by simp)
  have h1 : ∀ᶠ t' in nhds t, ∀ s ∈ (Set.univ : Set I), Φ (s, t') ∈ Ω := by
    refine isCompact_univ.eventually_forall_of_forall_eventually fun s _ => ?_
    have : Φ (s, t) ∈ Ω := by rw [e0]; exact ht.1
    have h2 : Continuous fun p : ℍ × I => Φ (p.2, p.1) := hΦ.comp (by fun_prop)
    exact h2.continuousAt (hΩ.mem_nhds this)
  obtain ⟨δ, hδ, h2⟩ := Metric.eventually_nhds_iff.1 h1
  refine ⟨δ, hδ, fun t' ht' hd' => ?_⟩
  refine ⟨⟨⟨fun s => Φ (s, t'), hΦ.comp (by fun_prop)⟩, e1 t', e2 t'⟩, fun s => ⟨?_, fun i => ?_⟩⟩
  · exact h2 (by rwa [dist_comm]) s trivial
  · change 0 ≤ wall (n i) (Φ (s, t'))
    rw [wall_toPoint]
    refine div_nonneg ?_ (Real.sqrt_nonneg _)
    have k1 := ht.2 i
    have k2 := ht' i
    dsimp only at k1 k2
    rw [wall_eq] at k1 k2
    have k3 := mul_nonneg (sub_nonneg.2 s.2.2) k1
    have k4 := mul_nonneg s.2.1 k2
    linear_combination k3 + k4

end MathlibExt.UpperHalfPlaneWall
