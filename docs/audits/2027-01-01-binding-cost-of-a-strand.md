# The binding cost as a functional of a strand of any degree (2027-01-01)

**Owner, verbatim, 2027-01-01** (relayed by swarm manager #2): "now that we know about fundametnal strands, on QOU does that help restate the mass tower -> binding?" and "work general bidnign .... work on QOU models geneal strnads of degree k.../ etc.  use kozsul bicomplex".

Research only. No page, witness, ruled choice or production number changes. Nothing is compared with a measured value.

**Answer.** Yes, as a restatement. The cost of `def:mass-tower-colour-fidelity` is the case of degree two of a functional defined for every strand with a two-eigenvalue crossing. The restatement removes none of the present choices, and from degree three on it has two that degree two hides: which colours are summed, and which slot function is used.

Files: `computations/probes/strand_binding_cost/` (preregistration, probe, output, two check scripts); Lean `QOU/MassTheory/MTower/StrandBindingCost.lean` (any degree) and `StrandBindingCostDegreeThree.lean` (degrees two and three).

Notation: `k` is the degree, `j` the colour, `μ` a channel, `[m]` the balanced quantum integer, `h = q − q⁻¹`.

## 1. Definition

**Data.** A Hecke strand `Y` of degree `k` (crossing `r g`, `g` with eigenvalues `q` and `−q⁻¹`), a strand number `n`, and a word `W` on `n` strands. Colour every strand by `S^j Y`. Semisimply, `(S^j Y)^{⊗n}` splits into channels `μ` of dimension `D_μ` and multiplicity `d_μ`. Let `t_μ` be the trace of `W` on the multiplicity space.

- Chart: `x_j = (Σ D_μ t_μ)² / (D_(j)^n · Σ D_μ t_μ² / d_μ)`.
- Weight: `w_j = D_(j) / [k]^j`.
- Cost: `Σ_j w_j (f(x_j) − f(1))`, summed over the prime pieces.

At `k = 2` this is the present formula: `D_(j) = [j+1]`, `w_j = [j+1]/[2]^j`, trace parameter `q³/(q²+1)`. In general the trace parameter is `q^k/[k]`, which is `q⁵/(q⁴+q²+1)` at `k = 3`. The weights sum to `Π_{i<k} [k]/([k] − q^{k−1−2i})`, which is finite, and is `[2]²` at `k = 2`.

**It is a functional of the word on its `n` strands, not of the link.** By Cauchy–Schwarz over the channels, `x = 1` exactly when `t_μ/d_μ` is the same on all of them. One crossing on two strands closes to the unknot and has

    x_1 = q^{2k} / ([k]² + q^{2k} − 1),

which is `q³/[4]` at `k = 2`. The cause is not that loop values are divided out, since the normalised trace is still a Markov trace. The cause is the spread over channels, which a stabilisation changes.

**The scale `r` cancels for braid words.** It does not cancel for the averaged letters of the production words `p` and `n`, which mix a crossing with its inverse.

## 2. The choices

| choice | at `k = 2` | at `k ≥ 3` |
|---|---|---|
| sign of the slot cost (N18) | free bit | free bit, unchanged |
| colours summed | one-row shapes are all the shapes | one-row tower, or all shapes with at most `k − 1` rows. **Open** |
| slot function `f` | two derivations agree | the two derivations give different functions. **Open** |
| strand type of each strand of the word | fixed by the definitions (section 4) | same |
| sum over prime pieces (N18) | chosen | unchanged |

**Slot function.**
- *Molien / Frobenius route* (`rem:mtower-assumed-principles` item 11): `E(x) = Σ_j (x/h)^j / P_{S_j}(q²)` uses only the Hecke algebra. So `f` is the same for every `k`.
- *Verma route*: the module `M(−ρ)` graded by `K_{2ρ}`. For `sl₃` the levels are `q^{−(4+2m)}` with the multiplicities of `1/((1−t)²(1−t²))`, `t = q⁻²`. Normalised to start with `x`, its coefficient of `x²` is `−1/(2[2][4])`. For `sl₂`, as in the Molien route, it is `−1/(2[2])`.

So at `k = 3` the slot function is not missing but ambiguous. The tables below use the Molien one. Grading by `K_{2ρ}` is itself a choice.

**The eleven principles of `rem:mtower-assumed-principles`.**

| items | at `k ≥ 3` |
|---|---|
| 1 (one-row tower) | no longer forced by rank two: the choice of colours above |
| 2, 5, 11 (slot) | hold on the Molien route; on the Verma route the levels change |
| 3, 4 (pieces, clusters) | unchanged, they do not mention `Y` |
| 6 (unit) | unchanged; whether it should depend on `k` was not examined |
| 7, 9 (sign) | unchanged |
| 8, 10 (average, orientation of the chart) | unchanged; they use only the channels and Cauchy–Schwarz |

## 3. The bicomplex

`S^p ⊗ Λ^r` splits into the hooks `(p, 1^r)` and `(p+1, 1^{r−1})`. The bicomplex itself is being built in another session; only its use for the cost is treated here.

- **Two roles for shapes.** The colour `j` indexes the sum; the channel `μ` lies inside each chart. Channels need every shape with at most `k` rows. Every shape with at most three boxes is a hook, so the smallest one missed is `(2,2)`, on four strands. Its dimension is `1` at `k = 2` and `[3][4]/[2]` at `k = 3`, that of the dual of `S²Y`. It needs two rows (`h₂h₂ − h₃h₁`).
- **K1, no collapse.** At `k = 2`, give each irreducible piece of `S^p ⊗ Λ^r` its own slot, with its weight read at level `p + r`. The unsigned sum is then `2(1 + [2]⁻²)` times the present cost. At `k = 3` the hooks `(a,1)` are new.
- **K2, no constraint on the cost.** The alternating sum of framed traces vanishes for every word, by naturality. It counts each hook twice with opposite signs. The cost is not linear in the traces, so this relation does not pass to it.
- **K3, for the slot module.** `E(x)·H(−x) = 1` is the Koszul pair of the slot module, as the audit of 2026-12-31 on the log-Koszul complex records. It is not the pair of `Y`. New here, with Lean: the slot product cut after `k` levels is `Σ_i x^i q^{−ki} [k choose i]`, the exterior states of a strand of degree `k` with `r = 1` (`prop:strand-dimension-duality` item 2). The full slot is the limit `k → ∞`, not the case `k = 2`.
- **K4.** `Λ^k Y` is the unit, a channel of dimension `1`.
- **Coupler.** None found. The relations above live inside one piece; the cost of several pieces is a sum by N18.

**Root of the crossing scale.** `prop:strand-dimension-duality` item 4 gives `(r^k q)² = 1`. By hand, not in Lean: the crossing of `Λ^k Y` with itself is trivial, which gives `(r^k q)^k = 1`. So `r^k q = 1` for odd `k`, and `±1` for even `k`. The value `−1` occurs at `k = 2` when the loop is `+[2]`.

## 4. Which strand a word is read on

This is read off the definitions, before any number. By `def:labelled-mass-trace` and `def:hadron-braids`, a lepton strand is `V` and a quark strand is `W ⊠ F` with colour in the singlet. That `F` is a doublet of its own is N71.

- On `Λ³W` each crossing is one scalar. A scalar does not change the chart. So with `F` coloured by `j` and `W` left uncoloured, **the cost of a braid word of quark strands is the present cost**.
- For `p` and `n`, averaging the crossing of `F` only gives the present cost; averaging the whole crossing does not (section 5). The definitions do not say which is meant.
- Reading a word on bare `W` drops `F`, and is not what these definitions say. Its values are given because they were asked for.

## 5. Values for the three-strand words

`p`, `n` and `G = (σ₀σ₁⁻¹)³` are the production words of cells P and G; `E = σ₀σ₁σ₀`. Pin: `q₀ = 1.10997858275138080759…` (`load_q_50dps`, the proton pin). Arithmetic: exact rational functions at colour one; 360-bit balls with error bounds for the tower, including the slot series and its remainder. One-row tower, Molien slot, colours up to 20.

| word | `k = 2` | `k = 3`, bare `W` | quark strand, whole crossing averaged |
|---|---|---|---|
| `p` | −1.512540 | −1.581131 | −1.533903 |
| `n` | −1.602090 | −1.661209 | −1.550621 |
| `G` | −0.545366 | −0.210535 | −0.545366 |
| `E` | −1.648514 | −1.525472 | −1.648514 (not a quark word) |

Truncation error is at most `3.7·10⁻⁵` at `k = 2` and `1.2·10⁻⁷` at `k = 3`. Degrees 4 and 5 are in the output file.

**The singlet.** The channel `(1,1,1)` has dimension `0` at `k = 2` and `1` at `k = 3`, so its weight there is `1/[3]³`. Exact `x_1(q)` for every word, and the singlet's share of its numerator and denominator, are in `strand_binding_cost.out.json`. The shortest:

- `E`, `k = 2`: `x_1 = (q⁴+1)/(q²+1)²`.
- `E`, `k = 3`: `x_1 = q¹⁰(q⁶+q²+1)² / ((q⁴+q²+1)(q¹⁸+q¹⁶+2q¹⁴+2q¹²+2q¹⁰+q⁸+q⁶+1))`.

**Column removal.** For three strands, a channel with `m` full columns at colour `j` is the two-row channel at colour `j − m`, each crossing multiplied by `−q⁻¹` to the power `m`. All values at `k ≥ 3` above colour one use this.

- *Checked:* exactly at `q = 3/2`, colour 2 (28 traces) and colour 3 (27 traces), against independent models of `H₆(q)` and `H₉(q)`.
- *Not proved here for all colours.* The expected argument is symmetric `q`-Howe duality: the multiplicity space is a weight space of a `gl₃` module, and removing a column divides by the determinant.

**Checks against the preregistration.**

| check | result |
|---|---|
| C1, `k = 2` against the production witness | the final `M_K` of `p`, `n`, `G` agrees to the 30 digits printed. The stated bar of `10⁻³⁰` on the partial sums could not be tested: the witness stores them to about 20 digits, and they agree to `5·10⁻²⁰` |
| C2, column removal at colour 2 | pass |
| C3, dimension count | pass for every colour up to 20 |
| C4, `0 ≤ x ≤ 1` | pass |

The colour 3 check and `side_checks.py` were added after the first run.

## 5a. Degrees two and three in Lean

`StrandBindingCostDegreeThree.lean`, over any commutative ring. Inputs: the splitting into the channels `(3)`, `(2,1)`, `(1,1,1)` and their hook-content dimensions. The degree enters only through those dimensions. The channel traces are derived from the quadratic and braid relations, and do not depend on `k`. Write `h = q − q⁻¹` and `w = h⁴(h² + 3)`.

| statement | degree two | degree three |
|---|---|---|
| dimensions of `(3)`, `(2,1)`, `(1,1,1)` | `[4]`, `[2]`, `0` | `[4][5]/[2]`, `[2][4]`, `1` |
| `E = σ₀σ₁σ₀` | `x [2]³ = [4]` | `x [3]³ (q⁶D + q⁻⁶) = (q³D − q⁻³)²`, with `[2]D = [4][5]` |
| `G = (σ₀σ₁⁻¹)³`, with `M` the dimension of `(2,1)` | `x [2]³ (2[2]³ − w(4−w)M) = 2([2]³ − wM)²` | the same with `[3]` for `[2]` in the cubes |

The dimension count `D₃ + 2D₂₁ + D₁₁₁ = [k]³` is proved for every `k ≥ 2`. The words `p` and `n` are not in Lean. Their averaged letters are one of the open factors below.

**Candidates at degree three.** Each is stated in Lean and none is chosen. No candidate was compared with a measured value.

| factor | candidate | what it rests on |
|---|---|---|
| colours summed | one-row tower, `[2] D_(j) = [j+1][j+2]` | the definition at `k = 2`, where the one-row shapes are all the colours |
| | every shape with at most two rows, `[2] D = [a+1][b+1][a+b+2]` | summing over all simple colours of `Y`. The first new colour, `(1,1)`, has dimension `[3]` |
| slot function | levels `q⁻¹, q⁻³, …`; second normalised power sum `1/[2]` | the Hecke algebra only (Molien series) |
| | weighted levels of `M(−ρ)` for `sl₃`; second normalised power sum `1/([2][4])` | the Verma module, and the choice of grading it by `K_{2ρ}` |
| averaged letters | the crossing of `F` is averaged | reading colour as a spectator, held in the singlet |
| | the whole crossing of `W ⊠ F` is averaged | reading the quark strand as one object |

- The two slot candidates agree only if `[4] = 1`.
- The two averaged letters are proportional only if `q⁸ = 1`. If they are not proportional the charts may still agree for a given word; for `p` and `n` they do not (section 5).
- The averaged-letter choice is already present at `k = 2` for quark strands. It is not created by degree three.

## 6. What this does not fix

- **The sign of N18.** Every formula is unchanged if the slot cost changes sign.
- **The orientation.** Replacing every strand `Y` by its dual leaves the dimensions and the channel traces unchanged, so the cost does not see it. Words that mix `Y` and `Y*` are outside this definition.
- **The many-body coupler.** Still missing.

## 7. Literature

- Hecke traces and weights: Jones 1987; Wenzl 1988; Kazhdan–Wenzl 1993 (`kazhdanwenzl1993`).
- Finite `q`-binomial theorem: Gasper–Rahman 2004, Ex. 1.2(vi), through `QOU.Core.QRothe`.
- Howe duality: Cautis–Kamnitzer–Morrison 2014 (`cautis-kamnitzer-morrison2014`, skew case, with the braiding); Rose–Tubbenhauer, *Symmetric webs, Jones–Wenzl recursions, and q-Howe duality*, IMRN 2016, arXiv:1501.00915. Only search summaries were read today, so neither is quoted as a proof of column removal.
- Inside the corpus: `docs/audits/2026-12-31-mass-tower-routes-log-koszul-complex.md`; Lean `MarkovRatio` (the value `[4]/q³`), `CentreChartVsTrace` (the variance form of the chart) and `ColourWeightFromTrace` (the singlet trace `1/[3]³`).

## 8. Open

1. Which colours are summed for `k ≥ 3`.
2. Which slot function holds for `k ≥ 3`.
3. Column removal for every colour: now proved on paper in section 2b of `2027-01-01-general-binding-cost.md`; not in Lean.
4. Whether averaged letters act on `F` or on the whole quark strand.
