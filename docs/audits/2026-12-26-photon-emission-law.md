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

## 4. Do the existing photon and operator supply the rest?

Three questions of the owner, 2026-12-26.

**Does the photon word come out of the γγ calculation?** Inside the decay word, yes. As an emitted photon, no (test below). The search in `computations/probes/beta_pair_creation_word/` lists the 30 products of V₀ and V₁ with at most 8 crossings on four strands, three for the nucleon and one for the lepton. It is an enumeration, not an integer programme and not a Gröbner–Shirshov reduction. Three words pass its two conditions, V₁³, V₀V₁V₀V₁ and V₁V₀V₁V₀, and V₁³ is the shortest. By `prop:borromean-two-photon-factorisation` (Lean) V^3 = γ(0,0,qh) γ(0,0,-q⁻¹h). So photon words appear, and both are used up in the transition. The nucleon word factors in the same way, so the factorisation does not single out the decay.

The search has no strands for an emitted photon and reads no output as proton, electron, antineutrino and photon. So it cannot show an emitted photon, and its silence is not evidence against one. A test first needs a definition of the final state with a photon, which the paper does not give.

**The test** (`computations/probes/emitted_photon_word/`, `RESULT.md`). Owner card, 2026-12-26: an emitted photon is a photon on its own three strands. The strands come from a neutral pair, three strands and their duals, and the duals cross nothing. In all 1337 linked γγ words with at most 14 crossings the photon strands leave with isospin, so none emits exactly the photon of `def:photon`. They carry no net I₃. This does not rule out a physical photon, whose current has a part of isospin 1 as well. If only the isospin-free part of the final state is kept, a photon of `def:photon` appears in 472 of them, always as a product (1 + aσ₀)(1 + bσ₁), a form that satisfies the definition by itself. The photon 1 + xV of the γγ words does not appear. This is a finite list, not a proof for all words.

**Backwards** (`RESULT-backward.md`, 2026-12-27). Asked only for isospin 0 and 1, as a physical photon needs, 4994 of 7369 linked γγ words up to 16 crossings pass, the shortest being (σ₂σ₃⁻¹)³. Most pass because a single photon strand is linked, so this says little. The photon of `def:photon` is not reached by any linked γγ word up to 16 crossings, nor by any linked braid up to 8 crossings, γγ or not. Sums of words can reach it. The conditions on linking numbers near q = 1 do not exclude it, so there is no proof for all words.

**Is the photon's position missing?** The ruling of 2026-12-07 gives it a wave in (O_q(S²) ⊗ End(V^3))^(U_q)[[x]]: a direction and a formal variable x. Nothing found makes x a distance.

**Can the full twisted Dirac operator give the term quadratic in the curvature?** The action stops at the square by definition (`def:categorical-lagrangian`). `prop:dirac-power-expansion` puts the first such term in tr D^4. The closest known result is Theorem 28 of Marcolli and van Suijlekom: for a Dirac operator on a square lattice in R^4 with a unitary L_e on every edge, tr D^4 is a constant minus 1/4 of the sum over plaquettes of the trace of the holonomy and its adjoint, which is the Wilson form. Its hypotheses against the paper:

| Hypothesis there | Here |
|---|---|
| Edges carry unitaries that vary | The connection from the frame coaction is a change of frame of the free one, so it has no curvature (calculation of the first-principles thread). By a further result of that thread, not in this repository, letting charge hop between nucleons does not force one either. Local charge symmetry, each site choosing its own phase, would have to be assumed |
| Gamma matrices that anticommute | `rem:dirac-power-expansion-action-terms` says that the paper's operator carries no Clifford action |
| A square lattice in R^4 | The lattice of N64, with five steps of sum zero. Its parallelograms are 4-cycles too; the count of cycles has not been redone |
| The function f(x) = x^4 is chosen | The action uses x^2 |

So the method would supply the form of the photon's energy, given a connection that varies and an action that goes beyond the square. The weight of the fourth power against the square is an input there as well.

## Literature

The emission law is known: Bloch and Nordsieck (1937), for the soft radiation of an electron, and Glauber (1951), for the Poisson law from a prescribed source. What is added here is only the form over a commutative ring, through factorial moments, and the Lean proof. Building creation and removal operators from a braiding is also known: Pusz and Woronowicz (1989) for the quantum group SU(2), and Bozejko and Speicher (1994) for the sum over permutations.

* F. Bloch, A. Nordsieck, Note on the Radiation Field of the Electron, Phys. Rev. 52 (1937) 54. https://doi.org/10.1103/PhysRev.52.54
* R. J. Glauber, Some Notes on Multiple-Boson Processes, Phys. Rev. 84 (1951) 395. https://doi.org/10.1103/PhysRev.84.395
* W. Pusz, S. L. Woronowicz, Twisted second quantization, Rep. Math. Phys. 27 (1989) 231.
* M. Bozejko, R. Speicher, Completely positive maps on Coxeter groups, deformed commutation relations, and operator spaces, Math. Ann. 300 (1994) 97. https://arxiv.org/abs/funct-an/9408002
* M. Marcolli, W. D. van Suijlekom, Gauge networks in noncommutative geometry (2013). https://arxiv.org/abs/1301.3480 (section 4 read)
* A. H. Chamseddine, A. Connes, The spectral action principle (1996). https://arxiv.org/abs/hep-th/9606001 (abstract read)
* B. Iochum, C. Levy, A. Sitarz, Spectral action on SU_q(2) (2008). https://arxiv.org/abs/0803.1058 (abstract read)
