# One binding cost for every universe built from fundamental strands (2027-01-01)

**Owner, verbatim, 2027-01-01** (relayed by swarm manager #2): "make general bding cost fro fundametnal strands QOU".

Research only. No page, ruled choice or production number changes. Nothing is compared with a measured value, and no choice is made by its number. Continues [the binding cost of a strand](2027-01-01-binding-cost-of-a-strand.md).

**Answer.** Yes, there is one definition (section 5). The chart needs no choice and applies to every object. From degree three on, which colours are summed depends on which of two requirements is taken, and they exclude each other (sections 2 and 2a). At degree two both give the present formula. Section 6 lists what is proved, chosen and open.

The owner added, verbatim (relayed): "colors -> characters--> maybe not just one set"; "use shur-weyl on QOU pullback?"; "pullback to commring R", "or aether ring/vaccume ring". Sections 2a, 3a, 3b and 4a answer these.

Lean, over any commutative ring: `QOU/MassTheory/MTower/StrandBindingCostGeneral.lean`, `StrandColourFamily.lean`, `StrandColourCharacters.lean`, `StrandGeneralCost.lean`, `StrandWeightBound.lean`, `StrandColourNarrowing.lean`, `StrandWordChart.lean`, and `Transcendental/…/StrandGeneralCostReal.lean` with its parts. Exact checks of the hand statements: `computations/probes/strand_binding_cost/general_checks.py`.

Notation: `Y` a strand of degree `k`, `L` a line, `[m]` the balanced quantum integer, `h = q − q⁻¹`, `p = q⁻¹`.

## 1. The chart of any object

Let `A = End(X^{⊗n})`, `τ` the quantum trace, `E(w)` the central element with `τ(z w) = τ(z E(w))` for every central `z`. The chart is

    x(w) = τ(E w)² / (τ(1) · τ((E w)²)).

- **It is the earlier chart.** On blocks of dimension `D_μ` and multiplicity `d_μ` it is `(Σ D t)² / (τ(1) Σ D t²/d)`. *Lean:* `channel_isCentreAverage` (from given channel idempotents that span the centre), `exists_word_chart` (for every word in the crossings of a strand these idempotents exist, and the numbers `t` are computed from the word) and `isCentreChart_iff_isChart`. The definition needs no shapes, so it covers `V`, `W`, `W ⊠ F`, `V ⊠ W` and lines.
- **When it exists.** `E` exists and is unique if `A` is semisimple with split blocks and every `D_μ` and `d_μ` is non-zero. Uniqueness needs only that the trace form is nondegenerate on the centre (*Lean*). The chart exists when `τ(1)` and `τ((E w)²)` are non-zero. That these conditions give `E` is a hand argument; in Lean it is proved for the crossings of a strand, if the quantum integers up to the number of strands and the multiplicities `d_μ` of the shapes that occur are units (`exists_word_chart`).
- **When it is one.** `x = 1` exactly when `τ((τ(1) E w − τ(w))²) = 0` (*Lean*). This says that `E w` is a scalar if no non-zero central element has a square of trace zero. That holds for real `q > 0` with real mean eigenvalues and positive dimensions. **Over a general field it can fail**, so there `x = 1` is weaker than "scalar".
- **Invariance** (*Lean*): scaling by a unit, conjugation, trace-preserving isomorphism, and transposition (the dual object).
- **A line** (*Lean*): every endomorphism of `L^{⊗n}` is a scalar, so `x = 1` and the cost is zero.
- **Products** (*Lean*, `isChart_mul`): for a word acting on `X ⊠ X'` through both factors, `x = x_X · x_{X'}`. `product_channel_trace` gives the input: if the two endomorphism rings commute and the trace multiplies, so do the channel traces.
- **Held strands** (*Lean*, `isChart_scalar_sector`): on a sector where one factor acts by a scalar, its chart drops out.

**Consequence for a quark strand.** The chart of `W ⊠ F` on all of `(W ⊠ F)^{⊗3}` is `x_W · x_F`. On the colour singlet it is `x_F`, the present reading. So the chart is free of choice only once the sector is named. Holding colour in the singlet is part of the definition of a hadron, not a consequence of the chart.

The production chart uses `E(w)†E(w)`. It equals the square above when the mean eigenvalues are their own conjugates, as for real `q`.

## 2. Which colours

A colour rule gives each shape a multiplicity, a natural number, the same rule for every degree. Ask for two things:

- **(A) additivity:** `F(Y ⊕ L) = F(Y) · F(L)` when a line `L` is added to the strand;
- **(B) unit:** `Y` itself is counted once.

**Theorem** (*Lean*, `colour_family_cases`). The rule is then the symmetric tower `S(Y)` or the exterior tower `Λ(Y)`. If the colour `(2)` is counted, as it is in the present formula at degree two, it is `S(Y)` (`colour_family_row`).

Lean takes (A) in the form "the multiplicity of `μ` is the sum over the shapes with one box more". That form follows from (A) by the branching rule, which is not proved there.

**(A) is not independence of two strands.** Two independent strands of a universe are the factors of a product `Y ⊠ Y'`, not the summands of a sum. `Y ⊕ L` is not a fundamental strand of degree `k + 1` by itself, since its top exterior power is `L ⊗ Λ^kY`. So (A) is a stronger premise than independence. In the product sense colours are pairs and weights multiply, and **every rule in this note passes**. Independence therefore does not force one row.

| requirement | `S(Y)`, one row | all simple objects, weight `1/[k]^{boxes}` |
|---|---|---|
| (i) gives the present formula at degree two | yes | yes |
| (ii) independent strands, product sense | yes | yes |
| (ii′) additivity (A) | **yes** | **no**: one box gives 1, two boxes give 2 |
| (iii) a line costs nothing | yes, every chart is 1 | yes |
| (iv) finite total weight, real `q > 0`, `q ≠ 1` | yes for `k ≥ 2`; **no for a line** | yes for `k ≥ 2` |
| (v) passing to the dual strand | yes, `S(Y*) = S(Y)*` | the sum agrees only after renaming. The weight of a simple object depends on which strand it is read from: at `k = 3`, `Y*` has weight `1/[3]` read from `Y` and `1` read from itself |

The Peter–Weyl weight `D²` depends on the object only, but its sum diverges.

**Limits of this result.**
- It selects `S(Y)` for anyone who accepts (A). Requirements (i), (iii), (iv) and (v) alone do not exclude the other rule.
- In (A), `Y ⊕ L` is a sum inside one strand type. For two strand types in a product, the colours are pairs `(j, j')`. That is a separate clause of the definition.
- (A) needs one weight parameter `z` for both strands. The present value `z = 1/dim Y` differs for `Y` and `Y ⊕ L`. So (A) fixes the shapes, not `z`. Asking that the first colour has weight one gives `z = 1/dim Y`.

**Idle strands** (*Lean*, `cost_spectator`). Summing also over the colours of a strand on which the word does nothing multiplies the cost by the total weight of that strand. For a line the weight of `N` colours is `N` (`line_total_weight`), so the sum has no limit. Therefore **lines must not be summed over**, and the definition has to say which strands are coloured.

## 2a. Colours with one number for each bound state

A strand of degree `k` has the bound states `Λ¹Y, …, Λ^{k−1}Y`. Since `Λ^kY` is the unit, full columns drop out, and a simple object `V_l` is labelled by `l = (l_1, …, l_{k−1})`. Degree two has one number. Degree three has two, for `Y` and `Y* = Λ²Y`.

**Rule.** Each simple object once, with weight `w_l = dim V_l / Π_i [k choose i]^{l_i}`. At `k = 2` this is the present `[j+1]/[2]^j`.

- **The weight is fixed** by two conditions: weight per unit of dimension is multiplicative in the label, and every bound state has weight one. *Lean:* `cartan_weight_unique`.
- **It belongs to the object.** It does not matter whether `V_l` is read from `Y` or from `Y*`. Passing to the dual reverses `l` and keeps the weight. The table of section 2 used the weight `1/[k]^{boxes}`, which fails this.
- **Finite total** for real `q > 0` and `k ≥ 2`, including `q = 1`. At `k = 3` it is `(1 − [3]^{−2}) T²`, where `T` is the total of the one-row tower.
- **A line** has no bound states, so its only colour is the unit and its total weight is `1`. The divergence of section 2 does not occur.
- **Independent strands in a product** have pairs of labels, and the weights multiply.

**The two rules rest on requirements that exclude each other from degree three on.**

| requirement | one-row tower | every simple object once |
|---|---|---|
| present formula at degree two | yes | yes |
| independent strands, product sense | yes | yes |
| additivity inside one strand type, (A) | **yes, and forced by it** | no |
| colours closed under products and summands | no: `Y ⊗ Y` contains `Λ²Y` | **yes, and forced by it** |
| same set of colours for `Y` and `Y*` | no: it exchanges `S(Y)` and `S(Y*)`. The two costs are still equal, because the chart does not change under duals | yes |
| a line adds no infinite factor | no | yes |

*Forced:* a set of colours closed under products and summands that contains `Y` contains every simple object, because the strand generates them (draft 22509).

**As functions on a space.** `⊕_l V_l`, each simple object once, is the algebra of functions on the strand's base affine space `G/U`, generated by all the bound states. `S(Y)` is the algebra generated by `Y` alone. At degree two they are the same algebra. So the question is whether colour is generated by the strand, or by the strand and all its bound states.

**Nothing found inside the universe decides this. It is a choice.**

The second rule uses only operations that exist inside one universe. (A) compares strands of different degrees, so it relates different universes. That is a reason to prefer the second rule for a cost defined on a universe. **This reverses my recommendation of the first round.** It is an argument, not a proof.

**Effect on present numbers: none.** Every coloured strand in the present formula has degree two. Only a cost with `W` itself coloured would change.

**The Plücker relation.** At degree three `dim V_(a+1,b+1) = S_{a+1}S_{b+1} − S_a S_b`, with `S_a = dim S^aY`. The subtracted term is the unit in `Y ⊗ Y*`. In the cost, with `z = 1/[3]` and `c(a,b) = f(x_(a,b)) − f(1)`:

    Σ dim V_(a,b) z^{a+b} c(a,b) = Σ S_a S_b z^{a+b} ( c(a,b) − z² c(a+1,b+1) ).

So it is the cost of two independent labels, minus what is counted twice. *Lean:* `plucker_dim`, `plucker_cost` (finite sums with a boundary).

**Characters as a variable.** Put `C(t) = Σ_l (w_l / dim V_l) c_l χ_l(t)`, a class function on the torus of characters. The cost is `C` at the point `t = q^{2ρ}`, which defines the quantum dimension. By orthogonality of characters it is also the Weyl integral of `C` against `Σ_l dim V_l · χ_l*`. So summing over labels and integrating over characters give the same cost. Making the word itself depend on `t` would be a different definition; none is proposed.

## 2b. Schur–Weyl as the source of the chart and the colours

- **Chart.** In `Y^{⊗n}` the endomorphisms are the combinations of crossings, and `Y^{⊗n} = ⊕_μ V_μ ⊗ S_μ` over shapes with at most `k` rows. So the centre average is a combination of crossings, and `k` enters only through the dimensions `D_μ`. (On main: `prop:quantum-schur-weyl-duality`; inside a universe: draft 22509.)
- **Splitting over a ring.** When the quantum integers that occur are units, the channel idempotents exist in the algebra of crossings over a commutative ring (Lean `exists_channels`, #22562, and `exists_shape_channels` with their traces, draft #22640).
- **Over any commutative ring** with `q` a unit, the endomorphisms of `Y^{⊗n}` are exactly the combinations of crossings, with no quantum integer inverted (Lean `OqMat.isHom_iff_mem_crossings`, #22562). So the closed trace of a word needs no field. The splitting into channels still needs more.
- **Colours.** `V_l` is the image of an idempotent `e_l` in `Y^{⊗|l|}`. A word coloured by `l` is the cabled word on `n|l|` copies of `Y`, cut by `e_l^{⊗n}`. No object outside the powers of `Y` is needed.
- **Pullback.** The endomorphisms of `Y^{⊗n}` and their trace are the same in the universe of `Y` alone and in `U(D)`. The chart is unchanged by a trace-preserving isomorphism (*Lean*, `isCentreChart_map`). So the cost does not depend on the other strands or on the lines.
- **Products.** For independent strands the commutant of `(Y ⊠ Y')^{⊗n}` is the product of the two, and charts multiply (*Lean*, `isChart_mul`).
- **Column removal for every colour: proof below,** from quantum Howe duality.

**Column removal.** *Let `n` strands of a degree-`k` strand, `k ≥ n`, each have the one-row colour `j ≥ 1`. For a shape `μ` of `nj` boxes with `n` rows, the braid representation on the multiplicity space of `V_μ` is the one for `μ` with one full column removed, at colour `j − 1`, with each crossing multiplied by `−q⁻¹`.* Here `q` is generic.

*Why it holds.* The colour `j` enters a crossing only through an overall scalar. The rest depends on how far apart the two rows are, and removing a column does not change that.

*Proof.*
1. By quantum Howe duality `⊕ S^{j_1}Y ⊗ … ⊗ S^{j_n}Y = ⊕_μ V_μ ⊗ L_μ`, where `L_μ` is the simple `U_q(gl_n)`-module of shape `μ`. So the multiplicity space of `V_μ` in `(S^jY)^{⊗n}` is the subspace of `L_μ` of weight `(j, …, j)`, which has `sl_n`-weight zero.
2. The same duality for factors `i` and `i + 1` uses the `i`-th `U_q(sl_2)`. In `S^jY ⊗ S^jY` the summand `V_(j+s, j−s)`, `0 ≤ s ≤ j`, is paired with the `sl_2`-module of highest weight `2s`.
3. The crossing is `±q^{c(μ) − 2c((j))}` on that summand, with `c` the sum of the contents and sign `(−1)^{j−s}`. Since `c((j+s, j−s)) − 2c((j)) = s(s+1) − j`, the eigenvalue is

       (−1)^j q^{−j} · (−1)^s q^{s(s+1)}.

4. So the `i`-th crossing is `(−1)^j q^{−j}` times a function of the Casimir element of the `i`-th `U_q(sl_2)`, and that function does not depend on `j`.
5. Removing a full column changes `L_μ` by the quantum determinant, which is trivial for `U_q(sl_n)`. So the two zero-weight spaces and the Casimir elements are the same. Only the scalar changes, from `(−1)^j q^{−j}` to `(−1)^{j−1} q^{−(j−1)}`, a factor `−q⁻¹`. ∎

The two inputs are quoted, not proved here: quantum Howe duality (Zhang, *Howe duality and the quantum general linear group*; Toledano Laredo 2002) and the eigenvalues of the crossing (Reshetikhin). I have not read these papers in this session, so the exact places are still to be added. It is not in Lean. It agrees with the exact checks at colours 2 and 3. It covers one-row colours; for general labels `l` no such statement is claimed.

## 2c. One picture: colours are characters

The owner, verbatim: *"whats maybe goign on with colors is that is in general representation, but dualitrt Shur-Weyl etc lets us turn the repn into characters = colors...."* and *"keep working on chartacers.... narrowing choices, make it consolidate picutre/orgnaization"*. This section orders sections 1 to 3b around that.

**Two sides.** In `Y^{⊗n} = ⊕_μ V_μ ⊗ S_μ` the strand's symmetry acts on `V_μ` and the word on `S_μ`.

| | strand side, `V` | braid side, `S` |
|---|---|---|
| irreducible characters | `χ_l` of the strand's symmetry | `t_μ(w)`, the trace of the word on `S_μ` |
| what they are in the cost | the **colours** `l` and their weights `w_l` | the **channels** of the chart `x_l` |
| enters through | dimensions, at `t = q^{2ρ}` | the word |
| what generates them | the characters of the bound states `Λ¹Y, …, Λ^{k−1}Y`, freely | the crossings |

So there are two sets of characters, one for each side. A colour tells which object the strands carry, and a channel tells how the word acts on them.

**The cost in one line.** Sum over the irreducible characters of the strand; weigh each by its dimension, with every bound state at weight one; put the chart of the word, made from the characters of the braid side, into the slot.

**Why there is one number for each bound state.** The characters of the strand form the polynomial ring in the characters of `Λ¹Y, …, Λ^{k−1}Y` (standard, for `q` not a root of unity). A highest weight is a monomial in these `k − 1` generators, so a colour is a list of `k − 1` numbers.

**What is narrowed.**

| before | now | what does it |
|---|---|---|
| which labels | one sentence: **a colour is an irreducible character** | the choice, in one place |
| how often each label is counted | once | a character occurs once in the list. Counting by dimension instead gives, at degree two, `Σ_j [j+1]² / [2]^j`. It has no finite total exactly when `q³ ≥ q² + 1`, that is `q ≥ 1.4656` (*Lean*, `repeated_total_ge`, for `q + 1 ≤ q²`). At the paper's `q₀ ≈ 1.11` the total is finite, about `12.89`. So this excludes the rule as one formula for every `q > 1`, not at `q₀` |
| which weight | `dim V_l / Π (dim Λ^i)^{l_i}` | multiplicative, and one on every bound state (*Lean*, `cartan_weight_unique`) |
| are strands summed over that the word does not use | no | rule (I) below (*Lean*, `idle_total_weight`, `idle_colours_unit`) |
| a held strand in a braid word | drops out on the colour singlet | rule (I), the singlet, and the chart of a scalar (below) |
| averages on flavour or on the whole quark | flavour | **a choice of its own** (card answer, *"A No (Recommended)"*); rule (I) does not give it |
| the slot from degree three on | **open**, by the owner's word | nothing here |

**Rule (I).** *A strand that the word does not use does not change the cost.* Summing over its colours multiplies the cost by its total weight (`cost_spectator`). So if some cost can be cancelled, that total is one, and with positive weights only the unit colour is left. The present formula already obeys (I): the universe contains `W` and `L`, and a word on `V` is not summed over their colours.

**From (I) to held colour, for braid words.** The colour singlet `Λ³W` of three quarks is one-dimensional as a multiplicity space, so a braid word acts on colour there by a number. This is special to three strands: the singlets of six colour strands, of shape `(2,2,2)`, have a multiplicity space of dimension `5`, and there a word can act by more than a number. Scaling by a unit does not change the chart, so on `Λ³W` the colour strand is read as unused, and by (I) it has only its unit colour. What goes in is that the hadron is the colour singlet `Λ³W`, and that (I) is read up to a number. The step from "up to a number" to "not used" is an argument, not a theorem.

**This does not reach averaged letters.** On the singlet a crossing acts as `c·s`, with `c` the colour number and `s` the flavour crossing. Averaged on the whole quark, a letter is `(c s + c⁻¹ s⁻¹)/2`. That is a number times `(s + s⁻¹)/2` only if `c² = 1` (section 4: `c = −q⁻⁴`). So such a letter does use colour, and (I) says nothing about it. That averages are taken on flavour is a third choice. An earlier version of this section said that it follows from (I); that was wrong.

**What is left to choose.**

1. *A colour is an irreducible character of the strand.* The alternative that survives is the one-row tower, the characters of `S^jY` only. It agrees at degree two. It is not closed under products, and from degree three on it is a different list for `Y` and for `Y*`.
2. *Rule (I), read up to a number.*
3. *Averages are taken on flavour.*

The slot from degree three on is open, and is not counted here.

Before, these were five separate statements: labels, multiplicity, weight, held strands, averages. The first three are now one. The weight needs that it is multiplicative and one on every bound state. Nothing above uses a measured value, and no present number changes.

**Not settled.** Whether the strands of `V ⊠ W` are held or coloured: (I) covers a held strand only when the word acts on it by a number. And `k = 1`: a line has no bound states, so its only character in this list is the unit.

## 3. The slot function

- **The cut slot changes degree two.** With `f_k` the slot cut after `k` levels, `f(x) = f_k(x) + f(x q^{−2k})` (*Lean*: `slotCut_add`, for the products). So with the cut slot

      cost_cut = cost − Σ_j w_j ( f(x_j q^{−2k}) − f(q^{−2k}) ).

  The coefficient of `x` is `1` in `f` and `1 − q^{−2k}` in `f_k`. At degree two it becomes `1 − q⁻⁴`, so the present formula would change. The identity of K3 is real, but it gives no reason to prefer the cut slot. Nothing was changed.
- **The full slot depends on the crossing only.** `E(x) = (1 + x p) E(x p²)` with `E(0) = 1` has at most one solution when every `1 − p^{2(n+1)}` is a unit, so away from roots of unity (*Lean*, `slot_unique`), and the degree does not appear. The cut slot obeys a shift equation in which the degree does appear (`slotCut_shift`).
- **The Verma slot** agrees at degree two and changes with the degree. It rests on grading by `K_{2ρ}` (see section 3a).

| requirement | full slot | cut slot | Verma slot |
|---|---|---|---|
| gives the present formula at degree two | yes | **no** | yes |
| same function for every degree | yes | no | **no** |

Of the three candidates, only the full slot meets both requirements. The second is a premise. No requirement was found that derives it from the universe.

## 3a. The Verma slot with all characters kept

- **Levels.** `M(−ρ)` of `sl_k` has the weights `−ρ − Σ_α n_α α`, over positive roots. The slot product is `Π (1 + x t^{weight})`. It has `k − 1` character variables `t`, and **one** variable `x`.
- **The chart gives one number** `x_l` for each colour, and `x` is the only place it can enter. The characters grade the levels; they are not further arguments for a chart. I found no second number and do not propose one.
- **Evaluation.** To get a number, `t` must be given a value. The value `t = q^{2ρ}` is the element that defines the quantum trace, so it is not an extra choice once the trace is given. **This corrects section 2 of the first note,** which called this grading a choice. At `k = 2` it gives the present levels `q^{−(2m+1)}`.
- **Prefactor.** The first coefficient is `1` if `h` is replaced by `Π_α (q^{ht α} − q^{−ht α})`, which is `h` at `k = 2`. The second normalised power sum is `1/Π_α (q^{ht α} + q^{−ht α})`, that is `1/[2]` at `k = 2` and `1/([2][4])` at `k = 3`.

So two slot functions remain: the same one for every degree, fixed by the crossing; or the Verma one, fixed by the degree and the quantum trace. Both give the present function at degree two, and neither needs a further choice.

## 3b. The ring, and where real numbers enter

**Numerator and denominator.** With `m` a common multiple of the multiplicities `d_μ`, the chart is

    x = m (Σ D_μ t_μ)² / ( [k]^n Σ D_μ t_μ² (m/d_μ) ),

with no division inside (*Lean*, `chart_cleared`; `m = 2` for three strands at colour one). For a braid word the traces `t_μ` are Laurent polynomials in `q` once the scale of the crossing is divided out, so both parts lie in `ℤ[q, q⁻¹]` before the one division.

- The numerator is the square of one closed diagram.
- The denominator is a sum of squares over channels. I found no way to write it with closed diagrams of `w` alone and no division: the known central average over the Hecke basis weights each channel by its Schur element, not by `1/d_μ`. So its *value* lies in the ring, but a diagram for it is missing.
- The idempotents need `[n]!` as a unit. The formula needs only the integers `d_μ`. So the formula makes sense over more rings than the centre average does.

**Vacuum ring and aether ring.** Dimensions lie in the vacuum ring. Traces of crossings lie in the aether ring, where `q` is a root of `x² − δx + 1`. Let `b` exchange `q` and `q⁻¹`.

- The mirror word has chart `b(x)` (*Lean*, `chart_bar`).
- If a word and its mirror have the same channel traces, `b(x) = x` (*Lean*, `chart_bar_fixed`), so `x` is a fraction over the vacuum ring. The word `G` is such a case. `E` is fixed at degree two and not at degree three (exact check at colour one).
- The trace of a combination of *hooks*, a crossing plus `q⁻¹`, comes from the vacuum ring. A single crossing is such a combination only if `q` is itself in that ring (Lean `qtr_mem`, `g_mem_hookAlg_iff`, #22562).
- The slot function is the series `f(x) = Σ_n (−1)^{n−1} x^n / (n [n])`. Its coefficients are fixed by `b` (*Lean*, `slot_coeff`, `bar_qIntSym`). So, term by term, the cost of a word equal to its mirror lies over the vacuum ring with `n` and `[n]` inverted, and the mirror of any other word has the cost with `q` and `q⁻¹` exchanged.

**Where real numbers enter.** Only in the last step, at two places.

1. *The sum over colours.* As a power series in `q⁻¹` each weight starts with a non-zero constant at degree two, so the weights do not tend to zero in that sense. The sum needs a real value of `q`.
2. *The slot series*, when a fraction `x` is put into it.

Each colour is over a ring before that.

**What fails at a root of unity.** The `[n]!` stop being units, some dimensions are zero, and the splitting fails. The formula can still be evaluated while `[k]^n`, the `d_μ` and the denominator are units, but it is then not the chart of a centre average. If a prime divides some `d_μ`, the formula fails as well.

| holds over any commutative ring | needs a field and `q` not a root of unity |
|---|---|
| formula, products, held strands, duals, mirror, weights, Plücker relation, slot coefficients | splitting into channels, existence of the centre average, "every simple object once" |

## 4. Averaged letters on a product

- The pages define the average as `σ − h/2`, the mean of `σ` and `σ⁻¹`, for a crossing with two eigenvalues. The crossing of `W ⊠ F` has more than two, so that form does not apply to it. **The definitions do not decide.**
- *Average the whole crossing:* `(c u + c⁻¹u⁻¹)/2`, where `c` is the colour scalar and `u` the crossing of `F`.
- *Average each factor:* `(c + c⁻¹)/2 · (u + u⁻¹)/2`, a multiple of the average on `F`. This gives the present cost when `c + c⁻¹` is a unit.
- One requirement separates them: **a strand held in a sector where it acts by scalars must not change the cost.** Braid words satisfy it. Averaging each factor satisfies it, and averaging the whole crossing does not (on the singlet `c = −q⁻⁴`; the two letters are proportional only if `q⁸ = 1`).

## 5. The general cost

Owner decisions, 2027-01-01 (verbatim in `docs/coordination/owner-rulings.md`): one number for each bound state; a strand that acts by a scalar leaves the cost unchanged; the slot function **stays open from degree three on**. The first two are choices. They are not derived.

> **Data.** A universe built from strands `Y_a` of degree `k_a` and crossing parameter `q_a`, and lines. A *piece* is a word `w` on copies of a product of strands and lines. Each strand type of the piece is marked *coloured* or *held*. The held part is read on a named sector.
>
> **Colours.** For each coloured type a list `l = (l_1, …, l_{k−1})` of whole numbers, one for each bound state `Λ^iY`. The strand is replaced by the simple object `V_l`. Lines are never coloured.
>
> **Chart.** `x_l(w)` is the chart of section 1 in colour `l`, on the sector. An average in a word is taken on the coloured part only.
>
> **Weight.** `w_l = Π_a dim V_{l_a} / Π_i (dim Λ^iY_a)^{l_{a,i}}`.
>
> **Cost.** `M(w) = Σ_l w_l ( f(x_l(w)) − f(1) )`, and the cost of a composite is the sum over its prime pieces. Here `f` is the slot function. At degree two it is the present one. From degree three on it is open between the same function at every degree and the Verma function of section 3a.

**Lean.** `generalCost` is this sum on a finite set of colours, for any family of coloured types. It is defined from the degrees and `q` alone, with the chart and `f` as arguments.

| statement | theorem |
|---|---|
| one coloured strand of degree two gives the present formula, finite sums, any commutative ring in which `q − q⁻¹` is a unit | `generalCost_single_two` |
| the same over all colours, real `q > 1`: equal to `towerMassS` | `tsum_strandCost_two` |
| a held strand that acts by a scalar drops out | `generalCost_held` |
| at degree three `[2] dim V_(a,b) = [a+1][b+1][a+b+2]` | `weylDim_three` |
| the dimension of a colour grows at most like `Π (q^{c_m})^{l_m}`, and each bound state is larger than `q^{c_m}`; any ordered commutative ring in which the Weyl denominator is a unit | `weylDim_le`, `lt_weylDim_single` |
| the same bound for the weight of a colour, if the dimensions of the bound states are units too | `strandWeight_le` |
| the total weight of one strand is finite at **every** degree, `q > 1` | `strandWeight_summable` |
| if `0 ≤ f ≤ B` and the charts lie in `[0, 1]`, the cost converges, and stopping early costs at most `B` times the weight left out | `strandCost_summable`, `strandCost_remainder` |

In Lean `weylDim` is the Weyl formula by definition. That it is the quantum dimension of the object `V_l` is standard, and is not joined to the Lean yet.

The infinite sum is proved for one coloured strand type. For several types only finite sums are in Lean.

**The Standard Model instance.**

| object | coloured | held | cost |
|---|---|---|---|
| lepton `V` | `V` | none | the present formula |
| quark `W ⊠ F`, three strands | `F` | `W`, on `Λ³W` | the present formula on `F`; averaged letters are averaged on `F` |
| `V ⊠ W`, colour held on `Λ³W` | `V` | `W` | the present formula on `V` |
| `V ⊠ W`, nothing held | `V` and `W` | none | `Σ w_i w'_l (f(x_i x'_l) − f(1))` for a word that is a product of words; `f` open |

No present number changes. Every coloured strand in them has degree two.

## 6. Proved, chosen, open

| item | status |
|---|---|
| chart of an object on a named sector, and its invariance | proved |
| a line costs nothing and is not summed over | proved |
| finite total weight at every degree | proved |
| the weight `w_l` | proved, given that it is multiplicative and every bound state has weight one |
| colours: one number for each bound state | **chosen** (owner, 2027-01-01) |
| a strand acting by a scalar does not change the cost; averages on the coloured part | proved for braid words; **chosen** for averaged letters (owner, 2027-01-01) |
| sign of the slot cost, and the sum over prime pieces (N18) | **chosen**, unchanged |
| colours of a product are pairs of colours | **chosen**; the alternative is the symmetric powers of the product itself |
| slot function from degree three on | **open** (owner, 2027-01-01: "slot on degree >= 3... keep open") |
| `V ⊠ W`: colour held, or both strands coloured | **open** |
| which `q` the slot uses when two coloured strands have different `q` | **open** |
| column removal, every one-row colour | proved on paper from two quoted theorems (section 2b); not in Lean |
| column removal for general labels `l` | **open** |

Since chosen ingredients enter, a number computed with this formula at degree three or more is a selected estimate, not a derived one.

## 7. Page text

The first two texts are on the pages since 1 January 2027, on the owner's typed words *"Add it to the pages:"*. They were then reworded around the two choices of section 2c (owner card tap, *"Yes, use it (Recommended)"*), and then corrected to three choices (end of this section), so the pages differ from the first drafts below. On the page the degree is written $r$, because $k$ is the colour there. The two rows for the table of named choices are not added, by the owner's card answer *"No, leave as is (Recommended)"*; the count stays 12.

**In `def:mass-tower-colour-fidelity`,** one paragraph after the definition:

> *This is the degree-two case of a formula for strands of any degree.* For a [strand](#def:fundamental-object) $Y$ of degree $k$, a colour is a list $l = (l_1, \dots, l_{k-1})$, one number for each bound state $\Lambda^i Y$. The strand $V$ has degree two and one such number, written $k$ above. The weight of a colour is its quantum dimension divided by the dimensions of the bound states it contains, $w_l = \dim_q V_l / \prod_i (\dim_q \Lambda^i Y)^{l_i}$, and its total is finite for $q > 1$. Summing over these colours is a choice. Another choice is that a strand on which the word acts by a scalar, such as quark colour in the singlet, leaves the cost unchanged. The slot function $f$ is fixed here for degree two only; from degree three on it is open.

**In `rem:mtower-assumed-principles`,** one item:

> 12. **Colours and held strands (chosen).** Each bound state of a coloured strand carries one colour number. A strand that acts by a scalar does not change the cost, so averaged crossings of a quark are averaged on flavour. *Relaxing it:* at degree two nothing changes in the colours; averaging on the whole quark would change the costs of the proton and the neutron.

**In the table of named choices,** two rows in the group *Binding cost*. Whether they get numbers, and whether they are counted, is for the owner.

| Choice | Rests on |
|---|---|
| Colours of a strand of degree `k`: one number for each of its `k − 1` bound states | — |
| A strand acting by a scalar leaves the binding cost unchanged; averages are taken on the coloured part | — |

### Correction, now on the pages

The first wording around two choices had two errors, found by the independent check: that a word acts on quark colour "by a number only" in any colour singlet, and that averages on flavour follow from the second choice. The text below replaced it, on the owner's card answer *"A Correct both (Recommended)"* (2027-01-01, 20:22:14Z).

**In `def:mass-tower-colour-fidelity`:**

> **This is the degree-two case of a formula for strands of any degree.** Let $Y$ be a [strand](#meqou-foundations:def:fundamental-object) of degree $r$, and let $q > 1$. The binding cost is
>
> $$\mathcal M(W) = \sum_l w_l\,\bigl(f(x_l(W)) - f(1)\bigr),$$
>
> where $x_l$ is the same chart with $V_l$ in place of $V_k$. The formula rests on three choices. *First, a colour is an irreducible character of the strand*, that is, the trace of an irreducible comodule; this is not a character in the sense of an algebra map to the base ring. These characters are labelled by lists $l = (l_1, \dots, l_{r-1})$ of natural numbers, one for each bound state $\Lambda^i Y$ \cite{klimyk-schmudgen1997}. Each is counted once. Its weight is multiplicative in $l$ and equal to one on every bound state, so $w_l = \dim_q V_l / \prod_i (\dim_q \Lambda^i Y)^{l_i}$. These weights have a finite sum. The strand $V$ has degree two and one number, written $k$ above. *Second, a strand that the word does not use does not change the cost.* Such a strand is not summed over. On the colour singlet $\Lambda^3 W$ of three quarks a braid word acts on colour by a number only. This is read as not using it, so the cost is that of the flavour strand. *Third, for averaged letters the average is taken on flavour.* The slot function $f$ is fixed here for degree two only; from degree three on it is open.

**In `rem:mtower-assumed-principles`, item 12:**

> 12. **Colours are characters, an unused strand costs nothing, and averages are on flavour (three choices).** The [cost of a strand of any degree](#def:mass-tower-colour-fidelity) adds these choices to those above. A colour is an irreducible character of the strand, counted once, with a multiplicative weight that is one on every bound state. A strand that the word does not use does not change the cost, so only its unit colour is kept. On the colour singlet $\Lambda^3 W$ of three quarks a braid word acts on colour by a number only. This number does not change the chart, and the colour strand is read as unused; this is an argument, not a theorem. For averaged letters it is not enough: that averages are taken on flavour is a further choice. *Relaxing the first:* counting only the symmetric powers of the strand agrees at degree two, and from degree three on gives different lists for a strand and its dual. *Relaxing the second:* a strand that the word does not use would multiply the cost by its total weight. *Relaxing the third:* averaging on the whole quark would change the costs of the proton and the neutron.

**In the same remark,** two small corrections: "Items 3, 5, 8, 9 and 12 are not derived" in the opening, and "relaxing any one of items 1 to 11" in the last paragraph, because the tests were made before item 12 was added.

## 8. Literature

Searched today; only search summaries were read, so none is quoted as a proof.

- A colour rule with (A) is an **exponential functor**. U. Pennig, *Exponential functors, R-matrices and twists*, Algebr. Geom. Topol. 20 (2020), [arXiv:1804.05807](https://arxiv.org/abs/1804.05807), classifies the polynomial ones by involutive solutions of the Yang–Baxter equation, with Thoma parameters that are integers. The theorem of section 2 is the case where `Y` is counted once. The corpus has no entry for this paper.
- The condition on multiplicities is that of a non-negative **harmonic function on the Young graph**. Positive multiplicative ones are given by Thoma's theorem; see Borodin–Olshanski, *Harmonic functions on multiplicative graphs and interpolation polynomials*, [arXiv:math/9912124](https://arxiv.org/abs/math/9912124). Whole-number values and `c □ = 1` leave the one-row and one-column functions. The Lean proof is elementary and does not use that theorem.
- In the corpus: `CentreAveraging`, `CentreAveragingRing`, `CentreTraceChart` and `CentreChartVsTrace` have the centre average and its charts on matrix blocks. `variance` is the basis-free form of `chart_gap_lagrange`.

## 9. Open

- The chart of a word in a colour `l` other than the strand itself. There each strand is replaced by a cable with a projector, and the channels are those of the corner cut out by the projectors. For the strand itself the chart is built from the word (`exists_word_chart`). It needs the multiplicities to be units as well as the quantum integers: for three strands the shape `(2,1)` has `d = 2`, which is not a unit in characteristic 2.
- Column removal for general labels, and a Lean proof for one-row colours. The places in the quoted papers.
- A requirement from the universe that decides between the two slot functions. The owner keeps this open.
