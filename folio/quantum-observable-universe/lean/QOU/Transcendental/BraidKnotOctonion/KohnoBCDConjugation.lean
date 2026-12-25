import BraidKnotOctonion.KohnoBCDIntertwiner
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Ring.Units

/-!
# Two analytic deformations of a representation are conjugate

Let `θ_κ, ρ_κ : F → A` be representations of a finitely generated algebra in a finite-dimensional
normed algebra, analytic in `κ` and equal at `κ₀`. Let `w_i, w'_i ∈ F` be such that `θ_{κ₀}(w_i)`,
`θ_{κ₀}(w'_i)` are dual bases of the image for a functional `τ`, and `Σ_i θ_{κ₀}(w_i w'_i)` is
invertible. If `θ_κ(F) ⊆ θ_{κ₀}(F)` and `ker θ_κ ⊆ ker ρ_κ` hold along a filter that tends to `κ₀`,
for instance along the real axis, then `θ_κ` and `ρ_κ` are conjugate for all `κ` in a full
neighbourhood of `κ₀`, by an element `U_κ` that is analytic at `κ₀`.

The algebra (`conjElt`, `conjElt_intertwine`) is in `KohnoBCDIntertwiner`, over any commutative
ring. Here the element `conjElt` is shown to be analytic, and the relation is continued.

Archimedean step: T2 eventually_conj_of_analytic
-/

namespace QOU.KohnoBCD.Intertwiner

open Filter Topology

variable {𝕜 F A : Type*} [NontriviallyNormedField 𝕜] [CompleteSpace 𝕜] [Ring F] [Algebra 𝕜 F]
  [NormedRing A] [NormedAlgebra 𝕜 A] [FiniteDimensional 𝕜 A] [CompleteSpace A] {ι : Type*}
  [Fintype ι] [DecidableEq ι] {l : Filter 𝕜} {κ₀ : 𝕜} {τ : A →ₗ[𝕜] 𝕜} {θ ρ : 𝕜 → F →ₐ[𝕜] A}
  {w w' : ι → F}

/-- **Analytic deformations of a representation are conjugate** near the base point. -/
theorem eventually_conj_of_analytic [l.NeBot] (hl : l ≤ 𝓝[≠] κ₀)
    (hθ : ∀ x, AnalyticAt 𝕜 (fun κ => θ κ x) κ₀) (hρ : ∀ x, AnalyticAt 𝕜 (fun κ => ρ κ x) κ₀)
    (h0 : ρ κ₀ = θ κ₀) (hπ : ∀ i j, τ (θ κ₀ (w' i * w j)) = if i = j then 1 else 0)
    (hspan : ∀ x, θ κ₀ x ∈ Submodule.span 𝕜 (Set.range fun i => θ κ₀ (w i)))
    (hU : IsUnit (∑ i, θ κ₀ (w i) * θ κ₀ (w' i)))
    (hmem : ∀ᶠ κ in l, ∀ x, θ κ x ∈ LinearMap.range (θ κ₀).toLinearMap)
    (hker : ∀ᶠ κ in l, ∀ x, θ κ x = 0 → ρ κ x = 0) {s : Set F} (hs : s.Finite)
    (hgen : Algebra.adjoin 𝕜 s = ⊤) :
    ∃ U : 𝕜 → A, AnalyticAt 𝕜 U κ₀ ∧
      ∀ᶠ κ in 𝓝 κ₀, IsUnit (U κ) ∧ ∀ x, ρ κ x * U κ = U κ * θ κ x := by
  let Φ : Module.End 𝕜 (ι → 𝕜) ≃ₐ[𝕜] ((ι → 𝕜) →L[𝕜] (ι → 𝕜)) :=
    Module.End.toContinuousLinearMap (ι → 𝕜)
  have hg : AnalyticAt 𝕜 (fun κ => Φ (gram τ (θ κ) w w')) κ₀ := by
    simp only [gram, map_sum, map_smul]
    exact Finset.analyticAt_fun_sum _ fun i _ => Finset.analyticAt_fun_sum _ fun j _ =>
      (((LinearMap.toContinuousLinearMap τ).analyticAt _).comp (hθ _)).smul analyticAt_const
  have hg0 : gram τ (θ κ₀) w w' = 1 := gram_eq_one hπ
  have hunit : ∀ᶠ κ in 𝓝 κ₀, IsUnit (gram τ (θ κ) w w') := by
    have h1 : IsUnit (Φ (gram τ (θ κ₀) w w')) := by rw [hg0, map_one]; exact isUnit_one
    exact (hg.continuousAt.eventually (Units.isOpen.mem_nhds h1)).mono fun κ h =>
      (MulEquiv.isUnit_map Φ).mp h
  have hc (i j) : AnalyticAt 𝕜 (fun κ => coeff τ (θ κ) w w' i j) κ₀ := by
    let ev : ((ι → 𝕜) →L[𝕜] (ι → 𝕜)) →L[𝕜] 𝕜 :=
      (ContinuousLinearMap.proj i).comp (ContinuousLinearMap.apply 𝕜 (ι → 𝕜) (Pi.single j 1))
    have h1 : AnalyticAt 𝕜 (fun κ => Ring.inverse (Φ (gram τ (θ κ) w w'))) κ₀ := by
      refine AnalyticAt.comp (g := Ring.inverse) ?_ hg
      rw [hg0, map_one]; exact analyticAt_inverse 1
    refine ((ev.analyticAt _).comp h1).congr (hunit.mono fun κ hκ => ?_)
    obtain ⟨u, hu⟩ := hκ
    have h2 : Ring.inverse (Φ (gram τ (θ κ) w w')) = Φ (Ring.inverse (gram τ (θ κ) w w')) := by
      rw [← hu, Ring.inverse_unit]
      exact Ring.inverse_unit (Units.map Φ.toMonoidHom u)
    change ev (Ring.inverse (Φ (gram τ (θ κ) w w'))) = _
    rw [h2]; rfl
  have hA : AnalyticAt 𝕜 (fun κ => conjElt τ (θ κ) (ρ κ) w w') κ₀ := by
    simp only [conjElt, twist, dual, map_sum, map_smul]
    exact Finset.analyticAt_fun_sum _ fun i _ => (hρ _).mul
      (Finset.analyticAt_fun_sum _ fun j _ => (hc i j).smul (hθ _))
  have hA0 : IsUnit (conjElt τ (θ κ₀) (ρ κ₀) w w') := by
    rw [conjElt_of_gram_eq_one hg0, h0]; exact hU
  have hx (x) (_ : x ∈ s) : ∀ᶠ κ in 𝓝 κ₀, ρ κ x * conjElt τ (θ κ) (ρ κ) w w' =
      conjElt τ (θ κ) (ρ κ) w w' * θ κ x := by
    refine (((hρ x).mul hA).frequently_eq_iff_eventually_eq (hA.mul (hθ x))).mp ?_
    refine Frequently.filter_mono (Eventually.frequently ?_) hl
    filter_upwards [(hl.trans nhdsWithin_le_nhds) hunit, hmem, hker] with κ h1 h2 h3
    refine conjElt_intertwine h1 (fun i => θ κ₀ (w i)) (fun y => ?_) h3 x
    obtain ⟨y', hy'⟩ := h2 y
    rw [← hy']
    exact hspan y'
  refine ⟨_, hA, ?_⟩
  filter_upwards [(hs.eventually_all).mpr hx,
    hA.continuousAt.eventually (Units.isOpen.mem_nhds hA0)] with κ h1 h2
  exact ⟨h2, intertwine_of_adjoin hgen h1⟩

end QOU.KohnoBCD.Intertwiner
