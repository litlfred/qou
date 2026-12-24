# Mass tower: the colour weight from the Markov trace, the Hecke instance, and E_Z vs the trace (2026-12-07)

Follows `2026-12-07-mass-tower-colour-walk-and-cabled-cut.md` and
`2026-12-07-mass-tower-cable-cut-and-exact-renewal.md`. Owner, verbatim: *"derive, dont assume"*;
card *"Yes, compare E_Z to the trace"*; card *"Bridge plus mixed shapes"*; card *"Do all of these"*
on the uses (eightfold ledger, N-table); *"N30 -> make depend N34"*; *"naro n18"*.

No measured value enters any statement below. All theorems are sorry-free and use only
`propext`, `Classical.choice`, `Quot.sound`.

## Literature first

- Jones–Wenzl projectors and `q`-symmetrisers, `Σ_w q^{ℓ(w)} T_w` and its quasi-idempotent scalar
  `Σ_w q^{2ℓ(w)} = q^{k(k+1)/2}[k+1]!`: Gyoja, *A q-analogue of Young symmetrizer*, Osaka J. Math.
  23 (1986); Kauffman–Lins (1994) ch. 3.
- Markov trace weights as principal specialisations of Schur functions: Wenzl, Invent. Math. 92
  (1988) (`wenzl1988`); Orellana, arXiv:math/9806163.
- Every trace on a semisimple algebra factors through the centre expectation; Plancherel masses:
  Goodman–de la Harpe–Jones (1989) ch. 2 (`ghj1989`).
- Corpus: `CableSymmetriser.sym_mul_self` (scalar unspecified), `CableSymmetriserEq.tr_sym_slN`,
  `HeckeColimitFamilyTrace.ocneanuMarkovTraceAt`, `OcneanuExpectationHecke.ocneanuExpectationHecke`,
  `LaurentHecke.tower` (the built convention-D trace over `ℤ[q, q⁻¹, (q²+1)⁻¹]`),
  `CentreAveragingRing.chart_cleared`, `JimboGL.jimboTrace_eq_wenzl`,
  `JimboGLWeyl.qtr_jimbo_blockIdempotent`, `QuantumGLCommutant.range_jimbo_eq_commutant`.

## What was assumed, and what is now derived

| Previously an input | Now | Lean |
|---|---|---|
| A braided Markov tower with an Ocneanu expectation | The Iwahori–Hecke colimit with **any** Markov trace family; on the built convention-D tower, **no hypothesis** | `ColourWeightFromTrace.hecke_colour_cable_cut`, `laurent_colour_cable_cut` |
| `Sym² = μ Sym` with `μ` unspecified | `μ = c_k = Π_{m<k} Σ_{j≤m+1} q^{2j} = q^{k(k+1)/2}[k+1]!` | `sym_mul_sym`, `symScalar_eq` |
| `τ_k = [k+1]/[2]ᵏ` as the sorted-word law | `[2]^{k+1} tr(Sym_k) = [k+2] c_k` under convention D, so `tr(P) = τ_{k+1}`; with `[k+2] = Σ_{a+b=k+1} qᵃq⁻ᵇ` it is the sorted-word sum | `tr_sym_conventionD`, `tr_sym_sorted_words`, `laurent_tr_sym` |
| Convention D as `z(q²+1) = q³` | equivalent to `[2] z = q²` | `conventionD_iff`, `zD_conventionD` |

## The character (bridge, trace level)

At the `sl_N` parameter `[N] z = q^N`:
`[N]^{k+1} tr(Sym_k) · Π_{c≤k}[c+1] = c_k · Π_{c≤k}[N+c]` (`tr_sym_hook_content`). So the
normalised one-row projector has trace `qdim(Sym^{k+1} ℂ^N)/[N]^{k+1}`, the hook-content
(balanced Weyl character) form. **Not done:** the rewrite of this product to
`WenzlWeightVanishing.schurPrincipal` for the one-row diagram, and the identification of `Sym`
with JimboGL's block idempotent inside the seminormal representation (the double-centraliser
thread "Prove the quantum Schur–Weyl double centraliser" holds the commutant side and left this
match open).

## Mixed shapes

- **Antisymmetriser.** `Sym` at `−q⁻¹` satisfies the same hypotheses (`alt_hqh`), so it absorbs every
  cable generator as `−q⁻¹`, and the colour cut applies verbatim.
  `[N]^k tr(Alt_k) = Π_{m<k} q̄^{m+1}[N−m−1]` (`tr_alt_slN`), and it is `0` from `N+1` strands on
  (`tr_alt_rowCap`): the row cap from the Markov rule alone.
- **Colour singlet** (`N = 3`): `[3]² tr(Alt₂) = q̄³[2]`, so the normalised singlet projector has
  trace `1/[3]³` (`tr_singlet`). This is what N30 now rests on, given N34.
- **Shape (2,1).** The scalar cut **fails** for a minimal idempotent of a block of dimension 2
  (`CentreChartVsTrace.scalar_cut_fails_mixed`: `P = E₁₁`, `a = E₂₁`, `b = E₁₂`). The octet
  glues only through a `d_λ × d_λ` transfer-matrix law, which is not stated or proved here.

## E_Z against the trace (`CentreChartVsTrace.lean`)

With block masses `c_J = w_J d_J` and `u_J` the value of `E_Z(A)` on block `J`:

- `tr = tr ∘ E_Z` per block (`CentreAveraging.trace_avg`), so every cut law of the trace holds for
  `tr ∘ E_Z` unchanged.
- The production chart is `x(A) = tr(A)² / (tr 1 · tr((E_Z A)²))`, and
  `2(tr 1 · tr((E_Z A)²) − tr(A)²) = Σ_{I,J} c_I c_J (u_I − u_J)²` (`chart_gap_lagrange`): the
  deficit is **exactly** the Plancherel variance of `E_Z(A)`. With positive masses, `x(A) = 1` iff
  `E_Z(A)` is scalar (`chart_eq_one_iff`).
- For a minimal idempotent of block `λ`: `x(P) · tr 1 = c_λ = d_λ tr(P)` (`chart_minimal`). The
  chart equals the cabled trace weight exactly on blocks of dimension 1: the one-row and one-column
  colours. For `(2,1)` it is `2 tr(P)`. That is the exact form of ledger item M5's
  sub-multiplicativity.

## Ledger and register edits in this PR

- `eightfold-open-problems.md`: the Schur–Weyl, row-cap/hook-content and decuplet rows cite the
  proved statements above in place of "cited".
- `intro-named-choices.md`: N30 rests on N13 and N34 (owner ruling); N18 narrowed (owner
  ruling). The active count is unchanged.
