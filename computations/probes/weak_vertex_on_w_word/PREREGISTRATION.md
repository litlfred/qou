# Preregistration: is the weak-vertex factor 1/(1+o) carried by the W word?

Written 2026-12-19 before any run. Follows `weak_vertex_triplet_channel` (PR 15938), which found
that letters of the scored nucleon word `V³` do not realise the triplet-channel premise of
`one_vertex_ratio` (ratio 0.952 against `(1+o)⁻² = 0.8205`). This probe asks the next question:
does the corpus **W word** carry it?

## Objects (all from the corpus, nothing chosen here)
- W word: `σ₀⁴ ∈ B₂` (`QOU/StandardModel/Particles/Words.lean`, dictionary Table 2).
- Hecke relation `(σ − q)(σ + q⁻¹) = 0`; on `H₂` the idempotents are the triplet (`σ = q`) and
  singlet (`σ = −q⁻¹`) projectors.
- Markov trace on `H₂` normalised by `tr(1) = 1`, `tr(σ) = z`, so `tr = y₊·χ₊ + y₋·χ₋` with
  `y₊ + y₋ = 1`, `q y₊ − q⁻¹ y₋ = z`.
- Averaged interface `⋈ = (σ + σ⁻¹)/2`; `o = tanh(ln q)`, `(1+o)(q+q⁻¹) = 2q`.
- Two Markov parameters already in the corpus: `z_D = q³/(q²+1)` (ruled, decay channel) and
  `z = q` (the augmentation, 2026-09-08 ruling record).

## Tests (exact sympy, generic q, no measured value)
- **T1** at `z_D`: replace `k = 1, 2, 3, 4` letters of `σ⁴` by `⋈`; is `tr(word_k)/tr(σ⁴)`
  exactly `(1+o)⁻ᵏ`?
- **T2** the same at `z = q`.
- **T3** solve `tr(⋈σ³)/tr(σ⁴) = 1/(1+o)` for `z`; list all solutions.
- **T4 (control)** at `z_D`, insert the triplet projector before tracing; the ratio must be
  exactly `(1+o)⁻ᵏ` (this is `one_vertex_ratio`). If T4 fails, stop: the harness is wrong.

## Prediction (stated in advance)
T1 fails because `y₋ ≠ 0` at `z_D`; T2 passes because `y₋ = 0` at `z = q`; T3 gives only `z = q`.

## Verdict rule
- If T1 passes: the factor is carried by the bare W word at the ruled `z_D`.
- If only T2/T4 pass: the factor is equivalent to evaluating the W on the triplet channel, which on
  `H₂` is the same as the augmentation `z = q`. Recorded as an equivalence, scope (a); it does not
  derive the factor, because nothing in the corpus says the W vertex uses `z = q`.
- Any other pattern: report as found.
No accuracy comparison is made; no measured value enters.
