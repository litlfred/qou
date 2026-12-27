# Pre-registration: does a photon word come out of the γγ search as an emitted photon?

Written 2026-12-26, before any number in this directory was computed. Question of the owner,
2026-12-26: "Either the photon word pops out of the GS calculation or it doesn't". Owner card of the
same day: what counts as an emitted photon is **a photon on its own three strands**.

The search is an enumeration, like the one in `../beta_pair_creation_word/` whose conventions it
keeps. It is not a Gröbner–Shirshov reduction and not an integer programme. No measured value is
read, except the pinned `q₀` in the sign test S4, which is reported apart.

## Setting (stated choices)

* `σᵢ² = hσᵢ + 1`, `h = q − q⁻¹`, represented on `V^{⊗7}` by `jimbo.py`. Strands 0–2 are the nucleon,
  strand 3 the lepton (labels as in premise L there: `ν = u`, `e⁻ = d`), strands 4–6 the photon.
* **Creation of the photon strands.** Three copies of `V` cannot be made from nothing: `V^{⊗3}` has no
  invariant. The neutral pair is `1 → V^{⊗3} ⊗ (V^{⊗3})*`. The three duals take no part in any crossing.
  By the snake identity the final state on the six strands is then an operator on `V^{⊗3}`, the
  block of the process on strands 4–6. So seven strands are enough, and no other choice enters.
  That the duals do not cross is a choice.
* The process word is `W = X · β`, `β = (σ₀σ₁⁻¹)³` on strands 0–2, applied first.
* `X` is a product of vertices `Vᵢ = σᵢσᵢ₊₁⁻¹`, `0 ≤ i ≤ 4`. (Corrected from `5` after a crash and before any count: `V₅` needs an eighth strand.) Main list: at most 4 vertices (8
  crossings, the bound of the earlier search). Extended list: at most 6 vertices. Variant, not
  ruled: mirrors `σᵢ⁻¹σᵢ₊₁` as well, at most 4 vertices.

## Conditions on X

* **S1, decay.** The block `B : n⊗ν → p⊗e⁻`, a 3×3 matrix with entries in `End(V^{⊗3})`, is not 0.
* **S2, connected.** `X` contains `σ₃^{±1}`, the only crossing between the lepton and the photon
  strands, so that the photon strands take part. Without it a photon is a separate factor: put in, not
  emitted.
* **S3, strands.** The permutation of `X` keeps `{0,1,2}`, `{3}` and `{4,5,6}`. Results without S3
  are reported too.
* **S4, positivity** (reading 3 of the earlier search), for survivors only: every character of a
  two-row shape of 7 is `≥ 0` at the pinned `q₀`.

## What counts as an emitted photon

The image of `H₃` in `End(V^{⊗3})` has basis `1, σ₀, σ₁, σ₀σ₁, σ₁σ₀`. An element of it is **a photon** when it is
`c·γ(φ)` with `c ≠ 0`, `φ ≠ 0`, `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`.

* **P1, exact.** `B = M ⊗ γ`: every entry of `B` is a multiple of one photon.
* **P2, neutral part.** The final state may also carry isospin on the photon strands. Keep only its
  invariant part: the `b` in the image of `H₃` with `qtr(b x) = qtr(B x)` for all `x`. P2 holds when
  every entry of `b` is a multiple of one photon.
* **P3, neutral part, entry by entry.** As P2, but the photon may differ from entry to entry.
* The definition makes a photon a class under conjugation by braids. Each test is repeated for
  `u⁻¹ b u` with `u` of at most 3 letters. This list is finite, so a failure of the class test is a
  statement about these `u` only.

P1 implies P2 implies P3. P3 is weak: in each entry it is one equation on five coefficients.

**It pops out** when some `X` with S1, S2, S3 has P1. **It pops out only as a neutral part** when P1
fails for all and P2 holds for some. Otherwise **it does not pop out** within these lists.

## Method

Work modulo the prime `2147483629` at two random values of `q`. A nonzero result is a proof that the expression is
not identically 0. A zero is confirmed exactly with polynomials in `q` before it is reported.

Controls: (a) `V₁³` and the count of words with S1 on strands 0–3 must agree with the earlier search (23
of 30); (b) `γ(φ)` placed by hand on strands 4–6 beside `V₁³` must pass P1; (c) a separate word on
strands 4–6 must give `b = B`.

## Expected

* P1 fails for every connected word (85 %): a crossing with a charged strand moves isospin.
* P2 holds for some connected word (25 %).
* P3 holds for some connected word (45 %).

## Amendment, after the main list had been run once

S2 is too weak as written. `V₂V₃ = σ₂σ₃⁻¹·σ₃σ₄⁻¹ = σ₂σ₄⁻¹`: the two crossings `σ₃` cancel, the photon strands
do not meet the others, and P1 holds for a trivial reason. S2 asked for the letter; its stated purpose was
that the photon strands take part. It is replaced by

* **S2′, linked.** Given S3, delete the strands 4–6 from `X`, or the strands 0–3. `X` is *split* when
  its operator equals the product of the two words that remain. S2′ asks that `X` is not split.

S2′ needs S3, so the count without S3 is reported with S2 only, and no conclusion is drawn from it.
Words are listed by S3 first, which makes lists up to 8 vertices possible; the tests P1–P3 are unchanged.
