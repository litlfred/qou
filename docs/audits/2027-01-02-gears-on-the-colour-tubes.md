# Gears on the colour tubes: does meshing pay for a nuclear bond?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. Carl, 2027-01-02: "make sure using the gears on tjh color tubes", and "all" for Garside normal form, the Gröbner–Shirshov test and gluons. Notes and Lean only: no page, number or named choice changes.

## 1. Plan (written before the work)

**The gear picture in the repository.** It is from today's notes (`nine-as-a-gear-with-carry`, `gears-the-line-and-the-charge-part-of-a-turn`, `two-charged-bodies-and-gears-that-line-up`):

- a strand of degree d is a gear with d teeth, so colour has three;
- one tick is the 1/d turn of d strands, and d ticks are the full turn;
- the ratio between two gears is the full turn of one around the other;
- the gears of two bodies have to line up.

**What a colour tube is in the paper.** Three strands of a nucleon meet in the determinant of colour (`Λ³W = 1`). The string tension is one order of the plaquette weight for each plaquette (`ColourStringTensionValuation`), and its size in physical units is an open premise. A page on colour tubes between nucleons (`inter-nucleon-channel-color-tube`) has free weights.

**Did the last runs use tubes?** No. In the notes on exclusion, energy per bond and moving nucleons a nucleon is one body with isospin and spin. Colour and tubes are left out.

**Readings, all tested, none chosen by the result.**

- *G-A, the full turn.* The energy of a piece is read from its full turn, compared with the turns of its nucleons alone. Labels: colour; isospin; spin in the same and in the inverse direction. Two versions: the whole piece turns, or each touching pair turns.
- *G-B, meshing.* Touching bodies turn in opposite directions. The direction is the type of the nucleon, proton or neutron. A contact is allowed only between opposite directions. Also without a label, as rolling bodies in space.
- *G-C, rearranged tubes.* The quarks stay where they are, and the tubes join them into singlets in the cheapest way.

**Questions for each.** (1) Is there an energy or a rule without a new choice? (2) Does it tell proton–neutron from two neutrons? (3) Does it stop growth at four?

**Then, on the same tubes.** Gröbner–Shirshov test: does it forbid or price a joined word? Gluons: what does the exchange of a gluon between two nucleons give? Garside normal form: does its length tell a joined word from two separate ones?

**What I expect.** G-A gives for isospin the numbers of the rotational term, because the full turn is given by the same Casimir. Colour gives nothing between singlets. G-B separates pn from nn and does not stop growth.

## 1a. Additions to section 1 (after the independent reading)

- *Turning tubes in the paper.* In `def:q-reeb-flow-on-color-coords` two strands turn in opposite directions, and in a 3-cycle all three turn the same way. This fits G-B: three tubes that all touch cannot all counter-turn. That page speaks of the tubes inside one particle and gives no energy between nucleons.
- *The word.* "Color tube" in the paper's own sense is the fibre of three points in `def:color-tube-fibers`. In this note a tube is the string that joins quarks.
- *Type as a sign* is already in use in `inter-nucleon-channel-color-tube`.
- *Status of the gear rules.* That the ratio is the full turn of one around the other is a rule of its note. For bare strands of coprime degree that turn is 1. Carl's card of 2027-01-02 reads the lining up as "Only the ticks line up", which puts no condition on a strength.

## 2. Answer

**The gears give rules, but no bond without a new choice.**

1. *Colour gears of two nucleons do not touch.* A nucleon is closed in colour, so the full turn of one nucleon around another is 1 in colour, in the scale in which the determinant of colour is trivial. Colour can act between nucleons only if they do not move as closed bodies: quarks change places, or both are for a while in octets.
2. *The isospin gear gives the numbers of the rotational term.* The full turn of a piece of A nucleons with isospin T, against its nucleons alone, is q to the power 2T(T+1) − 3A/2. That is twice the energy of R₀ near q = 1, measured from the separate nucleons in units of ħ_q: −3 for the deuteron, +1 for two neutrons, −3 for tritium, −6 for helium-4. So the full turn tells pn from nn, but it gives no new binding.
3. *If the whole piece turns, all its pairs count, as in R₀. If each touching pair turns, one gets R.* The picture does not decide. The full turn also counts pairs at any distance, so it does not say what a piece is.
4. *Meshing tells pn from nn without any strength,* if each nucleon has a definite type. If the turning direction is the type and touching tubes turn in opposite directions, a proton can touch only neutrons. A triangle jams. The best arrangement of helium-4 is then a square with four contacts. But in the deuteron with isospin 0 neither nucleon has a definite type.
5. *Meshing and rearranged tubes do not stop growth at four.* Rows (`row_meshes`) and square sheets (by hand) mesh at any length. The full turn gives a third or a fifth nucleon no gain, and helium-4 no more than two deuterons, as R₀ does.
6. *What is missing in every reading* is the step from a turn or a contact to an energy, with its sign and its size.

## 3. G-A: the full turn

| | isospin | isospin and spin, same direction | isospin and spin, inverse direction |
|---|---|---|---|
| deuteron (T = 0, S = 1) | −3 | −2 | −4 |
| two neutrons (1, 0) | +1 | −2 | +4 |
| tritium (½, ½) | −3 | −6 | 0 |
| helium-4 (0, 0) | −6 | −12 | 0 |
| one proton, three neutrons (1, 1) | −2 | −4 | 0 |

Entries are exponents of q for the full turn of the piece divided by those of its nucleons, where the full turn of a strand of spin j has the exponent 2j(j+1). Colour adds 0 in every row.

- *At other q* the exponent of the whole turn is still this number. At q = 1 it is the sum over all pairs (`turn_of_piece`, one component of the isospin at a time; the sum over three components is by hand). At other q it is no longer the sum of the exponents of the pair turns.
- *As an energy.* The full turn is the time operator T of the paper, so reading its exponent as an energy is natural. But the clock rate of a nucleus is not fixed by the axioms (`2026-12-29-nucleus-clock-momentum-criterion`), and both the sign and the size of the energy depend on it. With the sign of R₀ the first column is twice R₀. The one candidate rate on record (premise P there, not adopted) puts isospin 1 below isospin 0, the opposite order.
- *For touching pairs only,* near q = 1 the sum of the exponents is twice R. The turns of different pairs do not commute, so their product depends on the order. The full turn of the whole piece commutes with all of them and is one number for given T.
- *Lining up* in another meaning than on the card: the full turn of the piece against its nucleons is 1. With the inverse direction of spin this happens exactly when T = S. Examples are one nucleon, tritium, helium-3 and helium-4, and also one proton with three neutrons at T = S = 1 (exclusion in one space state would forbid that one). The deuteron and two neutrons do not line up. So this rule does not describe binding. It is recorded because the inverse direction is the one that quarks need.
- *The tick.* The third of a turn acts inside one nucleon. On the closed colour state it is one number, the same for every nucleon, so it cannot tell a joined piece from separate nucleons.

## 4. G-B: meshing

*Rule.* Every body turns in one of two directions, and two that touch turn in opposite ones. Lean: a closed chain of touching bodies is then even (`opposite_ring_even`), three that all touch cannot mesh (`three_jam`), equal types do not touch (`same_type_apart`), and a row of any length meshes (`row_meshes`).

Most contacts on the face-centred network, by number of protons, when every touching pair of the arrangement has unlike types:

| Nucleons | 1 p | 2 p | 3 p | 4 p |
|---|---|---|---|---|
| 2 | 1 | | | |
| 3 | 2 | 2 | | |
| 4 | 3 | 4 | 3 | |
| 5 | 4 | 5 | 5 | 4 |
| 6 | no piece | 6 | 7 | 6 |

- This is close to the contacts that R prefers: the deuteron 1, tritium 2, helium-4 as a square 4. But R lets like types touch at a cost, and meshing forbids it.
- It has the two faults of R. A proton holds four neutrons, and a fifth nucleon joins helium-4 with one contact more. One proton cannot hold five neutrons, because among the twelve neighbours of a place at most four do not touch each other.
- The type as a direction breaks the symmetry between proton and neutron states. The deuteron with isospin 0 has no definite type on either nucleon (`colour-tube-floor-overshoots-deuteron`), so the rule cannot be applied to it as it stands. To use it anyway is a choice.
- *Without a label, in space.* Equal balls with fixed centres that roll on each other need only that the sum of their two turning vectors lies along the line of contact. Then a triangle does not jam (3 free motions, against 4 for a pair and 5 for a row of three or a square). A tetrahedron does, and so does a place with all twelve neighbours. In this reading a row, a triangle and a square can turn, and a closed tetrahedron stands still. This says nothing about energy and does not see the type.

## 5. G-C: rearranged tubes

Let the quarks stay where they are, and let the tubes join them in threes in the cheapest way. The ways for two nucleons apart are among the ways for six quarks, so the cheapest way costs at most as much. This is only the fact that a minimum over more ways is not larger (`rearranged_le`). Here only joins in threes are allowed. So **rearranged tubes never push, for quarks held in place**. But:

- the gain is the same for pn and nn, because tubes see colour only (for quarks at the same places; exclusion between quarks is left out);
- it does not stop: a further nucleon only adds ways;
- its size needs the string tension in physical units and the positions of the quarks in a nucleon. The paper fixes neither;
- quarks held in place cost energy of motion. In the literature this model gives most bulk properties of nuclear matter but not its binding (review in arXiv:hep-ph/9501397, read in abstract). In a model with string junctions the full overlap of two baryons costs energy and gives a repulsion at short distance (arXiv:0801.2289, abstract).

## 6. The other three tools, on the same tubes

- **Gröbner–Shirshov test** (`def:confined-particle`). It says yes or no and gives no energy. At q = 1 the nucleon words drop out and only the exchange counts. An exchange of s separate pairs of strands passes the test on two-row blocks exactly when at least one of the 3A strands stays (checked for A = 2 to 7). So two nucleons allow two swaps, and larger pieces allow more. For odd A this is always so. It does not stop at four, and it does not see the type of a nucleon. The page gives a limit for a joined pair at other q: it passes up to about 1.494. I did not check that number.
- **Gluons.** Between two closed nucleons that keep their own quarks, the exchange of one gluon has mean value zero, for any strength, because each quark of a closed nucleon has mean colour charge zero (by hand). With equal strength for all pairs the operator itself gives zero (`gluon_between_singlets`). The sum over all six quarks is then the same number on every closed colour state, so also after the tubes are rearranged. A contribution needs quarks that change places, or two gluons. The part that depends on spin is, in `2026-12-23-hop-size-and-on-site-cost`, a cost for sharing a place, and a premise (H3 there).
- **Garside normal form.** Its length counts layers, and each layer can hold crossings side by side. The nucleon word (σ₁σ₂⁻¹)³ has six layers. Two nucleons side by side also have six, so this length does not add up over separate nucleons. Joined words with six layers exist. One is (σ₁σ₃σ₄)(σ₂⁻¹σ₃⁻¹σ₅⁻¹)(σ₁σ₄)(σ₂⁻¹σ₅⁻¹)(σ₁σ₄)(σ₂⁻¹σ₅⁻¹), where the nucleons exchange strands. In some other places σ₃ and σ₃⁻¹ cancel. A pure word that leaves each nucleon as it is when the other is removed never needs fewer than six, because removing strands turns a layer into a layer. So for such words the length gives no gain, for any number of nucleons, and it does not see the type. For words that exchange strands a lower bound is not shown.

## 7. Choices that would be needed

| To get a bond from | One has to choose |
|---|---|
| the full turn | the clock rate of a nucleus: a sign and a size; isospin as the label that turns, and spin inside or outside; what counts as one piece |
| meshing | the type as a direction; an energy for each contact |
| rearranged tubes | the tension in physical units; where the quarks sit |

None of these is chosen here.

**Lead.** For a whole piece the exponent of the full turn is one number for every q. Still missing are the clock rate, what counts as a piece, and why isospin is the label that turns.

## 8. Literature and limits

- Touching bodies that roll without slipping and the role of odd rings are known from work on bearings: arXiv:cond-mat/0312460 (only even rings in the packing) and arXiv:2009.01295 (abstracts read). That a graph has two colours exactly when its rings are even is classical.
- Lean: `QOU/Nuclear/MeshedTubes.lean`, no `sorry`. By hand: the exponents of section 3. The Garside lengths were computed by the independent reader. By script (`nuclear-bond-gain/gears/gears.py` in the project folder): the contact table, the free motions and the Gröbner–Shirshov check at q = 1.
- The Gröbner–Shirshov check is at q = 1 only and covers the condition on characters, not the conditions on the link (Brunnian) and on indecomposable words.
- An independent reader asked for fourteen corrections. All are made. The corrected text was not read again.
