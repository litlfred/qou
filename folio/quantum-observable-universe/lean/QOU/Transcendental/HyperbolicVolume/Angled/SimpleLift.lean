import QOU.Core.CuspFrame
import QOU.Core.CuspLinkShift
import QOU.Transcendental.HyperbolicVolume.Angled.CompleteSolves
import QOU.Transcendental.HyperbolicVolume.Angled.PlacedTiledLink
import QOU.Transcendental.HyperbolicVolume.Angled.SimpleTurning
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.VtxNeZero

/-!
# A simple closed curve with a lift that is not closed has holonomy zero

Let ideal tetrahedra be placed as in Poincaré's theorem, so the metric is complete. The holonomy `H` of a closed normal
curve is a multiple of `2 π i`. If the curve is simple and its lift to the developed link is not closed, the lift is a simple
periodic polygon, and the angles that it cuts off have signed sum zero (`sum_turn_angle_eq_zero`). This sum is the
imaginary part of `H`, so `H = 0`.

Archimedean step: T3 holonomy_eq_zero_of_lift

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.3, 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient
open QOU.Core QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkLabel QOU.Core.CuspLinkCurve
open QOU.Core.CuspLinkCoord QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing QOU.Archimedean.IdealPoincareGlobalStep

/-- **A simple closed curve has holonomy zero**, if its lift to the developed link is not closed. -/
theorem holonomy_eq_zero_of_lift {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions)
    (hp : IsAngled D.toGluing Real.pi D.angleOf) {s : ℕ → Seg n} {N : ℕ} (hs : IsClosedCurve D.toGluing s N)
    {e w : ℕ → Fin 4 → ℝ} (hsimple : IsSimpleCurve D.toGluing s N e w) (hlift : segHol D.pair s N ≠ 1) :
    holonomy (fun x => Complex.log (shape D.angleOf x)) s N = 0 := by
  have hN0 : 0 < N := Nat.pos_of_ne_zero fun h0 => hlift (by rw [h0]; rfl)
  -- it is enough to know the sum of the angles
  suffices hang : ∑ i ∈ Finset.range N, ((s i).turn : ℝ) * D.angleOf (s i).corner = 0 by
    obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.1 (completenessEquations_of_conditions D hC s N hs)
    have him : (holonomy (fun x => Complex.log (shape D.angleOf x)) s N).im = 0 := by
      rw [holonomy, Complex.im_sum, ← hang]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [log_shape hp, zsmul_eq_mul]
      simp
    rw [hm] at him ⊢
    have : (m : ℝ) * (2 * Real.pi) = 0 := by simpa using him
    have hm0 : m = 0 := by
      have h2 : (m : ℝ) = 0 := (mul_eq_zero.1 this).resolve_right (by positivity)
      exact_mod_cast h2
    rw [hm0]
    simp
  -- a curve with period `N`
  wlog hN : ∀ i, s (i + N) = s i generalizing s
  · have hlt : ∀ i < N, s (i % N) = s i := fun i hi => by rw [Nat.mod_eq_of_lt hi]
    have h1 : IsClosedCurve D.toGluing (fun i => s (i % N)) N := by
      refine ⟨fun i => ?_, by simp only [Nat.mod_self, Nat.zero_mod]⟩
      have h2 := hs.follows (i % N)
      obtain hi | hi := (Nat.succ_le_of_lt (Nat.mod_lt i hN0)).lt_or_eq
      · have h3 : (i + 1) % N = i % N + 1 := by rw [← Nat.mod_add_mod]; exact Nat.mod_eq_of_lt hi
        rwa [h3]
      · have h3 : (i + 1) % N = 0 := by rw [← Nat.mod_add_mod, ← Nat.succ_eq_add_one, hi, Nat.mod_self]
        rw [h3, ← hs.closed]
        rwa [← Nat.succ_eq_add_one, hi] at h2
    have h2 := this h1
      ⟨fun i hi => by simp only [hlt i hi]; exact hsimple.enter i hi,
        fun i hi => by simp only [hlt i hi]; exact hsimple.leave i hi,
        fun i hi => by simp only [hlt i hi]; exact hsimple.next i hi, hsimple.closed,
        fun i hi k hk => by simp only [hlt i hi, hlt k hk]; exact hsimple.disjoint i hi k hk⟩
      (by rwa [segHol_congr hlt])
      (fun i => by simp only [Nat.add_mod_right])
    rw [← h2]
    exact Finset.sum_congr rfl fun i hi => by simp only [hlt i (Finset.mem_range.1 hi)]
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, -, hdet⟩ := D.placed_link_data hC
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  obtain ⟨g₀, μ₀, hμ₀, hg₀⟩ : ∃ g : SL2C, ∃ μ : ℂ, μ ≠ 0 ∧ linSL g (D.vtx ((s 0).tet, (s 0).v)) = (μ, 0) :=
    CuspFrame.exists_linSL_inf (vtx_ne_zero D hC.toEdgeConditions _)
  obtain ⟨T, -⟩ := placed_isTiledLink hC hμ₀ hg₀
  obtain ⟨J, hJ0, hJc, hJ⟩ := exists_tiles (pair := D.pair) hs.follows
  -- the lift is not closed
  have hτ : cuspShift g₀ (J N).1.2 ≠ 0 := fun h0 => hlift <| by
    obtain ⟨ht, -⟩ := tiles_add_period hN hJ0 hJc hJ
    have h1 := T.eq_of_shift ht .base (h0.trans T.shift_one.symm)
    rwa [tiles_segHol hJc hJ, hJ0, one_mul] at h1
  obtain ⟨C, hCJ, hin, hout⟩ := exists_tileCurve hψ0 hpv' hdet hN0 hμ₀ hg₀ hs.follows hN hsimple
    (fun i => (T.wf.2.2.1 _ _).symm) hJ0 hJc hJ hτ
  exact sum_turn_angle_eq_zero hC hp hμ₀ hg₀ C (sum_arg_side_eq_zero C T.wf T.vtx T.oriented T.pair_partner T.inj)
    T.vtx T.oriented hs.closed
    (fun i => by rw [hCJ, hJc]) hin hout

end QOU.HyperbolicVolume.Angled
