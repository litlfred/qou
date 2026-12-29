# What the second index fills, and what was missed

2026-12-27. No measured value is used. Lean: `FibreCoendChannels.lean` and `CorepresentationDirection.lean`
(commutative ring, no basis, no `sorry`). Builds on `independent-spin-2026-12-27/RESULT.md`.

Status words: **Lean** = proved there; **by hand** = short argument here; **reading** = a physical name, not derived.

A strand's state has two indices, called legs here: isospin and the second label.

## Verdict

1. The technique reduces two gaps (charge, and directions in space) to one reading.
2. It also has a limit nobody had stated: **strands multiplied in one aether always have second label equal to isospin.** That
   is right for the nucleon and wrong for the deuteron and the pion, if the label is spin.
3. One aether factor per particle removes the limit. It is an added statement, not derived. It does not supply a position in space (corrected, section 3).
4. The paper used one name, the weight grading, for four different gradings. One definition contradicted itself because of it; corrected in issue #20349.

## 1. The limit: both legs lie in the same channel

`t(psi, x)` is a matrix coefficient. A morphism moves from one leg to the other, so projecting one leg projects the other.

| Statement | Lean |
|---|---|
| If two channels are different (`f` then `e` is zero), the coefficient with one leg in each vanishes | `coeff_channel_ne` |
| A singlet on one leg makes the coefficient a scalar: the other leg carries nothing | `coeff_singlet`, `coeff_singlet_right` |
| Two strands multiplied, contracted to a singlet on the first legs, equal the same contraction of the second legs | `mul_singlet` |

These use dinaturality only. The second leg as something separate exists only after transcription.

| Particle, with label = spin (reading) | (isospin, spin) needed | Allowed in one aether? |
|---|---|---|
| nucleon | (1/2, 1/2) | yes |
| Delta | (3/2, 3/2) | yes |
| deuteron, from two nucleons | (0, 1) | **no** |
| pion, from an up/down quark and antiquark | (1, 0) | **no** |
| isospin 1 part of a photon | (1, 1) | yes |
| isospin 0 part of a photon | (0, 1) | **no** |

For the nucleon the restriction agrees with strand exclusion. A quark and an antiquark are not identical, so nothing justifies it there.
So multiplying all strands in one aether is right for the nucleon, not in general.

**Generations are not the second index of colour.** Colour has rank three, so its second index has three values. But a baryon is a colour singlet, and
by `coeff_singlet` its second colour indices enter only through the volume form. Three quarks with the same value then give zero, so a proton made of three first-generation quarks could not exist.

## 2. Charge and direction: one reading for two gaps

Let `u` in `End V (x) A` be the frame coaction, `t` in `End V`, and `n(t) = u^-1 (t (x) 1) u`.

| Statement | Lean |
|---|---|
| `t` on the first leg equals `n(t)` on the second: `(t (x) 1) u = u n(t)` | `tmul_mul_eq` |
| `n(t)` satisfies every polynomial equation of `t` | `direction` is an algebra map |
| If `t` commutes with the torus on the first leg, `n(t)` does not change under that torus, so it lives on the sphere G/T | `direction_coinvariant` |
| Moving the second leg turns `n(t)` | `direction_comul` |

With `t = T3`: **isospin T3 is the component of the second label along the strand's own direction, and that direction is a point of the sphere.**
It holds for any corepresentation, so also for a whole particle in one aether.

This bears on two open links in `chain.md`:
* 5i: "the charge of a strand is its weight on its own Hopf fibre". For the T3 part this follows, if isospin is the leg the Hopf circle acts on. The B/2 part of the charge is separate.
* The label's link to space. The sphere G/T is then turned by the second label, with spin 1/2. What is left is one reading: G/T is the sphere of directions in space.

**The choice of leg matters (by hand).** The Hopf circle acts on one leg and the sphere is turned by the other. If isospin is taken as the other leg, both links fail together: the Hopf weight
is the label and the sphere turns with isospin. The paper's sphere uses the right torus, the column index. The spin note calls the row index isospin. The spin note is being changed to the paper's naming: isospin is the column, the leg the Hopf circle acts on.
The Lean file takes the torus on the first leg. With isospin as the second leg the direction is the mirror, `u (t (x) 1) u^-1`, and the same argument applies with left and right exchanged (by hand; the mirror is not in the Lean file).

A caution: if space were the aether itself (the three-sphere) with rotations about a point, they would act on both legs, and `-1` would act as the identity. That gives no spin 1/2. So the reading must be the two-sphere.
The photon ruling of 2026-12-07 (invariant shells on the q-sphere) must then be read with the strands' second label, not isospin. Not checked further.

## 3. One aether factor per particle: a relative frame, not a distance

Set `r = u_12^-1 u_13` for two particles.

| Statement | Lean |
|---|---|
| The two directions differ by `r`: `n_2(t) = r^-1 n_1(t) r` | `direction_relative` |
| `r` does not change under a common step of both first legs | `relative_leftStep` (steps by characters; at q not 1 these are the torus) |

**Correction, 2026-12-27.** An earlier version called `r` a relative position and offered a 1/r force between particles. That reading was wrong. The factor carries the particle's isospin,
so turning the isospin of one particle changes `r`. A distance in space cannot do that. So `r` is a relative isospin frame. A pair with both nucleons in the lowest level also has no
freedom left for a separation, beyond its isospin and label. A position needs something on which isospin does not act, and this note does not supply it. That `chain.md` finds no distance in the postulates stands.

The formula itself is right, at q = 1 only (by hand, checked numerically at four angles):

sum over n >= 1 of (n+1) chi_n(theta) / (n(n+2)) = (pi - theta) cot(theta) / 2 - 1/4.

It is the kernel of the inverse of the energy operator, as a function of an isospin angle. It is not a force between particles in space.

The deuteron, the pion and the isospin 0 photon are no longer excluded with one factor each, since with two factors the labels need not match the isospins. That allows them; it does not derive them.
With one factor each, every particle can also turn its own T3 phase without changing its direction or its free energy (by hand). That is the local symmetry 5h asked for, but only without hopping or bonds.

## 4. The second grading

The audit of 2026-12-03 and `def:reeb-charge-circle` say that separating temperature from charge "would need a second, independent grading". There is one: the torus acts on each leg.

Lean: a step on one leg undoes a step on the other only if the charge element commutes with `u` (`steps_cancel_iff`). For the torus of SU(2) it does not, so the two are independent.

The paper uses four combinations under one name:

| Where | Acts on | weight of a, b, c, d |
|---|---|---|
| `ex:weight-decomposition-su2` | left | 1, 1, -1, -1 |
| Hopf fibration, sphere | right | 1, -1, 1, -1 |
| `def:categorical-reeb` | adjoint | 0, 2, -2, 0 (up to sign) |
| `def:reeb-thermal-circle` | both sides, half the sum | 1, 0, 0, -1 |

**An error in the paper, corrected in issue #20349.** `def:reeb-thermal-circle` calls its step the modular automorphism, which fixes `b`. With the left or right weights the same step multiplies `b` by a power of q. So it cannot share the grading of the charge circle, as both definitions said.
With both gradings the conflict goes: temperature is the sum of the two weights, charge is one of them.

## 5. Gaps this does not fill

| Gap | Why |
|---|---|
| Size of the bond energy | The energy operator reads isospin only, and the label equals it in one aether |
| Exclusion between nucleons at q not 1 | One aether gives (0,0) and (1,1) for two nucleons; exclusion in one level needs (0,1) and (1,0). With one factor each it can be stated, see `2026-12-27-two-nucleons-one-aether-factor-each.md` |
| Position in space, and range | Section 3: the relative frame is an isospin angle |
| State of a braid word | By `coeff_dinat` a braid on one leg is the same braid on the other, so the second leg adds no information about the word |
| Lepton masses | Same reason: no new operator that tells words apart |

## Literature checked

T3 as a component of spin along a body-fixed axis is standard for the quantised Skyrmion (Adkins, Nappi, Witten 1983; review arXiv 1604.04850). The two gradings and the modular automorphism of the Haar state are Woronowicz's.
Coulomb on the three-sphere: arXiv 1405.3215. These were found by search and cited from memory or titles, not read in full. I did not find the channel limit stated for this model; that is not a claim that it is new.
