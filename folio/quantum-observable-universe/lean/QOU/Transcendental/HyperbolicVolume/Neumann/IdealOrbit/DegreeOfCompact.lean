import MathlibExt.OrbitChainsSum
import QOU.Transcendental.HyperbolicVolume.Cusped.QuotientOfKleinian
import QOU.Transcendental.HyperbolicVolume.Neumann.IdealOrbit.CycleOfCompact
import QOU.Transcendental.HyperbolicVolume.Neumann.IdealOrbit.HasSumOfInvariant

/-!
# The ideal tetrahedra of a compact manifold cover it once

A compact set can meet infinitely many translates of an ideal tetrahedron, because the group moves its ideal vertices near every point of the sphere. So the
sum over the translates is infinite, but it converges almost everywhere, and it is `1`.

**Why.** The signed volume of the cycle over every invariant set is the volume of the image of this set in the manifold. A function on `ℍ³` whose integrals
over all invariant sets are these volumes has the sum `1` over almost every orbit.

Archimedean step: T3 Kleinian.exists_idealCycle_degree_one
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Finsupp MathlibExt.StraightDegree MathlibExt.OrderedConeCocycle MathlibExt.OrbitChains QOU.FluidDynamics QOU.HyperbolicVolume

/-- **A cycle of ideal tetrahedra of degree one** for a discrete group that acts freely on `ℍ³` and moves every point into a compact set `A`. The
vertices are in any set of ideal points that the group permutes. For almost every point `y`, the signs of the tetrahedra that contain a translate `γ y` add
up to `1`. The tetrahedra are any `c i` whose sum represents the cycle modulo translates and signed permutations. -/
theorem Kleinian.exists_idealCycle_degree_one {Γ S : Type} [Group Γ] [Countable Γ] [MulAction Γ S] [Nonempty S] [MulAction Γ H3] {φ : Γ →* SL2}
    (hK : Kleinian φ) (act : ∀ γ y, smulH (φ γ) y = γ • y) {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol) (hvol : H3.vol F ≠ ⊤)
    {A : Set H3} (hA : IsCompact A) (hcov : ∀ y, ∃ γ : Γ, γ • y ∈ A) {pt : S → Option ℂ} (hpt : ∀ γ c, pt (γ • c) = smulB (φ γ) (pt c)) :
    ∃ z : C ℤ S 4, d ℤ S 3 z ∈ rel ℤ Γ S 3 ∧ ∀ {n : ℕ} {c : Fin n → Fin 4 → S}, z - ∑ i, single (c i) 1 ∈ rel ℤ Γ S 4 →
      ∀ᵐ y ∂H3.vol, HasSum (fun γ : Γ => ∑ i, (deg Hyperbolic.volForm (liftB ∘ pt ∘ c i) (liftH (γ • y)) : ℂ)) 1 := by
  have hfree' : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1 := fun γ y e => hK.free γ y ((act γ y).trans e)
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by rw [← act, ← act, dist_smulH]⟩
  obtain ⟨M, i1, i2, i3, i4, p, μ, T, hc, hs, hp, hμ, -, hB⟩ := hK.exists_quotient act hF
  haveI : CompactSpace M := ⟨by
    have : p '' A = univ := eq_univ_of_forall fun x => by
      obtain ⟨y, rfl⟩ := hs x
      obtain ⟨γ, hγ⟩ := hcov y
      exact ⟨γ • y, hγ, ((hp _ _).2 ⟨γ, rfl⟩).symm⟩
    exact this ▸ hA.image p.continuous⟩
  obtain ⟨z, hz, hzv⟩ := exists_idealCycle_of_compact act hpt hfree' hc hs hp hμ
  refine ⟨z, hz, fun {n c} hzc => ?_⟩
  letI : MeasurableSpace Γ := ⊤
  haveI : MeasurableSMul Γ H3 :=
    { measurable_const_smul := fun γ => (isometry_smul H3 γ).continuous.measurable
      measurable_smul_const := fun _ => measurable_from_top }
  haveI : SMulInvariantMeasure Γ H3 H3.vol := ⟨fun γ B hBm => by
    rw [← (Hyperbolic.sym (φ γ)).1.measure_preimage hBm.nullMeasurableSet]
    exact congrArg _ (Set.ext fun y => by
      show γ • y ∈ B ↔ smulH (φ γ) y ∈ B
      rw [act])⟩
  let J := idealVertices act hpt
  obtain ⟨hint, hJ⟩ := J.vol_cocycle Hyperbolic.nullPlanes
  have h1 := ae_hasSum_of_setIntegral_invariant hF hvol (f := fun y => ∑ i, (J.dg (Sum.inr ∘ c i) y : ℝ)) (d := 1)
    (integrable_finset_sum _ fun i _ => hint _) fun B hBm hBi => by
      obtain ⟨a1, a2, a3, -⟩ := hJ hBi
      obtain ⟨b1, b2, b3⟩ := hB B hBm hBi
      have h2 : linearCombination ℤ (fun s : Fin 4 → S => J.vol B (Sum.inr ∘ s)) (z - ∑ i, single (c i) 1) = 0 :=
        linearCombination_eq_zero_of_mem_rel (G := Γ) (fun s hs => a1 _ fun hi => hs hi.of_comp) (fun γ s => a2 γ (Sum.inr ∘ s))
          (fun s π => (a3 (Sum.inr ∘ s) π).trans (zsmul_eq_mul _ _).symm) hzc
      have h3 := hzv _ b1
      rw [b2, b3] at h3
      rw [map_sub, sub_eq_zero, h3, map_sum] at h2
      rw [integral_finset_sum _ fun i _ => (hint _).restrict, smul_eq_mul, mul_one, h2]
      exact Finset.sum_congr rfl fun i _ => by rw [linearCombination_single, one_smul]; rfl
  filter_upwards [h1] with y hy
  have h2 := Complex.hasSum_ofReal.2 hy
  rw [Complex.ofReal_one] at h2
  refine h2.congr_fun fun γ => ?_
  push_cast
  rfl

end QOU.HyperbolicVolume.Neumann

end
