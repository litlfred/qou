# Rank two of the fibre: why the axioms cannot give it, and a q-free hypothesis that does (2026-12-07)

Scope: structural gap 1 of the 2026-12-07 audit. Rank two, `dim τ(V) = 2`, rests on `conj:fibre-rank-naturality` (the channel ranks of the fibre braiding are those of a symmetry, a `q → 1` reading). Owner direction 2026-12-06: the axioms say nothing at the fibre level. The named-choices table called rank two "derived". **No axiom or block statement changes here except the N-table wording, drafted on the branch for the owner.**

## Literature first

- Bichon 2003 (`bichon2003`, arXiv math/0111114): for every `n ≥ 2` and every invertible `E ∈ GL_n` with `tr(E⁻¹Eᵀ) = −(q + q⁻¹)` there is a Hopf algebra `B(E)` monoidally equivalent to `O_q(SL₂)`, so `Rep U_q(sl₂)` has a fibre functor of rank `n`. Etingof–Ostrik 2004 (`etingof-ostrik2004`): these are all of them.
- Bichon–De Rijdt–Vaes 2006 (`bichon-derijdt-vaes2006`): the unitary ones have `n ≤ |q + q⁻¹|`. This bound depends on the value of `q`, so it is not a q-free route, and with `q₀` it would bring a measured value into a proof.
- Walton–Wang 2016, Math. Z. (doi 10.1007/s00209-016-1666-1, arXiv 1503.09185): the universal quantum groups coacting on the dimension-2 regular algebra `A(E)` in `n` generators have finite GK dimension if and only if `n = 2`. Chirvasitu–Walton–Wang 2019 (arXiv 1807.01894), Example 3.10 and Lemma 3.6: for cosemisimple `B(E)` with `n > 2`, `GKdim = ∞`, because the simple comodules grow exponentially in dimension; `GKdim B(E) = 3` at `n = 2`. Added to `folio/references/` as `walton-wang2016` and `chirvasitu-walton-wang2019` (metadata checked against the publisher records).

## 1. The gap cannot be closed from the axioms

Axioms 1 to 5 of `def:quantum-observable-universe` are categorical, except axiom 2 (Haar pairing on `τ(A)` non-degenerate) and the chirality clause of axiom 5. Take `C = Rep U_q(sl₂)` at generic `q`, `A` its coend, and the Bichon fibre functor of rank `n ≥ 3`. Then `τ(A) = B(E)` is cosemisimple for generic `q` (Bichon 2003), so its Haar pairing is non-degenerate; the braiding is unchanged, so chirality holds; axioms 1, 3, 4 and 5a are statements in `C` and do not see `n`. So each `n ≥ 2` gives a model, and **rank two is independent of the axioms as written.** This is a literature argument, not a Lean proof: a full Lean model of the QOU structure at `n = 3` is not attempted. Its rank shadow is in Lean: `ranks_fibreRanks` and `ranks_nonneg_of_two_le` show that the categorical rank recurrence and non-negativity hold for every `n ≥ 2`.

Consequence: rank two must come from a stated hypothesis, an axiom or a named choice. Calling it "derived" is wrong, and the draft fixes the N-table.

## 2. A hypothesis with no q and no classical limit

The simple objects satisfy `V₁ ⊗ V_{k+1} ≅ V_k ⊕ V_{k+2}`, `V₀ = 𝟙` (Clebsch–Gordan, categorical, from 5a at generic `q`). An additive strong monoidal `τ` turns this into ranks: `d k = rank τ(V_k)` has `d 0 = 1`, `d 1 = n`, `d (k+2) = n·d (k+1) − d k`.

**(G) Polynomial growth.** The fibre ranks of the simple objects grow at most polynomially in `k`. By Peter–Weyl for the coend, `τ(A) = ⊕ τ(V_k)^∨ ⊗ τ(V_k)` as a filtered module, so (G) says the truncations `A_{≤J}` of axiom 2 have polynomially growing rank, the same as `GKdim τ(A) < ∞` (Chirvasitu–Walton–Wang, Example 3.10).

Lean, `QOU/BraidsAndKnots/FibreRankGrowth.lean`, lean-verify clean, sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound`, all over `ℤ` and `ℕ`, with no real numbers:

| Theorem | Statement |
|---|---|
| `two_le_of_nonneg` | non-negative ranks force `n ≥ 2` (`n = 0` gives `d 2 = −1`, `n = 1` gives `d 3 = −1`) |
| `eq_succ_of_two` | `n = 2` gives `rank τ(V_k) = k + 1` (the rank formula the proof of `prop:transcription-fibre-rank-two` argues but does not formalise) |
| `two_pow_le_of_three_le` | `n ≥ 3` gives `2^k ≤ rank τ(V_k)` |
| `eq_two_of_polyBounded` | non-negative and polynomially bounded ranks give `n = 2` |
| `polyBounded_iff_eq_two` | for non-negative ranks, (G) holds exactly when `n = 2` |
| `rank_three_not_polyBounded` | the rank-3 sequence meets every categorical count and non-negativity, and fails only (G) |

What this narrows: the hypothesis moves from a comparison with a classical symmetry at `q = 1` to a growth property of the object `τ(A)` that axiom 2 already speaks about. `n ≥ 2` and the ranks `k + 1` are now proved, not argued. What it does not do: (G) is still a hypothesis. Follow-up (same day): `fibreRanks_of_clebschGordan` derives the recurrence from the Clebsch–Gordan isomorphisms for any isomorphism-invariant, additive, multiplicative rank with rank one on the unit, and `rankNaturality_of_polyBounded` shows (G) implies rank-naturality, so the six blocks stated under rank-naturality now cite N46. That a fibre functor gives such a rank (rank of free modules over a nonzero commutative ring) is not formalised.

## 3. Options for the owner

| Option | What is assumed | Status of rank two | Cost |
|---|---|---|---|
| A. Growth (G) as a named choice | `τ(A)` has polynomial growth (finite GK dimension) | derived given (G), Lean end to end on the rank side | new N row; conj block restated or a sibling block |
| B. Rank-naturality (N) as a named choice | channel ranks of a symmetry, `s − r = n` | derived given (N) (existing Lean) | N row only |
| C. Rank two as an axiom datum | `τ(V) ≅ R²` | axiom, like N34 for `W` | definition edit |
| D. Keep it an open conjecture | nothing new | Conditional, 585 of 890 proved results conditional | none |

Unitarity with Bichon–De Rijdt–Vaes is not offered: it needs `|q + q⁻¹| < 3`, a statement about the value of `q`.

## Draft on the branch (no PR)

- `intro-named-choices.md`: N9, N13 and rows "Markov parameter", "colour weights", "up and down quarks" say Conditional on `conj:fibre-rank-naturality` instead of "derived".
- The new Lean file. Not wired to a block yet; `.jsonld` not regenerated (done when the PR is approved, `kg-update`).
- Side finding, not applied: the 2026-12-06 audit (Round 4) shows the Markov parameter `z = q³/(q²+1)` follows from 5a alone, so N13 and the "Markov parameter" row may not need rank two at all.
