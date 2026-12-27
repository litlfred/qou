# How much of the ruled Coulomb term follows from the photon term of the action

Date: 2026-12-26. Issue #18808. Lean: `QOU/Electromagnetism/FieldEnergyForm.lean` and `StarPlaquetteField.lean`, over any commutative ring, and `QOU/Transcendental/Observations/StarPlaquetteCoulomb.lean` over the reals. No measured value enters, and nothing was compared with data.

## The question

The ruling of 2026-11-22 ([`owner-rulings.md`](../coordination/owner-rulings.md)) gives the Coulomb term S = QPair·hol: −α·S in the Lagrangian and +α·S in the energy, with α = q⁻¹/([9]_q[10]_q). It was chosen on a card, not derived. Which of its parts follow from the abelian term −¼ B² of the photon field?

## Answer

| Part of the term | Follows? | From |
|---|---|---|
| Proportional to the product of the two charges | Yes | the field term is quadratic and the coupling is linear in the charge |
| Minus sign in the Lagrangian, plus sign in the energy | Yes, given that time enters with i² = −1 and that the free field has positive energy | `wick_sign`, `charge_product`, and the ruling that a term without a derivative is a potential |
| 1/(4πr) between two charges at long distance | Yes, given the premises below | `static_isotropic`, then the lattice Green function of #18363 |
| The size α = q⁻¹/([9]_q[10]_q) | **No** | one constant stays free |
| The factor hol, the braid word V³ inside one nucleon | **No** | it carries no distance; how it relates to 1/r is open |

## Premises

1. There is an abelian potential A, and its action is quadratic in the field strength (row 1 of the Standard-Model list, status conditional). The three definitions do not supply this ([the note of 2026-12-24](2026-12-24-connection-field-energy.md)).
2. N63 and N64 (named choices): finitely many couplings, and the action at long wavelength. They remove higher derivatives.
3. The lattice is the one of N64, with Bring's S₅ acting on W₄, the vectors of R⁵ with sum zero. The action is invariant under all of S₅.
4. The charge couples linearly to the potential.
5. Real time enters with i² = −1.

Premise 3 replaces two assumptions of #18363 at leading order: equal weights on neighbouring sites, and a rest direction along the lattice.

## From the action to the walk, exactly

The statements above are about long wavelength. For one action the step to #18363 is exact. Take the star lattice with its five steps p₀, …, p₄ of sum zero, one potential A_a(x) per link, and the smallest closed loops, the parallelograms of two steps:

F_ab(x) = A_a(x) + A_b(x + p_a) − A_a(x + p_b) − A_b(x), with action proportional to Σ F_ab².

| Statement | Lean |
|---|---|
| F does not see a gradient, and the field equation is div F = J with J conserved | `F_gauge`, `action_add`, `div_div` |
| For a charge at rest along p₀ the field equation on **all** links reduces to the nearest-neighbour Laplacian with equal weights | `static_equation` |
| So the full field equation has a static solution equal to 1/(4πr) + O(r⁻³) | `star_plaquette_coulomb` |

Here "nearest neighbours with equal weights" is a consequence of the action and not a hypothesis. The choice of this action, and of a rest direction along p₀, remain.

**One caveat, found on the way.** There are five links per site but only four directions. The fifth component, the sum of the A_a, is gauge invariant and does not belong to the photon. With parallelograms alone it is a second field without mass (`fifth_component`), and it carries one fifth of the static potential, since e₀ = (e₀ − ⅕·𝟏) + ⅕·𝟏 has squared lengths 4/5 and 1/5. The closed loop of the five steps is also gauge invariant and sees exactly this component (`loop_gauge`, `loop_const`). If the action contains the square of that loop, the fifth component gets a mass and only the photon is left at long distance. Then the coefficient of 1/r is 4/5 of the one above; this last sentence is a calculation by hand at long wavelength. The coefficient is free in any case, so the form of the result does not change. But a derivation of the size of α has to say which loops the action contains.

## What is proved

| Statement | Lean |
|---|---|
| A quadratic form in the field strength on W₄ that is invariant under S₅ is one constant times Σ F_ij². Nothing is divided | `energy_unique` |
| For F = k ∧ A it is 2(\|k\|²\|A\|² − (k·A)²) times that constant | `curl_sq`, `energy_curl` |
| A static potential along any time direction t, with k ⊥ t, costs 2\|t\|²φ²\|k\|² times it: isotropic in space for every t | `static_isotropic` |
| With the factor i on the time component the sign is reversed | `wick_sign` |
| Of \|k\|²\|A\|², (k·A)² and Σ k_i²A_i², gauge invariance excludes the last, anisotropic one, up to 4-torsion | `quartic_excluded` |
| For point charges Q₁ at x and Q₂ at y, the action takes its two single values minus 2 Q₁Q₂ G(y, x) | `charge_product` |

Read, not proved in Lean: that the three invariants in `quartic_excluded` are all there are of that degree (Sym² of W₄ is 1 + W₄ + a five-dimensional representation, so there are three), and the step from the long-wavelength symbol to a finite walk for an action other than the one in the section above.

## The sign

Two conditions enter, and it is worth separating them. In the Euclidean form every component of F has the same sign. For real time the static part changes sign against the magnetic part, by `wick_sign`. With a positive magnetic energy the Lagrangian of a static potential is then +(c/2)|∇φ|² − ρφ with c > 0. Its stationary value has the cross term −Q₁Q₂G/c, and the energy of a static configuration is minus the Lagrangian, so +Q₁Q₂G/c: like charges repel. Without the factor i, as for a scalar field, they would attract. This agrees with the sign that was ruled.

## Reading beside the ruling on virtual photons

By the ruling of 2026-11-16, confirmed on 2026-11-21, the model has no virtual photons: an exchange is to be read as prior entangled photons, or as emitters in between that cannot be seen. This note does not choose between those readings, and nothing in it needs a virtual photon. The pair term is the stationary value of a classical action for two fixed sources, not a sum over exchanged quanta.

## The field's lattice and the nucleon sites

N47 puts nucleons on a close-packed lattice with nearest distance d. N64 puts the field on Bring's lattice with layer spacing a. I found no statement in the N table, the rulings or the paper that relates the two, neither the sites nor d/a. N64 gives a only through q = e^{a/ξ}, with no length for ξ.

If two things are assumed, only an integer is left (by hand, not in Lean):

1. The charges rest along p₀. The static lattice is then spanned by p₁, …, p₄ projected along p₀, with sum zero. This is the body-centred lattice A₃*.
2. The nucleon sites are sites of that lattice, and share the symmetry S₄ that permutes these four steps.

A face-centred lattice with this symmetry is c·A₃, spanned by the vectors c(p_i − p_j). Since p₁ − p₂ is primitive in A₃*, c is a positive integer m. The layer spacing is a = 1/√2 and |p₁ − p₂| = √2, so **d = 2m·a**. Neither assumption is given by the model, and nothing found here fixes m. It matters for neighbouring nucleons, since the correction to 1/r at distance d is of relative order (a/d)².

## What stays open

* **The constant.** It scales the field term, so it can be absorbed in the charge. Only the charge in units of it has a meaning, and nothing here fixes that. On main, [9]_q[10]_q is not a unit of ℤ[q^{±1/2}, (q − q⁻¹)⁻¹] (`qInt9_mul_qInt10_not_isUnit_R`), so a coefficient with values in that ring cannot be α. A normalisation that divides by [9]_q[10]_q is needed. Until it is derived, α in the Coulomb term is a ruling and not a result.
* **The field itself** (premise 1): a definition of a potential that can be varied, in addition to the frame coaction.
* **hol.** Inside one nucleon the ruled term has the trace of V³ where the derivation here has a function of distance.
* **The charges** Q = T₃ + B/2 stay the labelled input of the ruling of the same day.

## Literature

* Kaplan and Ünsal 2005, [arXiv:hep-lat/0503039](https://arxiv.org/abs/hep-lat/0503039), section 3.5.2, whose link fields on the A₄* lattice also have a fifth component beside the four of the gauge field: the A₄* lattice in four dimensions is chosen because its S₅ symmetry leaves fewer relevant and marginal operators. `energy_unique` is the exact statement for the abelian quadratic term, over a commutative ring. I read that section only.
* Fulton and Harris 1991 (`fulton-harris1991`): W₄ and its exterior square are irreducible for S₅. Under A₅ the exterior square splits in two, and then a second term, F ∧ F, is allowed; the odd permutations exclude it.
* That gauge invariance and symmetry leave only F² at dimension four is standard in effective field theory. The claim here is the version for this lattice.
