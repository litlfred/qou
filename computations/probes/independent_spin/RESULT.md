# Result: a spin that acts independently of isospin

2026-12-27. Plan: `PREREGISTRATION.md`. Lean: `QOU/StandardModel/StrandFrameSpin.lean` and `MathlibExt/TensorChannelLegs.lean` (commutative ring, no `sorry`). No measured value is used.

**Verdict.** The paper already holds a two-state label on each strand, separate from isospin, that has the properties the nucleon needs. It is
the second leg of the strand's frame coaction. That it is the spin of ordinary space is a reading, not derived. It fixes the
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
4. **Second leg of the frame coaction: yes.** The coaction of `V` gives four functions `x_ij` on the transcribed aether; `i` is isospin, `j` the second leg.

| Property | Lean |
|---|---|
| Operators on the two legs commute | `legs_commute` |
| Crossing the isospin legs of two strands equals crossing their second legs. This is the exchange A3 asks for, and it comes with the product | `cross_isospin_eq_cross_spin` |
| Three strands multiplied: both mixed channels vanish; what is left is `qdet * x_11`, isospin 1/2 and second leg 1/2 | `read_uw`, `read_wu`, `read_uu`, `read_ww` |
| The product pairs the doublet block with `u⊗u + [3] w⊗w`, the nucleon state found before by assuming spin | `read_block_eq_form` |
| The central element -1 acts by -1, so the leg is half-integer, unlike the colour sheets | `neg_one_qdet_mul` |

The degree-three part is (3/2, 3/2) + (1/2, 1/2), 20 states, and nothing else (modulo a prime; classically the Cauchy decomposition).

So the symmetric spin-isospin part, until now taken from colour plus exclusion for three quarks, also follows from the product.

## C. The three gaps

The energy operator acts through the isospin leg, so by `legs_commute` it does not see the second leg.

| Gap | What the leg gives | Still missing |
|---|---|---|
| Shell closures | two states per kind of nucleon and per position | positions; exclusion between nucleons |
| Binding of light nuclei | if nucleons exclude each other by the same exchange, one level holds (isospin, second leg) = (0,1) and (1,0) for two, (1/2,1/2) for three, (0,0) for four, none for five | a force; the energy still depends on isospin and number only |
| Proton-neutron pull | the pair with isospin 0 has second leg 1, the pair with isospin 1 has 0 | any energy that joins the last proton and last neutron, beyond isospin |

The middle row is modulo a prime at two random `q`, for the exchange of B on nucleons, which is assumed.

**Follow-up in the proton-neutron thread** (its result, not proved in Lean; I checked the weights of the state and the values at `q = 1` by hand). The nucleon state found in B gives the
bond `q - sigma` between one strand of each of two nucleons a definite value, larger for isospin 0 than for isospin 1 (2/3 and 4/9 at `q = 1`). With exclusion
between nucleons and an attractive bond energy between orbits, both assumed, an unpaired proton and neutron get an extra pull. Its size is open.

## What is added, and limits

1. **The reading.** A strand's state is its matrix coefficient (both legs), and the second leg turns under rotations of space. Nothing in the
   paper links the second leg to directions in space. This is the same kind of gap as between isospin 1 and electric charge for the photon.
2. It exists after transcription. Inside the category the product is the transmuted one (`coeffP_tensor`), and a separate second action is not shown there.
3. **Exclusion for pairs does not extend freely to three coloured strands at `q` not 1.** Imposed on each pair of `W ⊗ V ⊗ V*`, it leaves 188 of the
   classical 220 states. The colour-neutral part is complete: exactly the 20 states above. Modulo a prime, both directions of the colour crossing.
4. Exclusion between nucleons at `q` not 1 stays open.

A first run used a prime too large for 64-bit sums, and its counts with colour differed between the two values of `q`. It was discarded.
The Lean pairing in B was added after the plan.

## Literature

Spin from isospin: Jackiw and Rebbi, Phys. Rev. Lett. 36 (1976) 1116; Hasenfratz and 't Hooft, ibid. 1119. In the quantised Skyrme model the nucleon and Delta are functions on SU(2) of
equal spin and isospin (Adkins, Nappi, Witten, Nucl. Phys. B 228 (1983) 552); its match with the quark model: Manohar, Nucl. Phys. B 248 (1984) 19. These
are cited from memory and search listings, not read. The q-deformed quark model of hep-ph/9612303 deforms isospin and leaves the spin part implicit (read through a summary).
Decomposition of quantum matrices under the two quantum groups: Zhang, Proc. AMS 131 (2003) 2681 (abstract only).
