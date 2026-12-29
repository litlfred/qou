import QOU.Transcendental.HyperbolicVolume.Smearing.Connected
import QOU.Transcendental.HyperbolicVolume.Cusped.SumVolume
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HalfTileSign
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.SumLabels
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileClass

/-!
# The signed volumes of an ideal triangulation add up to the volume

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, and let `M` be glued from ideal tetrahedra by an oriented gluing. The
triangulation is only topological: the tetrahedra need not be geodesic. Straighten each tetrahedron to the ideal tetrahedron
of `H³` with the same ideal vertices. The straight tetrahedra may be flat or have negative orientation, and they may overlap.
Then the sum of their signed volumes is the volume of `M`, up to one sign for the orientation of the gluing, and the volume
of `M` is finite.

**Why.** The small simplices of a fine subdivision, away from the ideal vertices, form a cycle relative to the cusps
(`tileCycle_spec`). At the centre of one tetrahedron it is `1` or `-1` times the orientation, so everywhere
(`exists_unit_class`, `exists_sign_halfTile`). The ideal volume of a relative fundamental cycle is the volume of `M`
(`CuspSystem.exists_cuspMap_sum_iVol`), and for this cycle it is the sum over the tetrahedra (`sum_iVol_tileCycle`).

Archimedean step: T3 CuspSystem.sum_iVol_triangulation
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Finsupp Set MeasureTheory QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics TopologicalGluing
  MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality
  MathlibExt.CycleClass MathlibExt.FundamentalClass MathlibExt.LimitSection

/-- **The signed volumes of any ideal triangulation add up to the volume, up to one sign.** -/
theorem CuspSystem.sum_iVol_triangulation {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)] [MeasurableSpace (GluedSimplices G)]
    [BorelSpace (GluedSimplices G)] {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure (GluedSimplices G)} (hμ : Descends p H3.vol μ)
    {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i)) (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x))
    {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0) :
    μ univ ≠ ⊤ ∧ (∑ i, iVol (pt ∘ c i) = (μ univ).toReal ∨ ∑ i, iVol (pt ∘ c i) = -(μ univ).toReal) := by
  obtain ⟨⟨i, -⟩, -⟩ := Quot.exists_rep (p basePt)
  haveI : Nonempty S := ⟨c i 0⟩
  haveI : PreconnectedSpace (GluedSimplices G) :=
    ⟨by rw [← range_eq_univ.2 hs]; exact isPreconnected_range p.continuous⟩
  have hq : Hyperbolic.geom.Quot H3.vol p :=
    { cov := hc, surj := hs
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ),
          fun z => (congrArg p (h.act γ z)).trans ((hp z _).2 ⟨γ, rfl⟩).symm, (h.act γ y).trans hγ⟩ }
  obtain ⟨o, ho, -⟩ := hq.cover.exists_orientation (k := ℝ) Hyperbolic.full
  obtain ⟨k, hk, hkB, hv⟩ := h.exists_cuspMap_sum_iVol hfree hc hs hp hμ ho
  choose l hl using fun σ : C(Δ 3, GluedSimplices G) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  obtain ⟨r₁, h1⟩ := sum_iVol_tileCycle h hG hc hp hsc hps hend hk hkB hl
  have hloc := Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs
  obtain ⟨δ, hδ, hK⟩ := exists_unit_class ℝ hG i (E := EuclideanSpace ℝ (Fin 3)) (by simp) hloc o
  obtain ⟨r₂, h2⟩ := hK _ ((h.cuspCore_props hc hs hp).1 0)
  -- the unit is a sign
  have hsign : (δ : ℝ) = 1 ∨ (δ : ℝ) = -1 := by
    obtain ⟨x, hx⟩ := hs (Quot.mk _ (i, centre))
    obtain ⟨τ, H, -⟩ := Hyperbolic.full.exists_marks hc.isLocalHomeomorph x isOpen_univ (mem_univ _)
    rw [hx] at H
    obtain ⟨ε, hε, hεc⟩ := exists_sign_halfTile i Hyperbolic.full hc.isLocalHomeomorph hs H
    have e1 := (hδ (tileCycle_centre ℝ G i).1).symm.trans (hεc (tileCycle_centre ℝ G i).1)
    rw [← ho _ τ x H] at e1
    obtain ⟨U, hU, hxU, ⟨f⟩⟩ := hloc (Quot.mk _ (i, centre))
    obtain ⟨e⟩ := manifold_local_top ℝ hU hxU f (n := 2) (by simp)
    rwa [(bijective_smul_of_span e (o.gen _)).1 e1]
  have hsq : (δ : ℝ) * δ = 1 := by rcases hsign with h | h <;> rw [h] <;> norm_num
  -- the cycle with the right sign represents the orientation
  have h3 := h1 _ (le_max_left r₁ r₂)
  obtain ⟨hu, h4⟩ := h2 _ (le_max_right r₁ r₂)
  obtain ⟨h5, h6⟩ := hv l hl ((δ : ℝ) • ⟨tileCycle ℝ G (max r₁ r₂), hu⟩) fun x hx => by
    rw [map_smul, map_smul, restrict_relCls, h4 x hx, smul_smul, hsq, one_smul]
  refine ⟨h6, ?_⟩
  have h7 : (((δ : ℝ) • tileCycle ℝ G (max r₁ r₂)).sum fun σ a => a * iVol (pt ∘ k ∘ vts (l σ))) =
      δ * ∑ i, iVol (pt ∘ c i) := by
    rw [← h3, Finsupp.sum_smul_index fun _ => zero_mul _, Finsupp.mul_sum]
    exact Finsupp.sum_congr fun _ _ => mul_assoc _ _ _
  have h8 : δ * ∑ i, iVol (pt ∘ c i) = (μ univ).toReal := h7.symm.trans h5
  rcases hsign with h | h <;> rw [h] at h8
  · exact .inl (by rw [← h8, one_mul])
  · exact .inr (by rw [← h8]; ring)

end QOU.HyperbolicVolume

end
