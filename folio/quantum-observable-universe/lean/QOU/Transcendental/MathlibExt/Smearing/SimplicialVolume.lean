/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.Smearing.SmearedCycle
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCount
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCochain
import QOU.Transcendental.MathlibExt.StraightDegree.SymSignedVolume
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCocycle
import QOU.Transcendental.MathlibExt.StraightDegree.MarkedFundamental

/-!
# `V · ‖M‖ ≤ Vol(M)` for quotients of a geometry

Let `Y` be a geometry with straight simplices whose signed volume has robust values up to `V` under
a unimodular group `G` of symmetries, and let `M = Γ\Y` be a closed connected quotient by a group
acting freely through elements of `G`. Then the simplicial volume of `M` satisfies `V ‖M‖ ≤ Vol(M)`
(`Geom.Quot.mul_gromovNorm_fund_le`). This is the converse of `Geom.Quot.volume_le_gromovNorm`.

The general inequality `Straight.mul_gromovNorm_le` applies, because the top homology of `M` is
spanned by the fundamental class, and because the volume cochain of `M` has value `Vol(M)` on it.

Archimedean step: T3 Geom.Quot.mul_gromovNorm_fund_le
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.CycleClass MathlibExt.FundamentalClass
  MathlibExt.LocalHomology MathlibExt.Smearing MathlibExt.RelativeChains
  MathlibExt.MayerVietorisChains

variable {G Γ Y M : Type} [Group G] [MeasurableSpace G] [MeasurableMul G] (η : Measure G)
  [η.IsMulLeftInvariant] [η.IsMulRightInvariant] [NeZero η] [Group Γ] [MetricSpace Y]
  [ProperSpace Y] [Nonempty Y] [MeasurableSpace Y] [BorelSpace Y] [MulAction G Y]
  [IsIsometricSMul G Y] [MulAction Γ Y] [TopologicalSpace M] [T2Space M] [CompactSpace M]
  [ConnectedSpace M] [MeasurableSpace M] [BorelSpace M] {p : C(Y, M)} {m : ℕ}
  {W : Type} [NormedAddCommGroup W] [NormedSpace ℝ W]
  {g : Geom (m + 1) W Y} {ν : Measure Y}

/-- **The upper bound for the simplicial volume of a quotient.** -/
theorem Geom.Quot.mul_gromovNorm_fund_le (h : g.Quot ν p) (hg : g.Full) (hν : g.NullPlanes ν)
    (hf : g.FinHull ν) {μ : Measure M} (hμ : Descends p ν μ) {o : Orientation ℝ M m}
    (ho : ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x), o.μ y = H.cls)
    {z : absCyc (X := M) (k := ℝ) m} (hz : absCls m z = h.cover.fund hg o)
    (S : Straight Γ Y) (hp : ∀ y y', p y = p y' ↔ ∃ a : Γ, a • y = y')
    (hfree : ∀ (a : Γ) (y : Y), a • y = y → a = 1)
    (hlift : ∀ a : Γ, ∃ b : G, ∀ y : Y, b • y = a • y)
    (hsym : ∀ b : G, ∃ f : Y ≃ₜ Y, g.Sym ν f ∧ ∀ y, f y = b • y)
    (hmeas : ∀ y : Y, Measurable fun b : G => b • y)
    (hfin : ∀ (y y' : Y) r, η {b : G | dist (b • y) y' ≤ r} ≠ ⊤)
    {V : ℝ} (hV : Robust G (g.svol ν univ) V) :
    V * GromovNorm.gromovNorm (TopCat.of M) (m + 1)
      (GromovSingularChains.toGromov ℝ M (m + 1) z.1) ≤ (μ univ).toReal := by
  obtain ⟨I, hI⟩ := h.exists_cochain
  have hcount := (h.count hν hf hI hμ z (h.cover.marks_of_fund hg ho hz)).1
  have hloc := h.cov.isLocalHomeomorph
  have hne : Nonempty M := inferInstance
  have key := S.mul_gromovNorm_le (n := m) η hloc.isOpenMap h.surj (fun y => by
      obtain ⟨e, hy, he⟩ := hloc y
      obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 e.open_source y hy
      exact ⟨r, hr, by rw [he]; exact e.injOn.mono hb⟩) hp hfree hlift hmeas hfin
    (s := g.svol ν univ) (fun b w => by
      obtain ⟨f, hs, hfb⟩ := hsym b
      rw [← hs.svol (B := univ) rfl w]
      exact congrArg _ (funext fun i => (hfb _).symm))
    (Φ := I univ) (h.cochain_sbd hν hf hI univ) (fun w => by
      refine (hI univ _).trans ?_
      rw [preimage_univ]
      exact congrArg _ (funext fun i => S.vertex _ w i)) hV z fun z' => by
        obtain ⟨r, hr⟩ := (bijective_smul_fundamentalClass
          (E := EuclideanSpace ℝ (Fin (m + 1))) (by simp) (hg.exists_chart_quot hloc h.surj) o).2
          (absCls m z')
        have h0 : absCls m (z' - r • z) = 0 := by
          rw [map_sub, map_smul, hz, sub_eq_zero]; exact hr.symm
        obtain ⟨c, hc⟩ := (cls_eq_zero_iff _ m _).1 h0
        rw [fullCpx_d] at hc
        exact ⟨r, c, (sub_eq_iff_eq_add'.1 (show z'.1 - r • z.1 = sbd (m + 1) c from hc.symm))⟩
  rwa [hcount, abs_of_nonneg ENNReal.toReal_nonneg] at key

end MathlibExt.StraightDegree
