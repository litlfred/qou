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
integral domain with infinitely many units (§7c, bean qou-8318); over a field that is any
infinite field.

-- Ref: [deligne1970] Deligne, Équations différentielles à points singuliers réguliers, LNM 163,
--   Ch. II §4 (regular singularity along the divisor at infinity).
-/

namespace QOU.Mass.LogPoleInfinity

open Polynomial

variable {K : Type*} [CommRing K] [IsDomain K] [Infinite Kˣ]

/-- **A polynomial `p(s) ds` with a log pole at `s = ∞` is zero.** The log pole is
`p(1/w) = w · r(w)` for every unit `w`, with `r` a polynomial (regular at `w = 0`). Over a field,
the units are the nonzero elements and `Kˣ` is infinite iff `K` is. -/
theorem eq_zero_of_logPole_at_infinity (p r : K[X])
    (h : ∀ w : Kˣ, p.eval (↑w⁻¹ : K) = (w : K) * r.eval (w : K)) : p = 0 := by
  by_contra hp
  set d := p.natDegree
  -- the reversed polynomial agrees with `X^(d+1) * r` on the units
  have hagree : ∀ w : Kˣ, p.reverse.eval (w : K) = (X ^ (d + 1) * r).eval (w : K) := by
    intro w
    letI : Invertible (↑w⁻¹ : K) := ⟨(w : K), w.mul_inv, w.inv_mul⟩
    have key := eval₂_reverse_mul_pow (RingHom.id K) (↑w⁻¹ : K) p
    have hinv : (⅟(↑w⁻¹ : K) : K) = w := rfl
    rw [hinv, ← eval, ← eval, h w] at key
    rw [eval_mul, eval_pow, eval_X]
    have : p.reverse.eval (w : K) = (w : K) * r.eval (w : K) * (w : K) ^ d := by
      calc p.reverse.eval (w : K) = p.reverse.eval (w : K) * ((↑w⁻¹ : K) ^ d * (w : K) ^ d) := by
            rw [← mul_pow, w.inv_mul, one_pow, mul_one]
        _ = (w : K) * r.eval (w : K) * (w : K) ^ d := by rw [← mul_assoc, key]
    rw [this]; ring
  have hinf : {x : K | p.reverse.eval x = (X ^ (d + 1) * r).eval x}.Infinite := by
    refine Set.Infinite.mono (fun x (hx : x ∈ Set.range ((↑) : Kˣ → K)) => ?_) ?_
    · obtain ⟨w, rfl⟩ := hx; exact hagree w
    · exact Set.infinite_range_of_injective Units.val_injective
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
    (hlog : ∀ a v (w : Kˣ), (P a v).eval (↑w⁻¹ : K) = (w : K) * (R a v).eval (w : K)) :
    ∀ a v, θ a v = 0 := by
  intro a v
  have h0 := eq_zero_of_logPole_at_infinity (P a v) (R a v) (hlog a v)
  have := hline a v 0
  rw [h0, eval_zero, zero_smul, add_zero] at this
  exact this.symm

end QOU.Mass.LogPoleInfinity
