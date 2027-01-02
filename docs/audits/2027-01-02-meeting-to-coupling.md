# From the meeting of two charges to a coupling: what is missing

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value, no
value of q (owner ruling 2026-08-02). Follows PR #22803 (frozen), notes `charge-in-the-dirac-clock` and
`coupling-with-the-full-twisted-dirac`.

Owner, 2027-01-02: "keep pushing. lean prove all you can and merge when green and ready".

## 1. Rules, fixed before the derivation

- **M1. Dimension count first.** A fine-structure constant is α = E·r/(ħc), an energy times a distance
  over ħc. Name the book's ħ_q and c_q with their pages, and state which ratio of a distance to a duration
  the meeting time would need.
- **M2. Pages.** Say whether any page fixes that ratio, or turns a Reeb turn into a duration, or a meeting
  into an energy. If a page fixes all of it, state the resulting expression in q and k only, and do not
  evaluate it. If none does, name the smallest extra statement, and say whether it is the same missing
  statement as the local phase of the connection on L (the gauge argument of `sm-qed-exchange`) or a second
  one.
- **M3. Stokes for a charge, in Lean where it is algebra.** On a closed surface made of faces of
  tetrahedra, with phases from edge transports in an additive commutative group, state what the oriented
  sum of the face turns is, and what that forces for any rule that sets a face turn equal to a meeting
  exponent of the charge strands that pierce the face.
- **M4.** No comparison with a measured number.

## 2. Dimension count (M1)

The book's scales (`def:q-step`, `q-step-convention`): ħ_q = Δ₋ = 1 − q⁻¹, c_q = 1/Δ₊ = 1/(q − 1), and the
tick t_P = 1/Δ₋, so ħ_q·c_q = 1/q. A coupling α = E·r/(ħc) needs three things from the meeting of two
charges:
1. an energy E (or a phase per duration);
2. a distance r between the two charges;
3. the conversion between the two, a ratio of distance to duration, which c_q would supply only once a
   Reeb turn has been given a duration.

## 3. What the pages give (M2)

- The meeting time of two line charges is q^{2kxy}, a power of q on the Reeb clock
  (`charge-in-the-dirac-clock` §2, T2).
- **No page gives a Reeb turn a duration.** `def:reeb-thermal-circle` says the clock carries no
  temperature, and its thermal circle is a second circle acting on the aether by torus weights, not on L
  (`charge-in-the-dirac-clock` §6, T4). c_q and t_P are defined from the q-steps. I found no page that identifies
  one Reeb turn with one tick. Searched: `q-step`, `q-step-convention`, `def:reeb-thermal-circle`,
  `def:super-time`, `def:categorical-time`. Not searched: every page that uses c_q.
- **No page gives the meeting a distance.** The meeting is the double braiding of two objects, with no
  position in it. The book puts positions in only with the local choice of the phase (`sm-qed-exchange`).
- So no page fixes the ratio, and no expression in q and k alone follows. None is written down, so as not
  to present a guess as a result.

**The smallest extra statement, and whether it is the same gap.** Two statements are missing, and they are
different:
- **(S-time) A kinematic statement:** one Reeb turn of a meeting lasts one tick t_P, and the meeting phase
  per turn is read after a Wick rotation (a choice, `prop:categorical-wick-rotation`).
- **(S-space) The gauge statement of `sm-qed-exchange`:** the phase is chosen independently at every point,
  a connection on L, whose curvature term has a free coefficient.

(S-time) alone gives a phase per tick with no distance, so no force. (S-space) alone gives a connection,
but the meeting scalar does not fix its curvature coefficient (`charge-in-the-dirac-clock` §5, F3: a tie
gives a Chern–Simons-type level and linking phases, no 1/r). A coupling of Coulomb type needs both, plus
a rule that the curvature coefficient is set by the meeting. None of the three is on a page. So the
answer to M2 is: **a second missing statement, not the same one**, and the two together are still not
enough.

## 4. Stokes for charge strands (M3)

Lean: `QOU/BraidsAndKnots/ChargeStrandStokes.lean` (lean-direct, `-DautoImplicit=false`, exit 0, no
`sorry`).
- `closed_surface_turns`: the six faces 123, 023, 013, 124, 024, 014, the boundary of the two tetrahedra
  [0123] ∪ [0124] glued on [012] (and of the three tetrahedra after the 2-3 move), have oriented turn sum 0,
  for edge transports in any additive commutative group.
- `tie_forces_balance`: if a rule sets every face turn equal to κ times the net number of charge strands
  piercing the face, over a commutative ring with κ a unit, then the oriented piercing numbers of the closed surface sum
  to 0. Strands must leave as often as they enter. A charge enclosed with no strand leaving cannot be seen
  by such a rule.
- **Reading.** A connection built from edge transports cannot put net flux through a closed surface. This
  holds for real-valued transports, where the sum is 0 in the ring. For U(1) phases on a circle the sum is 0
  only up to whole turns, so a closed surface can carry a whole number of turns (Dirac's monopole): for U(1),
  "no net flux except whole turns" (checker). So
  the tie "face turn = meeting with what it encloses" can only count strands passing through, in and out.
  That is the Chern–Simons flux attachment of `charge-in-the-dirac-clock` §5, not a Gauss law for an
  enclosed charge. An enclosed charge with a Coulomb field would need a curvature term with its own
  coefficient, the missing (S-space) statement above.
