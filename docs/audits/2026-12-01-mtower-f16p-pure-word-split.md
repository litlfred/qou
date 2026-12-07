# M_tower F16p: pure-word split; the nucleon extreme degrees are proven for every colour

2026-12-01. The lead's assignment uses the owner-chosen method *"Pure-word recursion split"*;
it is probing and kept low cost. It follows F16n (#10658), which F10 confirmed: the exact
slopes are p {14, 8} and n {14, 12}. Standing rule: *"formalize first.... only reduce fittings
from here on out.. do not add"*. Probe only; no paper content changed; no fitted or selected
quantity.

Files (`computations/probes/mtower/`):
- `f16p_preregistration.md`. It says honestly that the computations came first.
- `f16p_adequacy_probe.py`, `f16p_word_a_search.py`, `f16p_verify_a_signs.py`, each with `.out.txt`.
- `f16p_degree_comparisons.lean`: lean-direct exit 0; `second_diff` uses `propext` and
  `Quot.sound` only, the other five also use `Classical.choice`; no sorry.

New library entry: `library/arxiv-1005.4580v4`, Garoufalidis, *The degree of a q-holonomic
sequence is a quadratic quasi-polynomial*.
- Fetched via export.arxiv.org and ingested with `pdf-structure.py`, `extract-candidates.py`,
  `l1-blocks.ts` and `gen-library-jsonld --entry`.
- Licence: arXiv nonexclusive-distrib. The PDF is not committed.
- Its own `check-l1-complete` rows pass. The tool's "qa-reports baseline" warning appears for
  every entry in this container.

## (0) ore_algebra / passagemath: infeasible here

- passagemath installed in a scratchpad venv in 27 s:
  `pip install passagemath-repl passagemath-flint passagemath-singular passagemath-combinat
  passagemath-graphs passagemath-modules`.
- The next step, installing `ore_algebra` from its GitHub source, was refused by this session's
  permission classifier. I did not try to get around that.
- Unblocking it is the owner's call (a permission rule, or a vetted wheel).

## (1) Expansion: DERIVED, and exactly as the corpus defines it

- `mass_at_3A_proper.py:489` defines the mixed ud letter as the Hecke element σ − (h/2)·1, which
  equals (σ + σ⁻¹)/2.
- Each nucleon has two such letters, so it is ¼ Σ of 4 pure B₃ words with constant
  c_w = ¼:
  - p = (a + b + c + d)/4
  - n = (b + d + e + f)/4
  - the words are the F12f ones, `f12f_jk_table.py`.
- Free reduction: c has 7 crossings and d = e have 9, with the same J_k.

## (2–3) Per-word recursions + lclm: not reachable at this cost

- No word a–f has a recursion of order ≤ 8 within K = 100 (F12f) or K = 450 (F10, merged
  #10634: `f10n_jk_lift_q2_P1073741789.txt`).
- The K = 450 search excludes, for orders r = 1..8, z-degrees D up to 218, 145, 108, 86, 71, 61,
  53 and 47 respectively.
- So "order ≤ ~4 each" fails. lclm has nothing to combine.
- Per the owner's low-cost scope I did not extend the colours.

## (4) Extreme degrees from the state sum: PROVEN for every k ≥ 1

### Method

For a closed-braid diagram D, take the smoothing state that maximises the q-degree, and the one
that minimises it:
- S₂ (max): positive crossings vertical, negative crossings horizontal.
- S₁ (min): the opposite.

In the framed normalisation J_k = q^{−k(k+1)wr}·(quantum trace) this gives

- δ_max(J_k) ≤ c₋k² + (|S₂| − wr)k
- δ_min(J_k) ≥ −c₊k² − (|S₁| + wr)k

with equality, for all k ≥ 1, when the state is adequate. This is the colour-k form of
Lickorish's Lemma 5.4, as summarised in Kalfagianni–Lee, library `arxiv-1501.01574v3`, Lemma
degLe. That lemma is stated for knots, but the underlying bracket state-sum bound holds for any
diagram.

The convention map I used is A = q^{1/2}, T(σ) = q^{1/2}⟨σ⟩. It is checked exactly against
every attained case below.

### Per-word results

| word (reduced) | c₊/c₋/wr | max | min | agrees with exact degrees (F10 k ≤ 20) |
|---|---|---|---|---|
| a′ (9 crossings, braid-equivalent to a) | 7/2/5 | bound only (a: ≤ 3k² − k) | **= −7k² − 11k** (S₁-adequate) | yes |
| b | 7/4/3 | **= 4k² + 2k** | **= −7k² − 11k** | yes |
| c (7) | 5/2/3 | **= 2k²** | **= −5k² − 9k** | yes |
| d = e (9) | 5/4/1 | **= 4k² + 4k** | **= −5k² − 7k** | yes |
| f | 5/6/−1 | **= 6k² + 6k** | ≥ −5k² − 5k (not adequate) | yes |

About a′:
- It was found by a breadth-first search over braid-relation rewrites of a. Word a's own diagram
  is not adequate.
- J_k(a′) = J_k(a) holds exactly in GF(10⁹+7) for k = 1..12. Both are words in B₃ related by
  braid relations, so equality holds for all k.

### The nucleons

**p = (a + b + c + d)/4:**
- **Max = 4k² + 4k for all k ≥ 1.** It comes from d alone. Every other word is strictly lower
  (Lean `p_max_unique`).
- **Min = −7k² − 11k for all k ≥ 1.** It comes from a′ and b together; c and d are strictly
  higher (Lean `p_min_others`).
  - The extreme coefficients of a and b are both (−1)^{c₊k²} with c₊ = 7. This is the
    state-sum sign; I checked it exactly for k = 1..6 at q = 2⁶⁴.
  - So they add to ±½ and do not cancel (Lean `same_sign`).

**n = (b + d + e + f)/4:**
- **Max = 6k² + 6k**, from f alone (Lean `n_max_unique`).
- **Min = −7k² − 11k**, from b alone (Lean `n_min_unique`).

These agree with F10's exact NTT degrees for k ≤ 20. They now hold for all k, given the cited
adequacy lemma, so the "eventually quasi-polynomial" gap of F16n is closed.

The F16n out file read the p and n linear terms one lower than the true values, because dividing
by 4 shifted the 2-adic reading. The second differences, and so the slopes, were not affected.

## Slopes (Garoufalidis, library `arxiv-1005.4580v4`, Thm 1.2 + Thm 1.4 + Remark 1.1)

### What the theorem says

A q-holonomic sequence is a K-linear combination of WKB solutions q^{γn²}λⁿA(n, u, q) of its
annihilator. Their exponents are the negatives of the slopes of the Newton polygon. That polygon
is the lower hull of the points (i, δ_M a_i), with M = qⁿ.

### Applied to p and n

- **min degree.** δ_min's quadratic coefficient is one of the exponents of the polygon at
  z = q^k → 0.
- **max degree.** Apply the same theorem to J_k(q⁻¹), base q′ = q⁻¹. Then δ_max's coefficient is
  an exponent of the polygon at z → ∞, the physical end for q > 1.
- **p.** It has a slope 8 at z = ∞ and a slope 14 at z = 0. **PROVEN**, given the cited
  adequacy lemma. In particular p's recursion is not Fuchsian, which is the part of H7 the lead
  needed.
- **n.** Slope 12 at ∞ and 14 at 0. **PROVEN** on the same basis.

### Still open

- Whether both slopes, {8, 14} for p, occur at the same end. That is what the q-Stokes data at
  one end need.
- It follows if the recursion is symmetric under the colour reflection k ↦ −k − 2. That
  reflection exchanges z = 0 and z = ∞ and keeps slopes, and it is the Weyl symmetry
  J(−n) = ±J(n). Garoufalidis–Lê give it for knots; it is not checked here for these
  2-component links.
- Evidence: every guessed control polygon was symmetric.

## Verdicts

| item | verdict |
|---|---|
| (1) expansion into pure words, corpus letter σ − (h/2)·1 | **DERIVED** (c_w = ¼) |
| (2–3) per-word recursions, lclm | **OPEN** at this cost: none of order ≤ 8 within K = 450 (F10) |
| (4) extreme degrees of p and n for all k | **PROVEN** (adequacy lemma cited; finite comparisons in Lean) |
| outer slopes p: 8 at ∞, 14 at 0; n: 12 at ∞, 14 at 0 | **DERIVED** (Garoufalidis Thm 1.2/1.4) |
| ≥ 2 slopes at one end, so q-Stokes data | **OPEN-with-route**: the k ↦ −k−2 symmetry for these links |
| ore_algebra install | **blocked** by the session permission classifier; owner's call |
