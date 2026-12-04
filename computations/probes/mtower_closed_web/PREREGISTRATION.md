# Preregistration: colour-fidelity tower on the whole cluster word (2026-12-04)

Owner card 2026-12-04 16:48Z, "Run it, preregistered" (replace bond premise P). Owner, 16:48Z:
*"bad assumption -- P: binding is a sum of one bond piece per added nucleon. lots of knot operators can
cause a binding.. depending for examplk eon shell saturation/magic shell etc. different knot topology.
see knot convolution opereatior and qILP"*. Thread "Test the nuclear binding conjectures".

Written before any run of `closed_web_probe.py`.

## Why P fails, in the corpus's own terms

`QOU.Observations.KnotConvolutionOperator.act_comp`: a knot acts on the Peter–Weyl block `k` by its
coloured-Jones scalar, and a connected sum composes, so scalars multiply. Premise P evaluates the tower
on separate bond pieces and adds; that is the tower of a **connected sum** of pieces. A bound nucleus
whose link is prime (not a connected sum) has no reason to be additive.

## Step 1 (this probe): drop the factorisation, keep the ruled words

- Whole cluster word (gg cell G): `W_A = WG + Σ_{i=1}^{A-1} [bond(i−1) + shifted(WG, i)]` on `A + 2`
  strands, the same words production uses, concatenated instead of evaluated piece by piece.
- `B_A = A·M(WG) − M(W_A)`, with `M` the production functional (`τ(P_k) = [k+1]/[2]^k`, `f = −Li₂^q(−x)`,
  vacuum 0, normalised Markov state). Under P this would be `(A−1)·b`.
- Chart-free tests: `B₃/B₂` against AME 3.81, `B₄/B₂` against 12.72. No unit enters.

Predictions:
- The whole-word ratios differ from `2` and `3` (non-additivity is real).
- But `W_A` is still a chain (a tree of bonds, β₁ = 0), so the ratios stay near the additive values:
  `B₃/B₂ ∈ [1.5, 2.5]`, `B₄/B₂ ∈ [2, 4.5]`. Reaching 12.7 needs loops (step 2).

## Step 2 (not run here): topology from the q-ILP

Which link the bound nucleus is (shell saturation, closed K₄ web for ⁴He) should be chosen by the q-ILP
partition function (PR #11348), not by hand. Step 2 needs a corpus closed-web word for K_A; none is
built yet.

## Rule

Nothing is wired. Conditional only if a later step lands on the same error scale with no choice made
against the data.
