# The trace of the colour-`k` cable symmetriser

Issue #12739. Follows `2026-12-07-colour-k-cable-symmetriser.md` (PR #12732).
Pure algebra over a commutative ring; no measured value; no division.

## Preregistration (written before any Lean)

**Claim.** On a `MarkovTrace` with `BraidedTower`, `g_m² = h g_m + 1`, `q h + 1 = q²`, define the
lower-parabolic symmetriser on the cable generators `b, …, b + k − 1`:

* `desc t 0 = 1`, `desc t (j+1) = desc t j · g_{t−j}` (= `g_t g_{t−1} ⋯ g_{t−j+1}`),
* `SymL b 0 = 1`, `SymL b (k+1) = SymL b k · Σ_{j ≤ k+1} q^j desc (b+k) j`.

Then (i) `SymL b k · g_i = q · SymL b k` for every cable generator, and (ii)
`tr(SymL b (k+1)) = tr(SymL b k) · (1 + z q Σ_{j ≤ k} q^{2j})`, hence
`tr(SymL b k) = Π_{m < k} (1 + z q [m+1]_{q²})`, `[n]_{q²} = Σ_{j<n} q^{2j}`.

**Route.** (i) mirrors `sym_mul_g` (reflected indices). (ii) Each coset representative of length
`j + 1` is `g_t · R` with `R = desc (t−1) j` below the top; `tr(S g_t R) = tr(R S g_t) = z tr(R S)
= z tr(S R) = z q^j tr(S)` by cyclicity, the Markov rule and right absorption.

**Specialisation (evidence, not proof).** At the `sl_N` value `z = q^N / [N]` (balanced
`[n] = (q^n − q^{−n})/(q − q^{−1})`) the step factor should be `q^{m+1} [N+m+1] / [N]`, so `tr` is
`[k+1]_{q²}!` times the quantum dimension of `Sym^{k+1} V_N` over `[N]^{k+1}`, up to a power of `q`.
For `N = 2` this is the `[k+2]`-type value.

**What would refute it.** A coset term whose top letter is not alone above `S`, or a failing
absorption; the Lean either closes or names the case.

**Not claimed at preregistration.** `SymL = Sym` (the upper-parabolic form of PR #12732) on a
generic tower; both are `Σ_w q^{ℓ(w)} T_w` in `H_n(q)`. (Proved afterwards: §Agreement below.)

## Result

All of the preregistered claim holds, in `QOU/MassTheory/MTower/CableSymmetriserTrace.lean`
(lean-direct clean, sorry-free; `#print axioms`: `propext`, `Classical.choice`, `Quot.sound`).

| Lean | Statement |
|---|---|
| `desc_far`, `desc_shift` | far commutation; `desc_j · g_i = g_{i−1} · desc_j` above the bottom letter (braid relation). |
| **`symL_mul_g`** | `SymL b k · g_i = q · SymL b k` on every cable generator. |
| `symL_absorbs`, **`colourL_cable_cut`** | the cut law with `P = SymL b (k+1)`. |
| `desc_succ_top`, `mul_desc_of_absorbs` | the top letter peels off; the rest is absorbed as `q^j`. |
| **`tr_symL_succ`** | `tr(SymL b (k+1)) = tr(SymL b k) · (1 + z q Σ_{j ≤ k} q^{2j})`. |
| **`tr_symL`** | `tr(SymL b k) = Π_{m < k} (1 + z q [m+1]_{q²})`. |

So the colour-`(k+1)` cable (k generators, `k + 1` strands) has
`tr(P) = (1 + z q)(1 + z q [2]_{q²}) ⋯ (1 + z q [k]_{q²})`, a polynomial in `z` and `q` with
nonnegative integer coefficients; nothing is divided.

## The `sl_N` value (now a Lean theorem, `tr_sym_slN`; derivation below)

With balanced `[n] = (q^n − q^{−n})/(q − q^{−1})` one has `[m+1]_{q²} = q^m [m+1]` and the
`q`-integer identity `q^{m+1}[N+m+1] = [N] + q^{N+m+1}[m+1]`. Hence at `z = q^N / [N]` each factor is

`1 + z q [m+1]_{q²} = ([N] + q^{N+m+1}[m+1]) / [N] = q^{m+1} [N+m+1] / [N]`,

and `tr(SymL b k) = q^{k(k+1)/2} [N+1][N+2] ⋯ [N+k] / [N]^k
= q^{k(k+1)/2} [k+1]! · dim_q Sym^{k+1}(V_N) / [N]^{k+1}`, with
`dim_q Sym^n V_N = [N][N+1]⋯[N+n−1]/[n]!`. Checked in exact rationals at `q = 3/2`, `N ≤ 4`, `k ≤ 5`. The factor `[k+1]!` (times the power of `q`) is
`Σ_w q^{2ℓ(w)}`, the scalar by which the unnormalised symmetriser exceeds the idempotent, and
`[N]^{k+1}` is the normalisation `tr(1) = 1`. For `N = 2`: `tr = q^{k(k+1)/2}[k+2]!/[2]^{k+1}`,
the `[k+2]`-type quantum dimension of the spin-`(k+1)/2` representation. Whether the corpus's `z`
takes the value `q^N/[N]` is a property of the tower, not of this lemma; the theorem holds for every
`z`.

## Agreement of the two forms (`CableSymmetriserEq.lean`)

Second preregistration (owner's standing "keep closing gaps", coordinator follow-up): prove
`Sym = SymL` on a generic braided tower, then state the `sl_N` value without division.

**Route.** Unfold one level of each form and use the induction hypothesis at `k` and `k − 1`:
both become `Sym_mid · (coset sum) · (coset sum)` in opposite orders, with `Sym_mid` on the middle
generators. So it suffices that, with `t = b + k`,
`(Σ_{i ≤ k} q^i desc_i)(Σ_{j ≤ k+1} q^j asc_j) = (Σ_{j ≤ k} q^j asc_j)(Σ_{i ≤ k+1} q^i desc_i)`.
Below the diagonal (`i + j ≤ k`) the words commute (`desc_asc_comm`); on and above it
`desc_i asc_j = asc_{j−1} desc_{i+1}` (`desc_asc_swap`, braid relation only). The index map
`(i, j) ↦ (j, i)` resp. `(j − 1, i + 1)` is a bijection preserving `i + j`
(`cosetSum_swap`, by `Finset.sum_nbij'`).

| Lean | Statement |
|---|---|
| `desc_asc_comm`, `desc_asc_swap` | the two word moves; only far commutation and the braid relation. |
| `cosetSum_swap` | the coset sums swap. |
| **`sym_eq_symL`** | `Sym b k = SymL b k` for all `b, k`, on any braided tower (no quadratic relation used). |
| `tr_sym` | `tr(Sym b k) = Π_{m<k} (1 + z q [m+1]_{q²})`. |
| **`colour_cable_cut_trace`** | the colour cut with `tr(P)` replaced by its product. |
| `qint`, `qint_succ` | balanced `[n] = Σ_{i<n} q^{n−1−i} q̄^i`, `[n+1] = q^n + q̄ [n]`. |
| `slN_step` | `[N](1 + z q [m+1]_{q²}) = q^{m+1}[N+m+1]` when `[N] z = q^N`, `q q̄ = 1`. |
| **`tr_sym_slN`** | `[N]^k · tr(P_k) = Π_{m<k} q^{m+1}[N+m+1]`. |

All sorry-free; `#print axioms`: `propext`, `Classical.choice`, `Quot.sound`.

## Literature

Ocneanu trace and its Markov parameter: Jones, *Hecke algebra representations of braid groups and
link polynomials*, Ann. of Math. 126 (1987), §5–6 (the values of `z` for which the trace factors
through `sl_N`). Traces of `q`-symmetrisers as quantum dimensions of symmetric powers: Aiston–Morton,
*Idempotents of Hecke algebras of type A*, J. Knot Theory Ramifications 7 (1998). What is new here
is the recursion on a generic Markov tower, with no basis and no division.
