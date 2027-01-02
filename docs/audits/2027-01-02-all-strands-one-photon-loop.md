# One photon emitted and reabsorbed, particle by particle, on the strands V, W and L

**Date:** 2027-01-02. **Work item:** qou-vwl3. **Kind:** research note. No page, definition, label or number changes.

## Rules and test, fixed before any value of a coupling is computed

Charges: `T` (weak, on a component of `V`), `Y` (of the line), `Q = T + Y`. All rules read a photon that is emitted once and
absorbed once, divided by the closed particle.

- **Rule A, inside the universe.** The state emits into the aether by its own coaction and the crossing reabsorbs it. The
  ratio is the full curl of the object.
- **Rule B, additive vertex.** A vertex is a number for each state, additive under `⊗`. The ratio is the square of the vertex
  times one pairing of the photon with itself.
- **Rule C, exchange with the Higgs direction removed.** With `a` for the exchange of `T` and `b` for that of `Y`, the
  exchange form is `a T T' + b Y Y'`, minus its part along the charge of the vacuum `h = (-1/2, 1/2)`.

**Test.** The ratio is `Q²` times one common factor: neutrino 0, electron 1 (left and right), up 4/9, down 1/9, `W` 1, proton 1,
neutron 0. A rule that fails is dropped whatever its value. A rule that passes is evaluated at most once, and only if the
axioms fix its common factor. No measured value enters the choice.

The rules and the test above were committed (c6d8d967fe) before the results below were written. The algebra of the three
rules had been sketched by hand first; no value of a coupling had been computed.

## Answer in short

1. **The line's crossing `u` with itself is free.** For every `q` of the form `s⁶` and every unit `u` of a field that is not a
   root of unity there is a Standard Model with this `q` and this `u`. Roots of unity are excluded, so "every unit" is too
   strong by exactly that. No function of `q` gives `u`.
2. **No rule inside the universe passes the test for left-handed particles.** The left neutrino and the left electron are one
   object, so a rule that uses only morphisms gives them one number. For right-handed particles the line's
   factor in the curl, taken alone, passes to first order; the full curl of a right-handed quark also holds `θ_W`.
3. **Two rules pass** (B and C). Both need more than the axioms: a choice of the neutral direction. In both the common
   factor is free, for C because `u` is. So nothing was evaluated, and by these rules the axioms do not determine the
   fine-structure constant.

## The general rule, before any particle

Owner, 2027-01-02: "quarks, protons etc all need to follow generic QOU model rules that are then applied to SM"; "always need to keep prior
entaglemet/antimatter". This section was added after the two steps below were done for the Standard Model; the particles there are
substitutions into it. Take strands of any degrees, lines, and a vacuum with a charge `h`. A state has a charge `x` in an abelian group `A`.

| General statement | Status |
|---|---|
| A vertex is additive over composites. If it vanishes on `h`, it is a vertex on `A` modulo `h`, and only one | Lean, `vertex_through_quotient` |
| One weight and one line, `h` with coprime entries: the vertex is `det(h, x)` times one constant. Several weights and lines leave several neutral photons, one for each rank of `A/h` | Lean, `vertex_rank_two`; the last clause by hand |
| Any symmetric exchange `(a, m; m, b)`, minus its part along `h`, is `(ab - m²) det(h, x) det(h, y)` divided by the exchange of `h` with itself, `a h₁² + 2m h₁h₂ + b h₂²`, which must be a unit | Lean, `screened_rank_two`, in the form multiplied by the exchange of `h` with itself |
| A vertex equal on the `k` letters of a strand with trivial volume is zero on them, up to `k`-torsion. A rule made from morphisms sees only the lines | Lean, `blind_to_weights`; that morphisms are equal on the letters is by hand |
| The crossing of a line with itself can be changed by any unit in any model with a charge, leaving charge 0 alone | on main, `LineCrossing` |
| A state with its antimatter partner has total charge 0. The two loops are equal and add to `2 f(x)²`; the exchange between the two is `-2 f(x)²` | Lean, `pair_total`, `pair_loops` |
| Over all exterior states of `n` letters with charges `c`: `4 Σ Q² = 2ⁿ (Σ c² + (Σ c)²)` | Lean, `sum_sq_exterior` |
| `n` odd and `Σ c = 0` (S1): matter and antimatter have the same sum | Lean, `matter_eq_antimatter` |

**With the partner kept.** The test below is for a photon emitted and absorbed by the same member. For the pair it is `2 Q²` over two
members, so the table does not change. If the photon may also go from one member to the other, the total is 0 for every particle, since the
pair is neutral. Which loops are meant has to be said; the ratio `Q²` belongs to the first.

**Substitution.** Degrees 3 and 2, one line, `h = (2T, 6Y) = (-1, 3)`: `det(h, x) = -6Q`. The five letters have `Q = -1/3` three times, `1` and `0`.

## Step 1: the line

| Statement | Status |
|---|---|
| For units `s`, `u` of a field, no root of unity: W0, W1, the strand axioms for `V` and `W`, and S0 to S2 in the form `Axioms`, with `q = s⁶` and `β_{L,L} = u` | Lean, `exists_standardModel_line` |
| An elementary line has `u^m ≠ 1` for `m > 0`, so the condition is necessary | Lean, `line_infinite_order` |
| For every proposed function `f`, some model over the same field has `u ≠ f(q)` | Lean, `no_function_of_q` |
| The antiparticle of the right-handed electron, `Λ²V ⊗ L^(6k)` with `Q = 1`, crosses itself by `u^(36 k²)`, as the electron `L^(-6k)` does. | Lean, in `exists_standardModel_line` |
| Any model can be rescaled: `u` becomes `u v`, nothing of charge 0 changes | on main, `MathlibExt.LineCrossing` |

- **May `L` share `q`?** Yes. `u = s`, `u = s⁶` or any other power is allowed. It is a choice, not a consequence.
- **What "independent" asks:** every process from `L`-strands to `V`- or `W`-strands passes through the vacuum. It then follows that `L` goes
  around `V` by a sign and around `W` by a cube root of 1 (Lean, `line_around_strands`). *Correction: an earlier version said that `L`
  goes around both trivially. That holds in the explicit model and for independent sectors, but S0 asks for less.* See "A charge line and any
  strand". It says nothing about `L` with itself.
- **What "line" asks:** the pair of `L` with its dual is the vacuum. This holds for every `u`.
- **What this excludes:** any coupling read from the line alone. A formula in `q` alone, such as `q [9][10]`, can speak of
  `V` and `W`, but the electric charge contains `Y`, hence `u`. Such a formula needs one more premise that ties `u` to `q`.
  The corpus knows this as the one free ratio of `rem:weak-mixing-angle-what-is-missing`.
- **Not covered:** `q` that is not a sixth power in the field, and a general ring. `Axioms` does not contain the last clause of S0
  (every object with a dual is built from the strands); for `u = s` it is proved (`exists_standardModel_exterior`), and for
  general `u` the same proof should work but was not run.

## Step 2: each particle

**The Koszul direction does not see the charge.** Attaching `L^m` multiplies the crossing and all its eigenvalues by the same
unit `u^(m²)` (times `r^m`, if `L` goes around the strand by a root `r`), so the kernels, and with them the symmetric and exterior powers and the row, are unchanged (by hand; the
exterior powers are in Lean on main, `chargedExterior`). On a row of `n` copies of a
single state a one-photon vertex is the number `n Q`. On a doublet it differs from state to state, but the Koszul maps keep the charge, so it
commutes with them. In both cases the second direction adds no condition and fixes no factor.

With `(x, y) = (-2k, 3k)`, and `θ_V`, `θ_W` the curls of `V` and `W`, which contain `q` and not `u`:

| Particle | Object | States of its exterior row | Rule A: curl | `36 Q²` | B and C |
|---|---|---|---|---|---|
| neutrino, left | `V ⊗ L^(-3k)`, upper | 1, 2, 1 | `θ_V u^(9k²)` | 0 | 0 |
| electron, left | `V ⊗ L^(-3k)`, lower | the same object | `θ_V u^(9k²)` | 36 | 1 |
| electron, right | `L^(-6k)` | 1, 1 | `u^(36k²)` | 36 | 1 |
| up, left | `W ⊗ V ⊗ L^k`, upper | 1, 6, 15, 20, 15, 6, 1 | `θ_W θ_V u^(k²)` | 16 | 4/9 |
| down, left | `W ⊗ V ⊗ L^k`, lower | the same object | `θ_W θ_V u^(k²)` | 4 | 1/9 |
| up, right | `W ⊗ L^(4k)` | 1, 3, 3, 1 | `θ_W u^(16k²)` | 16 | 4/9 |
| down, right | `W ⊗ L^(-2k)` | 1, 3, 3, 1 | `θ_W u^(4k²)` | 4 | 1/9 |
| `W` boson | the carrier of `V`, charged member | no two-eigenvalue row | a number in `q` alone, the same for `W³` | 36 | 1 |
| proton | `V ⊗ L^(3k)`, upper | 1, 2, 1 | `θ_V u^(9k²)` | 36 | 1 |
| neutron | `V ⊗ L^(3k)`, lower | the same object | `θ_V u^(9k²)` | 0 | 0 |

The row 1, 6, 15, … uses that `V` and `W` have one `q` (S0) and, for its length, units `1 - q^m` (skew Howe duality on main).

**Rule A fails.** It gives both members of a doublet one value: neutrino and electron, up and down, proton and neutron. This is not
a fault of the curl. The left doublet has only the scalars as endomorphisms, so every closed diagram drawn from morphisms of the
universe gives one number for both members. For `W ⊗ V ⊗ L^m` the line drops out, and by duality and independence the processes are `End W ⊗ End V`,
the numbers (by hand). An additive vertex of that kind which vanishes on the neutrino vanishes on both
electrons (Lean, `blind_vertex`). On the right-handed particles the factor of the line is `u^(36 k² Q²)`. To first order,
`u = 1 + ε` with `ε² = 0`, it is `1 + 36 k² Q² ε` (Lean, `first_order`), so the line's factor meets the test there, with the free
factor `ε`. The full curl does so only for the right-handed electron, since that of a quark also holds `θ_W`.

**Rule B passes.** A vertex that is additive over composites and zero on the neutrino is a multiple of `Q` (Lean,
`vertex_of_neutral_neutrino`), and the whole table follows, composites included (Lean, `table`). So the test holds three things:
additivity, a neutral neutrino, and sight of the component of the doublet. The last is not in the universe. The common factor is
the square of the vertex on one unit of charge times the pairing of the photon with itself. Neither is fixed.

**Rule C passes.** With the vacuum's own exchange `a + b` cleared, what is left is `a b (T + Y)²` (Lean, `screened_exchange`). The common
factor `e` obeys `(a + b) e = a b`, the usual `1/e² = 1/g² + 1/g'²`. Here `a` belongs to `V`, and under the exchange reading to
`q`, while `b` belongs to `u`. For a given `a`, every `e` with `a - e` a unit occurs for exactly one `b` (Lean, `factor_free`).
That a crossing is an exchange to first order, and that the vacuum has the charge of a Higgs doublet, are premises.

**No exact version.** One might ask for a universe after the breaking, with one line of charge `Q`. The crossings of `T` and `Y` pass to that
quotient only if the charge of the vacuum goes around everything trivially, and this forces `p = 1`, where `p` is the crossing factor of
`T`, and `c³ = 1` for that of `Y` (Lean, `no_charge_quotient`). Both are excluded by S0. The lemma takes for the
crossing of `T` only its diagonal part, `p^(t t')`. So rule C is first order only.

## A charge line and any strand

Owner, 2027-01-02: "see if you can make general stmt on fundamental strnads interacting w/ a charge line..." and "what do you need to make it hold
for given degrees/(order of character?)". Let `L` be a line with crossing `u` with itself, so that its full turn around itself is `u²`.

| Statement | Needs | Status |
|---|---|---|
| The turn of `L` around any `X` is a process `χ_X` of `X` alone, exactly one | `L` is a line | existence on main (`line_meets_by_phase`), uniqueness new, `existsUnique_charge` |
| `χ` commutes with every process, and `χ` of `X ⊗ Y` is `χ_X ⊗ χ_Y` | the same | new, `charge_natural`, `charge_tensor` |
| The dual has the inverse value | `χ_X` a number | main, `turn_dual` |
| `L` goes around every channel of `X ⊗ Y` by `l_X l_Y`, so it sees no channel | `End X`, `End Y` are numbers | new, `charge_channel` |
| `l^d` is the value of `L` on the determinant; `l^d = 1` if that is trivial | the top exterior power of degree `d` | main, `meet_det`, `meet_pow`, and `prop:strand-degree-properties`, item 5 |
| If `N` copies of `L` are the vacuum, `l^gcd(N, d) = 1`; if `N` is prime to `d`, `L` does not see the strand | trivial determinant | gcd rule on main (`meet_gcd`), this case new, `finite_line`, `finite_line_blind` |
| `X L^x` around `Y L^y` is `[X around Y] l_X^y l_Y^x u^(2xy)` | `X` and `Y` meet by a number; else by hand | main, `meet_with_lines` |

**Which of the six needs are axioms.**

| Need | In the axioms? |
|---|---|
| N1, only numbers as processes | Yes for `V`, `W`, `L` (elementary). That multiplying by a number is faithful is not an axiom; it holds over a field |
| N2, a degree and a top power | Yes, S0 |
| N3, the determinant | Trivial for `V` and `W`, by the volume form. For the charged strands it is a line: `L^(6k)` for `V ⊗ L^(3k)` and `L^(-6k)` for `W ⊗ L^(-2k)` |
| N4, the order of `L` | Infinite (elementary). A line of finite order is not the `L` of the Standard Model |
| N5, enough roots in the ring | Not an axiom. Over a domain there are at most `d` values, so `L` leaves at most two choices for `V` and three for `W` |
| N6, every such root occurs | Main has it for two lines (`every_root_occurs`) and for the general step (`CentralTwist`). New: two braidings that agree on the crossings of `V`, `W` and `L` with themselves satisfy the same `Axioms` (`axioms_of_self_crossings`). The twist changes none of these, leaves the associator alone, and agrees on duals, since both degrees change sign. So `l_V = -1` and `l_W` a cube root of 1 are allowed by `Axioms`. The twist on the explicit model itself is by hand. It needs that every object splits into parts of fixed degree and that no process changes the degree. Whether the twisted model keeps W0, W1 and the other strand axioms was not checked |

For a line of finite order `N` the self-crossing satisfies `u^(2N) = 1` and `u^(N²) = 1`. So `u^N = 1` for odd `N`, and `u = i` at `N = 2` needs a
nontrivial associator (by hand; known from pointed braided categories).

**The roots do not reach matter.** A state with `i` strands `W` and `j` strands `V` has line charge `k (3j - 2i)`. The factors from `l_V` and `l_W`, in the turn
of one state around another and in the crossing of a state with itself, are exactly those of a line with `u` replaced by `u (l_V l_W)^k` (Lean, `matter_turn`,
`matter_self`; that it holds for every `k` was pointed out by the checker). Since `u` is free, they add no new datum.

**What this says about the photon.**
- `L` gives one power, and all structure of channels comes from `X` with `Y`.
- With `u = e^h`, the turn of `L` around a state of line charge `c` is `e^(2hc)`: the sum of the charges at first order in `h`, its square at second order.
  The part of `L` in the crossing of a state with itself is `u^(c²)`, which has the square at first order.
- **The determinant rule does not follow from a turn of `L`.** The vacuum direction has one `V` and line charge 3, so `L` goes around it by `l_V u^6`, which is not 1. No power
  of `L` is neutral on it. The photon `det(h, x)` also uses the weight inside `V`, which `L` cannot see. It is a direction in the transcription, not an object that goes around.

## States of one object

The curl fails for a reason that holds for any strands.

- **General lemma.** A state of `X` is a morphism into `X`, from any object. Let `g` be a change of the states that commutes with every process of `X`. A rule that reads a
  state through a process, with a functional that `g` does not change, gives `x` and `g x` the same number (Lean, `same_reading`).
- **If the processes are numbers**, as for an elementary strand, one number serves all states and no symmetry is needed (Lean, `one_number`).
  The two letters of a doublet are vectors of the fibre and not morphisms from the vacuum. For them it follows because the transcription is linear: a
  process `r · id` acts on the fibre by `r` (by hand).
- **A chosen state `h` separates.** On two letters the volume `vol(h, x)` is zero only on the multiples of `h`, if an entry of `h` is a unit (Lean, `direction_separates`). This is
  the `det(h, x)` of the general rule. So the Higgs datum is what tells the neutrino from the electron, up from down, and, in a doublet of
  nucleons, proton from neutron.
- **What the lemma does not say.** It does not exclude rules that add a choice, and it does not say that the choice must be the Higgs. Any chosen direction
  does the same work.

## The common factor: two free data, and what would leave one

In rule C let `a` and `b` be the exchanges of weight and line charge, and `(a + b) e = a b`.

- **They are two.** One is the scale of the action: multiplying `a` and `b` by `t` multiplies `e` by `t` (Lean, `factor_scales`). The other is the ratio
  of `a` to `b`, which the crossing `u` of the line carries: with `a` kept, `e` still takes every value with `a - e` a unit (Lean, `factor_free`).
  Fixing one leaves the other. The normalisation of the action alone therefore does not fix the factor.
- No value of a coupling is computed.

**Named candidate: one action, one trace over the states.** This is a candidate premise, not an assumption of the book, and no axiom implies it. It says
that the weight and the line get their exchanges from one action, with one scale `f` and one trace over the states.

| | |
|---|---|
| What it fixes | The ratio of `a` to `b`: the inverse exchanges are `f Σ T²` and `f Σ Y²` |
| What follows | `1/e = f (Σ T² + Σ Y²)` (Lean, `factor_of_one_trace`), and this is `f Σ Q²` for any strands, since the mixed sum `Σ T Y` over all exterior states is zero: the weights of a strand add to zero and the line charge is the same on its letters (from `sum_mul_exterior`; the last step by hand) |
| What it leaves free | `f`, the scale of the action |
| What must be said with it | Which states are traced. With antimatter `Σ Q²` doubles, so the same `e` needs half the `f`. Only the product `f Σ Q²` has a meaning by itself |
| Its ratio is a known value | Per generation over the 32 states `Σ T² = 4`, `Σ Y² = 20/3`, `Σ Q² = 32/3`. So `b/a = 3/5` and `e/a = 3/8`, the value of SU(5) |
| In the corpus | `rem:weak-mixing-angle-what-is-missing` gets `3/8` from this premise. The quantum trace does not weigh the states equally for `q ≠ 1`, so the candidate needs the classical trace |

## One scale for the charged strands

The two-strands session proposed a premise that ties `u` to `q`: the charged strands `V ⊗ L^(3k)` and `W ⊗ L^(-2k)` cross themselves and each other with one
scale. Checked against the explicit model, whose scales are `r_V = s⁻³` and `r_W = s⁻²` with `q = s⁶`:

- the three scales agree exactly if `s = u^(5k²)` (Lean, `free_line_one_scale_iff`), and then `q = u^(30k²)`;
- with full turns alone, which need no choice of a scale for a crossing between two different strands, the condition is `s² = u^(10k²)`. It fixes `s`
  up to sign if `L` goes around `W` trivially, else up to a sixth root of 1. Either way `q = u^(30k²)` still follows (by hand);
- such a Standard Model exists for every unit `u` of a field that is not a root of unity (Lean, `exists_standardModel_one_scale`).

So the premise is consistent with the axioms and not implied by them. The charge unit `k` stays free in it, but drops out of rule C (found by the two-strands session, by
hand, and checked here): `T` crosses by `q^(2TT')` and the line by `u^(36k² YY') = q^((6/5) YY')`, so `b/a = 3/5` and `e/a = 3/8` for every `k`. This is the ratio of the
named candidate above. It is not new: `rem:weak-mixing-angle-what-is-missing` gets `r = 3/5` and `3/8` from its one-channel premise, which also asks one scale of all pairs
and calls it a reading, not derived. What stays free in both is the step from a crossing to a coupling, the scale of the action.

## Which object is the photon

`γ(φ)` in `H₃` does not see the charge of the line, if its weights `φ` are the same for all particles. A Hecke generator acts on copies of a line by `q` or
`-q⁻¹` and nothing else (Lean, `hecke_on_line`), whatever the charge, so `γ(φ)` is a number without `Q` on the right-handed electron. On three strands `V ⊗ L^(-3k)` it is
an operator, and the same one for neutrino and electron. This reads the generators as crossings rescaled to the eigenvalues `q` and `-q⁻¹`. Weights that depend on the
particle could carry `Q`, and `def:photon` does not exclude them.
Acting by the crossing itself, not rescaled, it would need `q² = 1` already on the empty strand (Lean, `hecke_on_vacuum`).
In the universe the coaction into the aether is a vertex for every object, and for a line it does carry the charge; but it belongs to `Y` and
to the whole triplet, not to `Q`. No definition is proposed.

## The sum over all particles

- With the general formula, `n = 5`, `Σ c = 0` and `Σ c² = 4/3`: matter and antimatter of one generation give `32/3`, each half `16/3`
  (Lean, `one_generation`; the matter half is `sm-term-lists`, item 7). Three generations, put in by S2: **16 for matter, 32 with antimatter.**
- The number 8 in `3 (1 + 4/3 + 1/3)` counts each particle once, with left and right together: electron, three up, three down, in three
  generations. It is half of 16, because the sixteen states list left and right separately.
- `2/(3π)` is the one-loop coefficient of one Dirac particle of unit charge in `d(1/α)/d ln μ`, up to sign; its antiparticle and both
  handednesses are already in it. All the charged fermions together give `8 · 2/(3π) = 16/(3π)`, not `2/(3π)`.
- In the corpus `2/(3π) = 8/(12π)` has `8 = b₁`, the number of harmonic forms on Bring's surface, and `12π` its area. That the sum over
  particles is also 8 is a coincidence of two numbers so far, and it is not 8 once states or antimatter are counted: no page or Lean file found links them, and no page derives `2/(3π)` from matter.

## Limits

- The rules were chosen here. Another rule could pass, but by `blind_vertex` it must see the component of a doublet.
- "No process inside the universe separates the doublet" rests on the strand being elementary; the extension to `W ⊗ V ⊗ L^m` is by hand.
- Curls are stated for the explicit model; the time of a line is there `u^(m²)`, a choice of the datum.
- The corpus search covered main, the open pull requests by title, and the audits; it is not a proof of absence.

## Literature

Search of 2027-01-02; only the search summaries were read, not the papers, so locators are to be confirmed before anything is cited on a page.

- **Mixing (rule C).** `e = g sin θ_W = g' cos θ_W` is in the electroweak lectures (for example arXiv:1712.07232, arXiv:1608.02382; the
  original is S. Weinberg, Phys. Rev. Lett. 19 (1967) 1264). `1/e² = 1/g² + 1/g'²` follows by squaring. Two couplings are free there as well.
- **One loop.** `d(1/α)/d ln μ = -(2/3π) Σ Q²` over Dirac particles, colours counted (arXiv:hep-ph/0508242, arXiv:hep-ph/9906364).
- **Crossing of lines.** Braidings of a category of lines are given by quadratic forms on the group of charges (Joyal and Street; see
  arXiv:0906.0620 and arXiv:1701.00510). On whole charges such a form is `u^(m²)` up to a character of order two, with `u` any unit, which is the
  classical reason for step 1. The step from lines to the whole model is `MathlibExt.LineCrossing` and the Lean above.
