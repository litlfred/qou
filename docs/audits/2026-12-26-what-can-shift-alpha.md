# What can shift 1/α away from its tree value (2026-12-26)

Issue #18438. Follows [the two-loop note](2026-12-23-two-loop-alpha-independence.md). Lean:
`QOU/Electromagnetism/CouplingShift.lean` and `ForwardMotion.lean`, over any commutative ring, no `sorry`.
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

## Update, 2026-12-27: no source found for the constant term

This narrows S1. Lean: `QOU/Electromagnetism/ForwardMotion.lean`, no `sorry`.

**Motion of charges gives nothing, to all orders.** A charge hops between points of spacetime, and each link carries a factor from the
field. The vacuum answers the field only through closed histories, which end where they began (the standard expansion of the
determinant of the hops, not proved here). If every hop is a step of a well-founded order, every closed history has weight zero, for every field
(`no_response`). *Why:* such an order has no closed chain, so no loop is left whose phase could depend on the field. A single closed loop does see the
field (`loop_response`).

The first axiom of `def:quantum-universe` is that the order of braidings is well-founded. To apply it here one
needs two readings, which are not theorems: that this order is time (the paper calls this an interpretation, `prop:braiding-induced-ordering`),
and that each hop is one step of it (the crossing clock, adopted on 2026-12-26 for the first-principles derivation only).

**Creating and removing pairs is not excluded by this,** because each of its steps can go forward in time. But in the paper a pair comes from
*two* photons: the lepton channel of `γ(φ)γ(ψ)` is `φ₀₁ψ₀ + φ₁ψ₀₁` (`def:breit-wheeler-pair-production`), and one photon alone has no term with three
crossings. So creating a pair is of second order in the photon weights, and creating and removing it is of fourth order (by hand). If the weights are
read as the field, this response has no second-order part, so `δ = 0`. The next paragraph but one shows that this reading fails.

| Term of `1/α` | Possible source | Status |
|---|---|---|
| `2/(3π)`, free of `α` | a response of second order in the field | none found: motion gives no shift, harmonic forms have no field energy, and the paper's pairs are not coupled to the field |
| `αH(1 − h²α)` | a response of fourth order, averaged over a fluctuating field | the shape is possible; the coefficient is not computed |
| `cα²` | the same at the next order | not computed |

This does not prove that `2/(3π)` is absent. It says that no source looked at gives it.

**The photon weights are not the field of premise 1.** Proved in Lean for every `q` over any
commutative ring ([`PhotonLocalPhase.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/PhotonLocalPhase.lean),
`no_local_phase`). A field that charges feel must be able to make up for a separate choice of charge phase on each strand. Take one
proton among neutrons on three strands. If `φ₀ + q⁻¹φ₀₁` and `φ₁ + qφ₀₁` are not zero divisors, a photon seen with phases `t₀, t₁, t₂` is again
a photon, with the same value on three protons, only if the three phases are equal. *Why:* every photon commutes with isospin, so it has
the state of isospin 3/2 as an eigenvector; separate phases turn that state into another one. So the reading "weights = field", used for the pairs
above, does not hold for the T₃ part of the charge. The B/2 part is the same on every strand and gives no phase to a crossing (by hand).
Hence the paper's pair production says nothing yet about a response to the field: neither zero nor `2/(3π)`.

**What is missing now, exactly:**

1. *A phase on the links.* The photon element needs a further factor that changes with the charge phase of each strand. Its weights cannot supply it.
   This is the local charge symmetry that the shared baseline (5h) found missing for the bond; it is now shown for the photon too.
2. *How a pair, once made, is removed again, and with which amplitude,* with those phases included. The paper defines the creation only.
3. *That the photon field fluctuates.* For neutral strands the relation `ab − ba = 1` is now derived by summing over strands (PR 20180). That this
   mode is the field of premise 1 is not shown.

The remark `rem:vacuum-polarization-virtual-pairs` speaks of virtual pairs that change the coupling. It gives no amplitude. The ruling of
2026-11-16 excludes virtual photons and does not mention pairs.

**Update, 2026-12-29.** Item 1 can be supplied by a phase on the hop inside each crossing, and the response of one spinless strand of N64 can then be
calculated. It falls as `q` grows, so it is not the constant `2/(3π)` for any set of charges: [note](2026-12-29-charged-strand-response.md).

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
such a quotient is rational (`constant_quotient`), and `π` is irrational. The same holds for `[2]/(8π)`: divide by `[2]`.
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

*Since 2026-12-27:* for motion alone the answer is zero, given the two readings named in the update.

## Limits

* The Lean statements are algebra on a module with a symmetric form. That the photon field of the lattice is such a module is premise 1.
* That "`T₀` multiplies the field energy" uses the ruling, not a derivation; the tree value itself is with another thread.
* The last row of the table uses the variance of an amplitude as `α`, a proposal of the earlier note.

## Literature

Integrating out a field with a quadratic action, and the running of the coupling, are standard: Gell-Mann and Low (1954); Jost and Luttinger (1950) for the second
coefficient. Both are quoted from the audit of 2026-12-04 and were not read again. A web search on 2026-12-26 found no source that
derives a shift of `1/α` from harmonic forms of a surface; it was one search, not a survey.
