# What can shift 1/α away from its tree value (2026-12-26)

Issue #18438. Follows [the two-loop note](2026-12-23-two-loop-alpha-independence.md). Lean:
`QOU/Electromagnetism/CouplingShift.lean`, over any commutative ring, no `sorry`.
No measured value is used. The paper's text is unchanged.

**Every result here is given the added photon field (premise 1), which is conditional.** litlfred said on 2026-12-26, 21:55 UTC, that the
photon should come out of the Breit–Wheeler γγ calculation or not at all. If the field is dropped, the algebra
stays true but no longer speaks about `α`, and the three corrections then have no field to come from.

## Question

The paper writes `1/α = T₀ + 2/(3π) + αH(1 − h²α) + cα²`, with `T₀ = q[9][10]`. The first term is given (α is defined
as a normalised trace). Which of the other three follow, given the added photon field?

## Premises

1. The photon field added to the derivation on 2026-12-26 (owner's choice, section 5d of the shared baseline): an abelian field with
   a quadratic, local, symmetric energy (N63, N64, and row 1 of `intro-sm-26-parameters`, which is conditional).
2. Charges couple linearly to it.
3. The tree value `α = q⁻¹/([9][10])` multiplies the interaction of two charges (ruling of 2026-11-22). Equivalently, the
   field energy carries the factor `T₀ = 1/α`.

## Answer

**Given the added field, none of the three follows. With these premises alone the strength is exactly the tree value.**

| Situation | What `1/α` becomes | Lean |
|---|---|---|
| Quadratic field, prescribed charges | `T₀`, with no correction. The interaction is `α` times a number without `α` | `tree_solution` |
| The same field, fluctuating | still `T₀`: the varying part of the action does not contain the charges | `fluctuation` |
| Charged matter responds to the field, to second order in the field | `T₀ + δ`, with `δ` a constant free of `α`, exactly when the response is `δ` times the field energy | `shift_iff` |
| The field fluctuates **and** the matter responds beyond second order | terms in `α`, `α²`, … become possible | `AmplitudeVariance.second_order` (for one amplitude) |

*Why the first two hold:* completing the square moves the field to its value around the charges, and what remains no longer
knows about them.

So the formula needs two statements that nothing given supplies:

* **S1, for the constant term.** The vacuum contains charged matter that responds to the field, and the response is `2/(3π)` times the
  field energy.
* **S2, for the terms in α and α².** The photon field fluctuates, and the matter responds to it beyond second order.

S2 touches the ruling of 2026-11-16 that virtual photons do not exist. In the usual theory the terms in `α` and `α²` are the
ones with photons that are emitted and absorbed again. The one recorded exception is the constant −3/8 of the Lamb shift.

## The zero mode does not give 2/(3π) by the paper's mechanism

`photon-ir-zero-mode-bring-mechanism` takes the shift from the harmonic one-forms of Bring's surface, `b₁/Area = 8/(12π)`.
Harmonic forms have no curvature, so their field energy is zero. Under the premises above:

* a shift of `1/α` is a multiple of the field energy, so it vanishes on them (`shift_kills_kernel`);
* a second-order response that lives only on the harmonic part leaves the field of every charge unchanged
  (`kernel_response_silent`), and is a shift only if the shift is zero (`kernel_response_no_shift`).

The ratio `b₁/Area` stays a theorem. What fails is the step from it to `1/α`, within a quadratic theory. Not excluded: a response beyond second
order, averaged over the harmonic forms, could change the coefficient of the field energy. That is not
computed here, and the zero-mode blocks of the paper do not state it.

## Where π can come from

Treat `q` as a variable. Then `2/(3π)` is not a quotient of two polynomials in `q^{1/2}` with rational coefficients: a constant that is
not rational is never such a quotient (`constant_not_descend`, with `π` irrational). The same holds for `[2]/(8π)`: divide by `[2]`.
Hence traces, crossing values, the Haar integral of a polynomial in the generators with rational coefficients, and
divisions of these cannot produce either term. A step with an integral over a continuous space, or an infinite sum, is needed. This is about `q` as a
variable; at one real value of `q` it says nothing.

## A coincidence, not to be used

For one Dirac particle of unit charge the ordinary theory gives a response `(2/(3π)) ln(Λ/m)`, with `Λ` a cutoff. Its coefficient is the
paper's constant term. This was noticed on 2026-12-04 (`2026-12-04-em-mass-conjecture-tests.md`, section 6), where the next term
was shown not to match. To read S1 this way one needs `ln(Λ/m) = 1`, which nothing gives. It is not evidence for the formula.

## What would settle S1

A calculation, not a search: put the paper's charged particles in the photon field of premise 1 and compute the part of their energy that is
quadratic in the field. This needs (a) which charged states fill the vacuum, (b) how they move from site to site, and
(c) their mass in units of the lattice spacing. The shared baseline lists (b) as missing. (a) and (c) are not given there either.

## Limits

* The Lean statements are algebra on a module with a symmetric form. That the photon field of the lattice is such a module is premise 1.
* That "`T₀` multiplies the field energy" uses the ruling, not a derivation; the tree value itself is with another thread.
* The last row of the table uses the variance of an amplitude as `α`, a proposal of the earlier note.

## Literature

Integrating out a field with a quadratic action, and the running of the coupling, are standard: Gell-Mann and Low (1954); Jost and Luttinger (1950) for the second
coefficient. Both are quoted from the audit of 2026-12-04 and were not read again. A web search on 2026-12-26 found no source that
derives a shift of `1/α` from harmonic forms of a surface; it was one search, not a survey.
