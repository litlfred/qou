import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic.Ring

/-!
# Bridge A, P2 condition (b): a log pole at infinity kills the polynomial part

Once the pair residues are constant (`TripleCollision.pairResidue_const_of_pairLocal`), the partial
fraction step of P2 (audit `docs/audits/2026-11-15-bridge-a2-lagrangian-kz.md`, §P2) writes the
`n`-body form as `Σ M_ij dlog(z_i − z_j) + θ`, where `θ = Σ_m θ_m(z) dz_m` has **polynomial**
coefficients. P2 removed `θ` with Reeb (dilation) invariance (b), which the audit could only
justify as a gauge choice through a twist logarithm `B` whose pole order at the boundary of
`M_{0,n+1}` was never controlled.

This file removes `θ` instead with **regularity at infinity**: the connection has a logarithmic
pole along the divisor at infinity. That is part of "regular singular", the condition the
Riemann–Hilbert step already needs, and it is in the modelling input of `BridgeAP2Regular` §2
(log poles at `t = ∞`).

**One variable.** In the coordinate `w = 1/s` at infinity, `p(s) ds = −p(1/w) w⁻² dw`. A log pole
at `w = 0` means `p(1/w) w⁻¹` is regular there: `p(1/w) = w · r(w)` with `r` a polynomial. Then
`p = 0` (`eq_zero_of_logPole_at_infinity`): writing `d = deg p`, `w^d p(1/w)` is the reversed
polynomial, whose constant term is the leading coefficient of `p`, while `w^{d+1} r(w)` has
constant term `0`.

**Several variables.** Restrict `θ` to the line `z = a + s v`. Its coefficient `s ↦ θ(a + s v)(v)`
is a polynomial in `s`, and the log pole at infinity holds along every line. So that polynomial
vanishes, and at `s = 0`, `θ(a)(v) = 0` (`form_eq_zero_of_logPole_on_lines`).

What this does **not** do: it does not prove regularity at infinity for the Lagrangian connection;
that stays a modelling input (the same one `BridgeAP2Regular` names). It replaces Reeb invariance
and the uncontrolled pole order of `B` by that input. No empirical number enters. Base ring: any
infinite field (§7c).

-- Ref: [deligne1970] Deligne, Équations différentielles à points singuliers réguliers, LNM 163,
--   Ch. II §4 (regular singularity along the divisor at infinity).
-/

namespace QOU.Mass.LogPoleInfinity

open Polynomial

variable {K : Type*} [Field K] [Infinite K]

/-- **A polynomial `p(s) ds` with a log pole at `s = ∞` is zero.** The log pole is
`p(1/w) = w · r(w)` for `w ≠ 0`, with `r` a polynomial (regular at `w = 0`). -/
theorem eq_zero_of_logPole_at_infinity (p r : K[X])
    (h : ∀ w : K, w ≠ 0 → p.eval w⁻¹ = w * r.eval w) : p = 0 := by
  by_contra hp
  set d := p.natDegree
  -- the reversed polynomial agrees with `X^(d+1) * r` off zero
  have hagree : ∀ w : K, w ≠ 0 → p.reverse.eval w = (X ^ (d + 1) * r).eval w := by
    intro w hw
    letI : Invertible w⁻¹ := invertibleOfNonzero (inv_ne_zero hw)
    have key := eval₂_reverse_mul_pow (RingHom.id K) w⁻¹ p
    have hinv : (⅟(w⁻¹) : K) = w := by
      rw [invOf_eq_inv, inv_inv]
    rw [hinv, ← eval, ← eval, h w hw] at key
    rw [eval_mul, eval_pow, eval_X]
    have : p.reverse.eval w = w * r.eval w * w ^ d := by
      calc p.reverse.eval w = p.reverse.eval w * ((w⁻¹) ^ d * w ^ d) := by
            rw [← mul_pow, inv_mul_cancel₀ hw, one_pow, mul_one]
        _ = w * r.eval w * w ^ d := by rw [← mul_assoc, key]
    rw [this]; ring
  have hinf : {w : K | p.reverse.eval w = (X ^ (d + 1) * r).eval w}.Infinite := by
    refine Set.Infinite.mono (fun w (hw : w ∈ ({0}ᶜ : Set K)) => hagree w hw) ?_
    exact (Set.finite_singleton (0 : K)).infinite_compl
  have heq := eq_of_infinite_eval_eq _ _ hinf
  have hc := congrArg (fun f : K[X] => f.coeff 0) heq
  have hX : (X ^ (d + 1) * r).coeff 0 = 0 := by
    rw [coeff_X_pow_mul']
    exact if_neg (Nat.not_succ_le_zero d)
  simp only [coeff_zero_reverse] at hc
  rw [hX] at hc
  exact hp (leadingCoeff_eq_zero.mp hc)

/-- **A polynomial 1-form with a log pole at infinity along every line is zero.** `θ z u` is the
form at `z` on the tangent vector `u`. Along each line `z = a + s v` its coefficient
`s ↦ θ (a + s v) v` is a polynomial `P a v` in `s` with a log pole at `s = ∞`. Then `θ = 0`. -/
theorem form_eq_zero_of_logPole_on_lines {n : ℕ} (θ : (Fin n → K) → (Fin n → K) → K)
    (P R : (Fin n → K) → (Fin n → K) → K[X])
    (hline : ∀ a v (s : K), (P a v).eval s = θ (a + s • v) v)
    (hlog : ∀ a v (w : K), w ≠ 0 → (P a v).eval w⁻¹ = w * (R a v).eval w) :
    ∀ a v, θ a v = 0 := by
  intro a v
  have h0 := eq_zero_of_logPole_at_infinity (P a v) (R a v) (hlog a v)
  have := hline a v 0
  rw [h0, eval_zero, zero_smul, add_zero] at this
  exact this.symm

end QOU.Mass.LogPoleInfinity
