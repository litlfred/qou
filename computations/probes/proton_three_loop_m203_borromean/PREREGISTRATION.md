# Preregistration: 3-loop invariant S₃ of m203 and the Borromean rings against the proton's 12 (owner card 2026-12-15)

Committed before any S₃ run (including the 4₁ gate).

## Literature
Dimofte–Garoufalidis, Geom. Topol. 17 (2013): S₃ is a genuine invariant ("well-defined, independent of the regular
triangulation"); 4₁: S₃ = −1/54. Their diagram list (Figs 2–3) is not legible in the OCR available, so S₃ is computed
directly as the ħ² coefficient of the connected formal Gaussian integral that the diagrams expand.

## Method
S = log⟨exp V⟩, Gaussian covariance ħ·H⁻¹ with H = −(B⁻¹A − Δ_{z'}) (the sign validated in the 2-loop probe), and
V = Σᵢ [ −ħ⁻¹ Σ_{k≥3} Li_{2−k}(zᵢ) xᵢᵏ/k! + ½ Σ_{k≥1} Li_{1−k}(zᵢ) xᵢᵏ/k! + ½(1 − (B⁻¹ν)ᵢ) xᵢ − (ħ/12) Σ_{k≥1} Li_{−k}(zᵢ) xᵢᵏ/k! ]
(quantum-dilogarithm expansion with B₁, B₂ and B₃ = 0). This reproduces DG's vertices Γ⁽¹⁾…Γ⁽⁴⁾ term by term.
Exact arithmetic in ℚ(√−d), Wick moments by recursion.

## Gates (must pass before m203 / L6a4 count)
G1: the ħ¹ coefficient (plus DG's vacuum term) equals the 2-loop values already found (4₁, m203, L6a4) mod 1/24.
G2: S₃(4₁) = −1/54 exactly. G3: S₃ is the same in at least two NZ labelings per manifold.

## Candidates (2 manifolds × 2 = 4 trials)
For M ∈ {m203, L6a4}: S₃(M) and 6·S₃(M). Pass: ±12 exactly. Prior: negative.
