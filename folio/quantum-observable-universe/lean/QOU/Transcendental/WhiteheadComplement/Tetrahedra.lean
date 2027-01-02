import QOU.Core.WhiteheadShapes
import QOU.Transcendental.HyperbolicVolume.Angled.ArgShape
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.GluingCriterion
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeRelation
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPiDivTwo

/-!
# Four ideal tetrahedra of the shape `i`, glued as in the Whitehead link complement

The space glued from the four tetrahedra of `whGluing` has a complete hyperbolic structure of finite volume, in which all four tetrahedra are ideal tetrahedra with the
shape `i`: the dihedral angles are `π/2`, `π/4` and `π/4`. The volumes add up to `4 Cl₂(π/2)`.

**Why.** All first shape parameters are `i`, and `i ^ 2 + 1 = 0`. So no closed curve in the links of the vertices has holonomy (`complete_iff`), and the gluing criterion
applies. The equations around the edges are among these (`edgeProd_of_curves`).

Archimedean step: T3 `tetrahedra_hyperbolic`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.3 and Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- The space glued from the four tetrahedra, without the vertices. -/
abbrev Tetrahedra := Glue.Space (Glue.ofGluing whGluing) ℝ 2

/-- The dihedral angles of an ideal tetrahedron of the shape `i`. -/
noncomputable def whAngle : Fin 3 → ℝ := ![Real.pi / 2, Real.pi / 4, Real.pi / 4]

/-- **Four ideal tetrahedra of the shape `i` form a complete hyperbolic space.** -/
theorem tetrahedra_hyperbolic :
    ∃ (A : Set (OpenPartialHomeomorph Tetrahedra H3)) (φ : Fin 4 → Point (Fin 4) ℝ 2 → H3),
      IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧ (∀ t, IsIdealTet whAngle (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source → ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      (∀ t, shape (fun e : Fin 4 × Fin 3 => whAngle e.2) (t, 0) = Complex.I) ∧
      ∑ t, H3.vol (Set.range (φ t)) =
        ENNReal.ofReal (4 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 2)) := by
  have hpi := Real.pi_pos
  let p : Fin 4 × Fin 3 → ℝ := fun e => whAngle e.2
  have hp : ∀ i c, 0 < p (i, c) := fun i c => by
    change 0 < whAngle c
    fin_cases c
    · show 0 < Real.pi / 2; linarith
    · show 0 < Real.pi / 4; linarith
    · show 0 < Real.pi / 4; linarith
  have hs : whAngle 0 + whAngle 1 + whAngle 2 = Real.pi := by
    show Real.pi / 2 + Real.pi / 4 + Real.pi / 4 = _
    ring
  have ht : ∀ i, ∑ c, p (i, c) = Real.pi := fun i => (Fin.sum_univ_three _).trans hs
  have im : ∀ i c, 0 < (shape p (i, c)).im := fun i c => (arg_shape hp ht i c).1
  have hne : ∀ e, shape p e ≠ 0 := fun e h => by
    have := im e.1 e.2
    rw [show shape p (e.1, e.2) = 0 from h] at this
    exact this.ne rfl
  have hI : ∀ i, shape p (i, 0) = Complex.I := fun i => by
    rw [shape, show p (i, 0 + 1) = Real.pi / 4 from rfl, show p (i, 0 + 2) = Real.pi / 4 from rfl, show p (i, 0) = Real.pi / 2 from rfl,
      div_self (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)).ne', Complex.ofReal_one, one_mul]
    push_cast
    exact Complex.exp_pi_div_two_mul_I
  let x : Fin 4 × Fin 3 → ℂˣ := fun e => Units.mk0 (shape p e) (hne e)
  have hx : ∀ i c, (1 - (x (i, c) : ℂ)) * x (i, c + 1) = 1 := one_sub_shape_mul hp ht
  have hcurve := (complete_iff hx).2 ⟨fun i => Units.ext ((hI i).trans (hI 0).symm), by
    change shape p (0, 0) ^ 2 + 1 = 0
    rw [hI, Complex.I_sq]; ring⟩
  have hz : IsShape (shape p) := fun i => by
    have h1 := hx i 0
    have h2 := hx i 1
    change (1 - shape p (i, 0)) * shape p (i, 1) = 1 at h1
    change (1 - shape p (i, 1)) * shape p (i, 2) = 1 at h2
    have h0 : 1 - shape p (i, 0) ≠ 0 := left_ne_zero_of_mul_eq_one h1
    refine ⟨im i 0, eq_one_div_of_mul_eq_one_right h1, (eq_div_iff (hne _)).2 ?_⟩
    linear_combination (-shape p (i, 2)) * h1 + (shape p (i, 0) - 1) * h2
  obtain ⟨-, A, hA, ⟨φ, hφ, hφA⟩, hiff, -, -, hvol⟩ :=
    gluing_criterion whGluing_wellFormed (fun i j => by
      have : ∀ i j : Fin 4, i = j ∨ (∃ k, (whGluing.partner i k).1 = j) ∨ ∃ m, (∃ k, (whGluing.partner i k).1 = m) ∧ ∃ k, (whGluing.partner m k).1 = j := by decide
      rcases this i j with rfl | h | ⟨m, h, h'⟩
      · exact .refl
      · exact .single h
      · exact .tail (.single h) h')
      (by decide) onDifferentEdges_whEdges hz fun φ hφ => by
        have := congrArg Units.val (edgeProd_of_curves whGluing_wellFormed (x := x) hcurve hφ)
        rwa [edgeProd, Units.coe_prod] at this
  have hφ' : ∀ t, IsIdealTet whAngle (φ t) := fun t => by
    have := hφ t
    simp only [(arg_shape hp ht t _).2] at this
    exact this
  refine ⟨A, φ, hA, hvol ((hiff {c | IsClosedCurve whGluing c.1 c.2} (fun s N hs => ?_) fun c hc => hc).2 fun c hcl => ?_), hφ', hφA, hI, ?_⟩
  · exact AddSubgroup.mem_sup_left (AddSubgroup.subset_closure ⟨(s, N), hs, rfl⟩)
  · have h1 := hcurve c.1 c.2 hcl
    have h2 : ∏ j ∈ Finset.range c.2, x (c.1 j).corner ^ (c.1 j).turn = 1 := h1
    have := congrArg ((↑) : ℂˣ → ℂ) h2
    rw [Units.coe_prod] at this
    simp only [Units.val_zpow_eq_zpow_val] at this
    exact this
  · rw [Finset.sum_congr rfl fun t _ => (vol_range_of_isIdealTet (fun c => hp 0 c) hs (hφ' t)).2, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, ENNReal.ofReal_mul (by norm_num)]
    congr 2
    · norm_num
    · show BlochWignerLobachevsky.Lob (Real.pi / 2) + BlochWignerLobachevsky.Lob (Real.pi / 4) + BlochWignerLobachevsky.Lob (Real.pi / 4) = _
      rw [BlochWignerLobachevsky.Lob_pi_div_two, BlochWignerLobachevsky.Lob, show 2 * (Real.pi / 4) = Real.pi / 2 by ring]
      ring

end QOU.Core.WhiteheadComplement
