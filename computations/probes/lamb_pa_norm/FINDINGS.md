# Lamb dipole vertex weight: findings

Preregistration `PREREGISTRATION.md` (committed before the probe). Probe
`lamb_pa_norm_probe.py`, witness `lamb-pa-norm.witness.json`. Exact in Q(q).

## Result
tr_D(e) = tr_D(e·σ₀σ₁⁻¹) = q³(q⁴+1)/(q²+1)², so κ = 1 identically in q.

- P1 (κ(1) = 1): held.
- P2 (bar symmetry): held, trivially (κ is constant).
- P3 (predicted |κ(q₀)² − 1| > 1 %): **failed**. κ(q₀)² − 1 = 0 exactly.

## Why
This is not a property of convention D. For any cyclic trace and the braid relation alone,
σ₁⁻¹σ₀σ₁σ₀ = σ₀σ₁, so tr(σ₀σ₁σ₀·σ₀σ₁⁻¹) = tr(σ₁⁻¹σ₀σ₁σ₀·σ₀) = tr(σ₀σ₁σ₀).
Lean: `QOU/StandardModel/LambVertexWeight.lean`, `trace_electron_vertex`
(Mathlib only; axioms propext, Quot.sound). No Hecke relation, no trace normalisation.

## Reading (under hypothesis H, which stays a reading)
If the p·A vertex weight is the normalised central vertex amplitude, it is exactly 1: the
minimal coupling e/m with no q-correction, which is consistent with the Bethe formula
matching C VI and O VIII to 0.2 to 0.4 percent. Free choice (i) of the Lamb audit (PR 13809,
section 14) is then fixed rather than free. Left open: the vertex count (second order), the
relativistic matching constant (5/6 − 1/5), and whether H is the right identification.
Nothing is wired into content.
