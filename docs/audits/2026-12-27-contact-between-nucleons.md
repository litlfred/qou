# The contact between two nucleons: exchange, second channel, and finite photons

2026-12-27. Asked by litlfred: "Nucleons changing places should come out from the gamma gamma/ gropner basis" (15:19Z), "work these" on the
second bond channel (16:00Z), and "Free photons between nucleons are out as they stand … need to explore" (16:26Z). Exploratory.
Nothing in the paper changes. No measured value is used and nothing is fitted.

**Notation.** q is real and positive, h = q − q⁻¹, d = [2] = q + q⁻¹, D = [3] = q² + 1 + q⁻². The crossing obeys σ² = hσ + 1, with values q and −q⁻¹.
e = q − σ is the ruled bond (2026-12-07), T the isospin and S the spin of a pair of nucleons, and Vᵢ = σᵢσᵢ₊₁⁻¹ the photon vertex.

**Status words.** *Lean* = proved there; *exact* = exact or symbolic arithmetic by script; *numeric* = floating point; *by hand* = argued here only;
*chosen* = put in.

**Files.** Lean: `QOU/Nuclear/NucleonContactSwap.lean`, `QOU/BraidsAndKnots/StrandOrderAbsorption.lean`. The scripts (`gamma_exchange*.py`, `word_strength.py`,
`spin_isospin_contact.py`, `finite_photons*.py`) were run in the working folder of the thread and are not in this repository. "The energy note" is the write-up of
draft PR #20052, sections 5.38 to 5.48.

## Answer

1. **The exchange of proton and neutron is derived** from the Hecke rules. The sign of the pull and its strength are not.
2. **The q-ILP gives two nucleons no bond.** It counts crossings first, and joining costs crossings.
3. **A second channel, felt by two neutrons, is derived if the bond acts between quarks.** It is at most 2/3 of the deuteron's. Used alone it fails, because it
   binds neutrons in bulk before it binds a deuteron. Whether the bond acts between
   quarks or between whole nucleons is a choice.
4. **Photons between nucleons can be made finite, but no way tried gives a bond that is derived** and holds the deuteron and not two neutrons.

**Nuclear isospin is its own label.** The owner ruled at 16:36Z that nuclear isospin and the weak isospin on the five strands "should be different in model" (issue #20887 carries the definition and its
pull request). All isospin in this note is nuclear isospin. **Its direction against colour is open**, and both directions are carried.

## 1. The exchange

Each nucleon is the isospin-½ part of three strands, and the inner states are averaged. A word at the contact then becomes a + bS, with S the crossing of the two nucleons.

| Word | Coefficient b of the exchange | Status |
|---|---|---|
| One quark crossing, σ or σ⁻¹ | ((q² + q⁻²)/(2D))², which is 1/9 at q = 1 | Lean for the step below, the rest by hand; exact at five q |
| V₂V₁ | 1/9 at q = 1, 0.1145 at q = 1.1 | exact |
| V₁V₂ = σ₁σ₃⁻¹ | 0, the contact crossings cancel | exact |
| One nucleon once round the other, 18 crossings | q⁸(1 + hS) | exact at five q |

- **The step** (Lean, `contact`, `bond_sq`, `bond_next`). If the first two quarks of a nucleon have isospin 1, the bond on its third quark becomes D⁻¹(d − E), with
  E the bond on the nucleon. E is again a Temperley–Lieb element, so the step repeats for the second nucleon. If they have isospin 0 the nucleon acts like its
  third quark (by hand). The mean of the coefficients 1 and −1/D, squared, is b.
- **Whole nucleons are harder to move.** One neutral γγ pair carries at most two quarks across. The block word of nine letters first appears with six vertices, with
  coefficient −h (exact, all words of up to six vertices). At q = 1 no neutral word gives it, because the V are even and the block exchange is odd (by hand).
- **Order of reduction** does not matter, by the Gröbner–Shirshov theorem (`hecke-groebner-shirshov-basis`). Different orders of contacts still differ: round a
  triangle, bonds of finite strength depend on the order.

## 2. The strength

- **The q-ILP does not price photon coefficients.** Its states are braids. A chosen word fixes the coefficient: σⁿ, n even, is a multiple of 1 + φσ with
  φ = (qⁿ − q⁻ⁿ)/(qⁿ⁻¹ + q¹⁻ⁿ) (by hand; exact for n ≤ 40 at three q).
- **The ruled bond is two photons.** 1 + φσ squares to a multiple of itself only for φ = 0, q or −q⁻¹ (Lean, `self_reproducing`), and the last is e/q (Lean,
  `bond_is_two_photons`). For q > 1 it is the limit of endless inverse loops, and no finite loop reaches it.
- **No bond in the q-ILP.** Two nucleons cost 12 crossings apart and at least 16 joined and neutral (`2026-12-27-q-ilp-with-a-fixed-number-of-strands.md`, by hand).
- **A bound.** For one Hecke factor and q > 1 a word of n crossings has size at most qⁿ. If a crossing costs p·log q against the logarithm of that size, p > 1 never
  gains, p = 1 at best breaks even, and p < 1 gains without limit (by hand). p is not derived.

## 3. The second channel

| The bond acts on | (T = 1, S = 0) over (T = 0, S = 1) | Status |
|---|---|---|
| Whole nucleons, e (the ruling) | 0 | by definition of e |
| One quark of each nucleon, e on isospin only | (3D − 1)/(D(D + 1)), at most 2/3 | Lean given the one-nucleon mean (`isospin_zero`, `isospin_one`, `ratio_le`); exact |
| One quark of each, spin and isospin crossing the same way | 1 | exact |
| One quark of each, opposite ways, bond 1 − X | 1 at q = 1, 0.959 at q = 1.1 | exact |

X is the crossing with σ on spin and σ⁻¹ on isospin.

- In the second row the value is d³/(4D) for T = 0 and d(3D − 1)/(4D²) for T = 1, **for every spin**. So the channels (0,0) and (1,1) are not zero. At q = 1 the
  contact is 4/9 plus 1/9 of the ruled bond, and the second channel is the constant part.
- At q = 1 any rule that treats spin and isospin alike gives the ratio 1, by exchanging the two labels.
- The code's ratio 0.736 (`2026-12-27-spin-isospin-pair-ratio.md`) comes out of none of these rows.
- **The second row fails for many neutrons.** On the face-centred lattice (one nucleon per site, hopping K, touching pairs only) a filled block of neutrons costs 12K each and
  has 6 contacts each, so it binds for V/K > 2/r ≥ 3, with V the pull at T = 0. A deuteron needs V/K > 7.80. So neutrons in bulk are bound whenever the deuteron is (by
  hand, lattice thread). For two neutrons alone there is a window, 7.80 < V/K < 11.7. In the boxes run, a fifth nucleon binds too (numeric, V/K = 9, 64 and 80 sites).
- **No repulsion in (0,0) and (1,1) comes out of the second row.** Quark exchange with spin gives one sign of it at q = 1: ⟨X⟩ is 7/9 and 31/81 there against −1/27 in
  the other two channels, and in the sum over strand orders both weigh 0 (§5.44 of the energy note). Turning either into an energy is not derived.
- **Chosen:** which row holds. The second row was run beside the ruled bond as a labelled choice.

## 4. Finite photons

| Way to make photons finite | Outcome |
|---|---|
| Charge the longest term of the reduced form | No ground state: at most 15 on six strands, while the trace has no lower bound |
| Allow only single basis words T_w | The only neutral one has no contact |
| Charge each crossing before the action | No contact |
| Finite price per crossing plus the trace itself | No ground state at any price, given the geometric growth in §5.43 of the energy note. With the logarithm it is open |
| Weight q⁻¹ per crossing, no cap | Total weight infinite for q < 1.46 |
| Cap, lowest word | Two neutrons gain 1.4 to 1.8 times the deuteron's gain |
| Cap, average over words | Two neutrons gain 0.81 to 0.83 of the deuteron's gain; the size grows with the cap |
| Strand-order sum, weight −q⁻¹ per crossing (§5.44) | Finite with no extra number |

- **The strand-order sum already accounts for photons.** If σᵢS = cS for every i, a word acts as c^writhe, so neutral words fix S and a weighted sum of them only
  multiplies S by the total weight (Lean, `word_mul`, `neutral_sum_mul`). They add no pull. They are 1 for both values of c (Lean, `scalar_cases`), so they
  cannot choose the sign. This needs a crossing with two eigenvalues: for whole quarks, only q = 1.
- **The threshold 1.46** (by hand). One quark loops round two quarks of the other nucleon. The two loops, of 2 and 4 crossings, are free, and the sum over reduced
  words diverges from 1 = A + A² + 3A³ on, A = q⁻². Neutral words grow at the same rate. Other quarks only raise the threshold.
- **The cap** (numeric, q = 1.05, 1.1, 1.3, caps 12 to 24, words in three loops). The ratio hardly depends on the cap. The lowest word prefers two neutrons
  because of a part of the gain that changes sign under inversion; the average cancels it.
- **The strand-order sum is not yet an energy.** At one place and q = 1 the deuteron and two neutrons get the same weight 10/9 (§5.44). For q > 1 the deuteron is
  favoured exactly when spin crosses with colour (§5.45), which is the open direction above. Any sum used as an energy needs the owner's yes.

## 5. The joint alpha–beta move with this exchange

Follows `2026-12-27-joint-alpha-beta-moves.md`. Model: nucleons at rest on the face-centred lattice near q = 1, energy −e per contact, lepton cost 3, proton repulsion c/r with c free,
all in units of one crossing. That the crossing cost and the bond gain share this unit is assumed.

- **With c = 0 the joint move opens only if beta decay alone does,** because joining pieces never weakens the bond (by hand).
- **With c > 0 no case was found** in which alpha alone and beta alone both cost and both together release (numeric: up to 13 nucleons with 4 compact shapes per size,
  up to 15 with 1). Heavier nuclei, looser shapes and moving nucleons are not covered.

## Failures and corrections

- The swap coefficient was first found by fitting a closed form to exact values, then proved as above.
- The first run of `gamma_exchange.py` used the wrong matrices for T = 1. The hand value 5/9 at q = 1 exposed it.
- That the pull of neutral photon words prefers the deuteron (§5.42) holds for the average over words and fails for the lowest word.
- 0.736 was not reproduced.
- The quark-level bond was first reported with its two-neutron window only. The bound for many neutrons removes that window.

## Open choices

1. Whether the bond acts between whole nucleons or between quarks.
2. The strength: the price of a crossing against the weight of a word.
3. The direction of nuclear isospin against colour.
4. Whether any sum over orders is an energy, and what is left of it when the nucleons sit on neighbouring corners.

## Literature

Cited from memory and not re-read; none is needed for the Lean statements. The idempotents are those of Jones and Wenzl for the Temperley–Lieb algebra. The normal forms are
Bokut–Shiao and Kang–Lee–Lee–Oh, already cited at `hecke-groebner-shirshov-basis`. Quark exchange between nucleons with spin–isospin symmetric wave functions is standard in quark cluster
models. No literature search was made for the closed form of b or for the ratio (3D − 1)/(D(D + 1)), so no novelty is claimed.
