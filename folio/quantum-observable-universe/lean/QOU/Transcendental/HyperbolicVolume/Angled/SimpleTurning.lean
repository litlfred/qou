import QOU.Core.CuspLinkCurve
import QOU.Transcendental.HyperbolicVolume.Angled.LogShape
import QOU.Transcendental.HyperbolicVolume.Angled.TileShape
import QOU.Transcendental.HyperbolicVolume.Angled.TileTurning

/-!
# The holonomy of a simple curve has imaginary part zero

Let the ideal tetrahedra be placed as in Poincaré's theorem, and let a curve through the tiles of a developed cusp link be
simple, with a lift that is not closed. The signed sum of the angles that it cuts off is zero: the side through which it leaves
a tile is the side of entry times the shape parameter of the corner, or its inverse, and the sides have total turning
zero (`sum_arg_side_eq_zero`).

Archimedean step: T3 sum_turn_angle_eq_zero

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.3, 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.AngledGluing QOU.Core.CuspWalk
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient
open QOU.Core QOU.Core.CuspLinkPolygon QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The angles that a simple curve cuts off have signed sum zero.** -/
theorem sum_turn_angle_eq_zero {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions)
    (hp : IsAngled D.toGluing Real.pi D.angleOf) {c₀ : Fin n × Fin 4} {g₀ : SL2C}
    {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (D.vtx c₀) = (μ₀, 0)) {N : ℕ} {τ : ℂ}
    (C : TileCurve (G := D.toGluing) (pair := D.pair) (c₀ := c₀) D.vtx g₀ N τ)
    (h0 : ∑ i ∈ Finset.range N, Complex.arg (C.E (i + 1) / C.E i) = 0)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x))
    (ho : ∀ j : LinkIdx D.toGluing D.pair c₀, LinkOriented D.vtx g₀ j)
    {s : ℕ → Seg n} (hN : s N = s 0) (hc : ∀ i, (C.J i).1.1 = ((s i).tet, (s i).v))
    (hin : ∀ i, C.kin i = (s i).enter) (hout : ∀ i, C.kout i = (s i).exit) :
    ∑ i ∈ Finset.range N, (s i).turn * D.angleOf (s i).corner = 0 := by
  have key : ∀ i, Complex.arg (C.E (i + 1) / C.E i) = (s (i + 1)).turn * D.angleOf (s (i + 1)).corner := fun i => by
    obtain ⟨b, hb⟩ := exists_eq_segOf (s (i + 1))
    have hE0 : C.E i ≠ 0 := fun h => by
      have := C.cross_enter hC.wellFormed hpv ho i
      simp [h, PlaneTriangle.cross] at this
    have hE := C.E_eq hC.wellFormed hpv i
    have hlog : ∀ x, Complex.arg (shape D.angleOf x) = D.angleOf x := fun x => by
      rw [← Complex.log_im, log_shape hp]; simp
    have hz0 : ∀ x, shape D.angleOf x ≠ 0 := fun x h => by
      have := hlog x
      rw [h, Complex.arg_zero] at this
      exact (hp.pos x.1 x.2).ne this
    have hpi : ∀ x, D.angleOf x < Real.pi := fun x => by
      have h1 := hp.tet x.1
      have h2 := Finset.single_lt_sum (f := fun c => D.angleOf (x.1, c)) (i := x.2) (j := x.2 + 1)
        (by generalize x.2 = c; fin_cases c <;> decide) (Finset.mem_univ _) (Finset.mem_univ _) (hp.pos _ _)
        (fun c _ _ => (hp.pos _ _).le)
      rw [h1] at h2
      exact h2
    have hk := C.kin_ne (i + 1)
    have hk' := C.kout_ne (i + 1)
    have r1 := tile_side_ratio hC hμ₀ hg₀ (C.J (i + 1)) (C.kin (i + 1)) hk
    have r2 := tile_side_ratio hC hμ₀ hg₀ (C.J (i + 1)) (C.kout (i + 1)) hk'
    have hv : (C.J (i + 1)).1.1.1 = (s (i + 1)).tet ∧ (C.J (i + 1)).1.1.2 = (s (i + 1)).v := by
      rw [hc]; exact ⟨rfl, rfl⟩
    have ht : (s (i + 1)).turn = sgn b := by
      conv_lhs => rw [hb]
      exact segOf_turn _ _ _
    have hcor : (s (i + 1)).corner = sideKey (exitSide (!b) (s (i + 1)).side) := by
      conv_lhs => rw [hb]
      exact segOf_corner _ _ _
    have hex : (s (i + 1)).exit = (exitSide b (s (i + 1)).side).2.2 := by
      conv_lhs => rw [hb]
      rfl
    have hsm : ∀ v k : Fin 4, rotFace v (rotFace v (rotFace v k)) = k := rotFace_rotFace_rotFace
    rw [ht, hcor]
    cases b
    · -- the corner is on the right
      have e1 : C.kout (i + 1) = rotFace (C.J (i + 1)).1.1.2 (rotFace (C.J (i + 1)).1.1.2 (C.kin (i + 1))) := by
        rw [hout, hex, hv.2, hin]; rfl
      have f1 : rotFace (C.J (i + 1)).1.1.2 (C.kout (i + 1)) = C.kin (i + 1) := by rw [e1, hsm]
      rw [f1] at r2
      have e3 : C.E (i + 1) / C.E i =
          (shape D.angleOf ((C.J (i + 1)).1.1.1, edgeLabel (C.J (i + 1)).1.1.2 (rotFace (C.J (i + 1)).1.1.2 (C.kin (i + 1)))))⁻¹ := by
        rw [div_eq_iff hE0, eq_inv_mul_iff_mul_eq₀ (hz0 _), hE]
        exact r2
      rw [e3, Complex.arg_inv, hlog, if_neg (hpi _).ne, hv.1, hv.2, hin, sgn, if_neg Bool.false_ne_true]
      push_cast
      rw [neg_one_mul]
      rfl
    · -- the corner is on the left
      have e1 : C.kout (i + 1) = rotFace (C.J (i + 1)).1.1.2 (C.kin (i + 1)) := by
        rw [hout, hex, hv.2, hin]; rfl
      have e3 : C.E (i + 1) / C.E i =
          shape D.angleOf ((C.J (i + 1)).1.1.1, edgeLabel (C.J (i + 1)).1.1.2 (rotFace (C.J (i + 1)).1.1.2 (rotFace (C.J (i + 1)).1.1.2 (C.kin (i + 1))))) := by
        rw [div_eq_iff hE0, hE, mul_neg, r1, neg_neg, ← e1]
        rfl
      rw [e3, hlog, hv.1, hv.2, hin, sgn, if_pos rfl]
      push_cast
      rw [one_mul]
      rfl
  simp only [key] at h0
  have a1 := Finset.sum_range_succ (fun i => ((s i).turn : ℝ) * D.angleOf (s i).corner) N
  have a2 := Finset.sum_range_succ' (fun i => ((s i).turn : ℝ) * D.angleOf (s i).corner) N
  rw [hN] at a1
  linarith

end QOU.HyperbolicVolume.Angled
