import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.ExistsFillingRoot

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

Archimedean step: T3 fillRoot_spec
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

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
