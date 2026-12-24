# Pre-registration: routes to the Coulomb cell radius c

Written 2026-12-03, before the probe ran. Owner asked to "try deriving and explore all
options". The radius is R = c·λ̄_π·A^{1/3}, r_rms = √(3/5)·R; c is selected (= 1) on main.
The quantum-pressure (graph Laplacian) radius is owned by the Coulomb-error thread (PR #10975)
and is not repeated here.

Disclosure: the 0s lattice rms radius ρ₀ = 1.37874 (lattice units) was read from the
committed q-Hankel witness before this file was written. The per-pair "c needed" diagnostic
uses AME; it is comparison only and selects nothing.

## Routes (each with its one hypothesis)

R1 Jackson-lattice unit. The q-Hankel 0s density lives on r_k = p^k, p = 1/q₀, n = 0. Hypothesis:
   one lattice unit is λ̄_π, and the nucleon is the A = 1 cell (H-cell, `SharedCellCoulomb`).
   Then r_rms(1) = ρ₀·λ̄_π and c = ρ₀/√(3/5). Expect c ≈ 1.780; ³H ΔE_C 0.948 → ≈ 0.533 MeV
   (−30 % against AME 0.764). Too large a radius.
R2 Nucleon Compton length. Same as R1 with lattice unit ħc/m_N (model m_p): c = ρ₀·(m_π/m_N)/√(3/5)
   ≈ 0.265. Expect ³H ΔE_C ≈ 3.6 MeV, ~4.7× too large. Without the lattice, c = m_π/m_N ≈ 0.149.
R3 Isospin Casimir gap (audit 2026-11-27 §9, C operator, E₀ mass-formula unit): r_p = 1.345 fm,
   so under H-cell c = r_p/(√(3/5)·λ̄_π) ≈ 1.23. Expect ³H within a few %, ¹⁴C Q ≈ −0.36 MeV.
   Its energy unit (the E₀ multiple) is open, and its gap misses Δ−N by 23×.
R4 Strand volume, one pion volume per strand: c = 3^{1/3} ≈ 1.442 (³H ≈ 0.657, −14 %).
   Arm B (half a pion volume per strand, c³ = 3/2, non-blind per audit 2026-11-28) is recorded.
   Both keep p = 1/3 in R ∝ A^p.

## What would count as derived

A route is derived only if every hypothesis is a corpus result, not a reading. Expectation:
none of R1–R4 is forced. R1 has the fewest hypotheses (lattice unit = λ̄_π, H-cell) and
misses by the most. R3 lands closest and rests on an open energy unit, so closeness is not
evidence for it. A single c cannot satisfy all mirror pairs (c needed spans ~1.07 to ~1.5 by
hand), so the A-law, not c, carries the remaining pattern.

Nothing is wired. c = 1 stays the labelled placeholder on main.
