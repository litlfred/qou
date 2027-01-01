# One q for the strands V and W

1 January 2027. No measured value is used. v and w are the q of the weak strand V and of the colour strand W.

- **Lean**: proved over a commutative ring without `sorry`, in `BraidKnotOctonion/SharedQ.lean` unless another file is named.
- **By hand**, **computed** and **on main** are marked.

**Outcome.** The axioms S0 to S2 did not give w = v. Carl added it to S0 by a tap on a decision card (20:56 UTC): "The self-crossings of V and W satisfy the quadratic
relation with the same q, the aether deformation parameter." No number changes, because every formula already used one q.

**Wording since 21:28 UTC.** S0 now says "V and W are coherent: one q, the aether deformation parameter, serves for both crossings", by a second tap. The general notion is `def:coherent-strands`, with `prop:coherent-strands` (**Lean**, `QOU/StandardModel/CoherentStrands.lean`):

- The crossing ratio of a Hecke strand is t = q². Strands are coherent when their ratios agree.
- Ratios pull back along every ring map, so coherent strands stay coherent. The coherent part of a family lives over R/(t_i − t_j).
- A line that acts by scalars does not change the ratio.
- Coherent strands have one common q, because a crossing knows q only up to a unit with square 1. So the new wording has the same content as the sentence above, and item 1 below is exactly coherence.
- A quantum observable universe is not asked to have coherent strands.

**The axiom in Lean.** `QOU.StandardModel.Axioms` has the field `one_q`: there is a unit q for which both crossings have two eigenvalues.

- *It can be satisfied.* `exists_standardModel` and `exists_standardModel_objects` now use the datum `oneQDatum`, with q = s⁶ on both strands. Before, their model had q = s² on V and q = s³ on W.
- *It is not implied by the rest of S0.* `split_with_two_q`: with q = s² and q = s³ the line and the two strands are elementary and split, with trivial determinants and two-eigenvalue crossings.

## Why the clause is needed, and its reason

Without the clause the axioms do not force w = v, and one sentence of the paper says so: "Distinct Hecke strands in the same category may carry different scalars r and q" (`def:hecke-strand`). S0 uses that definition for both strands.

Carl's reasons become exact on the quark strand V ⊗ W:

1. **One phase (chirality and Stokes).** Exchanging two quarks in an antisymmetric state multiplies it by −w/v or by −v/w, depending on which of the two strands carries the antisymmetry. The two numbers differ by the factor (w/v)². They agree exactly when w² = v² (**Lean** `quark_one_phase_iff`). A common factor in the crossing does not change this (**Lean**).
2. **The mirror value fails.** For w = 1/v the two numbers agree only if v⁴ = 1 (**Lean** `mirror_excluded`). So this single condition contains the chirality.
3. **The sign.** Over a domain w = ±v is left (**Lean** `one_phase_domain`). For v, w > 0 it is w = v (**on main**, `quark_mixed_degeneracy_iff_eq`).

## Stability: what happens to three quarks

Build the states of several quarks so that the exchange symmetry of the V parts and of the W parts is tied together, symmetric with symmetric, or symmetric with antisymmetric (the exclusion principle). If the loop values of V and W have different squares, every three-quark state of mixed symmetry is killed by the difference 1/[2]_v² − 1/[2]_w²; if that is a unit, they are all zero (**Lean** `mixed_state_dies`, `mixed_state_zero`, `complement_law`).

| | symmetric three-quark states | antisymmetric |
|---|---|---|
| w = ±v or ±1/v | 56 | 20 |
| two other values | 40 | 4 |

**Computed**, exact ranks modulo one prime at sample values; the script is not part of this change. 56 and 20 are the ordinary counts for six states.

This condition alone allows w = ±v^(±1): `loop_sq_iff` (**Lean**) says the squares of the loop values agree exactly when (w² − v²)(w²v² − 1) = 0. Counting states does not see chirality; the phase in item 1 does.

It is a statement about states built from V and W alone. Spin is not in it, so it does not say that the proton fails to exist.

## Which axiom decides it

| Axiom | Does it compare v with w? |
|---|---|
| N0, N1, N2, W2, W3 | No. Each is asked of one strand. W3 says that one full turn of a strand around itself is not the identity, so it does not even tell q from 1/q. |
| W0, W1 | No. |
| S0 without the new clause | No. It asks for two Hecke strands, each with its own r and q. |
| S1, S2 | No. They fix charges and the number of copies. |

The model with q = s² and q = s³ satisfied all of them (**Lean**, until this change). The condition it fails is item 1, on the object V ⊗ W.

## Non-abelian Stokes

- A surface law with a central scalar v for V tiles and w for W tiles is consistent for every pair of units (**Lean** `tiles_assoc`, `tiles_V`, `tiles_W`). So Stokes for V and W separately ties nothing.
- For a quark surface the exchange must be one scalar. With v ≠ w it is known only up to (w/v)². This is Carl's "undefined by scalar", and it is item 1 again. So what makes the centre single is the quark strand itself.

## The line L

- A tower of charges ties only powers of λ, the factor of one full turn of unit charges. It contains neither v nor w, so by itself it gives no equality (by hand).
- It is needed for the stronger rule "one channel for all five strands", which the paper already names as a premise (`rem:weak-mixing-angle-what-is-missing`). If V and W have one pair of crossing factors, then v² = w² (**Lean** `one_channel`).
- Without L that rule forces q = 1 (**Lean** `charge_line_needed`). With charges of ratio 3 to 2 it gives λ¹⁵ = q (**Lean** `charge_line_fixes`, as the 30th power of a half turn). So Carl is right that L must act differently on V and on W.

## "q₀ would need two values"

The paper says in words that there is one parameter (the introduction: "a single real parameter q > 1"; Volume 3: "The model has one free parameter"). `def:aether-parameter` defines it from the loop value of V only. None of these is an axiom, and none mentions W.

| Link | Status |
|---|---|
| One parameter | In the prose, not in an axiom |
| One parameter gives w = ±vⁿ | By hand, if the vacuum ring is ℤ[δ] and w lies in ℤ[v, 1/v] |
| n = ±1 | By hand, if W generates the same extension: a new assumption |
| Sign | Proved for positive values |
| Inverse | Proved from item 1: a new assumption |

Item 1 alone replaces the second, the third and the last link.

## The clause and the quark condition

The clause implies item 1. Item 1 says w² = v². This gives one common q after changing the sign of r and q together for one strand, which does not change its crossing (**Lean** `HasTwoEigenvaluesAt.sign`). The clause speaks of the q of the crossings. `def:aether-parameter` finds q from the loop value of V; the two descriptions agree up to the sign convention for the loop.

## What one q gives

- V's root of q and W's root of q come from one sixth root of q; the page on the root of q now names S0 for this.
- For sin²θ = 3/8 it removes one of the two assumptions. One common scale for the five strands stays assumed.
- On the page on the nuclear bond, "the weak strand has the same q as W" now refers to S0.
- No number changes, because every formula already uses one q.
- **The 211 ppb gap:** a separate q for W can't be used to close it. The comparison then tests the two mass laws together with their choices (the volume in the muon law, the 12 in the proton law). It does not test the shared q.

## Literature

- Phung Ho Hai, *Realizations of quantum hom-spaces, invariant theory and quantum determinantal ideals*, arXiv math/0005090: the algebra built from two Hecke crossings. Abstract read, not the paper.
- Majid and Markl, *Glueing operation for R-matrices*, arXiv hep-th/9308072: joining two Hecke crossings into one. Main already quotes their Theorem 2.7.
- Two short searches did not show the statement that unequal q kills the mixed states. That is no proof that it is new.
