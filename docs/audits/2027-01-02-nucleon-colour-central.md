# A nucleon's colour Hamiltonian is central (2027-01-02)

Lean: [`QOU/Audit/NucleonColourCentre.lean`](../../folio/quantum-observable-universe/lean/QOU/Audit/NucleonColourCentre.lean)
(elementwise, commutative rings, no `sorry`). This follows up row 19 of the Selected list, the
two-nucleon start value, from [`2027-01-01-three-selected-choices-cut.md`](2027-01-01-three-selected-choices-cut.md).
No number moves, no accuracy row changes, and no alternative is chosen by its miss.

## Literature

Seminormal form of the Hecke algebra H₃ and its centre (spanned by the central idempotents, with the full
twist acting by a scalar on each irreducible): A. Ram, *Seminormal representations of Weyl groups and
Iwahori–Hecke algebras*, Proc. London Math. Soc. (3) 75 (1997) 99–133; C. Kassel and V. Turaev, *Braid
Groups*, Springer GTM 247 (2008), §4.

## 1. The rule

A nucleon's own colour Hamiltonian H₀ commutes with the nucleon's own braiding, so it lies in the centre
of H₃. This is the rule the audit names; it is not yet adopted as a ruling of the model.

## 2. What the rule does

On the block [2,1], take R₀ = diag(q, −q⁻¹) and R₁ with off-diagonal entry b ≠ 0 (seminormal form).
An operator commuting with both is scalar there (`offdiag_zero`, `diag_scalar`).

- **G1 is excluded.** G1 = R₀ + R₁ + 2q⁻¹ does not commute with R₀: the (0,1) entry of the commutator is
  b(a₁ − a₀) ≠ 0 (`generatorSum_not_central`). On [2,1] its eigenvalues are q − 1 + q⁻¹ and q + 1 + q⁻¹.
- **A central gap is one scalar times the twist.** The full twist (R₀R₁R₀)² is 1 on [2,1], q⁻⁶ on [1³] and
  q⁶ on [3]. Two nucleons meet only [1³] and [2,1], so a central H₀ vanishing on the singlet is
  a·(twist − q⁻⁶) (`central_gap_is_twist`). G2 is the case a = 1/(q − q⁻¹).

## 3. What is left

The normaliser a. Its classical limit is fixed by the Casimir 3; its q-form is not. So the rule cuts the
choice from "G1 or G2" to "the q-form of one scalar".

## 4. What would move if the rule were adopted

Adopting it (with the γγ bond ruling and the E₀ chart) gives a start value of 0.081 keV against the
2.265 MeV cell now used. That would move the Table 3.2a rows M3a, M5a, Hall–Post and unrestricted Jacobi,
the ⁴He K₄ mass row and the B₄/B₂ assessment. The owner chose to leave them as they are (card, 2027-01-02).
