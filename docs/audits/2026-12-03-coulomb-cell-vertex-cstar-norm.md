# The Coulomb cell c and the C*-norm of one γγ vertex

**Date:** 2026-12-03 · **Thread:** "Derive the Coulomb cell radius c" · **Follows:** #11007, #11013, #11015
**Pre-registration:** [`preregistration.md`](../../computations/probes/coulomb_cell_cstar_norm/preregistration.md), committed before the probe.
**Probe:** [`coulomb_cell_cstar_norm_probe.py`](../../computations/probes/coulomb_cell_cstar_norm/coulomb_cell_cstar_norm_probe.py) (exact sympy, mpmath 60 dps at the proton pin). P1–P3 all held.
**Lean:** [`QOU/Nuclear/CoulombCellVertexNorm.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CoulombCellVertexNorm.lean).

## 1. What was open

The size law is R_A = c·λ̄_π·A^{1/3}. On main, c = q₀² is a Conditional row on `CellFibreSteps`.
The γγ rule forces the count: the cell is one vertex V = σᵢσᵢ₊₁⁻¹, two letters (#11013). The value
q₀² rests on the owner's ruling (#11015) that a length counts q per crossing whatever its sign.
This note asks whether the Hecke algebra itself supplies that rule.

## 2. Result

At real q > 1 the generators of H_n(q) are self-adjoint, and each irrep has a symmetric (Young
seminormal orthogonal) form. So H_n(q) carries a canonical C*-norm. On the vertex it gives three
different canonical numbers:

| reading | quantity | value at q₀ | status |
|---|---|---|---|
| spectral (signed) | spectral radius of V | **1** | every irrep: 1-dim V ↦ 1; (2,1) block has det 1, trace −(1+h²), and 1+h² = 1.0437 < 2, so V is elliptic |
| norm of the composite | ‖V‖ | **1.198858** = q₀^{1.738} | singular values s, s⁻¹ with s² + s⁻² = q⁴ + q⁻⁴ − h² |
| path length (unsigned, ruled) | ‖σᵢ‖·‖σᵢ₊₁⁻¹‖ | **q₀² = 1.232052** | each letter has norm q, for both signs |

h = q − q⁻¹. The three are strictly ordered for q > 1: 1 < ‖V‖ < q².

- **The unsigned rule per letter is derived.** ‖σ‖ = ‖σ⁻¹‖ = q in the C*-norm, because σ⁻¹ has
  eigenvalue −q on the antisymmetric channel. So "q per crossing, whatever the sign" is not a
  choice for a single letter.
- **For the vertex it is not.** The norm is submultiplicative, not multiplicative: ‖V‖ < q², with
  the deficit in s² + s⁻² exactly h² (`vertex_gram_trace`, `vertex_gram_trace_ne`). The top
  singular direction of σᵢ is not that of σᵢ₊₁⁻¹. So c = q² is the sum of letter log-norms
  (a path length), and ‖V‖ is the norm of the composite (a displacement).

So the open part of `CellFibreSteps` narrows again: from "why unsigned" (#11013) to "why the cell
length is a path length rather than the norm of the composite". The owner ruling picks the path
length; this note shows that is the one extra choice, and that the C*-structure itself does not
make it.

## 3. Comparison only (does not choose)

From the routes audit, ³H wants c = 1.241. c = ‖V‖ = 1.198858 would leave ³H ΔE_C about +3.5 %;
c = q₀² leaves +0.76 %. Accuracy is not a derivation; this is recorded so the number is on file.

## 4. Scope

Scope (a): a reduction, not a derivation of c. Nothing is wired; the Conditional row stays as it
is. No measured value is in any Lean statement or check.
