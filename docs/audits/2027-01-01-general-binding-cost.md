# One binding cost for every universe built from fundamental strands (2027-01-01)

**Owner, verbatim, 2027-01-01** (relayed by swarm manager #2): "make general bding cost fro fundametnal strands QOU".

Research only. No page, ruled choice or production number changes. Nothing is compared with a measured value, and no choice is made by its number. Continues [the binding cost of a strand](2027-01-01-binding-cost-of-a-strand.md).

**Answer.** Yes, there is one definition (section 5). The chart needs no choice and applies to every object. The colours are forced to the one-row tower by one requirement on independent strands plus the present formula at degree two. Seven choices stay free (section 6).

Lean, over any commutative ring: `QOU/MassTheory/MTower/StrandBindingCostGeneral.lean`, `StrandColourFamily.lean`. Exact checks of the hand statements: `computations/probes/strand_binding_cost/general_checks.py`.

Notation: `Y` a strand of degree `k`, `L` a line, `[m]` the balanced quantum integer, `h = q − q⁻¹`, `p = q⁻¹`.

## 1. The chart of any object

Let `A = End(X^{⊗n})`, `τ` the quantum trace, `E(w)` the central element with `τ(z w) = τ(z E(w))` for every central `z`. The chart is

    x(w) = τ(E w)² / (τ(1) · τ((E w)²)).

- **It is the earlier chart.** On blocks of dimension `D_μ` and multiplicity `d_μ` it is `(Σ D t)² / (τ(1) Σ D t²/d)`. *Lean:* `isCentreChart_iff_isChart`. It needs no shapes, so it covers `V`, `W`, `W ⊠ F`, `V ⊠ W` and lines.
- **When it exists.** `E` exists and is unique if `A` is semisimple with split blocks and every `D_μ` and `d_μ` is non-zero. Uniqueness needs only that the trace form is nondegenerate on the centre (*Lean*). The chart exists when `τ(1)` and `τ((E w)²)` are non-zero. Existence of `E` is not proved in the new files.
- **When it is one.** `x = 1` exactly when `τ((τ(1) E w − τ(w))²) = 0` (*Lean*). This says that `E w` is a scalar if no non-zero central element has a square of trace zero. That holds for real `q > 0` with real mean eigenvalues and positive dimensions. **Over a general field it can fail**, so there `x = 1` is weaker than "scalar".
- **Invariance** (*Lean*): scaling by a unit, conjugation, trace-preserving isomorphism, and transposition (the dual object).
- **A line** (*Lean*): every endomorphism of `L^{⊗n}` is a scalar, so `x = 1` and the cost is zero.
- **Products** (*Lean*, `isChart_mul`): for a word acting on `X ⊠ X'` through both factors, `x = x_X · x_{X'}`.
- **Held strands** (*Lean*, `isChart_scalar_sector`): on a sector where one factor acts by a scalar, its chart drops out.

**Consequence for a quark strand.** The chart of `W ⊠ F` on all of `(W ⊠ F)^{⊗3}` is `x_W · x_F`. On the colour singlet it is `x_F`, the present reading. So the chart is free of choice only once the sector is named. Holding colour in the singlet is part of the definition of a hadron, not a consequence of the chart.

The production chart uses `E(w)†E(w)`. It equals the square above when the mean eigenvalues are their own conjugates, as for real `q`.

## 2. Which colours

A colour rule gives each shape a multiplicity, the same rule for every degree. Ask for two things:

- **(A) independence:** `F(Y ⊕ L) = F(Y) · F(L)` when a line `L` is added;
- **(B) unit:** `Y` itself is counted once.

**Theorem** (*Lean*, `colour_family_cases`). The rule is then the symmetric tower `S(Y)` or the exterior tower `Λ(Y)`. If the colour `(2)` is counted, as it is in the present formula at degree two, it is `S(Y)` (`colour_family_row`).

Lean takes (A) in the form "the multiplicity of `μ` is the sum over the shapes with one box more". That form follows from (A) by the branching rule, which is not proved there.

| requirement | `S(Y)`, one row | all simple objects |
|---|---|---|
| (i) gives the present formula at degree two | yes | yes |
| (ii) independence (A) | **yes** | **no**: one box gives 1, two boxes give 2 |
| (iii) a line costs nothing | yes, every chart is 1 | yes |
| (iv) finite total weight, real `q > 0`, `q ≠ 1` | yes for `k ≥ 2`; **no for a line** | yes for `k ≥ 2` |
| (v) passing to the dual strand | yes, `S(Y*) = S(Y)*` | the sum agrees only after renaming. The weight of a simple object depends on which strand it is read from: at `k = 3`, `Y*` has weight `1/[3]` read from `Y` and `1` read from itself |

The Peter–Weyl weight `D²` depends on the object only, but its sum diverges.

**Limits of this result.**
- It selects `S(Y)` for anyone who accepts (A). Requirements (i), (iii), (iv) and (v) alone do not exclude the other rule.
- In (A), `Y ⊕ L` is a sum inside one strand type. For two strand types in a product, the colours are pairs `(j, j')`. That is a separate clause of the definition.
- (A) needs one weight parameter `z` for both strands. The present value `z = 1/dim Y` differs for `Y` and `Y ⊕ L`. So (A) fixes the shapes, not `z`. Asking that the first colour has weight one gives `z = 1/dim Y`.

**Idle strands** (*Lean*, `cost_spectator`). Summing also over the colours of a strand on which the word does nothing multiplies the cost by the total weight of that strand. For a line the weight of `N` colours is `N` (`line_total_weight`), so the sum has no limit. Therefore **lines must not be summed over**, and the definition has to say which strands are coloured.

## 3. The slot function

- **The cut slot changes degree two.** With `f_k` the slot cut after `k` levels, `f(x) = f_k(x) + f(x q^{−2k})` (*Lean*: `slotCut_add`, for the products). So with the cut slot

      cost_cut = cost − Σ_j w_j ( f(x_j q^{−2k}) − f(q^{−2k}) ).

  The coefficient of `x` is `1` in `f` and `1 − q^{−2k}` in `f_k`. At degree two it becomes `1 − q⁻⁴`, so the present formula would change. The identity of K3 is real, but it gives no reason to prefer the cut slot. Nothing was changed.
- **The full slot depends on the crossing only.** `E(x) = (1 + x p) E(x p²)` with `E(0) = 1` has one solution (*Lean*, `slot_unique`), and the degree does not appear. The cut slot obeys a shift equation in which the degree does appear (`slotCut_shift`).
- **The Verma slot** agrees at degree two and changes with the degree. It rests on grading by `K_{2ρ}`.

| requirement | full slot | cut slot | Verma slot |
|---|---|---|---|
| gives the present formula at degree two | yes | **no** | yes |
| same function for every degree | yes | no | **no** |

So the full slot is forced by these two requirements together. The second is a premise. No requirement was found that derives it from the universe.

## 4. Averaged letters on a product

- The pages define the average as `σ − h/2`, the mean of `σ` and `σ⁻¹`, for a crossing with two eigenvalues. The crossing of `W ⊠ F` has more than two, so that form does not apply to it. **The definitions do not decide.**
- *Average the whole crossing:* `(c u + c⁻¹u⁻¹)/2`, where `c` is the colour scalar and `u` the crossing of `F`.
- *Average each factor:* `(c + c⁻¹)/2 · (u + u⁻¹)/2`, a multiple of the average on `F`. This gives the present cost when `c + c⁻¹` is a unit.
- One requirement separates them: **a strand held in a sector where it acts by scalars must not change the cost.** Braid words satisfy it. Averaging each factor satisfies it, and averaging the whole crossing does not (on the singlet `c = −q⁻⁴`; the two letters are proportional only if `q⁸ = 1`).

## 5. The general cost (proposed text, not on a page)

> **Data.** A universe built from strands `Y_a` of degree `k_a` and crossing parameter `q_a`, and lines. A *piece* is a word `w` on `n` copies of a product `X` of strands and lines, with each strand type of `X` marked *coloured* or *held*, and a central idempotent `e` of the held part, the *sector*.
>
> **Colours.** A tuple `j = (j_a)` over the coloured types. Each coloured `Y_a` is replaced by `S^{j_a} Y_a`. Lines are never coloured.
>
> **Chart.** `x_j(w)` is the chart of section 1 on the sector `e`.
>
> **Weight.** `w_j = Π_a dim(S^{j_a} Y_a) / (dim Y_a)^{j_a}`.
>
> **Cost.** `M(w) = Σ_j w_j ( f(x_j(w)) − f(1) )`, with `f` the slot function of the crossing. The cost of a composite is the sum over its prime pieces.

**The Standard Model instance.**

| object | coloured | held | cost |
|---|---|---|---|
| lepton `V` | `V` | none | the present formula |
| quark `W ⊠ F`, three strands | `F` | `W`, on `Λ³W` | the present formula on `F`, for braid words |
| `V ⊠ W`, colour held on `Λ³W` | `V` | `W` | the present formula on `V`, for braid words |
| `V ⊠ W`, nothing held | `V` and `W` | none | `Σ_{i,j} w_i w'_j (f(x_i x'_j) − f(1))`, charts at degrees two and three |

In the last row `V` and `W` may have different `q`. Then it is not defined which `q` the slot uses.

## 6. Forced, proved, still a choice

| item | status |
|---|---|
| chart of an object on a named sector | no choice; formula and invariance in Lean |
| a line costs nothing and is not summed over | proved, Lean |
| colours are one-row | proved from (A), (B) and degree two; (A) is a premise |
| slot is the full one | forced by degree two and "same function for every degree"; the second is a premise |
| **choice 1:** which strands are coloured and which held, and on which sector | fixed for hadrons by the definition; open for `V ⊠ W` |
| **choice 2:** weight parameter `z = 1/dim Y` | fixed by "first colour has weight one" |
| **choice 3:** averaged letters | open; factor by factor if held strands must not change the cost |
| **choice 4:** slot parameter `q` when coloured strands have different `q` | open, new |
| **choice 5:** sign of the slot cost (N18) | unchanged |
| **choice 6:** sum over prime pieces (N18) | unchanged; no many-body coupler appears |
| **choice 7:** colours of a product are pairs of colours of its factors | the symmetric powers of `V ⊠ W` itself would be a different family (`S^n(V ⊠ W)` contains every `S_λV ⊠ S_λW`) |

## 7. Questions for the owner

1. **Independence.** Should the colours of two independent strands be independent, as in (A)? *Yes* makes the one-row tower the only rule at every degree. *No* leaves the sum over all simple objects possible from degree three on.
2. **Slot.** Should the slot function depend only on the crossing, and be the same for every degree? *Yes* gives the present function everywhere. *No* leaves the Verma route open at degree three.
3. **Held strands.** Must a strand that acts only by scalars leave the cost unchanged, for averaged letters too? *Yes* means the average is taken on `F` and the present numbers stand. *No* leaves the whole-crossing average open, which changes the cost of `p` and `n`.
4. **`V ⊠ W`.** Is colour held, or are both strands coloured? *Held* gives the present formula on `V`. *Both* needs a rule for which `q` the slot uses.

## 8. Literature

Searched today; only search summaries were read, so none is quoted as a proof.

- A colour rule with (A) is an **exponential functor**. U. Pennig, *Exponential functors, R-matrices and twists*, Algebr. Geom. Topol. 20 (2020), [arXiv:1804.05807](https://arxiv.org/abs/1804.05807), classifies the polynomial ones by involutive solutions of the Yang–Baxter equation, with Thoma parameters that are integers. The theorem of section 2 is the case where `Y` is counted once. The corpus has no entry for this paper.
- The condition on multiplicities is that of a non-negative **harmonic function on the Young graph**. Positive multiplicative ones are given by Thoma's theorem; see Borodin–Olshanski, *Harmonic functions on multiplicative graphs and interpolation polynomials*, [arXiv:math/9912124](https://arxiv.org/abs/math/9912124). Whole-number values and `c □ = 1` leave the one-row and one-column functions. The Lean proof is elementary and does not use that theorem.
- In the corpus: `CentreAveraging`, `CentreAveragingRing`, `CentreTraceChart` and `CentreChartVsTrace` have the centre average and its charts on matrix blocks. `variance` is the basis-free form of `chart_gap_lagrange`.

## 9. Open

- Existence of the centre average from the universe's own semisimplicity theorem (draft 22509), joined to `IsCentreAverage`.
- Column removal for every colour.
- Whether (A) and "same slot for every degree" follow from one axiom.
