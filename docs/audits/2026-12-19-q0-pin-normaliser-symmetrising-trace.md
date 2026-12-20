# Is the proton-pin normaliser [3]_q!/q³ a symmetrising-trace quantity? (bean `qou-694w`, 2026-12-19)

**Preregistered 2026-12-19 14:55Z, before the probe first ran.** Nothing in this note changes
q₀, the pin, a default, a witness or a content block. The derivation of q₀ from the substrate
stays permanently gated (owner, 2026-08-02).

## Question

The proton pin carries F_Bor = |tr_M(β_Bor)|·[3]_q!/q³, with β_Bor = (σ₀σ₁⁻¹)³ and tr_M the
convention-D Markov trace. The normaliser [3]_q!/q³ is the Schur element c_sign of the sign
character, but under convention D the sign block has Markov weight y_(1³) = 0. That is the open
tension recorded in `proton-normaliser-kl-coordinate.md`.

Schur elements are the coefficients of the *symmetrising* trace τ(σ_w) = δ_{w,e}:
τ = Σ_λ χ_λ/c_λ. So a Schur element enters F_Bor naturally only if F_Bor is a τ-type quantity.
This probe tests that, with no exponent k chosen.

## Preregistered tests (fixed before the first run)

Work in H_3(q) with σ_i² = (q − q⁻¹)σ_i + 1, exact arithmetic over Q(q) (sympy). Let

- X1 = τ(β_Bor), the symmetrising trace;
- X2 = τ_TL(β_Bor) = Σ_{λ ∈ {(3),(2,1)}} χ_λ(β_Bor)/c_λ, the symmetrising trace restricted to the
  blocks that survive convention D (the Temperley–Lieb quotient H_3/I_sign);
- X3_λ = χ_λ(β_Bor)/c_λ for each λ ⊢ 3 (one block's share of τ).

**Success** for a candidate X: F_Bor = ±q^m·X exactly, as rational functions of q, for some
integer m. The unit family ±q^m is the full unit group of Z[q, q⁻¹], so allowing it chooses
nothing beyond what an integral normalisation already leaves free.

**Failure** for all candidates is recorded as a scope-(a) negative: F_Bor is not a symmetrising-
trace quantity of β_Bor up to a unit. It does not exclude other routes to the normaliser.

The ratio F_Bor/X is printed for every candidate as a report. A ratio that is a simple-looking
rational function is **not** a success; only the preregistered unit family counts.

If a test succeeds, the result would bear on q₀ only through a later owner decision. No pin is
changed by this probe.

## Result

Probe `computations/probes/q0_pin_normaliser_symmetrising_trace_probe.py`, sympy over Q(q), no
floats. Output in `….out.txt`. Self-checks that pass first:

- the solved Schur elements give c_sign = [3]_q!/q³ exactly, c_(3) = q³[3]_q! and c_(2,1) = (q⁴ + q² + 1)/q²;
- tr_M(β_Bor) at convention D matches the Lean closed form (4 + h² − 3h⁴ − h⁶)/(h² + 4);
- τ(β_Bor) equals the identity coefficient of β_Bor.

**Verdict: 0 of 5 preregistered candidates pass.** F_Bor is not ±q^m times τ(β_Bor), τ_TL(β_Bor),
or any single block share χ_λ(β_Bor)/c_λ.

The reason is one polynomial. F_Bor carries the factor

    P(q) = q¹² − 3q¹⁰ + 2q⁸ − 4q⁶ + 2q⁴ − 3q² + 1,

the q-form of the Markov numerator 4 + h² − 3h⁴ − h⁶. P is irreducible over Q (sympy
`factor_list`), and it divides none of the five candidates. So every ratio F_Bor/X keeps P in its
numerator and cannot be a unit. In this sense the result is exact for the preregistered family.

Two side facts, reported and not used: χ_(3)(β_Bor) = χ_(1³)(β_Bor) = 1, because β_Bor has
exponent sum 0; so the sign block's share of τ is 1/c_sign = q³/[3]_q!, exactly the reciprocal of
the normaliser. That is a restatement of what c_sign is, not a route to it.

**Scope (a).** F_Bor is not a symmetrising-trace quantity of β_Bor up to a unit. This does not
exclude other routes to the normaliser, and it does not change the pin. The tension stays as
recorded: the normaliser is the Schur element of a block that convention D gives Markov weight 0,
and no trace on H_3 that the corpus defines produces it on β_Bor. The normaliser of F_Bor
remains asserted (as in `proton-normaliser-kl-coordinate.md`).
