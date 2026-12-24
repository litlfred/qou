# Muon g − 2: braid-preserving deformations and the second-order lepton terms

2026-12-18. Owner card "Which derivation next for the muon anomaly?": "Both", meaning (1) a
first-order deformation that keeps the braid relation for every ε, and (2) the second-order
coefficients for e, μ, τ. Follows `2026-12-18-muon-g2-sign-and-size.md`.

Lean: `QOU/StandardModel/CupLineWordArtefacts.lean` (ring-first; `lean -DautoImplicit=false`
exit 0, no sorry). Probes (exact sympy): `computations/probes/muon_g2_2026_12_18/V4-word-artefacts/`.
No measured value is used and nothing is fitted.

## 1. Literature
- Drinfeld–Kohno: the first-order part of a quantum R-matrix, R = 1 + ħ r + …, obeys the
  infinitesimal braid relations, so it is a genuine braid-preserving deformation (V. G. Drinfeld,
  *Quasi-Hopf algebras*, Leningrad Math. J. 1 (1990) 1419–1457; T. Kohno, *Monodromy
  representations of braid groups and Yang–Baxter equations*, Ann. Inst. Fourier 37 (1987) 139–160).
- The electron identity used below is `LeptonGFactorTree.lean` (PR 15587).

## 2. Braid-preserving deformations give no electron anomaly
- **Fixed loop value.** With d fixed, σ = a + b e satisfies the braid relation only on
  a² + abd + b² = 0. That is b/a ∈ {roots of x² + dx + 1}, which is discrete. So the only continuous
  braid-preserving deformations at fixed d are rescalings σ ↦ λσ, and those leave V = σ₀σ₁⁻¹
  unchanged. Any genuine deformation must move d, that is, q.
- **Any deformation.** For any ring A (dual numbers, power series in a coupling, …), any σ₀ and any
  unit σ₁ obeying the braid relation, `LeptonGFactorTree.electron_magnetic_response_eq_trace` gives
  tr(eV) = tr(e) for every cyclic trace. So every braid-preserving deformation, Drinfeld–Kohno's
  included, gives g_e = 2 exactly, to all orders.
- **Consequence (theorem-level).** Schwinger's term cannot come from the trace-ratio readout
  tr(ℓV)/tr(ℓ) of any braid-group representation. A nonzero one-loop electron anomaly needs either
  a readout that is not this trace ratio, or a deformation that breaks the braid relation.

## 3. The cup-weighted line is not a group representation, and its coefficients count letters
The line σ^{±1} = α^{±1} + εβ_± e (V1, scheme W):
- breaks the braid relation already at first order (the defect is εa²b(e₀ − e₁), exact sympy);
- has σσ⁻¹ ≠ 1 at first order: the first-order part is (βα′ + αβ′)e = −d·e (`first_sigma_inv`);
- has a first-order trace that counts letters, t(first X) = Z(X)·Σ_letters w·tₑ
  (`trace_F_letters`). A balanced vertex with n letter pairs gives −n under the Markov trace. The
  conjugate σ₀Vσ₀⁻¹ gives twice V's value (`trace_F_Vconj`). So the first-order coefficient depends
  on which word represents the photon, not only on the braid.

## 4. Second order
Exact, Markov trace, q generic. The ε² coefficient of ρ splits as
t(G_V)/t(1) + Cov(F_ℓ, F_V)/Z_ℓ, where Cov(x, y) = t(xy)/t(1) − t(x)t(y)/t(1)².
The formula is verified exactly for e, μ, τ.

| lepton word | universal part | lepton part | total at q = 1 |
|---|---|---|---|
| e = σ₀σ₁σ₀ | 1/[2]² → 1/4 | → 9/4 | 5/2 |
| μ = σ₀⁴σ₁⁻¹ | 1/[2]² → 1/4 | → 15/4 | 4 |
| τ = σ₀⁶σ₁⁻¹ | 1/[2]² → 1/4 | → 21/4 | 11/2 |

At q = 1 the lepton part is 3·(word length)/4. **These are word artefacts.** For the same braid
written as a longer word, the value changes:
- σ₀σ₁σ₀σ₀σ₀⁻¹ = e gives 4, not 5/2;
- σ₀⁴σ₁⁻¹σ₁σ₁⁻¹ = μ gives 11/2, not 4.

So the second-order "lepton terms" are not invariants of the leptons, and cannot be derived as
lepton properties on this line.

## 5. Status
| statement | status |
|---|---|
| braid-preserving deformations at fixed d are rescalings | elementary (stated) |
| every braid-preserving deformation gives g_e = 2 to all orders | theorem (Lean, PR 15587) |
| the cup line breaks σσ⁻¹ = 1 and the braid relation at first order | theorem (Lean) + exact sympy |
| first-order coefficient counts letters; the conjugate vertex doubles it | theorem (Lean) |
| second-order coefficients 5/2, 4, 11/2 | exact computation; word-dependent, not lepton invariants |

What is left: a readout that is not the trace ratio (for example the non-trace per-cup functional
from the sign-and-size audit, applied to a genuine braid representation), or a principled non-braid
deformation whose coefficients are braid invariants.
