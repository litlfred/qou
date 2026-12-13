# Fundamental named choices N1, N46, N26, N5, N32: what reduces and what stays (2026-12-13)

Preregistration: [2026-12-13-fundamental-named-choices-preregistration.md](2026-12-13-fundamental-named-choices-preregistration.md) (committed before the work below). Epic `qou-4iop`; beans `qou-pe7z` (N1), `qou-916b` (N46), `qou-p9vd` (N26), `qou-mqag` (N5), `qou-051k` (N32).

**Bottom line.** None of the five retires. One new Lean result (N46 is exactly a least-rank principle), one citation route for N46 to published mathematics, and three recorded checks (N1, N32, N5), all scope (a). No register row, block, number or `q₀` is changed here. Register wording goes through the thread "Close the N-table choices" and the owner.

## Literature first

- **Fibre functors.** Bichon, *The representation category of the quantum group of a non-degenerate bilinear form*, Comm. Algebra 31 (2003): every invertible `E ∈ GL_n` with `tr(E⁻¹Eᵗ) = −(q + q⁻¹)` gives a fibre functor on the Temperley–Lieb category, in every rank `n ≥ 2`. So the axioms do not fix the rank (already cited in the N46 row).
- **Growth of discrete quantum groups.** Banica and Vergnioux, *Growth estimates for discrete quantum groups*, arXiv:math/0611232v3 (read 2026-12-13; I believe it appeared in Infin. Dimens. Anal. Quantum Probab. Relat. Top. 12 (2009) 321–340, not checked against the journal). Proposition 2.1: polynomial growth implies amenability in the discrete quantum group sense. Theorem 4.1(1): the free orthogonal quantum group `A_o(n)` with `n ≥ 3` has exponential growth. `A_o(2)` has the invariants of `C(SU(2))`, whose growth is polynomial (their Theorem 2.1). `A_o(F)` with `F ∈ GL_n` is Bichon's `B(E)`, the quantum group reconstructed from a rank-`n` fibre functor.
- **Mirror, duals, CPT.** As in the 2026-12-07 antiparticle audit: Jones 1987, Reshetikhin–Turaev 1990, Turaev 1994, Lusztig 1993, Streater–Wightman 1964.
- **Pure braids.** Artin's presentation of the pure braid group; `P₂ = ⟨σ₀²⟩`. No outside source treats the constituent rule or the lepton ladder (2026-12-05 dependency audit).

## N46: a least-rank principle, and its published name

**Lean, new.** [`QOU/BraidsAndKnots/FibreRankMinimality.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/FibreRankMinimality.lean), on top of `FibreRankGrowth.lean`. Over `ℤ`, no `q`, no measured value:

- `admissible_iff_two_le`: the Clebsch–Gordan rank sequence of `n` is non-negative exactly when `n ≥ 2`;
- `isLeastRank_iff_eq_two`: the least admissible rank is `2`;
- `polyBounded_iff_isLeastRank`: for a non-negative rank sequence, polynomial growth (N46) holds exactly when the fibre rank is the least admissible rank;
- `three_admissible_not_least`: rank three is admissible, not least, and not polynomially bounded, so the principle is neither vacuous nor forced.

So N46 can be stated as **"the fibre functor is the smallest one"**, in the same form as the corpus's other minimality rules (shortest pure word in N26, least two-photon exponent in former N3). It is a restatement: Bichon's functors exist in every rank, so nothing in the axioms picks the least.

**Published name.** Since the fusion rules are those of `SU(2)`, the Banica–Vergnioux growth of the reconstructed discrete quantum group is polynomial exactly when the fundamental rank `n` is `2` (their Theorem 4.1 for `n ≥ 3`, `C(SU(2))` for `n = 2`), so N46 is, in their setting, polynomial growth of the discrete dual, and it implies amenability (their Proposition 2.1). Gap, stated plainly: their setting is a compact quantum group (a Hopf `*`-algebra with a Haar state); N46 is stated algebraically, before any `*`-structure, and in this paper unitarity at rank two is a consequence (`prop:transcription-fibre-rank-two` item 2), not an input. So the citation names the property; it does not replace the algebraic statement.

**Options for the register (for the "Close the N-table choices" thread, not decided here).** (a) keep the row as is; (b) add one sentence: "equivalently, the fibre rank is the least admissible rank (`polyBounded_iff_isLeastRank`); in the compact-quantum-group setting this is polynomial growth of the discrete dual in the sense of Banica–Vergnioux". The count does not change either way.

## N1: the vertex is unique up to the conjugacy gauge; the support stays chosen

Combining two existing sorry-free files: `PhotonSupportAndMinimalNeutral.neutral_two_letter` (the shortest non-trivial neutral words are exactly `σ_i^ε σ_j^{−ε}`, `i ≠ j`) and `PhotonVertexConjugacyGauge.vertex_isConj_inv`, `vertex_isConj_mirror`, `vertex_isConj_rotate` (all four are conjugate to `V = σ₀σ₁⁻¹` in `B₃`). So **`V` is, up to conjugacy, the unique shortest non-trivial neutral word**. No new Lean was needed; the two facts sit in separate files and neither the register nor `def:photon` states them together.

What stays chosen in N1: that a photon is `1` plus the Bruhat interval below the vertex, `span{1, σ₀, σ₁, V} = (R + Rσ₀)(R + Rσ₁)` (2026-12-05 audit, checked there), rather than, say, `1 + xV` alone or a longer word. Neutrality then fixes the weights (former N2). Scope (a); N1 stays counted.

## N32: CPT does not supply it (recorded)

The CP image has the bar mass, `m(CP β)(q) = m(β)(q⁻¹)` (`AntiparticleCPImageMass.massCP_eq_bar`). Adding time reversal does not help: word reversal preserves the Markov trace (`MarkovTraceSymmetries.markov_reverse`), and in a ribbon category orientation reversal with dual colours preserves the invariant (Turaev 1994, I.2), so the full CPT image of a word has the same mass as its mirror, the bar image. At real `q₀ ≠ ±1` it differs from the particle's mass on every chiral ledger word (electron ratio `q⁶`). The only ways to equal masses are to read the antiparticle at `q⁻¹` (N32) or to change the mass functional to a bar-symmetric one for every particle, which moves every scored number and is not proposed. N32 stays counted. Nothing new beyond the 2026-12-07 and 2026-12-12 audits; the T step is the one addition.

## N5: the pairing `m = g + 1` is not exponent conservation (negative, scope (a))

Test: does the decay `W⁻ → ℓ⁻ ν̄` conserve the braid exponent (writhe) under the ladder words? Lepton of generation `g`: `σ₀^{2g}` (writhe `2g`); antineutrino `σ₀⁻¹` (writhe `−1`); boson paired by the genus shift: `T(2, 2g+2) = σ₀^{2g+2}` (writhe `2g + 2`). Sum of products `2g − 1 ≠ 2g + 2` for every `g`; with the charge-conjugate channel `W⁺ → ℓ⁺ ν` it is `−2g + 1`. The neutral bosons `Z, H → ℓ ℓ̄` have product writhe `0` against `2g + 2 > 0`. So writhe is not conserved under the pairing and does not select it. With the three-strand electron word `σ₀σ₁σ₀` (writhe `3`, the positive stabilisation of `σ₀²`) the count is `3 − 1 = 2` against `4`, so the conclusion does not depend on the stabilisation. Genus is not additive under these decays either. The genus shift stays a new pairing premise, as the 2026-12-12 census says; counting it would add a row, not remove one. N5 stays counted.

## N26: status only

No new attack. As worded now (one strand per constituent; shortest pure braid with the prescribed pairwise linking whose closure is non-split), the three-strand zero-linking case is a theorem (in the row) and the two-strand case reduces to `P₂ = ⟨σ₀²⟩`. What is chosen is the rule itself; it has no outside source. Stays counted.

## What changes

Nothing in the register, blocks or numbers. New file: `FibreRankMinimality.lean`. Verification is stated in the PR.
