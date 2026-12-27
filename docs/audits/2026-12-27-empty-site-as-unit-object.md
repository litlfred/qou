# An empty site from the paper's own objects (2026-12-27)

**Beans:** `qou-v0gn`, `qou-cojh` (both stay open). **Issue:** #20350. **Scope:** Lean and this note. Nothing is wired or adopted; no number,
scorecard row, paper text or postulate changes. No measured value is used. Follows `2026-12-27-bond-moves-proton.md`.

**Lean:** `MathlibExt/CategoryTheory/EmptySite.lean`, for any braided category. No `sorry`; axioms at most `propext`, `Classical.choice`,
`Quot.sound`.

Status words: **Lean** = proved there; **by hand** = short argument here; **reading** = a physical name, not derived.

## Verdict

1. **A definition exists.** An empty site is the unit object 1 of the category (reading). The definition of a quantum universe already contains it.
2. **The hop is then fixed.** There is one map that carries a nucleon to an empty site, up to a number.
3. **But it costs and gains no energy.** The energy operator from the frame coaction does not see it, and the bond e is zero there.
4. **So the definition does not give position in space.** The category cannot tell which site is empty. Which sites touch, and the strength
   of the hop, must come from elsewhere.

## 1. What follows from the definition

Write V for the nucleon doublet. A nucleon left of an empty site is V (x) 1, right of it 1 (x) V.

| Statement | Lean |
|---|---|
| Crossing an empty site over or under is the same map | `hop_over_eq_under` |
| Making a pair at the empty site and removing it with the nucleon is again the same map (the snake identity) | `hop_eq_snake` |
| Every map from V (x) 1 to 1 (x) V is a multiple of this one, if V has only scalar endomorphisms | `hop_unique` |
| A family of operators natural in the object has the same value before and after the hop | `natural_hop` |
| A bond made of a cap and a cup is zero on V and an empty site, since there is no map from V to 1 | `through_unit_eq_zero` |

So three ways to move a nucleon to an empty site agree: braiding, pair creation, and the unit law. The canonical map has coefficient +1, whatever the
parity of the nucleon. That does not fix the sign or size of its coefficient in an energy.

**This answers the question left open in `2026-12-27-bond-moves-proton.md`.** That note asked whether e = q - sigma, read on a nucleon and an empty site,
gives a hop. It does not. As an operator e is the singlet projector times [2], and a nucleon with an empty site has isospin 1/2, so there is no singlet and e is zero.
The formula q - sigma would give a hop only if the braiding were used beyond pairs of nucleons, and there the answer changes with the framing factor in sigma (by hand).

## 2. Why it does not give space

* **The unit cannot be seen.** V (x) 1, 1 (x) V and V are the same object up to a unique canonical map (coherence, cited). So all arrangements of A nucleons
  in the same order among any number of empty sites are one object. A position is then a label that we add.
* **An isospin-0 nucleus looks empty.** An object with isospin 0 and one state is a copy of 1. For the category alone, an alpha particle in its isospin-0 state and an empty
  site are the same (by hand). A label that counts nucleons has to be added as data. The paper has baryon number B in the charge T3 + B/2, as a label.
* **With sites as a bare set, all are linked alike.** A kernel on sites that no relabelling changes has one value on the diagonal and one off it (`perm_invariant`).
  This is the pattern already found for isospin, a sum over all pairs. Touching sites need extra data.
* **The tensor order gives neighbours, but only on a line** (by hand). A line of slots is not the lattice N47.
* **The crossing clock does not help.** An empty slot adds no letter to a braid word, so a hop past it takes no tick (by hand).

## 3. Other candidates in the paper

| Candidate | Why not |
|---|---|
| The unknot (ruled to be the vacuum) | A closed loop is a number, a map from 1 to 1. It multiplies every arrangement by the same factor for each empty site (by hand) |
| The unit element of the aether, one aether factor per site | The operator natural in each factor commutes with the projections on its parts, so it has no element from "nucleon here" to "nucleon there" (`T_no_hop`, on main). And the factor carries isospin, so rotating isospin would move the particle |
| The local units 1_a of the causal vacuum presheaf | a is a prefix of the braid word, so it is a place in the order of events, not in space |

## 4. What is still missing, now smaller

Given N47 (sites and which of them touch) and "empty = 1", the operator for one nucleon is fixed up to two numbers that isospin cannot see:

(H psi)(x) = d n(x) psi(x) - t sum over empty touching y of psi(y), with n(x) the number of empty touching sites.

This assumes that only touching sites are linked and that all contacts are alike. The numbers t and d are not given by the frame coaction (it gives 0 for both) or by the bond (0 for both).
**One statement is missing: an energy that acts between a nucleon and an empty site.** The space itself comes from the choice N47, not from the postulates.

## Literature

* The braiding with the unit is the unit law: Joyal and Street, *Braided tensor categories* (from memory); in Mathlib, `braiding_tensorUnit_right`.
* D. Poilblanc, M. Troyer, E. Ardonne, P. Bonderson, arXiv 1112.5950 (first two pages read). They model moving particles of a braided category on a chain with empty sites labelled by
  the vacuum object 1, as here. The nearest-neighbour hop is a separate term with its own strength t.
* Diagrams with empty points form the dilute Temperley-Lieb algebra: J. Belletete, Y. Saint-Aubin, arXiv 1310.4791 (abstract read).
  I did not check whether integrability of such a model would fix t and d. That would be a further statement in any case.
