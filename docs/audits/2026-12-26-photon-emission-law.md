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

So no postulate supplies the photon's dynamics. Two separate things are needed.

**(P1) An abelian field with a quadratic action.** The owner chose on 2026-12-26 (card tap 21:38:36Z, option *"Use the paper's photon field"*) to add the paper's photon field to the derivation of the energies, with N63, N64 and linear coupling. The paper is unchanged, and row 1 stays conditional.

**(P2) How the field is quantised.** That choice did not cover this. The owner was offered two relations that the paper already contains, ordinary oscillators (a hypothesis of `prop:photon-mode-norm`) and the q-relation of position and momentum, and chose *"Assume neither"* (card tap 21:50:55Z). The owner asked instead, 21:49:55Z: *"Can we derive ? Use q-strand averaging"*. The next section does that.

### The commutation relation from the sum over strands

The paper's name for the average is the symmetriser, the sum of q^l T_w over all orders w of the strands (`prop:borromean-decuplet`). Let b_i put a strand of type i in front. Let a_i take one strand out, summed over all the strands, where a strand further back is first carried to the front by the crossing. That is the symmetriser one strand at a time. No commutation relation is assumed.

| Statement | Theorem |
|---|---|
| For any crossing t: a_i b_j = delta_ij + sum of t b_k a_l | `remove_add` |
| In every braided category, two maps out of the unit object cross trivially | `unit_crossing` |
| So for neutral strands a_i b_j - b_j a_i = delta_ij, the a_i commute, and the empty word is a vacuum | `neutral_isModes`, `isVacuum` |
| So the emission law of section 2 holds for them with no oscillator put in by hand | `neutral_photon_count` |
| Strands of the two-dimensional fibre, crossing scaled by q: a_u b_u = 1 + q^2 b_u a_u, and a_d b_d = 1 + (q^2 - 1) b_u a_u + q^2 b_d a_d | `fibre_uu`, `fibre_dd` |

File: `QOU/StandardModel/StrandSumQuantisation.lean`, over any commutative ring.

**Which row is the photon?** The photon of `def:photon` is an element of the Hecke algebra on three strands. It commutes with the symmetry, so by duality it is a map from the unit object to V^3 x (V^3)*: a neutral strand. This step is by hand. So the average gives the ordinary relation for the photon, and not a q-deformed one. For fibre strands it gives parameter q^2 (with the inverse crossing, q^-2), which is not the q^-1 of `prop:heisenberg-commutator` either.

**What this still uses.**

* Several photons are placed side by side. `def:photon` also multiplies them on the same three strands, and that product is where pair production comes from. The two are different operations.
* The sum over strands, not the sum divided by their number. The sum makes b a count strands, so that energies of strands add. By hand, for one type of strand the divided sum gives b a = 1 on every non-empty word, which counts nothing.
* The pairing delta_ij, that is, the size of the commutator. Its value in physical units (Planck's constant) is not derived.

**What it does not give.** The labels i are left free. The photon element has no position and no wavelength, so P1 is still needed for them, for the energy of a mode, and for the coupling to charge.

## 2. What follows if both are given

Take the ordinary relation just derived for neutral strands, and add **(P3)**: the field couples linearly to a prescribed current, one that emission does not change. Then, in Lean, with finitely many modes:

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

A q-deformed relation would not allow this argument: a shift by numbers changes it (`shift_deformed`).

Not proved: that a probability law for the count exists (it needs positivity of the vacuum functional), the limit of infinitely many modes, and the value of the mean for the current of a decay.

**Scope.** P3 fails for photons that carry a sizeable share of the energy. The law covers the soft part only. It does not prove or refute `conj:neutron-outer-radiative-dressing`, which stays open.

## 3. Neutron to proton

* The three quark strands alone: no braid operator connects a neutron word to a proton word (issue 18805, on main).
* With a lepton strand passing the nucleon: the block from neutron and neutrino to electron and proton is (q - 1/q) q times the raising operator (`ChargedCurrentW.lean`, on main). It assumes that the lepton strand is a second copy of V.

So a transition operator exists under that assumption, and the second reason is narrower than stated. Still open: which passage or word is the decay, how the lepton strand is tied to the electron word, and the density of final states. The beta decay thread has asked the owner about the second.

## Literature

The emission law is known: Bloch and Nordsieck (1937), for the soft radiation of an electron, and Glauber (1951), for the Poisson law from a prescribed source. What is added here is only the form over a commutative ring, through factorial moments, and the Lean proof. Building creation and removal operators from a braiding is also known: Pusz and Woronowicz (1989) for the quantum group SU(2), and Bozejko and Speicher (1994) for the sum over permutations.

* F. Bloch, A. Nordsieck, Note on the Radiation Field of the Electron, Phys. Rev. 52 (1937) 54. https://doi.org/10.1103/PhysRev.52.54
* R. J. Glauber, Some Notes on Multiple-Boson Processes, Phys. Rev. 84 (1951) 395. https://doi.org/10.1103/PhysRev.84.395
* W. Pusz, S. L. Woronowicz, Twisted second quantization, Rep. Math. Phys. 27 (1989) 231.
* M. Bozejko, R. Speicher, Completely positive maps on Coxeter groups, deformed commutation relations, and operator spaces, Math. Ann. 300 (1994) 97. https://arxiv.org/abs/funct-an/9408002
