# Each nucleon has at most three bonds, because a neutral bond uses at least two of its six ports (bean qou-6ldx)

Date 2026-12-27. The open item on `conj:three-strand-port-cap` was why the budget is `b = 3`, so the edge budget
in `PortCapBudget` (`SaturatedBudgetPlacement`). Until now, P1 (one strand pair per bond, three pairs per nucleon)
rested on the `K₄` saturation reading of ⁴He (`bond_uses_one_pair`), and W6 (six ports, b = 6) was a competing reading.

## Literature and corpus first
- Corpus: `prop:ckm-web-port-cap-and-mode-sum` item 1 says a density node has 6 ports, 3 out and 3 in, and is
  colour-neutral (out − in ≡ 0 mod 3). `BondPortNeutrality.lean` already proves that a single strand between two nodes
  is not neutral, and that the only neutral two-strand bond is one strand each way. The restatement audit
  (`2026-12-15-port-cap-restatement.md`) lists P1 as the premise that remains. `StrandPairCapHalfBudget.lean` and
  `PortBudgetClash.lean` frame b = 3 against b = 6.
- Literature: in a quark picture this is ordinary colour confinement of the exchanged object. A colour-singlet exchange
  between two baryons needs at least a quark–antiquark pair (a meson) or three quarks; one quark line cannot be
  exchanged alone. See standard texts on colour singlets (e.g. Close, *An Introduction to Quarks and Partons*, 1979,
  ch. 4); not held in the library. Nothing new is claimed about QCD. What is new is the counting inside the corpus's
  port model.

## Result
Lean `QOU/Nuclear/NeutralBondBudget.lean`: no sorry, axioms propext, Classical.choice and Quot.sound only, over ℕ, no data.
- `two_le_of_neutral`: an occupied bond that is neutral on its own carries at least two strands. One strand gives
  out − in = ±1, which is not ≡ 0 mod 3.
- `card_occupied_le_three`: with 3 + 3 ports, at most three bonds are occupied. This is b ≤ 3 with no ⁴He input.
- `ports_eq_two_of_card_three`: a nucleon with three occupied bonds uses all six ports and has exactly two strands on
  each bond, which by `bond_two_strands_are_a_pair` is one each way. So both P1 (one pair per bond) and P2
  (saturation) follow at the maximum.

A placement that is a weighted mixture of such configurations has total occupancy ≤ 3 by averaging. That is the
`BudgetedStrandPlacement` bound with b = 3 (`sum_occupancy_le_budget`).

## What this settles and what it does not
- **Settled:** if the edge (two-body) term is read as an isolated two-node web, so that each bond must be neutral on
  its own, then the budget is 3 and W6's 6 cannot apply to edges. W6 needs single-strand bonds, which are neutral only
  inside an oriented cycle, that is in a face. So the two readings are not rivals for the same term: 3 is the edge
  budget, and single strands belong to the face term.
- **Not settled:**
  - Saturation (P2) at degree d > 3, meaning why the ground state uses all six ports. The bound holds for any placement;
    equality needs a reason why ports are not left free.
  - The split of the three pairs among d > 3 bonds.
  - Whether faces draw on the same six ports as edges. If they do, edges and faces together are bounded by 6 ports,
    which would cap the face term too. Not formalised.
  - The bond rule premise itself (each edge neutral on its own). It is a modelling reading of the edge term as the
    two-body word, and it is what the conjecture block should cite if this is adopted.
- **No numbers move.** Production already uses min(3, d). Nothing was run or rewired.

Changing the conjecture block (promoting P1 from "⁴He reading" to this derivation) is a content change and needs the
owner's decision.
