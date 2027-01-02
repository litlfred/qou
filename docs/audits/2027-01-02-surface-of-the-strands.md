# Does a surface belong to the fundamental strands, and does it give the strength of a charge?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"yes... needs to connect to the surface of fundatmental strnads... generalized brings"*, *"in corpus"*, and *"there was somehtong proved... maybe still in PR ... about given fundamental stands V_i, charges L_i, then needed genrealized brings.."*. This is option T.
Follows `2027-01-02-where-a-length-enters.md` (#22905).

## 1. Rules, fixed before the pages are read for this

**The datum:** strands `V_i` of degrees `k_i ≥ 2`, and lines `L_j` with the charges of the strands. All statements are for general degrees first. Two and three come last.

- **T1. Three words.** Every step from the datum to a curve gets one of these:
  - *proved*: a page or a Lean file derives it from the datum;
  - *chosen*: a page states it as a choice, or it is an identification with no derivation;
  - *open*: no page has it.
- **T2. What counts as "needed".** A curve is needed if the axioms on the strands hold only when the curve is there, or if it is the only one that fits conditions which come from the datum. Equal numbers are not enough.
- **T3. Symmetry.** The strands allow only permutations inside one strand, unless a page gives more. If a curve has more symmetry than the datum, the extra symmetry is listed as a premise.
- **T4. The family.** If the datum leaves a family of curves, its dimension is counted. A curve may be singled out only by a condition written down before its period is looked at.
- **T5. Conductance of the surface.** It is the energy of harmonic one-forms with whole periods. It is a matrix. A single number counts only if the rule that takes it from the matrix is in the datum.
- **T6. To space.** A step from the surface to the coefficient of the photon's term in 3+1 dimensions must be named, with a page or as a missing premise.
- **T7. Value.** Once, at the end. A period already on a page may be quoted. No count is searched for that gives a wanted size. If the rule gives one period of order 1, I write that it is excluded as the start of light, under the premises of the running, and stop.

## 2. Result in short

1. **The strands do not require Bring's curve.** One step is proved: the sum of all letters is zero, by the charge relation of axiom S1. The other equations are chosen.
2. **What the strands allow is a family.** For strands of degrees 3 and 2 it has two free parameters. Bring's curve is one member: the only one with 120 symmetries. The paper states that characterisation (Kimura). The extra symmetries exchange a colour letter with a weak letter, and the axioms do not have them.
3. **The charges `L_i` enter as linear equations.** With `s` strands there are `s` minus (the number of independent lines) of them.
4. **No page carries a period of a surface into the light of 3+1 dimensions.** The missing premise has a known form: a two-form on space times the surface whose field strength is its own dual. With it the period is the coupling, with no free scale.
5. **Value, for Bring only.** The two loops of the line have conductance 4.48 and 9.16. Both are excluded as the start of light, under the premises of the running. For every closed surface the conductance matrix has determinant 1. That excludes an *overall* strength, but not a large value in one direction on a thin surface.

## 3. From the datum to the curve

The letters of the datum are the weights of `⊕ V_i ⊗ L^{c_i}`. Strand `i` gives `k_i` letters `a_{ij} + c_i t` with `∑_j a_{ij} = 0`. Write `N = ∑ k_i`, `p_d = ∑ (letters)^d`, and `H = ∏ S_{k_i}` for the permutations inside the strands.

| step, general degrees | status | where |
|---|---|---|
| strands with lines give `N = ∑ k_i` letters | proved | degrees in S0; the datum in Lean, drafts #22519, #22525, #22533 |
| reading the letters as the coordinates of `P^{N-1}` | chosen | stated as part of a choice on the page `effective-action-details` |
| `p_1 = (∑ k_i c_i) t`, so `p_1 = 0` by S1 (`3x + 2y = 0`) | **proved** | Lean `sum_letters` here; the relation is on the page `sm-charge` |
| number of linear equations is `s − rank(charges)` | proved (below) | here |
| that a *curve* is wanted (dimension one) | chosen | no page gives a reason |
| one equation in each degree `1, …, N−2` | chosen | degrees are part of `def:brings-surface` |
| the form `p_2` | proved as a trace over one generation | Lean `even_trace_sq` here |
| `p_2 = 0` | chosen | no axiom asks for it |
| the form `p_3` | chosen; one generation never gives it | Lean `even_trace_cube` here |
| `p_3 = 0` | chosen | |
| symmetry `S_N` in place of `H` | chosen; not a symmetry of the axioms | scope note of `prop:bring-five-strand-count` |
| given `S_N` and the degrees, the curve is the power-sum curve | proved (below) | here |

**Question (a).** No page derives the curve. The page closest to it, `prop:bring-five-strand-count`, goes the other way: *if* the relabellings of the strands are the symmetries of Bring's curve, then there are five. Its scope note says that this "if" is not derived. `prop:bring-hodge-splitting-s5` and the page on the five elliptic quotients say the same. So what was proved is: the arithmetic of the genus, and "Bring gives five", not "five strands need Bring".

**Why `p_2` and `p_3` differ.** One generation is the even part of the exterior algebra of the `N` letters. Its trace is symmetric in all letters, although the strands are not. So the trace of the square over one generation is a multiple of `p_2`, for every `N ≥ 3`. This fixes how the three sectors are weighed against each other. The trace of the cube is zero for all weights, for every `N ≥ 4`. So matter gives no equation of degree three.

`p_2` is also positive on real weights. So `p_2 = 0` has no real solution but zero. It holds only for complex directions, and it is not a condition on charges.

**Given `S_N`.** The symmetric polynomials are the polynomials in `p_1, p_2, …`. In degree `d`, modulo `p_1, …, p_{d−1}`, only multiples of `p_d` are left. So one invariant equation in each degree `1, …, N−2` gives the power-sum curve and nothing else. This holds where `(N−2)!` is invertible.

### Question (b): the family

With `H` only, take `N = 5`, strands 3 and 2, and `p_1 = 0`. Let `h` be the sum of the two weak letters, and let `V_0`, `W_0` be the letters of each strand without their mean.

- Invariants of degree 2: `p_2(V_0)`, `p_2(W_0)`, `h²`. There is one coefficient for each of the three sectors. The three sectors can be rescaled separately, so every non-degenerate one can be brought to `p_2`. No parameter is left here.
- Invariants of degree 3, modulo `h · p_2`: `h³`, `h p_2(V_0)`, `p_3(W_0)`. Up to a common factor, **two parameters** are left.

An equation that only keeps its sign under `S_3 × S_2` adds nothing: in degrees 2 and 3 such a polynomial has a linear factor, so the curve is not smooth.

So the whole freedom sits in the cubic, which is exactly the degree where matter says nothing. Bring is the point where the cubic is `(35/36) h³ + (5/2) h p_2(V_0) + p_3(W_0)`.

A second count agrees: the page on orbifold signatures has `B/(S_3 × S_2)` as a sphere with five cone points, and such a sphere has `5 − 3 = 2` parameters.

General degrees, from `computations/probes/surface_of_the_strands/family.py`. These are the parameters near the power-sum curve, with one equation in each degree:

| strands | letters | genus | parameters |
|---|---|---|---|
| 3, 2 | 5 | 4 | 2 |
| 4, 2 | 6 | 49 | 5 |
| 3, 3 | 6 | 49 | 6 |
| 2, 2, 2 | 6 | 49 | 17 |
| 5, 2 | 7 | 481 | 8 |
| 4, 3 | 7 | 481 | 11 |
| 3, 2, 2 | 7 | 481 | 37 |

One strand alone gives 0. So for more than one strand the curve is never fixed by the strands in these cases.

**Is Bring singled out?** Yes, by "most symmetric": a surface of genus 4 has at most 120 symmetries, and 120 only for Bring (`prop:genus-four-large-actions`, after Kimura). The choice is then the wish for most symmetry. It is a real extra premise. Independent strands have no maps between them (S0), and six of the ten exchanges of two letters mix the strands. These are the exchanges that belong to the twelve extra carriers of `SU(5)`.

### Question (c): the charges

Let the lines `L_1, …, L_ℓ` have charges `c_{il}` on strand `i`. The sum of the letters of strand `i` is `k_i ∑_l c_{il} t_l`. The `s` sums fill a space of dimension `rank(c)`. So there are `s − rank(c)` linear equations between the letters, and all linear equations are of this kind, because the `a_{ij}` are free otherwise.

For the Standard Model `s = 2` and there is one line, so there is exactly one linear equation, `p_1 = 0`. Without the line there would be two, and the letters would span two dimensions less than five. So the charge line is what makes the letters fill the hyperplane of Bring's curve. With three strands and one line there would be two linear equations, and no `p_1`-only tower. The charges are not weights of the later equations: they drop out after `t` is rescaled.

### The disc-band surface

The disc-band surface of a closed braid needs a braid word. The datum has none. Its genus is `(ℓ − n − μ + 2)/2` for `ℓ` crossings, `n` strands and `μ` components. The only link to Bring on the pages is that both can have genus 4. That is N76, a choice. The surface also has an edge, and the braid does not fix its complex structure. **Chosen**, and not linked by any derivation.

## 4. The line on the surface

**The conductance matrix has determinant 1.** Let `J` be the star on harmonic one-forms of a closed surface of genus `g`, and `Ω` the intersection form on whole periods. The energy is `E = ΩJ`. Here `J² = −1`, `J` preserves `Ω`, and both have determinant 1. So `det E = 1` for every closed surface, and the eigenvalues come in pairs `λ, 1/λ`. So:

- a surface gives no overall strength: for every strong direction there is an equally weak one;
- the trace over all `2g` loops is at least `2g`, so a large genus gives a large *sum*, but the mean in the logarithm is zero;
- one direction can be large only on a thin, nearly broken surface. The thinness is then a free number, like the lengths in option L.

**With the symmetry of the strands.** Under `S_3 × S_2` the four holomorphic forms split into one for the line, one for `V` and two for `W` (a single pair). So the energy has three numbers in the upper half plane, one for each sector, on a family with two parameters. There is one relation between them. At Bring the larger symmetry makes all three one number, up to changes of the loops by fractions (isogeny). This is proved only after the curve is chosen.

**For Bring.** The pages have the number: the Jacobian is, up to isogeny, `E_{5τ_0}^3 × E_{τ_0}`.

## 5. From the surface to light

No page has this step. The page closest to it, `rem:photon-ir-zero-mode-bring`, calls itself a reading, and divides the number of loops by an area. `def:em-coupling-bring-zero-mode` records a choice. I searched for a reduction over a surface and for a self-dual two-form on space times a surface, and found neither.

**The missing premise, precisely.** *There is a potential of degree two on (3+1)-dimensional space times the surface `Σ`. Its field strength, of degree three, is its own dual, and its charges are whole numbers.* Then the field strength is a sum of (field on space) × (harmonic one-form on `Σ`). The coupling matrix of the resulting fields on space is the period matrix of `Σ`. In the unit of charge that goes with a loop, `1/α` is the energy `E` of that loop. For a pair of loops that meet once this gives `1/Im τ` and `|τ|²/Im τ`. For a pair that meets `m` times it is `m` times as much. The size of `Σ` drops out, so this premise would need no length. The construction is known: Verlinde, and Witten for a general surface.

Two warnings:

- It gives `g` fields on space, so four for Bring. The symmetry of the strands singles out one of them, the one of the line. The symmetry `S_5` does not single out any. So the symmetry that fixes Bring is also the one that hides light among four equal fields.
- Without "its own dual", the same product needs one more number with a length in it, as in option L.

This would be a new axiom. I do not propose it here; I only name it.

## 6. Where is `[9][10]`?

Nowhere in the surface's conductance.

- `[9][10]` is a weighted count of spanning trees of 9 parallel edges in series with 10 (data in #22896). A spanning-tree count is the determinant of the energy on the loops of a *graph*. For the closed surface that determinant is 1.
- `2g + 1` parallel edges do have `2g` loops, and this graph is the core of the disc-band surface of the two-strand braid. So the *loops* are the same. The *energy* is not: the graph takes it from the edges, and the surface from its complex structure.
- The factor `q` is missing in both.

The genus, N76 and the product stay what they are on the pages: chosen.

## 7. Value, once

*Corrected after the second reading. The first version took the period itself for the strength and missed the factor 6 below.*

**Which loops belong to the line.** They are the whole-number loops on which `S_3 × S_2` acts by the sign. They form a lattice of rank 2. Its two generators meet **6** times, not once (for the strand `V`: 2 times). So on the line the energy is 6 times the form with determinant 1. This was computed twice, by the second reader and here (`computations/probes/surface_of_the_strands/line_loops.py`, whole numbers only).

**Which curve.** From the equations of section 3 with `h = 1` and `s = v²`, where `±v` are the two weak letters without their mean, the curve of the line is

y² = −s (32 s³ + 640 s² + 250 s + 25)/8, with j = −121945/32.

So `τ = 1/2 + 1.3392 i`, and `1.3392` is the `Im τ_1` on the page `generic-aether-hilbert-bring-genus-and-loop-koszul-comparison`.

**The strength**, with the premise of section 5 and one of these loops as the unit of charge:

| unit of charge | `1/α` at the start | at most, at the electron |
|---|---|---|
| first generator, `6/Im τ` | 4.48 | about 19 |
| second generator, `6 τ τ̄ / Im τ` | 9.16 | about 29 |

The last column is the inequality `1/α < (41/19) x₀ + R` of the note `2027-01-02-start-value-at-the-short-end.md` in #22925. `R` is about 9. It is not derived: it uses measured masses and the measured strength at the Z, and I take it from the second reader. The inequality assumes the full Standard Model at leading order.

**Both are excluded as the start of light**, under those premises.

**What is open in this.** No page says which loop is the unit of charge. Longer loops have larger energies, without a limit. So some loop comes near any wanted size, and picking one for its size would be a fit. I did not look for one. If the unit is instead the smallest share of the line in a loop of the whole surface, the two numbers are divided by 36.

No sum over loops or cells was tried, because no rule on the pages gives such a sum.

## 8. What would make the curve needed

One of these would do it. None is on a page.

1. A reason for exchanges between the letters of different strands that does not join the strands.
2. A reason for the cubic `p_3`. Matter cannot give it: one generation has no cubic trace.
3. A rule that picks the most symmetric curve, for example an extremum over the two parameters. Bring would be a stationary point of every function that respects the symmetries. That alone does not make it the lowest point.

## 9. What was checked

- Lean: `QOU/StandardModel/LettersOfADatum.lean`, three theorems over every commutative ring. No division: the statements carry factors of 2.
- The family count by two routes for strands 3 and 2. The other rows have one route only.
- The factor 6 and the value of `j` in exact arithmetic, by two readers.
- Not in Lean: uniqueness under `S_N`, the count `s − rank(c)`, `det E = 1`. The proofs are the short ones above.
- The papers of Verlinde and Witten are cited for a known construction. I could not open their full text from here.

## Literature

- H. W. Braden, T. P. Northover, *Bring's curve: its period matrix and the vector of Riemann constants*, SIGMA 8 (2012) 065, arXiv:1206.6004.
- G. Riera, R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154 (1992) 179–200.
- Kimura (2003), classification of the group actions in genus four, as cited on `prop:genus-four-large-actions`.
- E. Verlinde, *Global aspects of electric-magnetic duality*, Nucl. Phys. B 455 (1995) 211–225, arXiv:hep-th/9506011.
- E. Witten, *Solutions of four-dimensional field theories via M-theory*, arXiv:hep-th/9703166.
