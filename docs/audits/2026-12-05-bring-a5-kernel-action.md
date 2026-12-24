# Bring's curve: the A₅ action on the two-dimensional Dirac-twisted kernels

Date 2026-12-05. Follow-up to
[`2026-12-05-bring-flat-twisted-dirac.md`](2026-12-05-bring-flat-twisted-dirac.md)
(the 2⊕2′ lead). Probe: `computations/probes/bring_flat_twisted_dirac/a5_kernel_action.py`,
output `a5_kernel_action_out.txt`. Exact integers, fractions and mpmath only.

## Preregistration (written before the run)

- **P1.** At each A₅-fixed point L of J where θ vanishes, the kernel of the Dirac operator twisted by L
  is H⁰(θ⊗L) of dimension equal to the multiplicity of Θ at L (Riemann–Kempf). The tangent cone is a
  quadric on T_L J ≅ H⁰(K)\*. If that quadric has rank 4, the kernel is one of the two factors of
  its ruling, so A₅ acts on it through one of the two SL₂ factors of SO(4,ℂ).
- **P2.** A₅ has no faithful 2-dimensional linear representation. So the action on the kernel is
  projective, and a genuine representation only of the binary icosahedral group 2I (irreps 2 and 2′).
- **P3.** The two rulings carry inequivalent representations (2 and 2′), because the 4-dimensional
  irrep of A₅ is 2⊗2′, whereas 2⊗2 = 1⊕3.
- **P4 (negative criterion).** If the order-5 invariant tr²/det of the two factors agrees, or if the
  commuting involutions commute in the lift, P2 or P3 fails and the lead is dead.
- **P5.** Whatever the outcome, say whether it gives a doublet structure or a three-valued label.

## Results (N = 7, 30 digits; N = 6 gives the same zeros)

| Item | Result |
|---|---|
| A₅-fixed points of J | 5 (a ∈ {0, 1, 2, 3, 4}·(1,−1,1,−1)/5 up to the printed form), b = 0 |
| θ at them | 1.296, 1.711, **8.3e-31**, **8.1e-31**, 1.711 |
| Zeros | the two points ±2/5, and no others |
| Gradient at a zero | 1.8e-30 (vanishes) |
| Hessian singular values | 44.97, 8.994, 8.994, 8.994: rank 4, so multiplicity exactly 2 |
| Invariance Rᵀ H R = c H over all 60 elements | c = 1 to 3e-28 |
| Factorisation A⊗B = g (up to joint sign) | error 1.2e-29 over all 60 elements |
| Class (order, tr on V) | (1,4) ×1, (2,0) ×15, (3,1) ×20, (5,−1) ×24 |
| \|tr A\|, \|tr B\| by order | 2 (e); 0 (order 2); 1 (order 3); {0.618, 1.618} (order 5) |
| Commuting involution pairs | 15 pairs; A and B both anticommute in all 15, commute in none |
| Order-5 elements (24) | {tr(A)², tr(B)²} = {0.382, 2.618}, A ≠ B in all 24 |

Reading. The kernel at each of the two points is two-dimensional (P1). A₅ acts on it projectively with
anticommuting commuting involutions, so it is a representation of 2I and not of A₅ (P2). The two
rulings carry the two Galois-conjugate icosahedral representations 2 (tr² = 0.382 on order 5) and
2′ (tr² = 2.618) (P3). None of the P4 killers fired.

## Check against the paper (Braden–Disney-Hogg 2208.13692, eqs. (8), (9))

The paper does not print the S₅ symplectic matrices; they live in its notebooks. It does print the
projective action of (12), (34) and (145) on the two copies of P¹ in the quadric. From those
matrices:

- (12)(34) acts as [u:v] ↦ [−v:u] on both factors (exactly, in the probe), as the paper states.
- The order-5 invariant on the first factor's generated group is 0.382 and on the second 2.618.
  This matches my A₅ computation (A has 0.382 on the same elements where B has 2.618).
- Odd elements have det −1 on V in my lattice model (all 60), so they swap the rulings, as the paper
  says of the transposition.

This is an agreement of projective invariants, not an element-by-element identification of my
integral matrices with the paper's labelling of S₅. The paper's homology basis differs from mine
(its Riemann matrix is τ₀M_S with a symplectic change from τ₀M).

## What this does and does not give

- **Doublet structure: yes in the narrow sense.** At the two Z/5 classes ±2, the Dirac-twisted kernel
  is a 2-dimensional projective representation of A₅ (2 of 2I at one class and 2′ at the other).
  That is a doublet of the binary icosahedral group, a finite subgroup of SU(2).
- **It is not the SM SU(2)_L doublet.** Nothing here derives a map from 2I onto the weak SU(2), nor
  matter content. The kernel is flat-bundle data on the curve.
- **Three-valued label: no.** The label is the A₅-invariant flat line bundle, in ℤ/5. The kernel is
  2-dimensional at two of five values and zero at the other three. Reading "three zero values" as
  three generations would be numerology: it would pick the zero set after seeing it.
- **Which kernel carries 2 and which 2′.** Not computed. The Hessian is the same quadratic form at
  L and L⁻¹ (θ is even), so it carries no orientation. Fixing which ruling is H⁰(θ⊗L) needs the
  curve map itself.

## Limits

- τ₀ is taken from the paper and refined from j(τ₀) = −29³·5/2⁵; j(5τ₀) = −12.5 is reproduced.
- Zero test threshold 1e-15 on |θ|, truncation |nᵢ| ≤ 7 and 6 agree.
- The Riemann constant vector is assumed to match the characteristic [0,0] in this basis. The paper
  gives K_a in its own basis as (3,2,−2,−3)/10 + Im(τ₀)(1,−2,−2,1)/10 plus half-integers; the
  change of basis was not carried out. The multiplicity-2 zeros at ±2/5 are consistent with the two
  g¹₃ pencils, which is an independent geometric reason to expect them.

## Cleanup

`period_check.py` is rewritten with exact integers, fractions and mpmath (no numpy, no float64). The
earlier float64 lines flagged on PR 12094 are gone. Outputs `out.txt` and `out_sign1.txt` regenerated.
Kostant 0208048, Alekseev–Meinrenken 0308135 and Dąbrowski et al. 0411609 have since been read in full; see the verification section of `2026-12-05-dirac-induced-characters.md`.

## Follow-up: the S₅-odd action (one parity bit?) — preregistration

Conjecture from the generation thread: the Dirac swap k ↦ −k, the 2 ↔ 2′ swap and L ↦ −L are
shadows of one Z/2. Written before running the odd-element code:

- **Q1.** Under the geometric (sign-twisted, SIGN = 1) action an odd σ acts on the A₅-fixed classes
  a ∈ (1/5)(1,−1,1,−1)·Z/5 by a ↦ −a, hence exchanges the two zeros ±2/5 and so the two kernels.
- **Q2.** σ has det −1 on V, so it swaps the two rulings, and conjugation by σ is the outer
  automorphism of A₅. Prediction: |tr A(σgσ⁻¹)| = |tr B(g)| for all g ∈ A₅, and σ exchanges the
  classes 5A, 5B (tr² 0.382 ↔ 2.618 on the same-label factor).
- **Q3.** If Q1 and Q2 hold, the three swaps are one bit: the quotient S₅/A₅. Q1 is then a statement
  about Z/5 = ker, Q2 about 2I-irreps. It would NOT follow that k ↦ −k of the generation thread (a
  label of a different object) is this bit; that needs that label identified with a in Z/5.
- **Negative criteria.** (i) σ fixes a (action not −1); (ii) σ preserves the rulings (det +1);
  (iii) |tr A(σgσ⁻¹)| = |tr A(g)| on order-5 elements (no 2↔2′ exchange).

### Results (N = 7, 30 digits; `a5_kernel_action_out.txt` §8)

| Prediction | Result |
|---|---|
| Q1: odd σ acts on the five A₅-fixed classes as a ↦ −a, swapping the zeros ±2/5 | **holds** (all five classes; σ(2/5,3/5,2/5,3/5) = (3/5,2/5,3/5,2/5)) |
| σᵀ H σ = c H | c = 1, residual 3e-29, so σ preserves the tangent-cone quadric |
| Q2: σ swaps rulings and conjugation exchanges the two icosahedral irreps | **holds**: \|tr A(σgσ⁻¹)\| = \|tr B(g)\| and \|tr B(σgσ⁻¹)\| = \|tr A(g)\| for all 60 g; the A-trace changes on 24 of 24 order-5 elements |
| Negative criteria (i)–(iii) | none fired |

Reading. One Z/2 = S₅/A₅ does all three things at the level of this curve: it sends L ↦ −L
(exchanging the two kernels), it swaps the two rulings (det −1), and its conjugation on A₅ is the
outer automorphism, which exchanges classes 5A and 5B and so the characters 2 and 2′ (the
√5 ↦ −√5 Galois swap). That supports "shadows of one parity bit" for those three. Scope limits:

- The class L ↦ −L here is the Z/5 flat-bundle label a. The generation thread's k ↦ −k is a label on
  the Dirac side; this probe does not identify the two. If k is the Z/5 class, Q3 follows; if it is
  something else, it does not. That identification is the open step.
- That the odd element exchanges 2 and 2′ follows structurally from det −1 and the outer
  automorphism, so Q2 is a consistency check of the computed factors more than an independent
  surprise. The independent content is Q1 (the action on Z/5 is −1, not trivial) and c = 1.
- Which odd element: all 60 act the same way on Z/5 and on the rulings; the choice of σ does not
  matter, only its class in S₅/A₅.

### Is there a link to the generation thread's F₃ (Prym 3-torsion) classes?

Computed (exhaustive over (1/N)ℤ⁴, N = 2, 3, 5): the A₅-fixed points of J in the 2-, 3- and
5-torsion are 1, 1 and 5 (a-part; the b-part is 1 in each). So J[3]^{A₅} = 0: the only A₅-invariant
torsion is the ℤ/5 used here. Consequences:

- No A₅-equivariant map exists between the ℤ/5 flat twists and the F₃ classes, except zero. The
  F₃ classes are not A₅-invariant, so they are not Dirac twists in the sense of this probe.
- What the two objects can share is only the quotient S₅/A₅ = ℤ/2. That the odd element acts by −1
  on the ℤ/5 classes is computed here. Its action on the F₃ classes is not computed in this probe.
- So a derived link between k ↦ −k and L ↦ −L would be the statement "both are the nontrivial
  element of S₅/A₅ acting by −1". That is true for ℤ/5 (computed) and open for F₃. It is a shared
  symmetry, not an identification of labels, and it does not tie 2/2′ to handedness.

### Closing the link test (result from the generation thread, PR 12108, addendum 10b)

Lean `sigma_carries_Lvec` (no sorry, reported by the generation thread; not re-verified here): any
σ ∈ S₅ carries the A₄-line of index j to the A₄-line of index σ(j), with scalar sgn σ. So the F₃
classes ±L are fixed only by the S₄ stabiliser, where an odd element acts by −1; an element outside
S₄ permutes the five conjugate A₄-lines like five points and does not act on ±L at all.

Conclusion: the parity is **shared, not tied**. Both sides carry the sign character of S₅/A₅ (−1 on
the ℤ/5 Dirac classes, computed here; sgn σ on the F₃ lines, per 12108), but there is no
S₅-equivariant identification of the ℤ/5 classes with the F₃ classes, and the Dirac 2/2′ labelling
adds no orientation beyond that sign. The link test is closed as negative for a tie.
