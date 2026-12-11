# Normal-form reduction of bond words: what each reduction costs (qou-brng)

Owner question (Carl, 2026-12-05 01:30Z): can the passers above the strand-pair bound be shown to
beat every word with at most 6 merges through the normal-form reduction, with some reductions
ignorable or bounded? Card pick "Both, in parallel": this note is the Lean lemma and its check;
a sibling thread looks for a positive basis.

## Result (Lean, sorry-free, `QOU/Nuclear/StrandRoutingReductionBound.lean`)

Human statement. Write a bond word as a product of transpositions. If some `k` of its letters are
deleted, then (whatever permutation `c` stands in front)

1. the number of strand cycles changes by at most `k` (`cycleCount_sublist`), so the merge count
   moves by at most `k`;
2. if every letter is a genuine transposition, the sign is multiplied by `(-1)^k`
   (`sign_sublist`), so the merge shift has the parity of `k`.

In the Hecke normal form `Σ_w c_w(h) T_w` every power of `h` comes from one deleted letter:
`T_w T_s = h T_w + T_{ws}` when the length goes down keeps `T_w` (letter not applied) and
`σ⁻¹ = σ − h` does the same. So a term whose merge count differs from the word's by `d` carries
only powers `h^k` with `k ≥ |d|` and `k ≡ d (mod 2)`. The Hecke algebra itself is not formalised;
the "one `h` = one deleted letter" rule is the expansion algorithm, checked in the probe.

Consequence. As `q → 1` (`h → 0`) the trace ratio of a word tends to `2^(−merges)` and its readout
`−ln r / ln 2` to its merge count. So for a fixed word length, a passer with 8 merges beats every
word with at most 6 merges once `q` is close enough to 1.

## Check at the proton pin (`computations/probes/normal_form_reduction`)

For the 8 A = 4 passers above the pair bound (PR 11678) and the A = 3 word V2V3V4V2:

* R1: the Ocneanu recursion `τ(a T_{n−1} b) = z τ(ab)` reproduces the Schur–Weyl trace (8.7e−40).
* R2, R3: every term has `k ≥ |d|`, same parity, and the lowest `k` in each shift group is exactly `|d|`.
* R4: the term sum equals the trace ratio (1.2e−40).

The reductions are **not** ignorable at q0 (h ≈ 0.21). Many paths add up and the merge-shift groups
alternate in sign: for V1V4V2V5V7V9V7V9V5 (readout 6.797 ln 2) the shares of `r` by shift
d = 1, 0, −1, −2, −3 are −0.85, +4.92, −5.37, +3.12, −0.97. So no truncation bounds the readout
term by term. The Temperley–Lieb form `σ = q − e` is worse (shares up to 1e13). What is regular is
the per-term trace `ρ(w) = τ(x T_w)/τ(x)`, which falls by about 1.6 per merge (classically 2).

## Literature

* Iwahori–Hecke algebra normal form and the quadratic relation: N. Iwahori, J. Fac. Sci. Univ. Tokyo
  10 (1964); Humphreys, *Reflection Groups and Coxeter Groups* (1990), §7.
* Markov trace and its recursion: V. F. R. Jones, Ann. of Math. 126 (1987) 335–388 (Ocneanu trace).
* Positive bases (the route the sibling thread tries): D. Kazhdan, G. Lusztig, Invent. Math. 53 (1979)
  165–184; B. Elias, G. Williamson, Ann. of Math. 180 (2014) 1089–1136 (positivity).
* Cayley distance (merges = n − cycles) and transposition deletion: standard; see
  `StrandRoutingMergeCount.lean`, `StrandRoutingVertexBound.lean`.

Nothing fitted; AME not read.
