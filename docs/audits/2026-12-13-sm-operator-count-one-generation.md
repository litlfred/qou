# One-generation Standard Model operator count without derivatives (2026-12-13)

Refs #13834, PR #14083. Thread: Count SM operators by Hilbert series.

## Literature first
Henning, Lu, Melia, Murayama, arXiv:1512.03433 (Hilbert series, one generation: d=2: 1,
d=4: 7, d=5: 2, d=6: 84 including derivative operators). Grzadkowski, Iskrzynski, Misiak,
Rosiek, arXiv:1008.4884 (Warsaw basis, class by class). The method and the numbers are known
external results; this is a reproduction on QOU's own Lean weight-list machinery, as a check
of that machinery before it is pointed at the 36-row catalogue.

## Expected values (written from the Warsaw basis before the dimension-6 run)
One generation, operator and conjugate counted separately, no derivatives:
X³ 4, φ⁶ 1, ψ²φ³ 3+3 = 6, X²φ² 8, ψ²Xφ 8+8 = 16, ψ⁴ 5+7+8+(5+5)+(4+4) = 38
(the last two brackets: (L̄R)(R̄L)/(L̄R)(L̄R) and B-violating, with conjugates).
Total 73; without field strengths 45. Adding the derivative classes φ⁴D² (2) and ψ²φ²D (9)
gives Henning's 84.

## Result
Script `computations/standard_model/sm_operator_count_eval.lean` (Lean evaluation, exact
integers): weights (2j_l, 2j_r, 2t₃, 6Y, SU(3) exponents), fermions by exterior powers,
bosons by symmetric powers, Weyl functional of SU(3)×SU(2)_W×SU(2)_l×SU(2)_r×U(1) (48 signed
multiplicities; general form `Alternant.ct_weyl_eq_signed_sum`).

| Dimension / class | computed | literature |
|---|---|---|
| d=2 (H†H) | 1 | 1 |
| d=4 (Yukawas + conjugates, quartic) | 7 | 7 |
| d=5 | 2 | 2 (Weinberg + conjugate) |
| d=6 ψ⁴ | 38 | 38 |
| d=6 ψ²φ³ | 6 | 6 |
| d=6 φ⁶ | 1 | 1 |
| d=6 ψ²Xφ | 16 | 16 |
| d=6 X²φ² | 8 | 8 |
| d=6 X³ | 4 | 4 |
| d=6 Xφ⁴ | 0 | 0 |

All agree. d=6 without derivatives: 73 (45 without field strengths).

## Status of each number
- Kernel-checked in Lean (`QOU/MathlibExt/FermionWeights.lean`): the {L, L̄, H, H̄} sector at
  d=5 (= 2) and the Weinberg invariant (= 1).
- Evaluated, not kernel-checked: the full table. `decide +kernel` on the full lists runs out of
  memory (ψ²φ² alone has 17,700 weights; ψ⁴ about 487,000). `native_decide` is not used.
- The general theorem behind the functional is proved (`WeylAlternant.lean`).

## What this does not do
More than one generation, and the comparison with the 36-row catalogue. Completeness of the catalogue
stays a hypothesis (`CatalogueIsInvariantBasis`); nothing here is Derived.

## Derivative classes: expected values (preregistered before the run)
Method: Henning et al. §3–4. Single-particle modules are conformal characters with the
equations of motion removed: at derivative order k a scalar carries Lorentz rep (k/2, k/2), a
left-handed fermion ((k+1)/2, k/2), a left-handed field strength ((k+2)/2, k/2) (right-handed
fields swap l and r). Integration by parts is the factor 1/P = ∏_v (1 − D x_v) over the four
weights v of the vector rep. ΔH corrections are nonzero only at d ≤ 4, so d = 5, 6 are compared
and d = 4 derivative classes are reported but not compared.
Expected, one generation, conjugates counted separately:
- d=6: φ⁴D² 2 (Q_H□, Q_HD); ψ²φ²D 9 (seven Hermitian + Q_Hud and its conjugate);
  every other derivative class 0 (φ²D⁴, ψ²φD², ψ²D³, Xφ²D², X²D², Xψ²D, XφD³, φ³D³, …).
- d=5: every derivative class 0.
- d=6 total 73 + 2 + 9 = 84.

## Derivative classes: result
Script `computations/standard_model/sm_operator_count_derivatives.py` (Python, exact integers,
an independent re-implementation of the Lean evaluation; 13 s). It reproduces the seven
no-derivative classes above and every preregistered value:

| Class | computed | expected |
|---|---|---|
| d=6 φ⁴D² | 2 | 2 |
| d=6 ψ²φ²D | 9 | 9 |
| d=6 φ²D⁴, ψ²φD², ψ²D³, Xφ²D², X²D², Xψ²D, XφD³, φ³D³, X²φD, Xφ³D, φ⁵D | 0 each | 0 |
| d=5 ψ²φD, φ³D², XφD², φD⁴, Xφ²D, φ⁴D | 0 each | 0 |
| **d=6 total** | **84** | **84** (Henning et al.) |

Reported, not compared: d=4 φ²D² gives −1 and ψ²D gives −5. These are the known ΔH terms of
Henning et al. §4 at d ≤ 4: the kinetic terms, which the conformal-character integrand
subtracts and ΔH adds back. They are not a defect of the count.

Status: evaluated, not kernel-checked. The equations-of-motion quotient and the
integration-by-parts factor are used as stated in Henning et al. (a cited external result);
QOU has no Lean proof of either.

## Preregistration: total-momentum regularity (2026-12-13, before any attempt)

Claim to attack. For n particles, let A_n be the image of the spinor-helicity map
P_{i,αα̇} ↦ λ_{i,α} λ̃_{i,α̇} (equivalently, the ring of momentum polynomials modulo
P_1², …, P_n², by `segre_eq_zero_iff` and its n-particle extension). The four total
momenta P_μ = Σ_i P_{i,μ} form a regular sequence on A_n for n ≥ 3, and fail to for
n ∈ {1, 2}. The failures are the ΔH corrections of Henning–Lu–Melia–Murayama §4.

Route. Order the ideal as total momenta first. Each step is the kernel of a map into a
domain, so regularity reduces to the image being nonzero; the order is free because
the codimension depends only on the final ideal.

What would count as a negative. Any n ≥ 3 at which a total momentum component is a
zero divisor modulo the earlier ones, or a failure at n = 1, 2 different from the
ΔH terms. Either is reported as found; the exception set is not adjusted afterwards.

Not claimed. Completeness of the SM operator basis stays a hypothesis class; nothing
here is a Derived row.

### Result of the preregistered test (numerical, run after the preregistration)

Probe: `computations/probes/sm_operator_count/total_momentum_regularity_probe.py`.
It compares the Hilbert function of A_n/(P_μ) with the coefficients of H_{A_n}(t)(1−t)⁴,
which is what a regular sequence of four degree-1 elements gives. Exact integer
arithmetic, ranks modulo the prime 32003.

| n | degrees | A_n/(P) | H_{A_n}(1−t)⁴ | verdict |
|---|---|---|---|---|
| 1 | 0–4 | 1, 0, 0, 0, 0 | 1, 0, −1, 0, 0 | fails (preregistered) |
| 2 | 0–4 | 1, 4, 9, 16, 25 | 1, 4, 8, 12, 16 | fails (preregistered) |
| 3 | 0–6 | 1, 8, 33, 96, 225, 456, 833 | same | match |
| 4 | 0–4 | 1, 12, 74, 316, 1059 | same | match |
| 5 | 0–3 | 1, 16, 131, 736 | same | match |

The exception set is exactly the preregistered one, {1, 2}. Scope: finitely many degrees,
and a rank mod p bounds the rational rank only from above, so this is evidence for the
claim, not a proof of it. The proof route (A_n is a normal toric ring, hence
Cohen–Macaulay by Hochster 1972, so a dimension drop of 4 forces regularity) needs
Cohen–Macaulayness, which Mathlib does not have; the direct proof in the update below avoids it.

### Lean status after the preregistered test (2026-12-13)

| step | Lean | status |
|---|---|---|
| mass-shell quadrics `P_1², …, P_n²` regular, every `n` | `isRegularSeq_pSqSeq` (MassShellRegular.lean) | proved |
| total momenta regular on the mass shell, `n ≥ 3` | `totalMomentumRegular`, instance `TotalMomentumRegular K (k + 3)` (TotalMomentumProof.lean) | proved (2026-12-13); replaces the cited Hochster 1972 / Hochster–Roberts 1974 step |
| exceptions `n = 1, 2` | `not_isRegularSeq_one`, `not_isRegularSeq_two` | proved |
| mass shell `(P_1², …, P_n²)` is prime, every `n` | `massShell_isPrime` (MassShellPrime.lean) | proved: kernel of the spinor-helicity map, one particle at a time |
| on-shell count with IBP, `(1 − t²)ⁿ ∏(1 − P_μ)` | `codim_onShell_ibp`, `codim_onShell_ibp_of_three_le` | proved; no regularity hypothesis for `n ≥ 3` (only `K` a domain) |

So integration by parts for massless scalars rests on field content (see the update below). The two
exceptions in the preregistration are machine-checked. Completeness of the SM basis stays a
hypothesis class; nothing here is a Derived row.

**Update (2026-12-13): the Hochster citation is replaced by a proof.** Mathlib has no
Buchberger criterion and no Cohen–Macaulay theory, so the proof is direct. (1) The mass shell is
prime, as the kernel of the spinor-helicity map (`massShell_isPrime`). (2) Solve particle `0`'s
momentum for the total momentum `y`; its quadric becomes `F = (y₀ − s₀)(y₃ − s₃) − (y₁ − s₁)(y₂ − s₂)`
over the domain `T = A/massShell(n − 1)`, with `s` the other particles' total momentum. Over a
domain, a variable is a nonzerodivisor modulo `F` and the earlier variables as soon as `F` with
that variable and the earlier ones set to zero is nonzero (`mem_span_of_mul_X_mem`). The four
steps need `s₀ ≠ 0` and `s₀s₃ − s₁s₂ ≠ 0` in `T`; both hold at one on-shell point with null momenta `(1,0,0,0)` and
`(0,0,0,1)` on two other particles. The second needs two other particles, which is where `n ≥ 3`
comes from. Integration by parts for massless scalars now rests on field content alone. The
Hochster papers stay cited in `TotalMomentum.lean` as the classical route, not as a premise.
Completeness of the SM basis is still a hypothesis class; nothing here is a Derived row.
