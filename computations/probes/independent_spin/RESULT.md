# Result: a spin that acts independently of isospin

2026-12-27. Plan: `PREREGISTRATION.md`. Lean: `MathlibExt/EndomorphismCoefficient.lean`, `MathlibExt/TensorChannelLegs.lean`, `QOU/PreTranscription/T0StrandEndState.lean` (no `sorry`, no matrices). No measured value is used.

**Verdict.** The paper already holds a two-state label on each strand, separate from isospin, that has the properties the nucleon needs. It is
the leg of the strand's frame coaction that isospin does not use (called the label below). That it is the spin of ordinary space is a reading, not derived. It fixes the
nucleon and the level size, and closes none of the three gaps by itself.

## A. Backwards: what is forced

| Test | Result | Status |
|---|---|---|
| A1, A2 | An extra factor of rank `k` per strand gives the isospin 1/2 triple `k(k^2-1)/3` states: 0, 2, 8, 20 for `k` = 1 to 4. So rank 1 gives no nucleon, and two states per kind of nucleon means `k = 2` | classical count, by hand |
| A3 | Rank one is excluded at every `q` with `[2]` not 0. The factor must have both eigenvalues `1/q` and `-q`, inverse to isospin's | Lean: `channel_inverse`, `rank_one_excluded` |
| A3 | Of the four exchanges tested, "inverse" leaves 20 fixed states, and "same" leaves 4 that change sign; "identity" and "flip" leave none | modulo a prime, two random `q` |
| A4 | One factor for the whole particle, untouched by strand exchange, leaves isospin 3/2 | by hand, as in the odd-odd note |

The "same" exchange with a sign needs a colour part that is symmetric at `q = 1`, against N34 (`NucleonBraidStatistics.lean`).

## B. Forwards: which candidate passes

1. Spinor strand of the energy operator: no (commutes only as a scalar, `QuarkSpinFromEnergyOperator.lean`, project file).
2. Colour sheets: no (`prop:spin-not-from-so3-frame`).
3. A separate aether factor for the whole particle: no, by A4.
4. **The other leg of the frame coaction: yes.** The coaction of `V` gives four functions `x_ij` on the transcribed aether, with coproduct `x_ik (x) x_kj`.
   Isospin is the column `j`, the second coproduct factor, on which the paper's Hopf circle acts. The label is the row `i`, the first factor.

Lean, on `End(V)` with no basis (`MathlibExt/EndomorphismCoefficient.lean`). A strand's state is an `a` in `End(V)`, read in the aether by its coefficient `C(a)`.
Isospin multiplies `a` on the left (Lean `onSecond`), the label on the right (Lean `onFirst`). `V` is finitely generated projective over a commutative ring.

| Property | Lean |
|---|---|
| Left and right multiplication become the two leg actions on the aether, and those commute | `endCoeff_actR_comp`, `endCoeff_comp_actR`, `legs_commute` |
| Exchange: `C(f a) = C(a f)` for every comodule map `f`, so a crossing on the isospin side is the same crossing on the label side. This is what A3 asks for | `endCoeff_comm` |
| Strands multiply: `C(a (x) b) = C(a) C(b)` | `endCoeff_map` |
| Three strands with a cup and a cap (loop value `d`): the state with the inverse weights is read as `2(d^2-1) C(a)`, one strand's state, so isospin 1/2 and label 1/2 | `endCoeff_two_channels`, `endCoeff_spread` |
| On the channels that state commutes with every endomorphism that preserves them, in use every braid. So it is the exchange-invariant nucleon | `spread_commute` |
| A central element acting by -1 on `V` acts by -1 through both legs, unlike on the colour sheets | `legs_neg_one` |

litlfred asked for `End` in place of matrices on 27 December. The first version, with coordinates in `O_q(M_2)`, is kept outside the repository. Only there is
the state compared entry by entry with `u⊗u + [3] w⊗w`.

**Before transcription** (`QOU/PreTranscription/T0StrandEndState.lean`, no ring). The states are the object `V ⊗ V*`. Reading through channels
(`coeff_channel`) and the three-strand reduction (`coeff_three_strands`) hold there. The separate action does not: every morphism on `V*` is read as
a morphism on `V` (`second_leg_not_separate`, whose legs are the tensor factors `V` and `V*`). So the independence of the label is a consequence of transcription, and is not present in the category.

The degree-three part is (3/2, 3/2) + (1/2, 1/2), 20 states, and nothing else (modulo a prime; classically the Cauchy decomposition).

So the symmetric spin-isospin part, until now taken from colour plus exclusion for three quarks, also follows from the product.

## C. The three gaps

The energy operator acts through the isospin leg, so by `legs_commute` it does not see the label.

| Gap | What the leg gives | Still missing |
|---|---|---|
| Shell closures | two states per kind of nucleon and per position | positions; exclusion between nucleons |
| Binding of light nuclei | if nucleons exclude each other by the same exchange, one level holds (isospin, label) = (0,1) and (1,0) for two, (1/2,1/2) for three, (0,0) for four, none for five | a force; the energy still depends on isospin and number only |
| Proton-neutron pull | the pair with isospin 0 has label 1, the pair with isospin 1 has 0 | any energy that joins the last proton and last neutron, beyond isospin |

The middle row is modulo a prime at two random `q`, for the exchange of B on nucleons, which is assumed.

**Follow-up in the proton-neutron thread** (its result, not proved in Lean; I checked the weights of the state and the values at `q = 1` by hand). The nucleon state found in B gives the
bond `q - sigma` between one strand of each of two nucleons a definite value, larger for isospin 0 than for isospin 1 (2/3 and 4/9 at `q = 1`). With exclusion
between nucleons and an attractive bond energy between orbits, both assumed, an unpaired proton and neutron get an extra pull. Its size is open.

## What is added, and limits

1. **The reading.** A strand's state is its matrix coefficient (both legs), and the label turns under rotations of space. Nothing in the
   paper links the label to directions in space. This is the same kind of gap as between isospin 1 and electric charge for the photon.
2. The label is separate from isospin only after transcription; inside the category it provably is not (B).
3. **Exclusion for pairs does not extend freely to three coloured strands at `q` not 1.** Imposed on each pair of `W ⊗ V ⊗ V*`, it leaves 188 of the
   classical 220 states. The colour-neutral part is complete: exactly the 20 states above. Modulo a prime, both directions of the colour crossing.
4. Exclusion between nucleons at `q` not 1 stays open.
5. **Strands multiplied in one aether always have label equal to isospin**, since each channel contributes the same representation on both legs. That suits
   the nucleon. A pair (0,1) or (1,0), as in the middle row of C, therefore needs one aether factor per nucleon, which is a further assumption.
6. The Lean theorems are symmetric in the two legs. Isospin is taken as the second coproduct factor so that its weight is the Hopf weight; no result above uses that choice.

A first run used a prime too large for 64-bit sums, and its counts with colour differed between the two values of `q`. It was discarded.
The `End` form and the part before transcription in B were added after the plan.

## Literature

Spin from isospin: Jackiw and Rebbi, Phys. Rev. Lett. 36 (1976) 1116; Hasenfratz and 't Hooft, ibid. 1119. In the quantised Skyrme model the nucleon and Delta are functions on SU(2) of
equal spin and isospin (Adkins, Nappi, Witten, Nucl. Phys. B 228 (1983) 552); its match with the quark model: Manohar, Nucl. Phys. B 248 (1984) 19. These
are cited from memory and search listings, not read. The q-deformed quark model of hep-ph/9612303 deforms isospin and leaves the spin part implicit (read through a summary).
Decomposition of quantum matrices under the two quantum groups: Zhang, Proc. AMS 131 (2003) 2681 (abstract only).
