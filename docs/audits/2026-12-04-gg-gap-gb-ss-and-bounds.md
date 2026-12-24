# Gap items 6 and 8: GB spectral sequence over ℚ(q), and the step-8 convergence bound

Date 2026-12-04. Beans `qou-533j` (with `qou-6qbv`, `qou-sw8n`) and `qou-alds`. Red-team source:
[`2026-12-04-gg-red-team/F-gb-jet-truncation.md`](2026-12-04-gg-red-team/F-gb-jet-truncation.md) rows 1, 2, 5, 11.
Nothing committed. The `2 = 2` predicate, the `δ ≡ 0` instance and the A3 literals were retired in
`222e6dc03` and are not touched here.

## Literature

- Spectral sequence of a filtered complex, convergence for a finite filtration: [weibel1994] §5.4–5.5.
- A split semisimple algebra is separable, so `HH⁰ = Z(A)` and `HHᵏ = 0` for `k > 0`: [weibel1994] §9.
  `H_n(ℚ(q))` is split semisimple: [geckpfeiffer2000].
- `gr_L H_n` is the nil-Coxeter algebra (standard; Fomin–Stanley). Library searched (INDEX, `sections`,
  `ocr`) for nil-Coxeter / Hochschild: the only nil-Coxeter hit is a reference inside `arxiv-1409.1198v1`
  to Brichard, *The center of the nilcoxeter and 0-Hecke algebras* (arXiv:0811.2590, not held), which
  bears on `E₁^{*,0}` (the centre). `1104248094` (Hochschild and cyclic homology of quantum groups) has a
  spectral sequence but for quantum groups, not for the length filtration of `H_n`. No held source computes
  this spectral sequence. No web search was run.
- Kerov's `q`-Plancherel process and its central measure `M_{n,q}(λ) = D_λ(Q) dim λ / {n!}_Q`:
  [feray-meliot2012] Def–Prop 2.1 (`library/arxiv-1001.2180v2/sections/sec-007-21-definition.md`),
  with the trace form in §2.2 (`sec-008`). They cite Kerov and Strahov §3 for the equivalence. The path
  probability `q^{b(Λ)}/∏{h}_q = D_Λ/{n!}_q` depends only on the endpoint, so the process is central.
  This is the fact item 8 needs.

## Item 6: the length-filtered Hochschild spectral sequence

**Which `J^•`.** `qou-sw8n` lists four readings:

1. Rewrite depth. Not a well-defined algebra filtration (2026-08-16 audit), so there is no spectral sequence.
2. Image of the ideal power `I^ℓ`. Proved to be `⊥` for `ℓ ≥ 1` (`WordFiltrationObstruction`). The
   sequence is then `E₁ = E_∞` trivially and says nothing.
3. Coxeter length. This is what `prop:gb-spectral-sequence` now states, and it is the one computed here.
4. Confinement level. The Hochschild differential does not preserve it (1020 violating entries at `n = 3`,
   `gb_spectral_sequence_h3_probe.py`), so it gives no filtered complex.

Only reading 3 gives a spectral sequence with content.

**Method.** Exact, no floats. Producer:
[`computations/probes/gb_spectral_sequence_generic_exact_probe.py`](../../computations/probes/gb_spectral_sequence_generic_exact_probe.py)
(needs `python-flint`); result in `gb-spectral-sequence-generic-exact.result.json`.

1. Structure constants of `H_n` in `ℤ[h]`. The weight-0 part is the nil-Coxeter product, and the weight-1
   part is exactly `h` times a sign pattern. Checked for `n = 3, 4`.
2. `E₁ = HH(NC_n)` by weight. `NC_n` does not depend on `q`, so `E₁` over `ℚ(q)` is `E₁` over `ℚ`
   tensored up. All of `n = 2, 3` and degrees 0 and 1 of `n = 4` use exact rational rank. Degree 2 of
   `n = 4` uses rank mod a 61-bit prime. That is a lower bound on the rational rank, so it gives an upper
   bound on `E₁^{p,2}`.
3. `d₁` on `E₁^{*,1}` is exactly `h` times the weight-1 map. Its vanishing was checked over `ℚ`.
4. The abutment is `HH⁰ = p(n)` and `HHᵏ = 0` for `k > 0`. Every degree-1 class must therefore support a
   differential into a nonzero `E₁^{p+r,2}`, which forces the pages.

**Result: Derived (exact over ℚ(q); the forcing argument is in the probe's assertions).**

| n | E₁ deg 0 (weight: dim) | E₁ deg 1 | E₁ deg 2 | nonzero differentials | E_∞ reached |
|---|---|---|---|---|---|
| 2 | 0:1, −1:1 | 0:1 | 2:1 | d₂ (rank 1) | E₃ |
| 3 | 0:1, −2:1, −3:1 | 0:1, −2:1 | 2:2 | d₂, d₄ (rank 1 each) | E₅ |
| 4 | 0:1, −4:1, −5:2, −6:1 | 0:1, −4:1, −5:2 | −3:2, 2:2 | d₂ (rank 3), d₆ (rank 1) | E₇ (degrees ≤ 2) |

- `n = 3`: this confirms `E₅` and the earlier probe's `d₂, d₄ ≠ 0`. The confirmation now holds over
  `ℚ(q)`, not only mod two primes at two values of `q`.
- `n = 4`: the weight-`−4` class cannot die by `d₁` (checked to be 0). Its only target is weight 2, so
  `d₆ ≠ 0`. `E^{2,2}` has dimension at most 2 and must absorb both the weight-0 class and the weight-`−4`
  class, so the two weight-`−5` classes die by `d₂` into `E^{−3,2}`. As a side result, `E₁^{*,2}` is
  pinned exactly to `{−3:2, 2:2}`.
- Corroboration: the full pages computed by an independent rank formula mod `10⁶+3` and `2³¹−1` at
  `q = 2, 3, 5` agree (`--pages`).
- The sequence does not collapse at `E₂` for any `n` checked (2, 3, 4). The last nonzero differential is
  `d_{2(n−1)}`. That pattern was seen at three values of `n` and is not proved.

**Lean (Derived, `n = 2`).**
[`QOU/BraidsAndKnots/LengthSpectralSequenceH2Obstruction.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/LengthSpectralSequenceH2Obstruction.lean)
works over a generic `CommRing`. `derivation_lift_forces` proves that a derivation with `D T = aT + c`
in an algebra with `T² = hT + 1` and `{1, T}` independent forces `a(h² + 4) = 0`. The file builds
`H₂ = AdjoinRoot (X² − hX − 1)`, proves the relation and the independence, and derives
`hecke2_lengthDerivation_no_lift`: `a = 0` when `h² + 4 ≠ 0`, where `h² + 4 = (q + q⁻¹)²`. Together with
`HH¹(H₂) = 0`, this is the statement `d₂ ≠ 0` at `n = 2`. The `n = 3, 4` statements are not formalised.

**What "no free parameters beyond E₂" should become** (docstring of `gb_spectral_sequence_e2_iso`):

> "Conditional on `GBSpectralSequenceCollapsesAtE2`, an abstract class with free graded pieces and no
> instance. For the length filtration of `H_n(q)` the collapse is false: `d₂ ≠ 0` for `n = 2, 3, 4`
> (exact over `ℚ(q)`; `n = 2` formalised in `LengthSpectralSequenceH2Obstruction`). What does hold
> unconditionally is finite convergence, `E_r = E_∞` for `r > (k+2)N`. `E_∞` carries no jet data: in
> degree 0 it is the centre (`p(n)` classes, fixed by Wedderburn), and in positive degree it is 0."

No owner ruling on `J^•` is needed for this: three of the four readings give no spectral sequence with
content.

## Item 8(a): ConvergenceBound

**Result: Derived (general theorem) + Derived (Young-graph instance at level 3 → 4) + cited theorem for
general k (not formalised).**
[`HeckeTemperleyLieb/CoherentBranchingFraction.lean`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/CoherentBranchingFraction.lean)

- `f_μ^{(j)}` is defined from a graded graph: path counts (skew SYT on the Young graph) and a weight
  family. `fraction_exact`: if the weights are coherent, `f^{(j)} = f^{(0)}` for every `j`.
  `abs_fraction_sub_eq_zero`: `|f_j − f_0| = 0`. There is no `C_q` and no rate.
- `kerov_coherence_34` and `kerovFraction4_eq` use the actual branching matrix and the generic degrees
  `D_λ(Q)` at levels 3 and 4, and prove `f^{(4)}_μ = D_μ / Σ_ν D_ν` exactly.
- Coherence for all `k` is Féray–Méliot Def–Prop 2.1 (Kerov). It is not formalised.
  [`q_plancherel_branching_fraction_probe.py`](../../computations/probes/q_plancherel_branching_fraction_probe.py)
  checks it symbolically for `k = 3..8`, and checks constancy of `f` exactly at `Q = 2, 3, 5/4` for
  `k = 3..9`.
- **Negative, scope (a).** The `SkewSYT` docstring weight `d_q(λ)²/[k]_q!` is not coherent. At `q = 2`,
  `f_{(3)}^{(k)}` takes the values `4/33, 457/2085, 150893/690697, …` for `k = 3, 4, 5, …`, so it depends
  on `k`. For that weight no rate is derived here, and the constant `C_q ≈ 0.088` has no support.

## Item 8(b): a D-frame c_k ladder with a tail bound

**No, not derivable now (Negative, scope (b) for the ladder form).** The facts:

- The dashboard has `ladder_on_admissible_base_exists: false`.
- `LadderFactorBound` caps every ladder of the corpus form at `F ≤ 1 − u² < 1`, but the ruled bases need
  `F > 1`. PR #10971 (2026-12-03, bean `qou-cds1`) re-measured this: `F ∈ [0.998325, 0.999927]` against a
  required 1.0011957.
- `GreedyLadderTermination` proves that the historical rung extraction is circular.

So no ladder exists to put a tail bound on. Nothing was wired.

## General n: the length class lives exactly to `E₂` (2026-12-05)

**Claim.** Let `(W, S)` be any Coxeter system and `H` its Iwahori–Hecke algebra over a ring with `2`
invertible, with basis `T_w`, `T_s² = h T_s + 1`. Let `L(T_w) = ℓ(w) T_w` and let `B(T_w) = Σ_{v ⋖ w} T_v`
be the sum over Bruhat lower covers. Then `2L − hB` lies in `Z₂` of the length-filtered Hochschild spectral
sequence. So `d₁[L] = 0`. With `lengthClass_dies_any_n` (Lean, every `n`), `L` lives exactly to `E₂` whenever
`[2]_q ≠ 0`.

**Proof.**
1. Write the product as `μ = μ₀ + μ₁ + μ₂ + …` by weight `ℓ(x) + ℓ(y) − ℓ(v)`. Then `μ₀` is the
   nil-Coxeter product. Associativity at weight 1 makes `μ₁` a Hochschild 2-cocycle of `NC`. Put
   `μ₁ = h N`.
2. Since `(dL)(x, y) = Σ_v (ℓx + ℓy − ℓv) μ(x, y)_v`, the weight-1 part of `dL` is `μ₁ = hN`. The
   weight-0 part of `d(2L − hB)` is `2 d_NC L = 0`. Its weight-1 part is `h (2N − d_NC B)`. So the claim
   is `2N = d_NC B`.
3. Both sides are normalised `NC` 2-cocycles. The cocycle identity gives
   `f(x, s z) = f(xs, z) − x f(s, z) + f(x, s) z` when `ℓ(sz) = ℓ(z) + 1`. By induction on the length of
   the second argument, a normalised 2-cocycle is determined by its values `f(x, s)`, `s ∈ S`. It is
   therefore enough to check `2N(x, s) = (d_NC B)(x, s) = T_x − B(x·s) + B(x)·T_s` (in `NC`).
4. Case `xs < x`. Here `T_x T_s = h T_x + T_{xs}`, so `N(x, s) = T_x`, and `x·s = 0` in `NC`. Also
   `B(x)·T_s = Σ T_{vs}` over covers `v ⋖ x` with `vs > v`. By the lifting property (Björner–Brenti,
   *Combinatorics of Coxeter Groups*, Prop. 2.2.7), such a `v` has `vs ≤ x` and `ℓ(vs) = ℓ(x)`, so
   `vs = x`. That forces `v = xs`, a single cover. Hence `d_NC B (x, s) = T_x + T_x = 2 N(x, s)`.
5. Case `xs > x`. Here `N(x, s) = 0` and `B(x·s) = T_x + Σ_{u ⋖ xs, u ≠ x} T_u`. By the lifting property
   and the Z-property (same Prop.), `u ↦ us` is a bijection from the covers `u ≠ x` of `xs` onto the covers
   `v ⋖ x` with `vs > v`. Hence `B(x)·T_s = Σ_{u ⋖ xs, u ≠ x} T_u` and `d_NC B (x, s) = 0`.

Check: `computations/probes/gb_spectral_sequence_length_class_lift_probe.py` verifies `2N(x, s) =
d_NC B (x, s)` for every `x ∈ S_n`, `n ≤ 7`. The full statement `2L − hB ∈ Z₂` is proved in Lean for
`n = 3` (`witL`) and `n = 4` (`lenClass_survivesTo_E2`), and was checked earlier for `n = 2, 5`. The
general-`n` proof above is on paper only. It is not in Lean, because Mathlib has neither Bruhat order nor
Hecke algebras. A web search (2026-12-05) for "B/2 trivialises the first-order term of the Hecke product over the
nil-Coxeter algebra" found no statement of it. The nearest hits treat other deformations: Shepler–Witherspoon,
Hochschild cohomology of graded Hecke algebras (arXiv:math/0603231), and Khare on generalized nil-Coxeter
algebras (arXiv:1601.08231).

## Higher rows at `n = 3` (2026-12-05, computation mod `2⁶¹ − 1` at a random `h`, not Lean)

`computations/probes/gb_spectral_sequence_higher_rows_probe.py`:

| row `k` | `HH^k(NC₃)` by weight | differentials out of row `k` |
|---|---|---|
| 1 | `0: 1`, `−2: 1` | `d₂` (rank 1), `d₄` (rank 1) (Lean) |
| 2 | `2: 2` | none: both classes are hit from row 1 (Lean) |
| 3 | `2: 3` | `d₂` (rank 2), `d₄` (rank 1) |
| 4 | `2: 1`, `4: 2`, `6: 1` | the weight-4 and weight-6 classes are the targets from row 3; the weight-2 class must support a differential into row 5 |

Rows 1→2 and 3→4 show the same `d₂`, `d₄` pattern.

## `n = 6`, degree-one row (2026-12-05, computation mod `2⁶¹ − 1` at random `h`, not Lean)

`computations/probes/gb_spectral_sequence_presentation_probe.py` records a 1-cochain by its values on the
generators `T_s` and takes `d c` as the Leibniz defect on the Coxeter relations. It reproduces the
bar-complex pages for `n = 3, 4, 5` exactly. At `n = 6` the run takes about 7 minutes.

- `E₁^{*,1}` at `n = 6` has weights `−14: 3`, `−13: 4`, `−12: 2`, `−10: 2`, `−9: 1`, `−8: 2`, `0: 1`.
- The differentials are:
  - `d₂` kills `L`, all three weight-`−14` classes, three of the weight-`−13` classes, the two weight-`−8`
    classes, the weight-`−9` class, and one weight-`−10` class.
  - `d₄` kills the other weight-`−10` class.
  - `d₆` kills the last weight-`−13` class.
  - `d₁₄` kills one weight-`−12` class.
- The other weight-`−12` class lies in every `Z_r`. It is a target, not a source. `centre(NC₆)` has
  dimension `12 = p(6) + 1`, with lengths `0, 8, 9, 10, 12, 13³, 14³, 15`. For `n ≤ 5`, `centre(NC_n)` has
  dimension `p(n)`. One length-14 central element supports `d₂` into row one and hits that class. So
  `E_∞^{0} = p(6)` and `E_∞^{1} = 0`, as the abutment requires.
- **New for `n = 6`:** the first differential out of row 0 is `d₂`, from the length-14 central element.
- The longest differential out of row one, for `n = 2, …, 6`, is `d₂, d₄, d₆, d₁₀, d₁₄`, that is
  `2 × (1, 2, 3, 5, 7)`. This is an observation only. `n = 7` (5040 basis elements) is beyond this solver.

## What remains open

- `n ≥ 5` pages. **Update (2026-12-05):** the `d_{2(n−1)}` guess is false. The degree-one row at `n = 5`
  (`computations/probes/gb_spectral_sequence_degree_one_row_probe.py`, exact mod two primes at two random
  `h`) has `E₁^{*,1}` of weights `−9:2, −8:1, −7:1, −6:2, 0:1`, with `d₂` (rank 6 in total), `d₄` (rank 1, weight `−9`)
  and `d₁₀` (rank 1, weight `−8`). The last nonzero differential out of degree 1 is `d₂, d₄, d₆, d₁₀` for
  `n = 2, 3, 4, 5`; every differential seen is even. The same probe recomputes `n = 4` directly (no forcing
  argument): weights `−5:2` (`d₂`), `−4:1` (`d₆`), `0:1` (`d₂`). The centre of `NC_n` has dimension `p(n)` for
  `n ≤ 5`, so no differential leaves degree 0. **Special q**
  (`gb_spectral_sequence_degree_one_row_special_q_probe.py`): the class carrying the last differential
  (`n = 4`: weight `−4`, `d₆`; `n = 5`: weight `−8`, `d₁₀`) survives to `E_∞` (past a cap of 10 or 12 pages) exactly
  at the test points `[k]_q = 0`, `2 ≤ k ≤ n`, where `H_n(q)` is not semisimple. It dies by its generic
  differential at `[5]_q = 0` for `n = 4` and at a primitive 12th root of unity. At `q = ±1` the pages differ
  (`n = 5`: it dies by `d₄`). For `n = 3` this is the Lean obstruction `2[2]_q²[3]_q`. Conjecture (not proved):
  the obstruction polynomial of the last differential vanishes exactly where `∏_{k ≤ n} [k]_q = 0`.
  Open: `n = 6`, a reason for the long-lived class, row 5 at `n = 3`, and a Lean form of the general-`n` lift.
- ~~A Lean formalisation of the `n = 3, 4` forcing.~~ `n = 3`, degree-one row: done (2026-12-04 evening,
  `QOU/BraidsAndKnots/LengthSpectralSequenceH3.lean`, theorem `h3_degree_one_row`, no sorry, standard axioms).
  It proves `E₁^{*,1} = ⟨L⟩ ⊕ ⟨δ⟩` (`δ(T₁) = δ(T₂) = T_{w₀}`), `L ∈ Z₂ \ Z₃` with obstruction `h² + 4 = [2]_q²`,
  `δ ∈ Z₄ \ Z₅` with obstruction `2(h² + 3)(h² + 4) = 2[3]_q[2]_q²`, and that neither class is a boundary.
  New: at `[3]_q = 0` the class `δ` survives to `E₅`. `lengthClass_dies_any_n` proves that `d₂` kills the length
  class for every `n`. Certificates: `computations/probes/gb_spectral_sequence_h3_lean_certificates.py`.
  `n = 4` (2026-12-05): `QOU/BraidsAndKnots/LengthSpectralSequenceH4.lean`, theorem
  `h4_degree_one_row_dies_by_E7` (no sorry; ~12 min lean-direct build, mostly the 24×24×24 table). It proves that `L`
  and the weight-`−5` pair `δ₁, δ₂` do not survive to `E₃`, and that `ε` (weight `−4`) does not survive to `E₇`, with
  obstruction `h¹⁸ (h² + 2)(h² + 3)(h² + 4)⁵`; none is a boundary. That these four classes span `E₁^{*,1}` and that
  they survive to `E₂`, `E₆` are exact computations (`gb_spectral_sequence_h4_lean_certificates.py`,
  `gb_spectral_sequence_degree_one_row_probe.py`), not Lean.
  Survival half for `n = 4` (2026-12-05): `QOU/BraidsAndKnots/LengthSpectralSequenceH4Survival.lean`, theorem
  `h4_degree_one_row_pages`. `2L` and `2(a₀δ₁ + a₁δ₂)` lie in `Z₂` and `2ε` lies in `Z₆`. With the half above,
  the nonzero differentials out of the degree-one row are exactly `d₂` (rank 3) and `d₆` (rank 1). The proof is by
  reflection: integer polynomials are coefficient lists, the `H₄` table is matched entry by entry to the one in
  `LengthSpectralSequenceH4`, and all `24³` entries of `d c` are checked in the kernel (`decide +kernel`).
  Witnesses: `computations/probes/gb_spectral_sequence_h4_survival_witnesses.py` (page-by-page solve over `ℚ[h]`,
  denominator 2).
  Degree-two row at `n = 3` (2026-12-05): `QOU/BraidsAndKnots/LengthSpectralSequenceH3Degree2.lean`, theorem
  `h3_degree_two_row`. `HH²(NC₃)` is 2-dimensional, all in weight 2 (`Z² = 33`, `B² = 31`). It is spanned by the
  weight-2 cochains of `d₂(2L)` and `d₄δ`: modulo coboundaries `6·tgtL = 3(h²+4)P + h²Q` and `3·tgtD = (h²+3)Q`,
  with determinant `(h²+3)(h²+4)/6 = [3]_q[2]_q²/6`. So `E₅^{*,2} = E_∞^{*,2} = 0`, and no class of the degree-two
  row supports a differential. Certificates: `computations/probes/gb_spectral_sequence_h3_degree_two_row_probe.py`.
  The same probe computes `HH³(NC₃) = 3`, all in weight 2. Those classes cannot be hit from degree 2, so each must
  support a differential into degree 4 (computation, not Lean).
- `E₁^{*,2}` at `n = 4` over `ℚ` is exact only through the forcing argument. A direct rational rank was
  not computed.
- Kerov coherence for all `k` in Lean (the Young graph with hook lengths).
- A rate for the non-coherent `d_q²` weight, if anyone still needs that weight.
- Proposed edits, all needing owner consent:
  1. `gb-spectral-sequence.md` Example: upgrade "exact over `F_P`" to "exact over `ℚ(q)`" and add the
     `n = 4` row.
  2. `GBSpectralSequence.lean`: the docstring text above.
  3. `SkewSYT.lean` §11: point to the new file and drop the `C_q ≈ 0.088` sentence. Moving it to
     fsh-guts needs consent.
- Neither new Lean file is imported from `QOU.lean`. Wiring is left to the merge.
