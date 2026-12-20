# κ on a ratio-form per-pair unit: the pp bond is −E0 ln z for every A (2026-12-15)

**Work item:** `qou-gcmn`. **Owner choice:** "C", re-baseline plus restate κ as a ratio. Thread "Pinpoint outstanding decay, binding and mass errors", 2026-12-15.

## Literature first

The Ocneanu trace on ⊔ₙ Hₙ(q) is the unique family satisfying tr(xσₙ) = z·tr(x) for x ∈ Hₙ (Jones 1987, *Ann. of Math.* 126, Thm 5.1). Normalised, it gives the HOMFLY-PT polynomial, which is multiplicative under connected sum (Lickorish, *An Introduction to Knot Theory*, Ch. 15). On the repo side, `HeckeTemperleyLieb/MarkovTraceUnique.lean` formalises the axioms (`MarkovTraceFamily.tr_markov`) and uniqueness (`markovTrace_unique`).

## Result

On the pure-proton chain, S = Σ_λ y_λ χ^λ(β) is the Markov trace of the atomic word (`schur_weyl_sum`, which has no absolute values). Each of the A − 1 inter-nucleon connectors joins two blocks by one crossing, so

    S_off / S_on = z^{−(A−1)},   z = q³/(q²+1).

`computations/probes/bpp_log_ratio_markov_probe.py` checks this at A = 2, 3, 4 under both intra-nucleon orderings, to tolerance 1e−20, with 6/6 assertions passing. The A = 5 checkpoint of the resumable driver gives the same identity to 20 digits.

| Form of the pp bond | A = 2 | A = 3 | A = 4 | A = 5 | Depends on ordering? |
|---|---|---|---|---|---|
| Difference, E0(S_off − S_on)/(A−1), ruled | 0.6421 | 0.3258 | 0.1685 | 0.0887 | yes |
| Difference, grouped (pre-ruling) | 2.1284 | 1.9663 | 1.8516 | — | yes |
| Log-ratio, E0 ln(S_off/S_on)/(A−1) | 2.050709692 | 2.050709692 | 2.050709692 | 2.050709692 | no |

All values in MeV. The log-ratio bond equals −E0 ln z, the "chain bond" of `bpp_a_dependence_bound_probe.py`.

## What it does to κ

The mirror κ series holds one constant per-pair unit across A. The slope −d ln κ/d ln A does not depend on which constant is held. In ratio form the per-pair unit is −E0 ln z for every A, so the held series **is** the ratio-form series up to a constant factor, and

    s·p + δ = 0.2604989 ± 0.00722   with   δ = 0   in ratio form.

The B_pp drift δ(3→4) = 0.209 (grouped) or 2.29 (ruled) is a property of the difference form, not of the bond. In ratio form it does not bias the κ slope. H_coth's prediction p = 0.33007 at c0 = 0, which is 1/3 at 0.34σ (`docs/audits/2026-09-07-em-linking-kernel-and-exponent-are-degenerate.md`), is no longer undercut by bond drift.

## Not done here

- **Lean lemma (follow-up):** for blocks on disjoint strand sets joined by one connector, the trace picks up exactly one factor z. The repo's `MarkovTraceFamily` has the last-generator axiom but no shift or tensor API for blocks on higher strands, so that lemma is a separate piece of work.
- **Stale absolute figures:** difference-route figures such as the "31%" in `a3_mirror_residual_reconciliation.py` are pre-ruling absolute numbers and are not touched here.
