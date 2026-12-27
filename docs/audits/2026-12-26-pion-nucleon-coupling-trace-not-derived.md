# The pion–nucleon coupling as a trace of the pion word: not derived (2026-12-26)

Follows [`2026-12-26-pion-decay-constant-not-derived.md`](2026-12-26-pion-decay-constant-not-derived.md)
(PR #20060). That audit found exactly one number missing, which can be taken to be the pion–nucleon coupling
g. This one asks whether main already supplies g as a trace of the pion word between nucleon words.

- Preregistration: [`PREREGISTRATION.md`](../../computations/probes/pion_nucleon_coupling_2026_12_26/PREREGISTRATION.md), committed before the probe.
- Probe: [`trace_probe.py`](../../computations/probes/pion_nucleon_coupling_2026_12_26/trace_probe.py), exact algebra over ℚ(q), with its [witness](../../computations/probes/pion_nucleon_coupling_2026_12_26/trace_probe.witness.json). It reads no measured value.
- Nothing is wired and no paper block changes. No candidate was compared with the measured coupling.

## Verdict

**None of the six readings gives a derived coupling.** The one that behaves like a pion coupling (R5) computes the
nucleon's axial number again. What it cannot supply is the normalisation of the pion state, and that is the
same missing number as before.

## Results

A candidate had to be nonzero for a charge-changing isovector pion (C1), be unchanged when the pion vector is
rescaled (C2), be singled out by main (C3), and use something the ρ does not share (C4). B is the nucleon word
(σ₁σ₂⁻¹)³, σ² the pion word and h = q − q⁻¹.

| | Reading | Outcome | Fails |
|---|---|---|---|
| R1 | pion word on two nucleon strands | four variants, four different functions of q; each connected part is divisible by h; the word never changes a label | C1, C3, C4 |
| R2 | pion word on one strand, other component closed | the scalar (q⁴ + 1)/q on every strand, whatever the nucleon word is | C1, C4 |
| R3 | one charged pion leg | 0 on all three strands | C1 |
| R4 | charged pion absorbed on strand j, emitted from strand i | nine pairs (i, j), nine different functions; at q = 1 only i = j survives, each with 2/3 | C3, C4 |
| R5 | covariant spin–isospin insertion, divided by the pion two-point trace | nonzero and rescaling invariant, but four admissible normalisations give g² = 25/36, 25/108, 25/9 and 25/27 at q = 1 | C3, C4 |
| R6 | isospin exchange part of σ² between two quarks | channel gap q² − q⁻², zero at q = 1; sees isospin only | C4 |

All seven predictions held, with one correction to P5: at general q the R5 element is the axial number of
`axial_over_charge` times 3([3] − 1)/(2q²[3]), so the choice of charge unit enters as well as the two-point
normalisation. At q = 1 that factor is 1 and the element is the classical 5/3.

## Why

**One charged leg gives zero.** B commutes with K = K₁K₂K₃, and the operator X that turns d into u on one strand
satisfies KX = q²XK. By cyclicity, tr(KBX) = tr(BXK) = q⁻² tr(BKX) = q⁻² tr(KBX), so (1 − q⁻²) tr(KBX) = 0.
A closed trace therefore needs either two pion legs or different nucleon states at its two ends.

**The insertion gives the axial number.** With nucleon states at the ends, an isovector spin-one insertion is
determined up to one factor (`prop:nucleon-q-tensor-element`). On the mirror-invariant nucleon its element is
the axial number that `NucleonCovariantAxial.lean` already computes. The ρ's magnetic coupling uses the same
operator, so nothing in it belongs to the pion alone.

**The normalisation is the missing number.** If the pion vector is multiplied by t, the element is multiplied
by t and every closed trace without a pion leg stays the same. Dividing by the pion two-point trace removes t,
but that trace is the size of the insertion at a single point. The physical g is defined with the pion field
normalised at its pole, that is, by the residue of a two-point function that depends on momentum. Main has no
such function for the pion. Setting the residue equal to the closed trace would be a new premise, and it comes
in at least the four versions listed under R5.

So the ratio g/g_A stays free. By Goldberger–Treiman, f·g = g_A·m_N, this is the statement that the decay
constant is free, reached from the other side.

## What would settle it

A pion two-point function on main with a pole at the pion mass, whose residue follows from the model. The tower
gap equation (bean `qou-377n`) is the nearest candidate, but its pivots are free. Choosing among the four R5
normalisations by how close they come to the measured coupling would be a fit.

## Literature

- M. Mozrzymas, [math-ph/0404019](https://arxiv.org/abs/math-ph/0404019): a Wigner–Eckart theorem for tensor
  operators of Hopf algebras, proved with Schur's lemma, with reduced elements computed for a class of tensor
  operators of quantum su(2). It covers the step "one insertion up to one factor". Read from the abstract.
- R. Gupta, Y.-C. Jang, H.-W. Lin, B. Yoon, T. Bhattacharya, [arXiv:1705.06834](https://arxiv.org/abs/1705.06834): lattice QCD extracts g as the residue of the
  pion pole in the induced pseudoscalar form factor, with f_π as an input, or from Goldberger–Treiman with f_π
  again as an input. In both the pion normalisation enters separately from the axial charge. Read through an
  automated summary of the paper.
