# Filtration story, degree 2: the symbol of every pure three-strand braid word

- **Date:** 2026-12-30. Epic `qou-fst0`. Owner, 2026-12-17, verbatim: *"work filtration story. keep
  chipping away"*; *"can we prove iteratively all L?"*
- Continues [`2026-12-17-filtration-story.md`](2026-12-17-filtration-story.md).
- **Probe (exact, preregistered):**
  [`degree2_symbol_probe.py`](../../computations/probes/filtration_story_degree2/degree2_symbol_probe.py),
  [`PREREGISTRATION.md`](../../computations/probes/filtration_story_degree2/PREREGISTRATION.md),
  [`filtration-story-degree2.result.json`](../../computations/probes/filtration_story_degree2/filtration-story-degree2.result.json).
- No paper block is changed. No fitted parameter; nothing here selects a value.

## 1. Where the story stood on main (2026-12-30)

| degree | statement | status |
|---|---|---|
| 0 | a word is its permutation modulo `h` | Lean, every length, any group (#15416) |
| 1 | pure word: `Σ lk_uv · t_uv` | Lean, every length, every number of strands (#15429, #17107) |
| 2 | zero-linking pure three-strand word: `m (T₀T₁ − T₁T₀)` | Lean, every length (#17466) |
| trace | zero-linking: `1 + m²(z² − 1)h⁴ + O(h⁵)` | Lean, every length (#17466) |
| four strands | `[[σ₁²,σ₂²],σ₃²] − 1` has valuation exactly 3, trace deficit exactly `h⁶` | Lean (`HeckeFourStrandBrunnian`, `HeckeTraceBrunnianMarkov`) |

Open: the degree-2 part of a pure word whose linking numbers are **not** zero.

## 2. Result of the probe (all 3,329 pure freely reduced words, `L ≤ 8`)

Write `a = lk₀₁`, `b = lk₀₂`, `c = lk₁₂`, and `m` for the three-term Gauss count
`gaussTriple` of `BraidLengthFiltrationComponentsAndBrunnianBirth`. For every pure word,

`w ≡ 1 + h (a t₀₁ + b t₀₂ + c t₁₂) + h² F₂ (mod h³)`, with

`F₂ = [C(a,2) + C(b,2) + C(c,2)] · 1 + (m − b) · T₀T₁ + (ab + ac + bc − m) · T₁T₀`.

| test | outcome |
|---|---|
| D1 support in `{1, T₀T₁, T₁T₀}` | holds |
| D2 coefficient of `1` | `C(a,2)+C(b,2)+C(c,2)`, as predicted |
| D3 sum of the 3-cycle coefficients | `ab + ac + bc − b`; the prediction `ab + ac + bc` missed the `−b` |
| D4 difference of the 3-cycle coefficients | `2m − b − ab − ac − bc`; no formula in the linking numbers alone, and none with the antisymmetric pair counts `A_PQ` in place of `m` |

Reading:

- The diagonal part is the binomial `C(lk, 2)` of each pair: `k` full twists of one pair contribute
  `C(k,2)` at degree 2 because `(1 + hσ)^k` has `σ² = 1 + hσ`.
- The two 3-cycles carry `m` with opposite signs, so `m` is the only degree-2 datum that is not a
  function of the linking numbers. On zero-linking words this is the known `m (T₀T₁ − T₁T₀)`.
- `m` is here an integer on every pure word. Milnor's `μ̄(123)` is defined only modulo the linking
  numbers; the integer `m` depends on the choice of Gauss-diagram formula (the three patterns),
  and the formula for `F₂` shows exactly how: a different choice shifts `m` by a polynomial in
  `a, b, c`, and the two 3-cycle coefficients shift with it.
- The `−b` in D3 is a basis effect: `t₀₂` is `T₀T₁T₀` only modulo `h`.

**Scope.** This is a census result, not a proof for every length. D4's negatives are (a) for
formulas in the listed features only; (b) they do not rule out other degree-2 counts.

## 3. Bearing of the owner ruling of 2026-12-26 (log of the Markov trace)

The ruling takes the n-body term as the cluster expansion of the **log** of the Markov trace. For
a Brunnian link every proper sub-term is `log 1 = 0`, so the three-body term of the Borromean
braid is `log tr β = log(1 + h⁴(z² − hz − 1)) = h⁴(z² − hz − 1) + O(h⁸)`: still first seen at
degree 4, with the same leading coefficient. The 2026-12-17 negative (the proton offset `−12` is
not that cumulant) is unchanged under the log reading. For a link with non-zero linking numbers
the two- and three-body terms mix through `F₂` above (the `ab + ac + bc` part); that computation
is not done here.

## 4. What is proved in Lean in this PR, and what is left

- Proved (any group, every word length, by induction on letters):
  `eval w = δ_{perm w} + h·firstOrder w + h²·secondOrder w + h³·r`, where `secondOrder` is the sum
  over ordered pairs of letters of the two descent weights times the word with both letters
  deleted.
- Left (bean): the identification of `secondOrder` on pure three-strand words with the formula of
  §2 for every length. It needs the formula on non-pure prefixes (six arrangements, oriented
  crossing counts) carried through the same induction.

## 5. Literature and corpus

Milnor 1954; Polyak 1997; Kohno 1985; Bar-Natan 1995; Magnus–Karrass–Solitar §5.7. Corpus:
`gaussTriple` (#15425); `trace_h4_law_of_generators`, `zero_linking_symbol` (#17466);
`ThreeStrandPureBraidMilnor` (`mag2`); `HeckeWordFirstOrderLinking` (#17107). A grep of
`lean/QOU`, `docs/audits` and `computations/probes` for a degree-2 symbol of a pure word with
non-zero linking found none.
