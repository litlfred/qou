import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsGauge
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.AnalyticAtRadCoef
import MathlibExt.KZHolonomy.NonResonantCentralizer

/-!
# The Fuchsian gauge commutes with what commutes with the residues

`exists_gauge_radCoef`: the gauge of the radial equation at cluster size `0` can be chosen so that it commutes with
every `Y` that commutes with all residues `Ω_ab`.

*Proof.* The operators that commute with all such `Y` form a closed subalgebra `S`, which contains the residues. The
collision residue is non-resonant in `S`: the solution `X` of `k X − [D, X] = Z` is unique, so it commutes with `Y` if
`D` and `Z` do. Take the gauge in `S`. ∎

Archimedean step: T3 `exists_gauge_radCoef`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General QOU.KZ.FuchsianFormal

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  [CompleteSpace A] {Ω : Fin N → Fin N → A}

/-- **The gauge at cluster size `0`**, commuting with everything that commutes with the residues. -/
theorem exists_gauge_radCoef (κ : ℂ) (hD : NonResonant (κ • clusterSum b Ω)) :
    ∃ H : ℂ → A, AnalyticAt ℂ H 0 ∧ H 0 = 1 ∧
      (∀ᶠ z in 𝓝 (0 : ℂ), z • deriv H z + H z * radCoef b ζ Ω κ 0 = radCoef b ζ Ω κ z * H z) ∧
      ∀ Y : A, (∀ x y, Commute Y (Ω x y)) → ∀ z, Commute Y (H z) := by
  set T : Set A := {Y | ∀ x y, Commute Y (Ω x y)}
  have hS : IsClosed (Subalgebra.centralizer ℂ T : Set A) := Set.isClosed_centralizer T
  haveI : CompleteSpace (Subalgebra.centralizer ℂ T) := hS.completeSpace_coe
  let Ω' : Fin N → Fin N → Subalgebra.centralizer ℂ T := fun x y =>
    ⟨Ω x y, (Subalgebra.mem_centralizer_iff ℂ).2 fun Y hY => (hY x y).eq⟩
  have hM : ∀ z, ((radCoef b ζ Ω' κ z : Subalgebra.centralizer ℂ T) : A) = radCoef b ζ Ω κ z := fun z => by
    rw [← Subalgebra.coe_val]
    simp only [radCoef, kzOpOf, map_smul, map_sum]
    rfl
  have h0 : ((radCoef b ζ Ω' κ 0 : Subalgebra.centralizer ℂ T) : A) = κ • clusterSum b Ω := by rw [hM, (analyticAt_radCoef κ).2]
  obtain ⟨H, hH, hH0, hHe⟩ := exists_gauge (analyticAt_radCoef (Ω := Ω') (b := b) (ζ := ζ) κ).1
    (nonResonant_centralizer T _ (by rwa [h0]))
  let ι : Subalgebra.centralizer ℂ T →L[ℂ] A := (Subalgebra.toSubmodule (Subalgebra.centralizer ℂ T)).subtypeL
  refine ⟨fun z => ι (H z), ι.analyticAt _ |>.comp hH, congrArg Subtype.val hH0, ?_, fun Y hY z =>
    (Subalgebra.mem_centralizer_iff ℂ).1 (H z).2 Y hY⟩
  filter_upwards [hHe, hH.eventually_analyticAt] with z hz ha
  have hd : deriv (fun z => ι (H z)) z = ι (deriv H z) :=
    (ι.hasFDerivAt.comp_hasDerivAt z ha.differentiableAt.hasDerivAt).deriv
  rw [hd, ← hM, ← hM]
  exact congrArg Subtype.val hz

end KZHolonomy.Cabling
