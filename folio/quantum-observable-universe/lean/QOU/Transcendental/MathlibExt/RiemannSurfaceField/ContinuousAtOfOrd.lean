/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingNeZeroOfValues

set_option autoImplicit false

/-!
# Values of meromorphic functions: `continuousAt_of_ord`

Archimedean step: T3 `continuousAt_of_ord`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section maps

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]
  [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  {n : ℕ} {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G) {φ : X → Y} {e : MeroFun Y →ₐ[ℂ] MeroFun X}
  (he : ∀ p f, MeroFun.ordAt p (e f) = MeroFun.ordAt (φ p) f)

include hG

include he

/-- **A map that is given by an embedding of the fields is continuous.** -/
theorem continuousAt_of_ord (p : X) : ContinuousAt φ p := by
  obtain ⟨-, l, hl, -⟩ := hG.immersion (φ p)
  choose S hS hSa hSv using fun i => ((hasValue_map he).2 (hG.hasValue_quot hl i)).exists_lift
  have hSv' : ∀ᶠ x in 𝓝 p, ∀ i, HasValue (φ x) (hG.quot i l) (S i x) :=
    eventually_all.2 fun i => (hSv i).mono fun x hx => (hasValue_map he).1 hx
  have hSc : ∀ i, ContinuousAt (S i) p := fun i =>
    ((hSa i).continuousAt.comp ((chartAt ℂ p).continuousAt (mem_chart_source ℂ p))).congr (coordFun_chart p _)
  refine tendsto_iff_ultrafilter _ _ _ |>.2 fun U hU => ?_
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds (U.map φ) (by simp)
  have hy' : Tendsto φ U (𝓝 y) := hy
  suffices hyq : y = φ p by rwa [← hyq]
  refine hG.inj y (φ p) (G y y l / G (φ p) (φ p) l) (funext fun i => ?_)
  have h1 : ∀ᶠ x in (U : Filter X), G y (φ x) i = S i x * G y (φ x) l := by
    filter_upwards [hU hSv', hy'.eventually (hG.scale y)] with x hx hc
    obtain ⟨c, -, hc⟩ := hc
    have h2 := hG.ne_zero_of_values hl hx
    have h3 := (hx i).unique (hG.hasValue_quot h2 i)
    rw [hc, Pi.smul_apply, Pi.smul_apply, h3, smul_eq_mul, smul_eq_mul]
    field_simp
  have h2 : ∀ i, Tendsto (fun x => G y (φ x) i) U (𝓝 (G y y i)) := fun i => (hG.continuousAt_lift y i).tendsto.comp hy'
  have h3 := tendsto_nhds_unique (h2 i) ((((hSc i).tendsto.mono_left hU).mul (h2 l)).congr' (h1.mono fun x hx => hx.symm))
  rw [h3, hS, Pi.smul_apply, smul_eq_mul]
  ring

end maps

end RiemannSurfaceField
