# Mass tower: the cable trace is the Wenzl weight; the mixed-shape transfer cut (2026-12-07)

Follows `2026-12-07-colour-weight-from-trace.md` (PR #12785), whose two named "not done" items
this closes. Owner: card *"Bridge plus mixed shapes"*; *"next"*.

No measured value enters. Both theorems are sorry-free with axioms `propext`, `Classical.choice`,
`Quot.sound`.

## Literature first

- Wenzl, *Hecke algebras of type A_n and subfactors*, Invent. Math. 92 (1988) (`wenzl1988`):
  Markov weights are principal specialisations `s_λ(1, Q, …, Q^{N−1})/[N]_Q^{|λ|}`.
- Matrix units of a semisimple algebra and the conditional-expectation form of a trace on a
  block: Goodman–de la Harpe–Jones (1989) ch. 2 (`ghj1989`); Jones, Invent. Math. 72 (1983).
- Corpus: `WenzlWeightVanishing.schurPrincipal`, `OcneanuWeightBranching.twoRow` / `cells_twoRow`
  / `hook_twoRow_row0`, `CableCut.reduce_to_cable`, `CentreChartVsTrace.scalar_cut_fails_mixed`.

## 1. The bridge (`ColourWeightWenzl.lean`)

- `schurPrincipal_row`: `s_{(n)}(1, Q, …, Q^{N−1}) · Π_{j<n}(1 − Q^{j+1}) = Π_{j<n}(1 − Q^{N+j})`.
- `one_sub_qsq_pow`: `1 − q^{2m} = −q^m (q − q⁻¹)[m]`.
- **`tr_sym_eq_schurPrincipal`**: at `[N] z = q^N`,
  `q^{(k+1)(N−1)} [N]^{k+1} tr(Sym_k) = s_{(k+1)}(1, q², …, q^{2(N−1)}) · c_k`.
  As `levelBracket N (q²) = q^{N−1}[N]`, the normalised colour cable has trace
  `wenzlWeight N (q²) (k+1)`, the weight `JimboGL.jimboTrace_eq_wenzl` gives to the
  `Sym^{k+1}` multiplicity space. The colour weight is a character ratio. Hypotheses: `q q̄ = 1`
  and every `1 − q^{2i}` a unit (generic `q`).

Not done: matching `Sym` with JimboGL's block idempotent element by element (the trace match above
does not need it).

## 2. The mixed-shape cut (`CableTransferCut.lean`)

For matrix units `e i j` (`i, j < d`) of one block of the cable algebra, minimal idempotent
`E = e 0 0`, block minimality `E y E ∈ R E` and fullness `E y = Σ_j E y e j j`:

  `tr(a E b) · tr(E) = Σ_{j<d} tr(a e 0 j) · tr(e j 0 b)`   (`transfer_cut`).

For `d = 1` this is the scalar cut. For the octet `(2,1)` (`d = 2`) it has two terms, and it agrees
with the counterexample `scalar_cut_fails_mixed` (`a = E₂₁`, `b = E₁₂`: both sides are `1`). A chain
glued through mixed-shape cables is therefore a product of `d × d` transfer matrices
`M_{jk} = tr(e j 0 · a · e' 0 k)`. The existence of the matrix units in the Hecke cable algebra is
the seminormal decomposition. It is assumed through the three hypotheses, not constructed on the
braided tower.

**Bearing on N18.** Across a mixed-shape cable the trace is a matrix product, so the logarithm of
the trace is not additive over the pieces in general. The narrowed N18 (owner ruling 2026-12-07)
already keeps extensivity across mixed-shape cables as the remaining choice. This result shows
what it would have to override.
