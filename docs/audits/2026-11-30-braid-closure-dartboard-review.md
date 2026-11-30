# Braid-closure "dartboard" visualiser: critical review (P14/P15)

Front F7, epic `qou-mfx2`. Owner, 2026-11-30 (~19:10Z): *"Critically review this one and if the simulator visualizer makes sense for the lies to the requirements and make sure all the results are lean proved."* Source: rows P14/P15 of `docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md` (branch `claude/mtower-paste-triage-2026-11-30`).

The pasted transcript is data. This note keeps what can be proved and states plainly what the picture cannot carry.

## Verdict in one line

A braid-closure picture is sound as **geometry of the closed braid**: its components, their lengths, the period and the Seifert count are exact, and they are now Lean-proved. It is **not** sound as a "dartboard", meaning a probability picture of where a particle is. Every requirement R1–R4 below rules that reading out unless a derived functional is supplied, and none exists in the corpus.

## The rotor model used here

The paste's rotor formula is not in the repository, so this front uses its own explicit model, approved by the lead on 2026-11-30, in place of it. Strand position k sits at x_k = (k − (n−1)/2)·a₀ in the cross-sectional disk. A letter σ_i^{±1} turns the pair at positions i, i+1 about their midpoint by ±π, with angle θ = π(1 − cos πτ)/2 over the letter's time slot, the cosine ramp. All other strands stay put.

## What is sound (closed in Lean)

File `lean/QOU/BraidsAndKnots/BraidClosureGeometry.lean`. Every theorem is sorry-free, with axioms `[propext, Classical.choice, Quot.sound]` only.

| Statement | Lean |
|---|---|
| π_W is the product of the adjacent swaps; the sign of a letter does not change it | `strandPerm` |
| The closure components are the cycles of π_W, fixed points included; Σ ℓ_c = n | `componentLengths`, `sum_componentLengths` |
| lcm(ℓ_c) = orderOf π_W, so the period of the strand configuration is lcm(ℓ_c)·T₀ | `lcm_componentLengths` |
| The positions recur after m traversals iff lcm(ℓ_c) ∣ m | `period_iff` |
| The rotor pair stays at distance a₀ when c² + s² = 1, over any commutative ring | `rotor_pair_dist` |
| A spectator at offset ≥ 3a₀/2 from the pair's midpoint stays at least a₀ from both rotor points, over any ordered field | `spectator_clear` |
| χ = n − L and C boundary components give 2g = L − n − C + 2 | `seifert_genus` |
| On three strands the period is 1, 2 or 3 revolutions (π_W ∈ S₃) | `three_strand_period` |
| Every odd-length word in B₃ closes to exactly two components | `odd_word_two_components` |
| The four 11-letter proton lift words (F6b) have C = 2, hence g = 4 | `nucleon_words_genus_four` |

Two items are cited, not formalised:
- that Seifert's algorithm on a closed braid gives a surface with n disks and L bands, so χ = n − L (Seifert 1935);
- that the closure's link components correspond to the cycles of π_W. This is the standard reading of a closed braid; the Lean file *defines* components as those cycles.

## R1 — measure zero: equations versus inequalities

A closure curve is a 1-dimensional set in a 3-dimensional solid torus, so it has measure zero. "The particle is on the curve" is an *equation*, and a dart thrown from any absolutely continuous distribution misses it with probability 1. A dartboard needs *inequalities*: a tube, a cell, or a positive-measure region with a weight. The corpus defines no such region and no weight, so the page draws curves and makes no hit-probability claim. **Sound only as geometry.**

## R2 — a canonical prior: Haar / A₃ counting, no chosen PDF

The only priors available without a choice are counting measures: uniform over the letters of a fixed length, or Haar measure on a compact group acting on the picture. The paste's dartboard uses a chosen density, which is a fit by another name. The page offers presets and free input, and puts no measure on words. A count-weighted statement, such as "a fraction f of the words of length L have C components", would be a combinatorial theorem. One example: every 11-letter word in B₃ has C = 2 (`odd_word_two_components`). **No prior is claimed.**

## R3 — topology alone sets no scale

The model has two units, the strand spacing a₀ and the traversal time T₀. Nothing in the braid word fixes either one. Topology gives ratios (the period lcm(ℓ_c)·T₀, distances in units of a₀) and never a length in metres or a time in seconds. A scale needs a coupling or an impedance: in the corpus that is the q-deformation through E₀ and the mass identity, which the closure geometry does not see. **The page labels a₀ and T₀ as units, not values.**

## R4 — single-mode caustics versus tower tails

The paste reads bright "caustics" in the overlaid curves as where a particle is likely found. That needs a single mode, one closed orbit carrying all the weight. The corpus mass and trace constructions are towers: sums over colours or levels (the Jones–Wenzl colour tower, Σ f(R_k)) whose tails are not negligible. A single-closure picture shows one term of such a tower at best, and its caustics are features of a projection, not of a density. **Do not read caustics physically.**

## Genus 4 "= Bring's genus 4" (P15): numerology

The count is right. Each proton lift word has n = 3, L = 11 and C = 2, which gives χ = −8 and g = 4. But:
1. The value is forced by parity. Every odd-length word in B₃ gives an odd permutation of three points, hence a transposition, hence C = 2 (`odd_word_two_components`). So g = (L − 3)/2 depends only on the word length, and **every** 11-letter 3-braid gives g = 4.
2. The braid Seifert surface is not minimal. Its genus is an upper bound on the genus of the closed link, not a link invariant. A different braid word for the same link gives a different number.
3. Bring's surface has genus 4 for an unrelated reason (a curve in ℙ⁴).

So "genus 4 = Bring" is **numerology**, refuted-(a) as a derivation within the current construction. It stays out of the paper.

## What the simulator must NOT claim

- No orbital, density or probability of position, since no derived functional maps a closure to a density (R1, R4).
- No physical length or time; a₀ and T₀ are units (R3).
- No prior over words beyond counting (R2).
- No fitted or tuned parameter.
- No physical meaning for the Seifert genus, and no link to Bring.

The page `simulators/braid_closure.html` follows these rules. It states them at the foot of the page.
