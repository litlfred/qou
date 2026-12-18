# Filtration story: disconnected pieces that come together at higher filtration

- **Date:** 2026-12-17. Owner, verbatim: *"work filtration story. keep chipping away"*; the idea:
  *"we may have disconnected graphs that come together at higher filtration."* Follow-up, verbatim:
  *"can we prove iteratively all L?"*
- **Lean (sorry-free, generic ring, lean-direct):**
  [`HeckeAugmentationFiltrationBorromean.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HeckeAugmentationFiltrationBorromean.lean),
  [`HeckeWordTransferAllLengths.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HeckeWordTransferAllLengths.lean)
- **Probe (exact integers; preregistered):**
  [`filtration_story_probe.py`](../../computations/probes/filtration_story/filtration_story_probe.py),
  [`PREREGISTRATION.md`](../../computations/probes/filtration_story/PREREGISTRATION.md),
  [`filtration-story.result.json`](../../computations/probes/filtration_story/filtration-story.result.json)
- **No paper block is changed.** Zero fitted parameters; nothing here selects a value.

## 1. The statement that makes the idea precise

Work in the Hecke algebra with `T² = 1 + hT`, `h = q − q⁻¹`, filtered by powers of `h`
(`F^k = h^k·H`). At `h = 0` it is the group ring of the symmetric group; the image of a pure braid
is `1` there, i.e. its closure has fallen apart into an unlink. The filtration degree at which
`β − 1` first appears is the level at which the strands "come together":

| degree | what lives there | Borromean braid `β = (σ₀σ₁⁻¹)³` |
|---|---|---|
| 0 | the permutation | `1` (three separate circles) |
| 1 | pairwise linking numbers, `Σ lk_ij·t_ij` | `0` (every pair unlinked) |
| 2 | Milnor's triple linking number, as `m·(T₀T₁ − T₁T₀)` | `m = ±1`: the three strands first connect here |
| 3 | `T₁ − T₀` | invisible to any symmetric functional |
| 4 | first degree seen by a trace | `tr β − 1 = h⁴(z² − hz − 1)` |

Exact identity (Lean, any ring, `borromean_cube_expansion`):

`β = 1 + h²(T₀T₁ − T₁T₀) + h³(T₁ − T₀) + h⁴(T₀T₁ − 1) − h⁵T₀`.

So the Borromean rings are disconnected at degrees 0 and 1 and connected at degree 2; a trace
cannot see degree 2 (it kills the commutator `T₀T₁ − T₁T₀`) or degree 3, and first sees the link
at `h⁴`, with the square of the triple linking number.

**Correction to the handoff lead.** The lead placed `μ̄₁₂₃` at degree 3. It is at degree 2 (a
commutator of two degree-1 elements); degree 4 is where the *trace* first sees it.

## 2. What is proved (Lean), what is checked (probe), what is cited

| # | Claim | Status |
|---|---|---|
| A1 | `β_Bor` expansion above; `β_Bor − 1 ∈ F²` with symbol `T₀T₁ − T₁T₀` | **Lean**, any ring |
| A2 | For every linear `τ` with `τ(T₀) = τ(T₁)`, `τ(T₀T₁) = τ(T₁T₀)`: `τ(β) = τ(1) + h⁴(τ(T₀T₁) − τ(1)) − h⁵τ(T₀)` | **Lean** |
| A3 | Markov trace, every `z`: `tr β = 1 + h⁴(z² − hz − 1)`; with `(4+h²)·z(z−h) = 1`: `(4+h²)(tr β − 1) = −h⁴(3+h²)`, i.e. `1 − h⁴[3]/[2]²` | **Lean** (recovers `ProtonTwelveOrigin.trMBor` from the relations) |
| A4 | Commutators add degrees: `a = 1+h^j x`, `b = 1+h^k y` ⇒ `[a,b] − 1 = h^{j+k}(xy − yx)a⁻¹b⁻¹` | **Lean**, any ring, any `j, k` |
| A5 | **Every word length:** `eval w = δ_{perm w} + h·firstOrder(w) + h²·r`, by induction on letters; pure ⇒ `≡ 1 mod h`; pure with `firstOrder = 0` ⇒ `≡ 1 mod h²` | **Lean**, any group (any number of strands), any `L` |
| A6 | `firstOrder(w) = Σ lk_ij·t_ij` on pure three-strand words | probe, all pure words `L ≤ 8` (T7); general proof is bean work |
| A7 | Zero-linking pure words: symbol `m(T₀T₁ − T₁T₀)` with `m` the three-term Gauss-diagram count; `tr − 1 = m²(z² − 1)h⁴ + O(h⁵)` | probe, 692 non-trivial words, `L ≤ 10`, `m ∈ {±1, ±2}` (T8); not proved for all `L` |
| A8 | `n`-strand Brunnian ⇒ `β − 1 ∈ F^{n−1}` | A4 + Stanford 1999 (cited, not formalised); checked at `n = 4`: `[[σ₁²,σ₂²],σ₃²]` has valuation exactly 3 (T5) |
| A9 | Connected (Möbius) cumulant of a split-multiplicative invariant on a Brunnian triple is `W − u³` | **Lean** |
| A10 | `n! = 2ⁿ − 2` iff `n ∈ {2, 3}` | **Lean** |

### Can it be proved iteratively for all `L`? (owner's question)

Yes for degrees 0 and 1, and that is A5: the proof is an induction on the word, one letter at a
time, with no enumeration, and it does not depend on the number of strands. Each further degree
needs one more term carried through the same induction. For degree 4 of the trace (A7) there is
also a finite route: the trace modulo `h⁵` factors through `ℤP₃/I⁵`, which has finite rank (57),
so a degree-4 identity on all pure braids reduces to finitely many checks. Neither route is done
here for degrees ≥ 2; both are tracked as beans.

## 3. (F-A) Braid-length filtration on the census (`L ≤ 6`, 1,457 words)

Two graphs on the strands of a pure word: the *crossing graph* (an edge when two strands cross at
all in the word) and the *linking graph* (an edge when `lk_ij ≠ 0`). Counts of pure freely reduced
words by `(b₀ crossing, b₀ linking)`:

| `L` | (3,3) | (2,2) | (1,2) | (1,1) | (1,3) |
|---|---|---|---|---|---|
| 0 | 1 | | | | |
| 2 | | 4 | | | |
| 4 | | 4 | 8 | 16 | |
| 6 | | 4 | 80 | 240 | 16 |

- Birth levels `b₀ = 3, 2, 1` at `L = 0, 2, 4`: confirmed.
- The crossing graph is not an invariant of the braid: at `L = 4` eight words have a connected
  crossing graph and a disconnected linking graph (conjugates such as `σ₀σ₁²σ₀⁻¹`), and at
  `L = 6` twelve of the sixteen words with connected crossing graph and no linking are the
  trivial braid (the Artin relator). Word length is a filtration; the crossing graph of a word is
  a gauge. The invariant version is the degree table of §1.
- The sixteen `(1,3)` words at `L = 6` are the 12 trivial words and the 4 Borromean cubes
  (already in `zero_linking_pure_len_six_iff`, #15372). New here: their degree-2 symbols,
  `m = +1` on two and `−1` on two.
- General `n`: a pure braid needs `L ≥ 2(n−1)` for a connected linking graph (each edge costs two
  crossings; elementary, not formalised). The minimal length of an `n`-strand Brunnian braid is
  not determined here.

A decidable `b₀`/Brunnian Lean module on the census is the next PR (bean).

## 4. (F-B) The proton offset `−12`

What CR-2 (#15400) already proved: the count `2³ − 2 = 6` of proper sublinks (0 for a knot),
`F_Bor(1) = 6`, `−2F_Bor(1) = −12`, and that the `q₀`-evaluated `−3(q₀+1)²` fails.

New here:

1. **`F_Bor ≡ 6 (mod h)` with the trace part trivial to degree 4** (Lean,
   `borromean_observable_augmentation` + A3): `F_Bor = tr β · c_sign`, `tr β = 1 + O(h⁴)`,
   `c_sign ≡ |S₃| = 6`. Subtracting `F_Bor(1)` is subtracting the degree-0 part of `F_Bor`.
2. **Negative, scope (a):** the offset is *not* the connected cumulant of a split-multiplicative
   invariant. That cumulant subtracts the background with coefficient `1` (A9), giving
   `tr β − 1 = h⁴(z² − hz − 1)`, not `6`, and the subtracted background would be `q`-dependent
   and multiplied by the same prefactor as the signal. With `q` pinned by the muon (independent
   of the proton), against CODATA 2022 `m_p/m_e` (probe T6):

   | offset | miss |
   |---|---|
   | `−12` (constant) | −0.24 ppm |
   | `−2·c_sign(q)` | +1660 ppm |
   | `−2·F_Bor(q)` | +1667 ppm |
   | `−2·1` (Möbius coefficient) | +5446 ppm |
   | `−2·5` (unsigned Möbius weights) | +1089 ppm |

   **Scope (b):** this does not refute the sublink-count reading (CR-2) or the degree-0 reading
   (item 1); it refutes only the literal "connected cumulant" identification.
3. **Arity.** The degree-0 reading alone would also subtract for the muon (`4₁` lives in the same
   `H₃`), which fails by thousands of ppm; the sublink count gives 0 for a knot and passes. The two
   readings of `6` (`3!` versus `2³ − 2`) coincide only at `n = 2, 3` (A10) and separate at four
   components (24 versus 14).

Status of `12` is unchanged: still a selected integer. Nothing is derived that the register can
count.

## 5. Genus and filtration level

Seifert's algorithm on the closure of an `n`-strand word of length `L` with `μ` components gives a
surface of Euler characteristic `n − L`, so `2g_can = 2b₀ + L − n − μ` (`b₀` = number of pieces of
the Seifert surface). This is the single statement tying genus to length; it is the genus for
homogeneous words (Stallings), an upper bound otherwise.

The claim "`L = 6` is the first jump to genus ≥ 1" (probe T4):

- **false** for three-strand braids in general: canonical genus 1 first occurs at `L = 3`
  (`σ₀³`, a trefoil and a circle) and at `L = 4` for connected closures (`3₁`, `4₁`);
- false for pure words (`σ₀⁴` at `L = 4`, split);
- **true** for pure words with connected crossing graph: `g_can = (L − 4)/2`, so 0 at `L = 4` and
  1 at `L = 6`. It is not special to the Brunnian words: all 336 such words at `L = 6` have
  `g_can = 1`.

## 6. (F-C) `TL₂ ⊗ TL₃ ⊂ TL₅`

For a diagram in `TL₅`, let the *wall number* be the number of arcs joining positions `{1,2}` to
positions `{3,4,5}`. Probe T9, all 42 diagrams and all 1,764 products:

- the wall number is even and sub-additive under products, so it is an algebra filtration;
- level 0 is exactly the product `TL₂ ⊗ TL₃` (`2·5 = 10` diagrams, closed under products);
- the first merging level is 2 (27 diagrams), then 4 (5 diagrams);
- joint counts with the Graham–Lehrer through-strand number `t`: level 0: `t = 5,3,1` with
  `1,5,4`; level 2: `t = 3,1` with `11,16`; level 4: `t = 1` with `5`. The two filtrations are
  different; the wall number is the one that measures merging of the two cables.

Not done: Lean for this, and the overlap coefficients (6j) between the product basis and the
`TL₅` cellular basis; that is the N18 worker's lane.

## 7. Literature

Milnor 1954 (`μ̄(123)`); Stanford 1999 (Brunnian braids ⊂ `Γ_{n−1}P_n`); Kohno 1985 (lower
central series of `P_n` and the augmentation filtration); Habegger–Lin 1990; Polyak 1997
(Gauss-diagram formula for the triple linking number); Jones 1987 (Hecke algebra trace);
Stallings 1978 (homogeneous braids); Graham–Lehrer 1996 (cellular filtration).

### Corpus (what was already here, and what is new)

Already in the corpus:

- [`MilnorOrderLawGeneral.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MilnorOrderLawGeneral.lean)
  (#4471): `HasOrder` (the `h`-adic order), products and **ring** commutators add orders, the
  lower bound `order(1 − τ_A) ≥ 2(A−1)` from a Lie iterated-commutator tower, exactness at `A = 3`
  from the closed form over `ℝ`, `A = 4` measured.
- [`MilnorExactCoefficient.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MilnorExactCoefficient.lean):
  a cyclic trace kills the Lie tower, so the leading coefficient cannot be read from it; the file
  states that the Hecke image of the actual **group** word is "not formalised".
- [`ProtonTwelveOrigin.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/ProtonTwelveOrigin.lean):
  the closed form of `tr β_Bor` (as a definition) and `F_Bor(1) = 6`.
- [`BorromeanPureBraidUniquenessAndNeutronOrientationN26.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BorromeanPureBraidUniquenessAndNeutronOrientationN26.lean)
  (#15372): the zero-linking classification at `L ≤ 6`. CR-2 (#15400): the sublink count.
- [`InfinitesimalPureBraid.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/InfinitesimalPureBraid.lean):
  transpositions satisfy the Drinfeld–Kohno relations.

New here:

- A1: the Hecke image of the actual group word `(σ₀σ₁⁻¹)³`, as an element, from the relations
  alone, over any ring. This is the item the Milnor files left unformalised, at three strands.
- A2/A3: the trace for every `z` and every symmetric functional, derived (not restated).
- A4: the **group** commutator version with its exact quotient,
  `[a,b] − 1 = h^{j+k}(xy − yx)a⁻¹b⁻¹`: the bridge between the group word and the Lie tower.
- A5: the letter-by-letter induction for every word length and any number of strands.
- The distinction between the degree of the element and the degree seen by a trace: `β − 1` has
  degree `n − 1` (2 at three strands; 3 at four, probe T5), the trace deficit `2(n − 1)`.
- A7 (probe): the trace's `h⁴` coefficient is `m²(z² − 1)`; at the repo's `z` this is the known
  `−3/4` for `m = ±1`.
- A9, A10, §4 item 2, §5, §6.

## 8. Deviation from the preregistration

T6 was preregistered at the proton-anchored `q₀`; that is circular (`q₀` is defined by the
`−12` identity), so the test was run with `q` pinned by the muon instead. It was also first
run with `mpmath` at 50 digits and then replaced by an exact rational bracket (`Vol(4₁)` to
width `10⁻¹³`, integer square roots), so the probe has no non-exact step; the values agree.
