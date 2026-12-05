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
Not read in full yet: Kostant 0208048, Alekseev–Meinrenken 0308135, Dąbrowski et al. 0411609.
