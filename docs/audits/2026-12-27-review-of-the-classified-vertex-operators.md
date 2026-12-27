# Review of the classified vertex operators

2026-12-27. Reviewed: the 19 Standard Model vertex types of the catalogue
(`2026-12-12-forces-and-vertex-operators-catalogue.md`, `2026-12-13-forces-and-vertex-catalogue-completion.md`),
the paper's force table (`forces-as-double-braid-channels`), and the operators added since. No measured value is used.

Status words: **Lean** = proved there; **exact** = exact computer algebra at the stated q;
**by hand** = short argument here; **chosen** = put in; **reading** = a physical name, not derived.

## Verdict

1. **No.** Not every operator acts on every strand. The gluon pair, W, Z, H and the weak vertex act on two strands only.
2. **No classified operator re-minimises the action.** Each is a word multiplied in, or only a list of words.
3. **The rule for the minimum exists: the q-ILP.** Fewest crossings among the confined braids. It has not been applied to any
   vertex operator. Without the confinement condition the action has no minimum, for every q > 1 (section 3).
4. **No operator changes strangeness.** Generation is a label outside the braid.
5. No row is derived as physics. The algebra is proved; the match of a word to a boson is chosen.
6. Four passages in the paper need a correction (section 5).

## 1. The operators

Strands are of a three-strand particle. Computed on three copies of the two-state space at q = 3/2 and q = 11/10, exact:
an operator acts on a strand when it fails to commute with some matrix on that strand. "Minimised" means that the
definition includes a new minimum of the action after the insertion.

| Operator | Word | Strands acted on | Minimised? | Status |
|---|---|---|---|---|
| Photon, ffγ | 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ | all 3 (generic φ) | no | class of the word: Lean; as the force: reading |
| Chiral vertex | σ₀σ₁⁻¹ | all 3 | no | Lean word; reading |
| Gluon pair, qqg | σ₀² | 2 | no | chosen; no quark–quark–gluon word |
| W | σ₀⁴ | 2 | no | chosen |
| Z | σ₀⁶ | 2 | no | chosen |
| Higgs | σ₀⁸ | 2 | no | chosen |
| Weak vertex | σ₀⁻¹Π_L + σ₀Π_R | 2 | no | Lean algebra; chosen form |
| Charged current, ff′W | three separate words and integer charges | not an operator | no | a list; no map joins the words |
| Exchange term of `ChargedCurrentW` | h·E⊗F | 2, one raised and one lowered | no | Lean algebra; reading |
| Neutral current, ffZ | σ₀⁶ with a word and its mirror | not an operator | no | a list; the "charge conservation" is x + (−x) = 0 |
| Yukawa, ffH | Π_L(σ₀)σ₁⁸Π_R(σ₀) | all 3 | no | Lean algebra; chosen by owner ruling 12-13; any even power works, so it is not special to the Higgs |
| Covariant variant | σ₁σ₀²σ₁ − 1 | all 3 | no | Lean algebra |
| HWW, HZZ, HHWW, HHZZ | chains such as σ₀⁴σ₁⁸ | all 3 | no | reading; ρ = 1 is shown at q = 1 only |
| HHH, HHHH | chains of σ⁸ | grows with the chain | no | reading |
| WWγ, WWZ, four quartics | brackets | support of the words used | no | Lean; all are multiples of one number; WWZ is zero when both W and Z are powers of the same crossing |
| ggg, gggg | bracket on colour | needs more than 3 strands for eight gluons | no | Lean tensor; no word on 3 strands |
| Beta-decay carrier | (σ₀σ₁)⁵ | all 3 | no | chosen; see section 5 |
| Gravity | none | none | none | `def:graviton` is a conjecture |

An operator acts on all three strands only when its word uses both crossings. So "acts on every strand" must be shown
from the word each time. Every operator computed commutes with the isospin quantum group and keeps total charge.

## 2. What the paper has for the minimum

- `prop:positive-word-degree` (proved): on positive three-strand words the dequantised action is the crossing count.
- `conj:least-action-principle` (conjecture): least action on a positive feasible set.
- **The q-ILP** (`collision-lagrangian-height`, `def:confinement-ilp`, `prop:q-ilp-crystal-limit`): least crossings subject to
  every character on a live block being nonnegative. It is applied to photon-pair words, bonds and shell filling. The solver
  `computations/universal-ilp.py` breaks ties by least |trace|.
- **Folding words** (`docs/coordination/folding-words.md`): each fold adds one q-tetrahedron, which is one crossing, and the
  crossing directions alternate. Moving the fold to another slot rests on the unproved class `FoldSlotShift`.
- `atomic-braid`: electrons are inserted one at a time where the action is least; only the position varies.
- `prop:high-energy-impact-folding-rebound`: a folding cost on tetrahedra. It lives on electrical networks and is not
  linked to braid insertion.

## 3. What "insert, then minimise" can mean

**Braid moves alone change nothing** (by hand). They do not change the group element, so they do not change its action.
Tetrahedral recoupling moves are changes of basis and also keep the value. A rearrangement must therefore change the
*place* or the *path* of the insertion.

**Counting crossings alone does not choose a place.** Inserting a positive word into a positive word costs its length at
every cut, by `prop:positive-word-degree`.

**With the action itself and only the place free, one place is best for every boson** (Lean, `insertion_order`). Put σ^(n+1) at two cuts of one
word. The two actions differ by a positive factor times the difference for a single crossing. So W, Z, H and the gluon
pair all prefer the same cut.

**Over all paths there is no minimum** (Lean, `conjugate_insertion`, with two coefficients by exact symbolic algebra).
Slide an insertion b through k crossings, a σ₁ᵏ b σ₁⁻ᵏ. The action is

  A + B + (−q²)ᵏ C + (−q⁻²)ᵏ D.

For a = b = σ₀⁻², C = D = (q² − 1)²(q⁴ + q² + 1)/(q² + 1)⁴, which is positive for every q > 1. For odd k the action tends
to −∞. The thread on shell closures found this numerically at q = 1.11; the formula reproduces its numbers.

**Confinement removes the runaway** (by hand). On three strands the trace is a positive combination of the characters on the two
live blocks, (3) and (2,1). A confined braid has both characters nonnegative, so its action is nonnegative. The number of
crossings is a natural number, so the q-ILP always has a solution when a confined braid exists.

**The q-ILP on each inserted operator** (finite search, exact rationals, q = 111/100 and 3/2). The operator is placed on
either pair, at every cut, conjugated by every braid of at most 4 crossings. At q = 111/100 crossings are true braid lengths;
the answers there are the same with no conjugation at all. At q = 3/2 only inverse pairs were cancelled.

| Inserted | Nucleon core (6 crossings): spliced, then q-ILP | Electron (3 crossings): spliced, then q-ILP |
|---|---|---|
| Gluon pair | 8, then 2 | 5, then 5 |
| W | 10, then 8 | 7, then 7 |
| Z | 12, then 10 | 9, then 9 |
| Higgs | 14, then 12 | 11, then 11 |
| Chiral vertex | 8; none confined at q = 1.11; 4 at q = 3/2 | 5, then 3 |

- **The gluon pair undoes the core only on the inverse side.** The table's search lets the pair sit on either pair of strands.
  On strands 2–3, where the core's crossings are inverse, σ² turns an inverse crossing into a forward one, and one such change
  unlinks the Borromean core: σ₀σ₁⁻¹σ₀·σ₁²·σ₁⁻¹σ₀σ₁⁻¹ = σ₀². On strands 1–2, where they are forward, σ₀² placed without
  conjugation gives 8 crossings at every cut and the core stays (exact, q = 111/100 and 6/5). The nucleon code
  (`build_nucleon_nf`) places it there. The q-ILP itself has no rule that keeps the pair on that side.
- For W, Z and the Higgs two crossings cancel.
- One chiral vertex in the core is never confined near q = 1 for a fixed braid (by hand): at q = 1 the character is that of
  the permutation, a 3-cycle, which is −1. This agrees with the known rule that V^k is confined near q = 1 only for 3 | k.
- Three braids tie for W, Z, H and the gluon pair in the core, with the same action.

**Crossings and action are not the same objective.** They agree in leading degree on positive braids
(`prop:positive-word-degree`). For W in the core at q = 1.11 the q-ILP braid has action 1.3070 and another confined braid in
the search has 1.287.

**Folding.** The core (σ₀σ₁⁻¹)³ is a folding word. σ₀², σ₀⁴, σ₀⁶, σ₀⁸ and the electron word are not, because two crossings in a
row have the same direction. Rearranging does not help: an alternating chain has exponent sum 0 or ±1, braid moves keep the
exponent sum, and the core with a boson has exponent sum 2, 4, 6 or 8. So inserting these bosons is not a chain of folds.

**Open.** (a) Put each vertex operator's definition through the q-ILP. (b) Say how the bosons are folded, or that they are not.
(c) Prove or refute that the q-ILP braid has least action in a stated class.

## 4. Strangeness and quark–antiquark pairs

**Strangeness.** In the paper s and d carry the same word and differ in the generation label; so do π⁺ and K⁺
(`kaon_pion_same_word`). An operator on strands commutes with every operator on a separate label (Lean, `label_commute`).
So no word in section 1 turns s into u or d. Only the separate generation mixing matrix does, and that is conditional.
The ff′W table lists one quark generation, so u–s is absent.

**Pairs.** These act on a quark–antiquark pair: photon creation and annihilation (cup and cap, e = q − σ), the singlet
and octet colour channels, two photons to a pair, and W on a pair u, anti-d (the last needs the cup).

**Pion and kaon.** Any operator a + b·(cup after cap) on the pair is the one scalar a on the whole flavour octet
(Lean, `pair_operator_on_kernel`). Both mesons lie there. None of these operators separates them; a splitting must come
from something that reads the generation label.

## 5. Passages corrected with this note

1. **`forces-as-double-braid-channels-table-data`, weak row.** It pairs the word σ₀⁴ with the coupling h = q − q⁻¹. That is
   the exchange amplitude of one crossing. For σ₀⁴ it is h(q² + q⁻²), about 2h near q = 1.
2. **`beta-decay-transfer-matrix`.** It says that inserting T(3,5) produces Δ_β = ½(q − q⁻¹)·1. The proof subtracts
   crossing weights and never uses T(3,5), whose action on the two-dimensional block is not a scalar.
   `2026-12-24-beta-decay-missing-postulate.md` already notes that nothing links the two.
3. **`quark-antiquark-production-reduction`.** It says σ₀σ₁ and σ₁σ₀ arise "exclusively from cross-color products". That
   holds only at φ₀₁ = 0, the photon without its chiral vertex, since σ₀σ₁⁻¹ = σ₀σ₁ − hσ₀.
4. **`least-action-families`.** It says "no general proof is recorded" for the crossing-count fact, which
   `prop:positive-word-degree` proves. Also, `2026-12-27-principles-from-categorical-action.md` calls the least-action
   principle proved; the block is a conjecture.

One more fact, not an error: two weak vertices on one crossing compose to the scalar q⁻² (Lean, `weakVertex_sq`), so the
weak vertex does not satisfy the crossing relation.

## 6. Checks and limits

- New Lean: `QOU/StandardModel/VertexInsertion.lean`, and `label_commute` and `pair_operator_on_kernel` in
  `QOU/EightfoldWay/MesonOctetTracelessSplit.lean`. No `sorry`, standard axioms only.
- Compiled again today without `sorry`: the photon class, weak vertex projector, `ChargedCurrentW`, ff′W, ffZ, Yukawa, HWW and
  Higgs self-coupling words, gauge brackets and values, vertex-graph completeness, meson files.
- Not compiled: `VertexGraphHigherActions`. A file it depends on, `Nuclear/WeightSpaceMarkov`, failed in this container on an
  unknown name (`nonZeroDivisors`). I did not find out whether that is the file or the restored cache.
- The q-ILP search was exploratory and not preregistered, and its script is not in the repository. It proves nothing beyond the
  words searched.
- The strand table is exact at two values of q, on the two-state space. The brackets were read, not recomputed.
- C and D in section 3 are symbolic computer algebra, not Lean.

## 7. Literature

- Peskin and Schroeder, Appendix A: the 19 vertex types (from memory, as in the catalogue).
- Kauffman and Lins, *Temperley–Lieb Recoupling Theory*: tetrahedral moves as changes of basis (from memory).
- One web search for braid-insertion minimisation with a Markov trace found no such rule. The nearest hit minimises simple
  walks, not a trace: *Braid representatives minimizing the number of simple walks*, https://arxiv.org/abs/2109.11483
  (title only, not read).
