import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcNsExact

/-!
# The fibre-rotation field of `UT(Σ₄)` is a regular Navier–Stokes flow

`prop:reeb-beltrami-regular-flow`, on the left-invariant model of
`UT(Σ_g) = Γ\PSL₂(ℝ)` from `QOU.FluidDynamics.BeltramiSteadyEuler` (Part C):
the metric Lie algebra `(sl₂(ℝ), diag(1, 1, s²))` in the basis `X, Y, V`.

Items 1–2 are the frame identities of `BeltramiSteadyEuler.L3` together with
`div V = 0` and `curl (V/s) = −s (V/s)`. Item 3: on `u(t) = a(t) V` with constant
pressure the advection `∇ᵤu = a² ∇_V V` vanishes and the three viscous operators
act on `V` by `0`, `−s²`, `−s²/2`, so `a₀ V`, `a₀ e^{−νs²t} V` and
`a₀ e^{−νs²t/2} V` make the Navier–Stokes residual `∂ₜu + ∇ᵤu − ν L u` vanish.

Archimedean step: T3 reeb_beltrami_regular_flow   the exponential solves `a' = −k a`

**Scope.** This file computes in the Lie algebra. The same statements on the quotient are in
`QOU.Core.Sl2FrameCalculus` (`fibre_rotation`, `nsResidual_V`) and
`QOU.Transcendental.FluidDynamics.RightFields.QuotientFlow` (`quotient_flow`).
-/

namespace QOU.FluidDynamics.ReebBeltramiRegularFlow

open Real QOU.FluidDynamics.BeltramiSteadyEuler QOU.FluidDynamics.BeltramiSteadyEuler.L3

noncomputable section

variable (s : ℝ)

/-- Divergence of a left-invariant field, `div z = Σᵢ g(∇_{eᵢ} z, eᵢ)` in the orthonormal
frame `(X, Y, V/s)`. -/
def divL (z : L3 ℝ) : ℝ :=
  g s (nab s eX z) eX + g s (nab s eY z) eY + g s (nab s (e3 s) z) (e3 s)

/-- Deformation operator `L_Def = −(Δ_H − 2 Ric)`, with `Δ_H = curl curl` on divergence-free
left-invariant fields. -/
def LDef (z : L3 ℝ) : L3 ℝ := smul (-1) (sub (curl s (curl s z)) (smul 2 (ric s z)))

/-- Hodge operator `L_H = −Δ_H = −curl curl` on divergence-free left-invariant fields. -/
def LH (z : L3 ℝ) : L3 ℝ := smul (-1) (curl s (curl s z))

/-- Bochner operator `L_B = −∇*∇`. -/
def LB (z : L3 ℝ) : L3 ℝ := smul (-1) (rough s z)

/-- Navier–Stokes residual `∂ₜu + ∇ᵤu − ν L u` of `u = a V` with constant pressure, given the
amplitude `a = a(t)` and its rate `a' = a'(t)`. -/
def nsResV (ν : ℝ) (L : L3 ℝ → L3 ℝ) (a a' : ℝ) : L3 ℝ :=
  sub (add (smul a' eV) (nab s (smul a eV) (smul a eV))) (smul ν (L (smul a eV)))

variable {s}

/-- **`prop:reeb-beltrami-regular-flow` on the Lie algebra.** For `s ≠ 0`:
items 1–2, `V` is Killing, `div V = 0`, `∇_V V = 0`, `curl V = −sV`,
`curl (V/s) = −s (V/s)`, `curl curl V = s²V`, `Ric V = (s²/2)V`, `∇*∇V = (s²/2)V`;
item 3, for every amplitude `a₀`, viscosity `ν` and time `t`, the flows `a₀ V` (with `L_Def`),
`a₀ e^{−νs²t} V` (with `L_H`) and `a₀ e^{−νs²t/2} V` (with `L_B`) annihilate the
Navier–Stokes residual with constant pressure. -/
theorem reeb_beltrami_regular_flow (hs : s ≠ 0) :
    (∀ u v, g s (br eV u) v + g s u (br eV v) = 0) ∧ divL s eV = 0 ∧
    nab s eV eV = ⟨0, 0, 0⟩ ∧ curl s eV = smul (-s) eV ∧
    curl s (e3 s) = smul (-s) (e3 s) ∧ curl s (curl s eV) = smul (s ^ 2) eV ∧
    ric s eV = smul (s ^ 2 / 2) eV ∧ rough s eV = smul (s ^ 2 / 2) eV ∧
    (∀ a₀ ν t : ℝ,
      nsResV s ν (LDef s) a₀ 0 = ⟨0, 0, 0⟩ ∧
      nsResV s ν (LH s) (a₀ * exp (-(ν * s ^ 2) * t))
          (deriv (fun τ => a₀ * exp (-(ν * s ^ 2) * τ)) t) = ⟨0, 0, 0⟩ ∧
      nsResV s ν (LB s) (a₀ * exp (-(ν * s ^ 2 / 2) * t))
          (deriv (fun τ => a₀ * exp (-(ν * s ^ 2 / 2) * τ)) t) = ⟨0, 0, 0⟩) := by
  have hs' : IsUnit s := isUnit_iff_ne_zero.mpr hs
  have h2 : IsUnit (2 : ℝ) := isUnit_iff_ne_zero.mpr two_ne_zero
  -- the three viscous operators on multiples of `V`
  have hvis : ∀ c : ℝ, LDef s (smul c eV) = ⟨0, 0, 0⟩ ∧
      LH s (smul c eV) = smul (-(s ^ 2) * c) eV ∧
      LB s (smul c eV) = smul (-(s ^ 2 / 2) * c) eV := by
    intro c
    refine ⟨?_, ?_, ?_⟩ <;>
      ext <;> simp only [LDef, LH, LB, ric, curv, rough, curl, add, sub, smul, nab_eq hs' h2, g, br,
        eX, eY, eV, e3, Ring.inverse_eq_inv] <;> field_simp <;> ring
  -- the exponential solves `a' = k a`
  have hd : ∀ a₀ t k : ℝ, deriv (fun τ => a₀ * exp (k * τ)) t = k * (a₀ * exp (k * t)) := by
    intro a₀ t k
    have h := ((hasDerivAt_id t).const_mul k).exp.const_mul a₀
    simp only [id, mul_one] at h
    rw [h.deriv]; ring
  refine ⟨V_killing, ?_, nab_VV hs' h2, curl_V hs', ?_, curl_curl_V hs',
    by rw [ric_V hs' h2, Ring.inverse_eq_inv, div_eq_mul_inv],
    by rw [rough_V hs' h2, Ring.inverse_eq_inv, div_eq_mul_inv], ?_⟩
  · simp only [divL, nab_eq hs' h2, g, eX, eY, eV, e3, Ring.inverse_eq_inv]; field_simp; ring
  · ext <;> simp only [curl, g, br, eX, eY, e3, smul, Ring.inverse_eq_inv] <;> field_simp <;> ring
  · intro a₀ ν t
    refine ⟨?_, ?_, ?_⟩
    · simp only [nsResV, (hvis a₀).1]
      ext <;> simp only [sub, add, smul, nab_eq hs' h2, eV, Ring.inverse_eq_inv] <;> ring
    · rw [hd]; simp only [nsResV, (hvis (a₀ * exp (-(ν * s ^ 2) * t))).2.1]
      ext <;> simp only [sub, add, smul, nab_eq hs' h2, eV, Ring.inverse_eq_inv] <;> ring
    · rw [hd]; simp only [nsResV, (hvis (a₀ * exp (-(ν * s ^ 2 / 2) * t))).2.2]
      ext <;> simp only [sub, add, smul, nab_eq hs' h2, eV, Ring.inverse_eq_inv] <;> ring

end

end QOU.FluidDynamics.ReebBeltramiRegularFlow
