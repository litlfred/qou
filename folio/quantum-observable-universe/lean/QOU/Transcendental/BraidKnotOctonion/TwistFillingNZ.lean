import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NormTwoPiISubLe

/-!
# Neumann–Zagier for the twist family, proved: `V = 4G − |x|² + O(|x|⁴)`

Human statement. Put `w = i·eˣ` on the Whitehead deformation curve and
`V(x) = 2D(1 + w) + 2D(w)` (`TwistFillingVolume`). Then, for `|x| ≤ 1/4`,

  `|V(x) − 4G + |x|²| ≤ 16 |x|⁴`         (`volume_quadratic_bound`).

The proof is a Schläfli-type differential identity along the ray `t ↦ t·x`:

  `d/dt V = 2 (Im x · Re ℓ(tx) − t·Re x · Re(x·s(tx)))`,

with `ℓ(y) = log((1 + i eʸ)/(1 − i eʸ))` (so `ℓ' = i·s`, `s(y) = 2eʸ/(1 + e²ʸ) = sech y`)
and `ℓ(y) = iπ/2 + iy + O(|y|³)`, `s(y) = 1 + O(|y|²)`. If `ℓ` and `s` were exactly linear
and constant the identity would integrate to `V = 4G − |x|²`.

The differential identity for `D` itself is the classical
`dD(z) = log|z| d arg(1 − z) − log|1 − z| d arg z`, obtained here from the Kummer form
`D(z) = Im Li₂(z) + log|z| arg(1 − z)` (`KummerRadial.kummer`) and
`Li₂′(z) = −log(1 − z)/z` (`hasDerivAt_cLiTwoExt'`).

-- Ref: [neumann-zagier1985] Neumann, Zagier, Topology 24 (1985) 307–332.
-- Ref: [zagier1986] the Bloch–Wigner dilogarithm.

The other archimedean statements of this file are one per module in the `TwistFillingNZ/` chain; import `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.TwistVolLt` for all of them.

The earlier steps of this file are a chain of modules under `TwistFillingNZ/`, one
archimedean step each (issue #12834).

Archimedean step: T3 exists_fillGen_fixed
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- Archimedean step: T3 exists_fillGen_fixed (completeness of `ℂ` on a closed ball, Banach).
A fixed point of the filling map in the ball `‖x‖ ≤ 1/4`. -/
theorem exists_fillGen_fixed {c : ℂ} {φ : ℂ → ℂ} (hc : ∀ x : ℂ, ‖x‖ ≤ 1 / 4 → ‖c - φ x‖ ≤ 7)
    (hφ : ∀ x y : ℂ, ‖x‖ ≤ 1 / 4 → ‖y‖ ≤ 1 / 4 → ‖φ y - φ x‖ ≤ 1 / 4 * ‖y - x‖) {k : ℤ}
    (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ∃ x : ℂ, ‖x‖ ≤ 1 / 4 ∧ QOU.Core.FillingContraction.fillGen c φ k x = x := by
  let S : Set ℂ := Metric.closedBall (0 : ℂ) (1 / 4)
  haveI : IsClosed S := Metric.isClosed_closedBall
  haveI : CompleteSpace S := IsClosed.completeSpace_coe
  haveI : Nonempty S := ⟨⟨0, by simp [S]⟩⟩
  have hS : ∀ p : S, ‖(p : ℂ)‖ ≤ 1 / 4 := fun p => by simpa [S] using p.2
  let f : S → S := fun p => ⟨QOU.Core.FillingContraction.fillGen c φ k p, by simpa [S] using QOU.Core.FillingContraction.fillGen_maps hc hk (hS p)⟩
  have hf : ContractingWith (1 / 2 : NNReal) f := by
    refine ⟨by norm_num, ?_⟩
    refine LipschitzWith.of_dist_le_mul fun p q => ?_
    have h := QOU.Core.FillingContraction.fillGen_lipschitz (c := c) hφ hk (hS q) (hS p)
    have e1 : dist (f p) (f q) = ‖QOU.Core.FillingContraction.fillGen c φ k p - QOU.Core.FillingContraction.fillGen c φ k q‖ := by
      rw [Subtype.dist_eq, Complex.dist_eq]
    have e2 : dist p q = ‖(p : ℂ) - q‖ := by rw [Subtype.dist_eq, Complex.dist_eq]
    rw [e1, e2]
    simpa using h
  obtain ⟨p, hp⟩ : ∃ p : S, f p = p :=
    ⟨ContractingWith.fixedPoint f hf, ContractingWith.fixedPoint_isFixedPt hf⟩
  exact ⟨p, hS p, congrArg Subtype.val hp⟩

/-- **Existence of the filling root** in the ball `|x| ≤ 1/4`, for `k² + 1 ≥ 800`: the
contraction lemma `QOU.Core.FillingContraction.exists_fillGen_fixed` applied to `c = 2πi`, `φ = phi`. -/
theorem exists_filling_root {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ∃ x : ℂ, ‖x‖ ≤ 1 / 4 ∧ fillT k x = x :=
  exists_fillGen_fixed (fun _ hx => norm_two_pi_I_sub_le hx)
    (fun _ _ hx hy => phi_lipschitz hx hy) hk

/-- The filling root `x_k` (junk value `0` when `k² + 1 < 800`). -/
noncomputable def fillRoot (k : ℤ) : ℂ :=
  if hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1 then Classical.choose (exists_filling_root hk) else 0

theorem fillRoot_spec {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ‖fillRoot k‖ ≤ 1 / 4 ∧ fillT k (fillRoot k) = fillRoot k := by
  unfold fillRoot; rw [dif_pos hk]; exact Classical.choose_spec (exists_filling_root hk)

/-! ## Discharging the named hypothesis -/

/-- Twist-knot volume from the filling root: `V(n) = V(x_{4n+1})`. -/
noncomputable def twistVol (n : ℤ) : ℝ := Vx (fillRoot (4 * n + 1))

end QOU.Transcendental.TwistFillingNZ
