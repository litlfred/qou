# Weak couplings: which inputs can be derived (gap 12, qou-wk5c)

Follows [the 23 December note](2026-12-23-weak-comparison-and-derivation-gap.md). No scored value, paper text or
conjecture changes. The closed forms were derived by hand and compared with the lattice value before the check
script was written, so this is not a blind test. Nothing was chosen by that comparison.

Lean: [`NucleonCovariantAxial.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonCovariantAxial.lean),
[`CabibboTwoSectorTexture.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CabibboTwoSectorTexture.lean).
Exact check on the 64-dimensional spin and isospin space:
[`verify.py`](../../computations/probes/nucleon_covariant_one_body/verify.py).

The owner chose on 24 December to merge the proofs and keep the score on the classical 5/3.

## 1. The premises, before and after

| Premise | Before | Now |
|---|---|---|
| The 5/3 in g_A | classical quark-model input, constant in q | computed at every q: ([3]^2+1)/([3]([3]-1)), from two premises (section 2) |
| The depletion [3]/[2]^2 in g_A | closure-trace weight, assumed | unchanged, still assumed |
| Cabibbo parameter h/[2] | separate premise | one equation between the two steps of the CKM texture conjecture (section 3) |
| Magnetic operator | undeformed one-body operator, assumed | the covariant one-strand operator is excluded as the magnetic operator (section 4) |

## 2. The nucleon's axial coupling at every q

**Prior work here.** The nucleon state is the unique vector fixed by the mirror braid action, spin by sigma_i and
isospin by its inverse (`computations/probes/ga_qcg_state_derivation`). That probe also moved single-strand
operators along the braid and got three different answers, one per starting strand. The operator it moved,
sigma_z, is not covariant.

**What is new.** With the coproduct Delta E = E x K + 1 x E and the left adjoint action, the inner factors of
ad_x(A x 1 x 1) collapse to the counit, so an operator on the first strand is covariant exactly when it is
covariant on V. That leaves Z = diag(1/q, -q), the operator of `prop:nucleon-q-tensor-element`. The one-strand
operators on the other strands are its braid transports. Every transport has the same expectation in a
mirror-invariant state (`transport_expectation`, `crossOne_selfAdjoint`, `crossTwo_selfAdjoint`). So the starting
strand is no longer a choice.

**The value.** Put strands 2 and 3 in the symmetric or the antisymmetric channel. Mirror invariance gives the two
channels equal weight at every q. Relative to a free quark, strand 1 reads 1 in the antisymmetric channel and
-1/[3] in the symmetric one. So, relative to a free quark,

- isospin charge, and also spin: (1 - 1/[3])/2
- axial element: (1 + 1/[3]^2)/2
- **axial over charge: g = ([3]^2 + 1)/([3]([3] - 1))**, which is 5/3 at q = 1 (`axial_over_charge`, `axial_classical`).

Dividing by the isospin charge is the usual definition g_A/g_V. It fixes the normalisation of the strand sum.
The value depends on q only through [3], so the opposite coproduct gives the same number.

**Premises used:** (i) spin and flavour statistics is invariance under the mirror braid action; (ii) both the axial
and the isospin current are covariant one-strand operators. Neither is derived here.
[The remaining gaps](2026-12-24-weak-coupling-remaining-gaps.md), section 3, lists which parts the paper already gives.

**Numbers at the proton q0 (comparison only, lattice 1.263(10)).**

| Reading | g_A | against lattice |
|---|---|---|
| 5/3 times depletion (scored row) | 1.25450 | -0.67 % |
| derived g = 1.65007, no depletion | 1.65007 | +30.6 % |
| derived g times depletion = ([3]^2+1)/([3]^2-1) | 1.24201 | -1.66 % |

- The deformation moves 5/3 by only 1 %, so it cannot supply the depletion. That factor needs its own reason.
- The third row uses one premise fewer than the first (no classical 5/3 at q0), and fits less well. If the scored row
  used it, the outer-corrected neutron lifetime would go from about 916 s to about 931 s.
- It would also break the relation 5/|V_ud|^2 = 48 g_A - 55, which uses the constant 5/3.

## 3. The Cabibbo clause is a case of the CKM texture conjecture

`conj:common-scale-skew-cayley-ckm-texture` has an imaginary step i a in the up sector and a real step b in the down
sector. For two generations (`mixing_two_generation`):

|V_us|^2 = 4 [(a^2+b^2)(1+a^2 b^2) - 4 a^2 b^2] / ((1+a^2)^2 (1+b^2)^2).

- At leading order this is 4(a^2 + b^2). The Cabibbo clause 4h^2/[2]^2 is therefore the statement
  **a^2 + b^2 = (h/[2])^2**. The factor 4 is a consequence, and the two conjectures share one open input: the step sizes.
- At a fixed a^2 + b^2 <= 4, splitting the step between the sectors only lowers |V_us| (`splitting_lowers_mixing`).
  So with this parameter |V_us| is at most 2x/(1+x^2) with x = h/[2], which is 0.20570 at q0 (0.2243 measured, -8.3 %).
  **No split between the up and down sectors closes the row.** The step size itself, or a third-generation
  contribution, has to change.

## 4. The magnetic moments exclude the covariant operator

*Corrected the same day: this holds only for elements read as absolute numbers. Read per unit of isospin charge, the
convention drops out; see [the remaining gaps](2026-12-24-weak-coupling-remaining-gaps.md), section 2.*

Take the isovector moment to be the same covariant operator, and fix the charge operator by the nucleon charges 1
and 0. Then mu_p/mu_n = (1 + 3 q^(-2) g)/(1 - 3 g), and the opposite coproduct has q^2 in place of q^(-2). At q0
these are -1.270 and -1.797 (measured -1.4599). The answer depends on a convention with no physical meaning, because
the covariant operator gives proton and neutron elements in the ratio -q^2 instead of -1. So it cannot be the
magnetic operator. g_A escapes this because it is a ratio of two elements of the same kind. This part is a short hand
calculation, not in Lean.

## 5. Still open

1. Why the axial current carries the closure weight [3]/[2]^2.
2. The two step sizes of the CKM texture; their sum of squares must also exceed (h/[2])^2 to reach the measured |V_us|.
3. The magnetic operator: it must have opposite proton and neutron isovector elements at every q.
4. A derivation of the mirror statistics premise from the nucleon's braid.

## Literature

- Rittenberg and Scheunert, *Tensor operators for quantum groups and applications*, J. Math. Phys. 33 (1992) 436 (cited from memory; title confirmed by search):
  tensor operators under the adjoint action, and why operators on different factors need the R-matrix.
- [Klein-Kreisler and Ruiz-Altaba, hep-ph/9612303](https://arxiv.org/abs/hep-ph/9612303), q-deformed quark model, and
  [Gresnigt and Gillard, arXiv:1703.08499](https://arxiv.org/abs/1703.08499), octet moments with deformed flavour.
  A web search on 24 December (titles and listings only) found no formula of the form in section 2.
- [FLAG 2024, arXiv:2411.04268](https://arxiv.org/abs/2411.04268): the lattice value.
