# Can nucleons exchange as at q = 1 while q acts inside them? (2027-01-02)

Bean qou-6ldx. Continues [no bond rule ignores the nucleons in between](2027-01-02-no-spectator-free-bond.md), whose fourth way out this note follows. Research only: no page, definition or number changes. No measured value is used.

Status words: **Lean** = proved in `QOU/Nuclear/WholeNucleonExchange.lean`; **by hand** = a short argument here; **exact** = exact arithmetic on examples; **paper** = on the page named; **assumption** = not derived.

`s` is the strength of the bond of two neutrons divided by that of the deuteron. `q` is real and positive.

## Answer

1. **Not with the paper's present choices.** Colour drops out of the exchange of two nucleons, because a nucleon is a colour singlet. Isospin does not: the named choice N71 gives it the same `q` as colour. Two whole nucleons then exchange their isospin with that `q` (by hand, section 1).
2. **No other exchange helps.** If the labels keep their symmetry at `q > 0`, an exchange of two nucleons that squares to one, satisfies the braid relation and is not just `±1` exists only at `q = 1` (Lean for one doublet; the step to spin and isospin together by hand, section 2).
3. **If isospin and spin are put at `q = 1`, and only colour keeps `q`, the exchange is as wanted, but then `s = 1` exactly.** This holds for every bond made by moving strands that is not zero on these pairs, whatever colour does (Lean for the renaming and for the two states without colour; put together by hand, section 3). For such bonds `s < 1` is excluded.
4. **So the last way needs a new assumption,** and there are two forms of it (section 4). In both, `s` comes from something other than the exchange of whole nucleons. One of them gives up a rule that a page of the paper already assumes.

Points 2 and 3 together: what makes the exchange simple also makes the two bonds equal, for every bond made by moving strands.

## 1. What the axioms and the named choices say

| Label of a quark | Its `q` | Source | In the exchange of two whole nucleons |
|---|---|---|---|
| Colour `W` | the one `q` | axiom S0 (paper) | drops out |
| Isospin `F` | the same `q` | named choice N71 (paper) | stays, with the crossing of a single doublet, up to a number. A second route to this `q`, without N71, is [the bond from colour](../../folio/meqou-annexes/appendix-standard-model/sm-bond-from-colour.md): it assumes one rule of exchange for all quarks, wherever they are |
| Spin | not in the axioms | the [note on spin in the q-ILP](https://github.com/litlfred/qou/blob/claude/spin-in-the-q-ilp-2027-01-02/docs/audits/2027-01-02-spin-in-the-q-ilp.md) finds, under four premises, the same `q` with the inverse crossing | stays, as for isospin |

**Why colour drops out** (by hand). Crossing the volume form of three colours with a further colour strand gives the factor `r³q`, where `r` is the scale of the crossing, and the paper proves `r³q = 1` for a braiding of the form `r c_q` with a volume form ([volume form and roots of q](../../folio/meqou-foundations/quantum-observable-universes/volume-form-root-of-q.md)).

**Why isospin stays** (by hand, where `[2]` and `[3]` are not zero). The crossing of three strands with three strands is fixed by the crossing of single strands, and it is compatible with every map that respects the symmetry. Every isospin doublet in three strands is a combination of products of one strand and a pair of isospin zero. A pair crosses an isospin strand by a number, the same for each way of pairing, so the
combination crosses as a single strand does, up to a number. The same holds for spin, and so for the nucleon, where the two are combined.

**The two together.** With spin as the inverse of isospin, the exchange `T = στ⁻¹` of the earlier notes has, up to one common number, the values `−q²` on the deuteron kind, `−q⁻²` on two neutrons of spin zero, and `1` on the other two kinds. If isospin crosses in the direction of N71, this is the inverse crossing. The positive crossing has the first two values
interchanged. Which of the two enters a bond is a choice, and it decides which pair is stronger. The square of either is a number only if `q⁴ = 1`.

The paper's table of named choices agrees with this (N26): the quark commutator acts trivially on the colour singlet, and nucleon binding acts on `F` by N71.

Axiom S1 supplies the two values of the isospin weight, but no axiom gives `F` a crossing or a spin label. So an isospin at `q = 1` contradicts no axiom that I found (by hand; the clauses of S0 on sectors were not checked in detail). It contradicts N71, and it contradicts the rule of the page on the bond from colour. That page says so itself: isospin that adds up
over two nucleons commutes with all colour moves for every `q`, and it is excluded only by the assumption that quarks are exchanged in the same way whether or not they are in the same place.

## 2. No exchange at `q` behaves as at `q = 1`

Let each nucleon carry a doublet of `U_q(sl₂)`, for example the spins of neutrons. An operator on two doublets that keeps the symmetry is `P = a + b u`, where `u` is the cup followed by the cap: `u² = δu` with `δ = q + q⁻¹`, and `u₁u₂u₁ = u₁`.

**Statement** (Lean, `exchange_loop_sq`, `exchange_q`). *Over a domain, suppose `P² = 1` and `P₁P₂P₁ = P₂P₁P₂`, that `1` and `u₁` are linearly independent, and that no nonzero scalar kills `u₁ − u₂`. Then `b = 0`, or `δ² = 4`, that is `q² = 1`.*

**Why.** The two sides of the braid relation differ by `b(a² + abδ + b²)(u₁ − u₂)`. From `P² = 1` comes `a² = 1` and `bδ = −2a`. Put together, `b² = 1`, and so `δ² = 4`.

If `b = 0`, the exchange is `1` or `−1`.

**Spin and isospin together** (by hand, for real `q > 0`). With a cup `u` for spin and `v` for isospin, a symmetric operator is `a + bu + cv + d uv`. On neutrons alone the terms with `v` vanish and it is `a + bu`, so `b = 0` unless `q = 1`. On nucleons that all have spin up it is `a + cv`, so `c = 0`. What is left is `a + d uv`. The product `uv` satisfies the same relations
with loop value `δ²`, so `d = 0` or `δ⁴ = 4`. The second is impossible, because `δ² ≥ 4`.

So whole nucleons can exchange as at `q = 1` only if their doublets are doublets of the ordinary group.

**Near relative in the paper.** [Isospin from colour](../../folio/meqou-annexes/appendix-standard-model/sm-isospin-from-colour.md), item 5: bonds of neighbours at `q` and at `1` have a common change of basis only if `[2]² = 4`. Its item 3 says that for one pair alone the `q` is a change of basis and one strength.

**What is known.** For every `q > 0` there is an exchange that squares to one: Drinfeld's unitarised R-matrix. It satisfies the relations of the cactus group and, for `q ≠ 1`, not the braid relation (Kamnitzer and Tingley, arXiv:0707.2248; Henriques and Kamnitzer, arXiv:math/0406478). It is the second rule in the table of the previous note, and there it fails because the nucleon in between matters.

## 3. With spin and isospin at `q = 1`, `s = 1`

Now let spin and isospin be ordinary, and let colour keep its `q`.

**Statement** (Lean, `value_relabel`, `deuteron_swap`). *Take any rule that is a sum of terms, each of which permutes the strands and acts in any way on their colours. Then it has the same value on a state and on the state with the label of every strand renamed. Renaming spin as isospin turns the deuteron kind (spin one, isospin zero) into two neutrons or protons of spin
zero. So both have the same value.*

**What it covers.** The nucleon at `q = 1` is symmetric in spin and isospin together (Lean, `nucleon_symmetric`), and renaming takes the nucleon of spin `s` and isospin `t` to the one of spin `t` and isospin `s` (Lean, `nucleon_swap`). That the pairs of states correspond with the same colour part and the same norm is by hand. The coefficients may depend on `q`. Products of such rules
are such rules, so repeated exchanges are included. So are excited nucleons in between, as long as their weights do not tell spin from isospin.

**Examples** (exact, without colour). Swap one strand: `−1/27` for the deuteron kind and `−1/27` for two neutrons. Swap two strands: `1/27` and `1/27`. Swap all three: `−1` and `−1`. The [note on one and the same q](2027-01-02-spin-isospin-at-one-q.md) already says that no exchange at `q = 1` can separate the two kinds. New here are colour at any `q`, any coefficients, and the Lean.

**It is a known symmetry.** The equality of the two bonds is part of Wigner's SU(4). In the paper, [the sum of two-nucleon strengths](../../folio/meqou-standard-model/nuclear-interactions/two-weight-pair-sum-casimir.md) has two free strengths `w₁₀` and `w₀₁` for these two kinds, and equal strengths give Wigner's form. The `s` of this note is `w₀₁/w₁₀`, and it is free there.
An approximate symmetry under exchange of spin and isospin, derived from many colours and visible after averaging over spin orientations, is discussed in arXiv:2010.09420 (abstract only).

**When `s` can differ from 1.** Spin and isospin must be told apart. If both cross with the same `q` and in the same direction, renaming is still a symmetry and `s = 1` (by hand). Now let colour have `q`, isospin `t` and spin `t⁻¹`. Renaming turns `t` into `t⁻¹`, and the nucleon at `t` into the nucleon at `t⁻¹`. So, for a rule whose coefficients and colour part do not change with `t`,

> `s(t) · s(t⁻¹) = 1`

(by hand, where the bonds are not zero). If they are not zero at `t = 1` either, `s(1) = 1`. The condition is needed: a word minus its mirror image has `s = −1` for every `t ≠ 1` and is zero at `t = 1`. The bond `1 − στ⁻¹` is an example of the relation, with `s = t⁻²` in the direction chosen there.

So for bonds made by moving strands, `s < 1` needs a `q` in the spin or the isospin of the nucleon. That is what section 2 forbids if the exchange is to be as at `q = 1`. **The relation does not fix `s`:** every `s = tⁿ` with an integer `n` satisfies it. And in the paper `t` is tied to the `q` of colour, so the relation compares two models and does not restrict one.

## 4. The four ways out, and what each costs

| Way | What it would cost | New assumption? | What it gives |
|---|---|---|---|
| **1. Bonds only between neighbours** | An order of the nucleons, and at most two bonds for each | Yes: the order. A nucleus has none in the paper's axioms | Helium-4 in spin 0 and isospin 0 gains no more than two deuterons, at the values tried and for costs at which two neutrons gain nothing |
| **2. Energies of an operator that is not symmetric** | The gain is no longer a mean value in a state, so the usual comparison of states by energy is lost | Yes: how the gain is read, and the side on which bonds pass | Five nucleons with two protons gain no more than helium-4, at the values tried. At the lowest costs four neutrons gain, and one proton with four neutrons gains more than tritium |
| **3. A three-nucleon force** | The bond of two nucleons depends on those in between | Yes, unless it can be derived: the passing rule. It keeps the axioms, N71 and real energies | With the mean rule, five nucleons gain more than helium-4 at the values tried. Other symmetric rules were not tested on five nucleons |
| **4a. Isospin and spin at `q = 1`** | N71 changes, and every result that uses `F` at `q` has to be checked again | Yes: replaces N71, and gives up the rule that quarks are exchanged in the same way everywhere | The exchange follows from colour neutrality. But `s = 1`: two neutrons gain exactly what a deuteron gains, and the range of costs, which needs `1/3 < s < 1`, is empty for the bond of the earlier notes. A term that sees spin alone would be needed as well |
| **4b. `q` inside, an exchange at `q = 1` outside** | The exchange of whole nucleons no longer comes from that of their strands. The doublets at `q` are identified with ordinary doublets by hand | Yes, two: that exchange, which also gives up the rule that quarks are exchanged in the same way everywhere; and the two-nucleon bond from which `s` is read, with its direction | With the bond `1 − στ⁻¹`, `s = q⁻²`. With `1 − σ⁻¹τ`, `s = q²`, and two neutrons are the stronger pair. In the first case there is a range of costs for `1 < q² < 3`, and it saturates in the cases computed |

**Costs that several ways share.** In ways 4a and 4b the exchange of two whole nucleons fails the positivity test of the q-ILP at `q = 1` ([note](2027-01-02-spin-isospin-bond.md), section 4). Ways 1 to 3, and 4b, also assume what the earlier notes assume: a spin label on each quark that crosses as the inverse of isospin, the form `1 − T` with its direction, that it lowers the energy, and
the cost `k`.

In 4b the range `1 < q² < 3` belongs to this reading only. An earlier note withdrew it for the case where the exchange itself is at `q`.

**What I would try next: way 3.** It keeps the axioms, N71, real energies and a bond between any two nucleons, and it does not separate the exchange of whole nucleons from that of their strands. It still needs a passing rule. The question is whether the paper's crossings fix that rule, and whether the sum saturates.

## Not claimed

An independent review found the results to hold and asked for thirteen corrections, which are made here. The corrected text was not reviewed again.

- That `s = 1` at `q = 1` is new. It is a form of Wigner's symmetry.
- That a term which sees spin alone is absent from the paper. The page `cottingham-charge-sq-and-jucys-murphy-hyperfine` has one inside a nucleon, and says that its second factor is not derived. Whether it gives `s < 1` between nucleons was not studied.
