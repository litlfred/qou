import QOU.Core.CuspLinkPolygon
import QOU.Transcendental.HyperbolicVolume.Turning.CrossedLines
import QOU.Transcendental.HyperbolicVolume.Turning.SimplePolygon

/-!
# A simple curve in a flat link does not turn

The sides that a simple curve in a developed cusp link crosses have total turning zero along a period, when the lift of the
curve is not closed. Turning tangents for the polygon of the curve (`Turning.sum_turning_eq_zero`) and the fact that
the sides turn with the curve (`Turning.sum_arg_crossed`) give the claim.

Archimedean step: T3 sum_arg_side_eq_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop
open QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkPolygon

/-- **The sides that a simple curve crosses do not turn.** -/
theorem sum_arg_side_eq_zero {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
    {W : Fin n × Fin 4 → ℂ × ℂ} {g₀ : SL2C} {N : ℕ} {τ : ℂ}
    (C : TileCurve (G := G) (pair := pair) (c₀ := c₀) W g₀ N τ) (hwf : G.WellFormed)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (ho : ∀ j : LinkIdx G pair c₀, LinkOriented W g₀ j)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hinj : ∀ (z : ℂ) (j j' : LinkIdx G pair c₀), z ∈ linkTile W g₀ j → z ∈ linkTile W g₀ j' → linkRel W g₀ z j j') :
    ∑ i ∈ Finset.range N, Complex.arg (C.E (i + 1) / C.E i) = 0 := by
  have him : ∀ u E : ℂ, cross E u < 0 → (u / E).im < 0 := fun u E h => by
    have hE : 0 < Complex.normSq E := Complex.normSq_pos.2 fun h0 => by simp [h0, cross] at h
    rw [Complex.div_im, ← sub_div]
    refine div_neg_of_neg_of_pos ?_ hE
    simp only [cross] at h
    linarith
  have h1 := Turning.sum_turning_eq_zero C.N_pos C.P_per (C.P_ne hwf hpv ho) (C.adjacent hwf hpv ho hpp hinj)
    (C.disjoint hwf hpv ho hpp hinj)
  let D : ℕ → ℂ := fun i => C.P (i + 1) - C.P i
  have h2 := Turning.sum_arg_crossed (u := D) (E := fun i => C.E (i + 1)) (N := N)
    (fun i => him _ _ (C.cross_leave ho hwf hpv i)) (fun i => him _ _ (C.cross_enter hwf hpv ho (i + 1)))
    (by simp only [D]
        have := C.P_per 0
        rw [Nat.zero_add] at this
        rw [show N + 1 = 0 + 1 + N by ring, C.P_per, this]
        ring)
    (by change C.E (N + 1) = C.E (0 + 1)
        rw [show N + 1 = 0 + 1 + N by ring, C.E_per])
  have h3 := h2.trans h1
  have eN : C.E N = C.E 0 := by
    have := C.E_per 0
    rwa [Nat.zero_add] at this
  -- the sum over the next period is the same
  have a1 := Finset.sum_range_succ (fun i => Complex.arg (C.E (i + 1) / C.E i)) N
  have a2 := Finset.sum_range_succ' (fun i => Complex.arg (C.E (i + 1) / C.E i)) N
  have a3 : C.E (N + 1) / C.E N = C.E (0 + 1) / C.E 0 := by
    rw [eN, show N + 1 = 0 + 1 + N by ring, C.E_per]
  rw [a3] at a1
  linarith

end QOU.HyperbolicVolume.Angled
