# What photon emission in neutron decay follows from, and what is missing

Neutron beta decay thread, 2026-12-26, read against main c3ae0672af. No measured value is used. No term is added to the paper's action, and no scored value changes.

## Question

Two reasons were given for pausing the photon part of neutron decay: no postulate gives the photon its own dynamics, and the step from neutron to proton is open. Each is checked here against the definitions, the named choices, the calibrations and the owner rulings.

## 1. Does anything supply the photon's own dynamics?

| Input | What it supplies | Enough? |
|---|---|---|
| The three definitions | No action. The canonical action built on them, `prop:qou-canonical-action`, has a second-order part linear in the curvature; its text says that a term quadratic in the curvature does not occur there | No |
| `conj:variational-einstein-yang-mills`, item 2 | Field equations "for the action extended by" the quadratic term | It assumes the term |
| N63 (finitely many couplings) and N64 (long-wavelength action) | A cut that allows the quadratic term, and the regime where it is read | Given an abelian field. Row 1 of `intro-sm-26-parameters` marks that field conditional |
| `def:photon` | An element of a three-strand Hecke algebra | It is not a field that varies |
| `prop:photon-mode-norm` | The vacuum variance of one oscillator | It takes the commutation relation and the vacuum as hypotheses |
| Rulings | No virtual photons (2026-11-16), with one exception for the Lamb constant | None supplies a field action or its quantisation, by text search of the file |

| `prop:heisenberg-commutator` | A commutation relation computed from q: PX - q^-1 XP = J(1 - q^-1), for position and momentum on the fibre | It is not stated for a field. See below |

So no postulate supplies the photon's dynamics. Two separate premises are needed.

**(P1) An abelian field with a quadratic action.** The owner chose on 2026-12-26 (card tap 21:38:36Z, option *"Use the paper's photon field"*) to add the paper's photon field to the derivation of the energies, with N63, N64 and linear coupling. The paper is unchanged, and row 1 stays conditional.

**(P2) How the field is quantised.** That choice did not cover this. The paper contains two relations, and they differ:

| Relation | Where the paper uses it | Emission law |
|---|---|---|
| Ordinary oscillators, ab - ba = 1 | hypothesis of `prop:photon-mode-norm`, one factor of the Lamb shift prefactor | section 2 below |
| Deformed, with parameter q^-1 | position and momentum on the fibre | not known. A shift by numbers changes the relation (`shift_deformed`), so the argument of section 2 fails. No rule is given for several modes |

`prop:q-gaussian-obstruction-at-q0` excludes the q-deformed Fock space with parameter q > 1 on two or more modes. It does not exclude the parameter q^-1 < 1, so it does not decide between the two.

## 2. What follows if both are given

Take ordinary oscillators in P2, and add **(P3)**: the field couples linearly to a prescribed current, one that emission does not change. Then, in Lean, with finitely many modes:

| Statement | Theorem | Ring |
|---|---|---|
| The current shifts each mode by a number and does nothing else | `eqOfMotion_iff` | any commutative ring |
| The k-th normally ordered moment in the old vacuum is the k-th power of the mean | `vacuum_normalMoment` | same |
| That moment is the falling factorial N(N-1)...(N-k+1) of the count | `normalMoment_eq_descPochhammer` | same |
| So every factorial moment of the count is a power of the mean | `vacuum_descPochhammer_count` | same |
| A non-negative law with those moments is the Poisson law | `poisson_of_factorialMoments` | real numbers, one archimedean step |

Files: `QOU/StandardModel/PrescribedCurrentEmission.lean`, `QOU/Transcendental/StandardModel/PoissonFromFactorialMoments.lean`.

By hand from these:

* The probability of no photon is exp(-n), with n the mean number, and all probabilities sum to one. No virtual photon loop is added.
* `emission_unbounded` (on main) shows that A times the integral of 1/ω from a cutoff l to Δ grows without bound as l tends to 0. If that is the mean number, the probability of no photon is (l/Δ)^A, which tends to 0, while the total stays one. What diverges is the mean number, not a probability.

Not proved: that a probability law for the count exists (it needs positivity of the vacuum functional), the limit of infinitely many modes, and the value of the mean for the current of a decay.

**Scope.** P3 fails for photons that carry a sizeable share of the energy. The law covers the soft part only. It does not prove or refute `conj:neutron-outer-radiative-dressing`, which stays open.

## 3. Neutron to proton

* The three quark strands alone: no braid operator connects a neutron word to a proton word (issue 18805, on main).
* With a lepton strand passing the nucleon: the block from neutron and neutrino to electron and proton is (q - 1/q) q times the raising operator (`ChargedCurrentW.lean`, on main). It assumes that the lepton strand is a second copy of V.

So a transition operator exists under that assumption, and the second reason is narrower than stated. Still open: which passage or word is the decay, how the lepton strand is tied to the electron word, and the density of final states. The beta decay thread has asked the owner about the second.

## Literature

The emission law is known: Bloch and Nordsieck (1937), for the soft radiation of an electron, and Glauber (1951), for the Poisson law from a prescribed source. What is added here is only the form over a commutative ring, through factorial moments, and the Lean proof.

* F. Bloch, A. Nordsieck, Note on the Radiation Field of the Electron, Phys. Rev. 52 (1937) 54. https://doi.org/10.1103/PhysRev.52.54
* R. J. Glauber, Some Notes on Multiple-Boson Processes, Phys. Rev. 84 (1951) 395. https://doi.org/10.1103/PhysRev.84.395
