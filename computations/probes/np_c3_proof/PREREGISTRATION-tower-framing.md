# Preregistration: the framing of the ħ-tower, from the braid (2026-12-14)

Owner card 2026-12-14 21:08Z: "Probe the tower's framing first". Premise N's T = 1/(1 − ħ²),
with ħ = 1 − q⁻¹, mixes framing grades (audit 2026-12-14-np-premise-n-galois.md, N1). The
framing-free alternative T_sym = 1/(3 − [2]) is better by 0.11 points, so it may not be adopted
for its number. This probe asks which pairing the braid itself supplies.

Corpus starting point, read first: docs/audits/2026-12-04-e0-tower-sum-filament-length.md.
Lean `TowerFactorStructure.tower_is_diagonal` shows T is the diagonal Σ_n c_n(q)² ħ^{2n} of q's
ħ-jet coefficients (q = Σ ħ^n). Its §4 records that a bar pairing gives q/(q² − q + 1).

## Setup

The Hecke-normalised Jimbo braiding has eigenvalues q and −q⁻¹. Together with their bar images,
that gives the set E = {q, −q⁻¹, q⁻¹, −q}. For x, y ∈ E, let D(x, y) = Σ_n c_n(x)c_n(y) ħ^{2n}
be the jet diagonal, where c_n is the ħ-adic jet coefficient (q = Σħ^n, q⁻¹ = 1 − ħ).

## Predictions (written before the probe runs)

- **F1.** D(q, q) = T, the corpus tower.
- **F2.** D(q, q⁻¹) = 1 − ħ² = T⁻¹. The tower is the inverse of the braid-eigenvalue diagonal
  paired with its Galois image.
- **F3 (no braid pairing gives T_sym).** None of the 16 diagonals D(x, y), x, y ∈ E, equals T_sym,
  and none equals ±T_sym.
- **F4 (closed forms).** T_sym = (1 − ħ)/(1 − ħ − ħ²). So its ħ-jet has Fibonacci coefficients
  (1/(1 − ħ − ħ²) = Σ F_{n+1}ħ^n), not 0/1 jet products.
- **F5.** Every D(x, y) in which a bar image appears is a polynomial in ħ of degree ≤ 2. Only
  D(±q, ±q) gives an infinite tower.

Pass criterion: F1–F5 as stated. If they hold, the braid's eigenvalues give T, the bilinear
self-pairing of the eigenvalue q, and not T_sym. Then the framing q^{−n} per level is the braid's
own, and premise N stays with the corpus T.
