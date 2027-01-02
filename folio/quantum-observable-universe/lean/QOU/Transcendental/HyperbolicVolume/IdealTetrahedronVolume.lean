import QOU.Transcendental.HyperbolicVolume.MaxVolume
import QOU.Transcendental.HyperbolicVolume.Degenerate
import QOU.Transcendental.MathlibExt.LobachevskyMultiplication.LobEqNegIntegral
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobDuplication

set_option autoImplicit false

/-!
# The volume of an ideal tetrahedron

The statements of `HyperbolicVolume.Milnor`, `Shape`, `FourVertex`, `Degenerate` and `MaxVolume`
as one theorem, for the set `idealTet v` with vertices `v 0, …, v 3` in `ℂ ∪ {∞}`.

Archimedean step: T3 `ideal_tetrahedron_volume`

-- Ref: [milnor1982] J. Milnor, *Hyperbolic geometry: the first 150 years*, Bull. AMS 6 (1982).
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof BlochWignerLobachevsky
open scoped Real

namespace QOU.HyperbolicVolume

/-- **The volume of an ideal tetrahedron.** The function `Λ(θ) = −∫₀^θ log|2 sin u| du = Cl₂(2θ)/2` is odd,
has period `π` and satisfies `Λ(2θ) = 2Λ(θ) + 2Λ(θ + π/2)`. The Bloch–Wigner
function `D` is `Λ(arg z) + Λ(arg 1/(1−z)) + Λ(arg(1−1/z)) > 0` for `Im z > 0`, changes its sign
under conjugation and is `0` on the real line. With these functions:

1. three finite vertices on a circle, cutting it into arcs `2α, 2β, 2γ`, and `∞`: the volume is
   `Λ(α) + Λ(β) + Λ(γ)`;
2. vertices `∞, u₁, u₂, u₃`: it is `|D((u₃ − u₁)/(u₂ − u₁))|`;
3. vertices `a, b, c, d`: it is `|D((a − c)(b − d)/((a − b)(c − d)))|`;
4. it is `0` when the four null vectors of the vertices are linearly dependent;
5. it is at most `Cl₂(π/3) = D(e^{iπ/3})`, and equality forces four distinct vertices with
   cross-ratio `e^{±iπ/3}`. -/
theorem ideal_tetrahedron_volume :
    (∀ θ : ℝ, Lob θ = -∫ u in (0 : ℝ)..θ, Real.log |2 * Real.sin u|) ∧
    (∀ θ : ℝ, Lob (-θ) = -Lob θ ∧ Lob (θ + π) = Lob θ ∧
      Lob (2 * θ) = 2 * Lob θ + 2 * Lob (θ + π / 2)) ∧
    (∀ z : ℂ, 0 < z.im → 0 < blochD z ∧
      blochD z = Lob (arg z) + Lob (arg (1 / (1 - z))) + Lob (arg (1 - 1 / z))) ∧
    (∀ z : ℂ, blochD ((starRingEnd ℂ) z) = -blochD z) ∧ (∀ x : ℝ, blochD x = 0) ∧
    (∀ (o : ℂ) (R ψ α β γ : ℝ), 0 < R → 0 < α → 0 < β → 0 < γ → α + β + γ = π →
      H3.vol (idealTet ![none, some (o + R * exp ((ψ : ℂ) * I)),
          some (o + R * exp (((ψ + 2 * α : ℝ) : ℂ) * I)),
          some (o + R * exp (((ψ + 2 * α + 2 * β : ℝ) : ℂ) * I))])
        = ENNReal.ofReal (Lob α + Lob β + Lob γ)) ∧
    (∀ u1 u2 u3 : ℂ, u1 ≠ u2 → H3.vol (idealTet ![none, some u1, some u2, some u3])
        = ENNReal.ofReal |blochD ((u3 - u1) / (u2 - u1))|) ∧
    (∀ a b c d : ℂ, a ≠ b → a ≠ d → b ≠ d → c ≠ d →
      H3.vol (idealTet ![some a, some b, some c, some d])
        = ENNReal.ofReal |blochD ((a - c) * (b - d) / ((a - b) * (c - d)))|) ∧
    (∀ v : Fin 4 → Option ℂ, det4 (liftB ∘ v) = 0 → H3.vol (idealTet v) = 0) ∧
    (∀ v : Fin 4 → Option ℂ,
      H3.vol (idealTet v) ≤ ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (π / 3))) ∧
    (∀ v : Fin 4 → Option ℂ,
      H3.vol (idealTet v) = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (π / 3)) →
        Function.Injective v) ∧
    (∀ u1 u2 u3 : ℂ, u1 ≠ u2 →
      (H3.vol (idealTet ![none, some u1, some u2, some u3])
          = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (π / 3)) ↔
        ((u3 - u1) / (u2 - u1) = ωReg ∨ (u3 - u1) / (u2 - u1) = (starRingEnd ℂ) ωReg))) ∧
    (∀ a b c d : ℂ, a ≠ b → a ≠ d → b ≠ d → c ≠ d →
      (H3.vol (idealTet ![some a, some b, some c, some d])
          = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (π / 3)) ↔
        ((a - c) * (b - d) / ((a - b) * (c - d)) = ωReg ∨
          (a - c) * (b - d) / ((a - b) * (c - d)) = (starRingEnd ℂ) ωReg))) := by
  rw [← blochD_ω_eq_Cl_2]
  refine ⟨LobachevskyMultiplication.Lob_eq_neg_integral, 
    fun θ => ⟨Lob_neg θ, IdealTetrahedronConcavity.Lob_add_pi θ,
      IdealTetrahedronConcavity.Lob_duplication θ⟩,
    fun _ hz => ⟨blochD_pos' hz, blochD_eq_lob hz⟩, blochD_conj, blochD_ofReal,
    ?_, fun _ _ _ h => vol_idealTet_infty h,
    fun _ _ _ _ h1 h2 h3 h4 => vol_idealTet h1 h2 h3 h4, fun _ h => vol_idealTet_eq_zero_of_det h,
    vol_idealTet_le, fun _ h => injective_of_vol_idealTet_eq h,
    fun _ _ _ h => vol_idealTet_infty_eq_iff h,
    fun _ _ _ _ h1 h2 h3 h4 => vol_idealTet_eq_iff h1 h2 h3 h4⟩
  intro o R ψ α β γ hR hα hβ hγ hs
  have h12 : ψ < ψ + 2 * α := by linarith
  have h23 : ψ + 2 * α < ψ + 2 * α + 2 * β := by linarith
  have h31 : ψ + 2 * α + 2 * β < ψ + 2 * π := by linarith
  have hn : ∀ x : ℝ, ‖(o + R * exp ((x : ℂ) * I)) - o‖ = R := fun x => by
    rw [add_sub_cancel_left, norm_R_exp hR]
  have hor : 0 < cross ((o + R * exp (((ψ + 2 * α : ℝ) : ℂ) * I)) - (o + R * exp ((ψ : ℂ) * I)))
      ((o + R * exp (((ψ + 2 * α + 2 * β : ℝ) : ℂ) * I)) - (o + R * exp ((ψ : ℂ) * I))) := by
    have := inscribed_area_pos (o := o) hR h12 h23 h31
    have e : ∀ v1 v2 v3 : ℂ, cross (v2 - v1) (v3 - v1)
        = cross (v1 - o) (v2 - o) + cross (v2 - o) (v3 - o) + cross (v3 - o) (v1 - o) := by
      intro v1 v2 v3; simp only [cross_eq, sub_re, sub_im]; ring
    rw [e]; exact this
  rw [idealTet_infty_eq (hn _) (hn _) (hn _) hor]
  refine (vol_idealTetrahedron (o := o) hR h12 h23 h31).trans ?_
  congr 1
  simp only [Lob]
  rw [show ψ + 2 * α - ψ = 2 * α by ring,
    show ψ + 2 * α + 2 * β - (ψ + 2 * α) = 2 * β by ring,
    show ψ + 2 * π - (ψ + 2 * α + 2 * β) = 2 * γ by linarith]

end QOU.HyperbolicVolume
