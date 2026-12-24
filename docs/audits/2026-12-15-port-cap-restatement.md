# Port cap: a restatement that can be proved (2026-12-15)

Target: `conj:three-strand-port-cap`
(`folio/quantum-observable-universe/observations/three-strand-port-cap.md`, class `ThreeStrandPortCap` in
`QOU/Nuclear/ProductionBindingHypotheses.lean`). This is a proposal only. No content block, no
ACCURACY.md row and no production code is changed. Any change to the statement is the owner's call, on a
card. No measured value enters any argument here, and nothing was run against data.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/PortCapRestated.lean` (new). It is checked
with direct `lean` and exits 0. Its axioms are `propext`, `Classical.choice`, `Quot.sound`. It has no
`sorry`.

## Literature

- **Fixed-size sampling designs.** A random subset of fixed size `n` drawn from `d` units, with any
  probabilities, has first-order inclusion probabilities that sum to `n`. This is a textbook identity of
  survey sampling (Hájek, *Sampling from a Finite Population*, 1981, ch. 2; Tillé, *Sampling
  Algorithms*, 2006, §1.6). Candidate (a) below is this identity with `n = min(3, d)`. The inclusion
  probabilities are equal for every unit only under extra symmetry. Exchangeability is one such symmetry
  (Aldous, *Exchangeability and related topics*, 1985, §1).
- **Fréchet–Hoeffding bounds.** Take two events with probabilities `a` and `b`. Under any joint law, the
  probability that both happen lies between `max(0, a + b − 1)` and `min(a, b)`, and both ends are
  attained (Fréchet 1951; Hoeffding 1940; Nelsen, *An Introduction to Copulas*, 2nd ed. 2006, §2.5).
  Independence gives `a·b`, which lies inside the interval. Candidate (b) uses these bounds.
- **Greedy optimum on a uniform matroid.** Choosing at most three items to maximise a positive additive
  weight picks the three heaviest items. This is greedy on the uniform matroid `U(3, d)` (Schrijver,
  *Combinatorial Optimization*, 2003, ch. 40). Fractional b-matchings (ibid., ch. 30–31) give the
  network version that audit 2026-12-13 §2c already probed.
- **Corpus.** `ThreeStrandPortCapDerivation` (P1–P3, `sum_occupancy_eq`, `occupancy_eq_cap3Strand`,
  `joint_le_left/right`, `joint_of_independent`, `geomean_not_joint`). `QuantumPortPlacement` (pivotal
  weights, `pivotal_occ_strictAnti`). `S3HaarUniformThreePortPlacement` (Haar witness for P3). Audits
  2026-12-07 (T1–T4) and 2026-12-13 §2–2c (P3 fails for unequal isospin channel energies; the vacuum-ring
  trace gives no cap at 3).

None of these contradicts the restatements below. Candidates (a) and (b) are known results applied to
the strand placement. What is new here is the setting and the Lean.

## The problem in one paragraph

The conjecture makes two claims: every bond gets share `min(1, 3/d)`, and a simplex carries the
geometric mean of its vertices' shares. The per-bond claim needs P3, that no bond is preferred. P3 fails
in both settings the corpus cares about. When the bonds have different isospin channel energies, the
ground state prefers the stronger bonds. Under the pivotal Hecke weights, the shares fall strictly along
the bonds. The edge claim is not the occupancy of any joint placement: when the two ends' shares differ,
the geometric mean lies above the largest possible joint occupancy. Neither claim can be proved as
stated, because each is false in a setting the corpus uses.

## Candidates

### (a) Total share — recommended

**Statement.** Take a nucleon of degree `d` that places its strand pairs one per bond (P1) and places
`min(3, d)` of them (P2). For every such placement, with any nonnegative weights totalling 1, the
nucleon's bond shares sum to `min(3, d)`. Each share lies between 0 and 1. A nucleon with at most three
bonds gives every bond its full share 1.

**Proved** (`PortCapRestated.lean`):
- The total is `min(3, d)` for every saturated placement: `sum_occupancy_eq_min`, and for the premise
  class `total_share_eq`.
- Each share lies in `[0, 1]`: `occupancy_nonneg`, `occupancy_le_totalWeight`, `share_nonneg`,
  `share_le_one`. The total is at most 3: `total_share_le_three`.
- When `d ≤ 3`, every bond gets 1 without P3: `share_eq_one_of_le_three`. The shares are at most 1 and
  add up to `d`, so each one equals 1.
- P2 still holds when bond energies differ. If every bond binds with its own positive energy `c_i`, every
  ground state places `min(3, d)` pairs (`weightedGroundState_card`). Ground states exist
  (`exists_weightedGroundState`). Any weight carried on the ground states is therefore saturated, and it
  hands out total share `min(3, d)` (`weightedGroundPlacement_saturated`, `weightedGround_total_share`).
  This is the channel-weighted case, where P3 fails.
- The direction in which P3 fails: a ground state that uses a bond also uses every strictly stronger
  bond (`weightedGroundState_mem_of_lt`).
- (a) is a weakening of the old conjecture. The old conjecture implies it, because `d · min(1, 3/d) =
  min(3, d)` (`natCast_mul_cap3Strand`, `total_share_of_threeStrandPortCap`). The converse is false
  (`pointShare_not_uniform`). For `d ≥ 4`, the deterministic placement on three fixed bonds satisfies
  (a) but gives shares 1 and 0.
- The premise class `SaturatedStrandPlacement` is not vacuous: `pointShare_saturatedStrandPlacement` is
  a witness.

**Premise that remains.** P1, the `K₄` saturation reading of ⁴He that forces one strand pair per bond
(`bond_uses_one_pair`). The other premise is that every bond energy is positive. Bond-independent
energies are no longer needed, and neither is a weight that depends only on energy.

**For the production row (qualitative).** (a) fixes each nucleon's total budget, `min(3, d)`. It does
not say how the budget is split among the bonds. Production now splits it evenly. Under (a), an even
split is one choice among many, and it is justified only when the bonds are equivalent. A production
row that cites only (a) would need a separate rule for the split. One candidate is the ground state of
the channel energies, which puts the budget on the strongest bonds. The classical b-matching probe in
audit 2026-12-13 §2c is one such rule, and it is already preregistered. With an even split, the per-node
totals and the low-degree full weights are the same as now. The geometric-mean edge clause is not
covered by (a).

### (b) Edge rule replaced by a joint occupancy

**Statement.** A simplex `uv` carries a joint occupancy of the two ends' placements. That occupancy
always lies in the Fréchet interval `[max(0, c_u + c_v − 1), min(c_u, c_v)]`. Two choices inside the
interval are natural. (b1) The largest, `min(c_u, c_v)`: the two ends' placements are as aligned as
possible. (b2) The product, `c_u · c_v`: the two ends place independently.

**Proved:**
- The upper bound: `joint_le_min`, built on the existing `joint_le_left/right`.
- The lower bound: `joint_ge_frechet_lower`.
- The product lies in the interval for shares in `[0, 1]`: `mul_mem_frechet`. That it is the joint
  occupancy under independence was already proved (`joint_of_independent`).
- The order of the rules: `c_u c_v ≤ min(c_u, c_v) ≤ √(c_u c_v)` (`mul_le_min_le_geomean`). The
  geometric mean lies strictly above the interval when `c_u ≠ c_v`; that was already proved
  (`geomean_not_joint`).
- The upper bound is attained when both ends place deterministically (`pointJoint_eq_min`).

**Not proved:** that `min(c_u, c_v)` is attained for arbitrary marginal placements. The standard
comonotone coupling gives it, but that is not formalised here. Also not proved: which joint placement
the strand dynamics selects. (b1) or (b2) is therefore a modelling choice. It is not derived.

**For the production row (qualitative).** Both rules give the same or a lower edge weight than the
geometric mean, so binding can only go down. (b1) changes only the edges whose ends have different
degrees, and those are many in the FCC interior (audit 2026-12-07, T5). (b2) also lowers edges whose
two shares are equal and below 1: a share `c < 1` at both ends gives `c²` in place of `c`. (b2) is
therefore the larger change. (b) can be adopted on its own or on top of (a).

### (c) Per-bond share, restricted to states with equal occupancies

**Statement.** Take a saturated placement under P1 and P2. If every bond has the same occupancy, then
every bond has share `min(1, 3/d)`. The converse also holds. Permutation-invariant states are one case.

**Proved:** `occupancy_eq_cap3Strand_iff_equal`. Under P1 and P2 with total weight 1, all bonds have
share `min(1, 3/d)` exactly when all occupancies are equal. This weakens P3 from "invariant under every
permutation" to "equal marginals". A cyclic symmetry is enough, for example. The P3 version was already
proved (`occupancy_eq_cap3Strand`), with the Haar witness. The counterexamples were already proved too:
pivotal weights with `q > 1` give strictly decreasing shares (`pivotal_occ_strictAnti`), and unequal
channel energies favour the stronger bonds (`weightedGroundState_mem_of_lt`, new).

**Premise that remains.** Equal occupancies, a property of the state. It fails on every nucleus with
both `T = 0` and `T = 1` pairs (audit 2026-12-13 §2), and under the pivotal state whenever `q ≠ 1`. So
(c) is true but holds only in the symmetric case, and the production nuclei mostly lie outside it.

**For the production row (qualitative).** No change where (c) applies. Where it does not apply, (c)
says nothing, so the row would stay conditional on an equal-occupancy premise that is known to fail
there.

### (a′) Total share for any port budget, bound without saturation

Added after the handover (`PortCapBudget.lean`, checked with direct `lean`, no `sorry`, standard
axioms only). (a) fixes the budget at three pairs, which is premise P1; reading W6 gives six ports.
(a′) states the cap for a budget `b` and separates the bound from the equality.

**Statement.** Take a nucleon of degree `d` that places at most one strand pair per bond (P1) and at
most `b` pairs in all. For every such placement with nonnegative weights totalling 1, each bond share
lies in `[0, 1]` and the shares sum to at most `min(b, d)`. The sum equals `b` exactly when the
placement is saturated. Under saturation the sum is `min(b, d)`, and a nucleon with at most `b` bonds
gives every bond share 1.

**Proved:**
- The bound needs neither saturation nor symmetry: `sum_occupancy_le_budget`, `sum_occupancy_le_degree`.
- Saturation is equivalent to reaching the bound: `sum_occupancy_eq_budget_iff`. So P2 is the statement
  that the cap is reached, not an extra assumption needed for the cap.
- Premise classes `BudgetedStrandPlacement` (bound form: `budget_total_share_le`, `budget_share_mem`) and
  `SaturatedBudgetPlacement` (equality form: `budget_total_share_eq`, `budget_share_eq_one_of_le`).
- (a) is the case `b = 3`: `saturatedStrandPlacement_iff`.
- P1 (`b = 3`) and W6 (`b = 6`) give the same total exactly when `d ≤ 3`: `min_three_eq_min_six_iff`.

**What this does to the port-budget clash.** The clash between W6's six ports and P1's three pairs is
now the choice of one parameter `b`. Every other part of the cap holds for both. The choice is open
(bean qou-brng; the bond-share thread owns it).

## Recommendation

**Adopt (a) as the restated conjecture.** In fact (a) becomes a proposition once its premises are
granted. Why:
- (a) holds for every state the corpus considers: classical, channel-weighted and pivotal.
- It keeps every consequence that is used downstream: total share at most 3, full weight when `d ≤ 3`.
  P3 is no longer needed for either.
- Its only open premise is the `K₄` reading behind P1.

The per-bond split and the edge rule then become two open modelling choices, recorded separately:
- the split, for which a ground-state or b-matching rule is one candidate;
- the edge rule, for which (b1) `min` is the smallest change consistent with a joint placement.

(c) is worth keeping as a remark. It shows that `min(1, 3/d)` is exactly the equal-occupancy case.

## Not proved, and open

- Which split of the `min(3, d)` budget the strand dynamics produces. That split determines the per-bond
  shares.
- Attainment of `min(c_u, c_v)` for arbitrary marginals (comonotone coupling); not formalised.
- P1 itself: the `K₄` saturation reading of ⁴He.
- What any of these does to the production numbers. Nothing was run or compared.

`QuantumPortPlacement.lean` has no built olean in the restored cache, so the new file does not import it.
The pivotal results are cited by name only.
