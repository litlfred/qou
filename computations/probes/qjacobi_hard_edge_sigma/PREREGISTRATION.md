# Preregistration: σ from the little q-Jacobi hard edge

Written 2026-12-11, before any code for this test exists or runs. Beans qou-usft, qou-fcct.
Map choice: owner, 2026-12-11 16:06 ET, "try A, keep others as fallback" (A = volume fraction
r³ = R³x; fallback B = area fraction r² = R²x). Row 5 of the vertex-dispersion table
(`/mnt/project-files/vertex-dispersion-2026-12-11/table.md`): the compact (SU_q(2), T×T) pair gives
little q-Jacobi on the Jackson lattice in [0, 1], with a hard edge at x = 1.

## Model (fixed now)

- Lattice x_k = Q^k, k ≥ 0, Q = p² = q₀⁻² (the same base as the q-Hankel shells).
- Lowest state n = 0 (the constant polynomial), with Jackson measure ∫₀¹ f d_Q x:
  weight w_k = (1 − Q) Q^k, total 1.
- **A:** r_k = R·x_k^{1/3}. In the continuum limit this is the uniform ball of radius R.
  The only new ingredient is the hard-edge lattice.
- **B (fallback, also reported):** r_k = R·x_k^{1/2}.

Closed forms (no quadrature), with u = Q^{1/3} for A and u = Q^{1/2} for B:
⟨r²⟩ = R²(1 − Q)/(1 − Q u²), ⟨r⁴⟩ = R⁴(1 − Q)/(1 − Q u⁴), κ₄ = ⟨r⁴⟩/⟨r²⟩².
Helm matching as in the radial-node probe: s = σ²/R₀² solves
(15 − 9κ₄)s² + (6 − 18κ₄/5)s + (3/7 − 9κ₄/25) = 0, needing κ₄ ∈ [25/21, 5/3].
Shell electrostatics (inner mass Σ_{j>k} w_j = Q^{k+1}) gives, for A,
f = E·r_rms = (1 − Q²)/(2(1 − Q^{5/3})) · √((1 − Q)/(1 − Q^{5/3})), which tends to (3/5)^{3/2} as Q → 1.

## Checks

- **J1 (σ, A):** with R₀ = c_fcc·λ̄_π·40^{1/3}, σ = √s·R₀ is within 15 % of law H's
  0.5879 λ̄_π.
- **J2 (structure, known now):** s does not depend on A, so σ grows like A^{1/3}. Law H's
  surface is A-independent. This is recorded as a structural mismatch before the run, and
  J1 is evaluated only at A = 40.
- **J3 (report):** the shape factor f for A, next to the ball (0.4648) and q-Hankel (0.5200).
- **J4 (fallback B):** the same σ as J1, reported. B is judged only if A fails J1, and is
  never chosen by its miss.

Nothing is tuned after the run.
