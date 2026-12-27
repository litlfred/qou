import QOU.Core.FigureEightComplement
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.GluingCriterion
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.ThreeLobPiDivThree

/-!
# Two regular ideal tetrahedra glued as in the figure-eight knot complement

The space glued from the two tetrahedra of `figGluing` has a complete hyperbolic structure of finite volume, in which both tetrahedra are
regular ideal tetrahedra: all dihedral angles are `π/3`. The two volumes add up to `2 Cl₂(π/3)`.

**Why.** Give both tetrahedra the shape `w = e^{iπ/3}`. Then all shape parameters are `w`, and `w ^ 6 = 1`. The gluing criterion asks for
the product `1` around the edges and along the closed curves in the link of the vertex (`edgeProd_figGluing`, `curve_figGluing`).

Archimedean step: T3 `tetrahedra_hyperbolic`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.Core.RileyIdealTriangulations
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- The space glued from the two tetrahedra, without the vertices. -/
abbrev Tetrahedra := Glue.Space (Glue.ofGluing figGluing) ℝ 2

/-- **Two regular ideal tetrahedra form a complete hyperbolic space**, and their volumes add up to `2 Cl₂(π/3)`. -/
theorem tetrahedra_hyperbolic :
    ∃ (A : Set (OpenPartialHomeomorph Tetrahedra H3)) (φ : Fin 2 → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
      (∀ t, IsIdealTet (fun _ => Real.pi / 3) (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
        ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  -- the shape `w = e^{iπ/3}`
  set w : ℂ := Complex.exp ((Real.pi / 3 : ℝ) * Complex.I) with hw
  have hp := Real.pi_pos
  have w3 : w ^ 3 = -1 := by
    rw [hw, ← Complex.exp_nat_mul, ← Complex.exp_pi_mul_I]
    congr 1; push_cast; ring
  have him : 0 < w.im := by
    rw [hw, Complex.exp_ofReal_mul_I_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  have w2 : w ^ 2 - w + 1 = 0 := by
    have h1 : w + 1 ≠ 0 := fun h => by
      have := congrArg Complex.im h
      simp at this; exact him.ne' this
    exact (mul_eq_zero.1 (show (w + 1) * (w ^ 2 - w + 1) = 0 by linear_combination w3)).resolve_left h1
  have hw0 : w ≠ 0 := Complex.exp_ne_zero _
  have hw1 : 1 - w ≠ 0 := fun h => hw0 (by
    have : w = 1 := (sub_eq_zero.1 h).symm
    rw [this] at w2; norm_num at w2)
  have harg : Complex.arg w = Real.pi / 3 := by
    rw [hw, Complex.arg_exp_mul_I, toIocMod_eq_self]
    constructor <;> linarith
  have hz : IsShape (fun _ : Fin 2 × Fin 3 => w) := fun _ => by
    refine ⟨him, ?_, ?_⟩
    · show w = 1 / (1 - w)
      rw [eq_div_iff hw1]; linear_combination -w2
    · show w = (w - 1) / w
      rw [eq_div_iff hw0]; linear_combination w2
  have w6 : w ^ 6 = 1 := by linear_combination (w ^ 3 - 1) * w3
  let u : ℂˣ := Units.mk0 w hw0
  have hu : u ^ 6 = 1 := Units.ext (by rw [Units.val_pow_eq_pow_val]; exact w6)
  obtain ⟨-, A, hA, ⟨φ, hφ, hφA⟩, hiff, -, -, hvol⟩ :=
    gluing_criterion figGluing_wellFormed (fun i j => by
      have : ∀ i j : Fin 2, i = j ∨ ∃ k, (figGluing.partner i k).1 = j := by decide
      exact (this i j).elim (fun h => h ▸ .refl) fun h => .single h)
      (by decide) onDifferentEdges_figEdges hz fun φ hφ => edgeProd_figGluing w w6 hφ
  have hφ' : ∀ t, IsIdealTet (fun _ => Real.pi / 3) (φ t) := fun t => harg ▸ hφ t
  refine ⟨A, φ, hA, hvol ((hiff {c | IsClosedCurve figGluing c.1 c.2} (fun s N hs => ?_) fun c hc => hc).2 fun c hcl => ?_),
    hφ', hφA, ?_⟩
  · exact AddSubgroup.mem_sup_left (AddSubgroup.subset_closure ⟨(s, N), hs, rfl⟩)
  · have := congrArg ((↑) : ℂˣ → ℂ) (curve_figGluing u hu hcl)
    rw [Units.coe_prod] at this
    simp only [Units.val_zpow_eq_zpow_val] at this
    exact this
  · have hv : ∀ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := fun t => by
      rw [(vol_range_of_isIdealTet (fun _ => by positivity) (by ring) (hφ' t)).2, ← BlochWignerLobachevsky.three_Lob_pi_div_three]
      congr 1
      simp only [BlochWignerLobachevsky.Lob]
      ring
    rw [Finset.sum_congr rfl fun t _ => hv t, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      ENNReal.ofReal_mul (by norm_num)]
    norm_num

end QOU.Core.FigureEightComplement
