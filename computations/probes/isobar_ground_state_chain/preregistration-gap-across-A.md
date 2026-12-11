# Preregistration: chain isospin gap across A (isobar pairs)

Date: 2026-12-03, written before computing. Follows `preregistration.md` in this directory (PR #11063).

## Question

Under H-add + H-var with a letter of the physical sign (w₀ > w₁), the isobar term is
E₀(w₀ − w₁)·g(A), with g(A) = λ_min(T=1) − λ_min(T=0) of the open spin-½ chain
H₀ = Σ t_i·t_{i+1} on A sites. At A = 14, g = 0.24623. How does g fall with A?

Pairs of interest (T_z = 1 parent, T = 0 odd–odd daughter): ⁶He/⁶Li, ¹⁰Be/¹⁰B, ¹⁴C/¹⁴N, ¹⁸O/¹⁸F.
Computed for every even A from 2 to 18 (plus the complete-graph value 1 for reference).

## Expectations (stated now)

- **G1.** g(A) is strictly decreasing in A over 2..18 (finite-size gap of the chain).
- **G2.** A·g(A) is roughly constant: within ±25 % of its A = 14 value for A ≥ 6. The empirical
  isospin term falls like 1/A, so G2 holding means the chain has the right A-shape (shape only;
  no magnitude is compared and nothing is fitted). If G2 fails, report the actual law
  (e.g. a power fit to log g vs log A is a diagnostic, not a model).
- **G3 (control).** g(2) = 1 exactly (one bond: singlet −3/4, triplet +1/4).

Arithmetic as in the parent probe: exact integer Hamiltonian, float64 eigenvector seed only,
mpmath (40 dps) Ritz values with residual bound < 1e-25, S² checked on each vector.
