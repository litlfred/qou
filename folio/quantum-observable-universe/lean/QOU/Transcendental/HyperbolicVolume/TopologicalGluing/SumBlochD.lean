import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.SignedVolume
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm.IVolEqBlochD

/-!
# The Bloch–Wigner sum of an ideal triangulation is the volume

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, glued from ideal tetrahedra whose lifts have ideal vertices `pt (c i v)`.
Let `z i` be the shape of the tetrahedron `i`: an element of `SL₂(ℂ)` takes `∞, 0, 1, z i` to its vertices. The shapes may
have positive, zero or negative imaginary part. If two vertices of the tetrahedron coincide, put `z i = 0`. Then `∑ D(z i)` is the volume of `M`, up to one sign for the orientation of
the gluing.

The shapes are those of the tetrahedra in `H³`. A solution of the gluing equations alone can belong to another representation
of the group, and then its sum is the volume of that representation.

Archimedean step: T3 CuspSystem.sum_blochD_triangulation
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics TopologicalGluing TruncatedTetrahedron
  QOU.Archimedean.FiveTermProof MathlibExt.StraightDegree

/-- **The Bloch–Wigner sum of any ideal triangulation is the volume, up to one sign.** -/
theorem CuspSystem.sum_blochD_triangulation {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)] [MeasurableSpace (GluedSimplices G)]
    [BorelSpace (GluedSimplices G)] {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure (GluedSimplices G)} (hμ : Descends p H3.vol μ)
    {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i)) (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x))
    {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0)
    {z : Fin n → ℂ} (hz : ∀ i, (∃ g : SL2, pt ∘ c i = smulB g ∘ ![none, some 0, some 1, some (z i)]) ∨
      ¬ Function.Injective (pt ∘ c i) ∧ z i = 0) :
    μ univ ≠ ⊤ ∧ (∑ i, blochD (z i) = (μ univ).toReal ∨ ∑ i, blochD (z i) = -(μ univ).toReal) := by
  have e0 : ∀ w : ℂ, iVol ![none, some 0, some 1, some w] = blochD w := fun w => by
    rw [iVol_eq_blochD, sub_zero, sub_zero, div_one]
  have e : ∀ i, iVol (pt ∘ c i) = blochD (z i) := fun i => by
    obtain ⟨g, hg⟩ | ⟨hi, h0⟩ := hz i
    · rw [hg, (iVol_symmetry _).2.1, e0]
    · rw [(iVol_symmetry _).1 hi, h0, ← e0, (iVol_symmetry _).1]
      exact fun h => absurd (@h 1 3 rfl) (by decide)
  have := h.sum_iVol_triangulation hfree hG hc hs hp hμ hsc hps hend
  rwa [Finset.sum_congr rfl fun i _ => e i] at this

end QOU.HyperbolicVolume

end
