import QOU.Transcendental.HyperbolicVolume.Cusped.FiniteMeets
import QOU.Transcendental.HyperbolicVolume.Cusped.IdealVertices
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.OrbitDegree
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes

/-!
# The signed volume of an ideal cycle is its degree times `Vol(M)`

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, and let `z` be a cycle modulo `Γ` of tetrahedra with vertices at
the cusps. The tetrahedra may be flat, may have either orientation, and may overlap. `signedCount` counts the
translates of a tetrahedron that contain a point, with the sign of the orientation. The count of `z` is the same number
`c` at almost every point, and the signed volume of `z` is `c · Vol(M)`.

An ideal triangulation of `M` whose tetrahedra are straightened gives such a cycle.

Archimedean step: T3 CuspSystem.exists_volume_eq_degree_mul
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree MathlibExt.OrderedConeCocycle
  MathlibExt.OrbitChains

/-- The number of translates of the ideal tetrahedron on the cusps `s` that contain `y`, counted with orientation. -/
def signedCount (Γ : Type) {S : Type} [Group Γ] [MulAction Γ S] (pt : S → Option ℂ) (s : Fin 4 → S) (y : H3) : ℤ :=
  ∑ᶠ γ : Γ, (idealTet (pt ∘ (γ • s))).indicator
    (fun _ => ((SignType.sign (det4 (liftB ∘ pt ∘ (γ • s))) : SignType) : ℤ)) y

/-- **The signed volume of an ideal cycle is its degree times the volume of the manifold.** -/
theorem CuspSystem.exists_volume_eq_degree_mul {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite)
    {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol) {z : C ℝ S 4} (hz : d ℝ S 3 z ∈ rel ℝ Γ S 3) :
    ∃ c : ℝ, (∀ᵐ y ∂H3.vol, (z.sum fun s a => a * (signedCount Γ pt s y : ℝ)) = c) ∧
      (z.sum fun s a => a * iVol (pt ∘ s)) = c * (H3.vol F).toReal := by
  haveI : Countable Γ := by
    have hu : (univ : Set Γ) = ⋃ n : ℕ, {γ : Γ | dist basePt (γ • basePt) ≤ n} := by
      ext γ
      simpa using exists_nat_ge (dist basePt (γ • basePt))
    exact countable_univ_iff.1 (hu ▸ countable_iUnion fun n => (hd n).countable)
  have hc : ∀ (s : Fin 4 → S) (y : H3), liftH y ∈ cone (K := ℝ) (liftB ∘ pt ∘ s) ↔ y ∈ idealTet (pt ∘ s) := by
    intro s y
    constructor
    · rintro ⟨r, hr, c, hc, e⟩
      refine ⟨fun i => r⁻¹ * c i, fun i => mul_nonneg (inv_nonneg.2 hr.le) (hc i), ?_⟩
      rw [show liftH y = r⁻¹ • r • liftH y by rw [smul_smul, inv_mul_cancel₀ hr.ne', one_smul]]
      refine (congrArg _ e).trans ?_
      rw [Finset.smul_sum]
      exact Finset.sum_congr rfl fun i _ => smul_smul _ _ _
    · rintro ⟨c, hc, e⟩
      exact ⟨1, one_pos, c, hc, (one_smul ℝ _).trans e⟩
  have hcount : ∀ s y, orbitDeg Γ Hyperbolic.geom.ω h.ideal.b s (Hyperbolic.geom.L y) = signedCount Γ pt s y :=
    fun s y => finsum_congr fun γ => by
      by_cases hy : y ∈ idealTet (pt ∘ (γ • s))
      · rw [Set.indicator_of_mem hy]
        exact deg_of_mem ((hc _ _).2 hy)
      · rw [Set.indicator_of_notMem hy]
        exact deg_of_notMem fun hy' => hy ((hc _ _).1 hy')
  obtain ⟨c, h1, h2⟩ := h.ideal.exists_degree Hyperbolic.nullPlanes
    (fun y y' m t _ => h.finite_meets hd y y' t) hF hz
  refine ⟨c, ?_, ?_⟩
  · simpa only [hcount] using h1
  · simpa only [h.vol_ideal] using h2

end QOU.HyperbolicVolume
