# Preregistration: inward ring walk on the subdivided pentagon (2 divisions, 2 Wick steps)

2026-12-28, written before the first run. Owner question 04:19Z: a lightning-like Reeb-circuit walk that moves one ring
inward per Wick step, reaches the pentagon midpoint on step k, goes both up and down, with two braid words as the
boundary data. Does each step correct toward least action?

Network: pentagon, 2 divisions. Outer ring 10 vertices (fixed, boundary), ring 1 has 5 vertices, centre 1 vertex. Edges:
ring cycles, radial edges, ring 1 to centre, unit weights. Boundary data: value `a` on one half of the outer ring and `b`
on the other half (the two words). Action = Dirichlet energy. Exact `Fraction` arithmetic, `a = 1`, `b = 0`.

Predictions:
- R1. Down-up ring elimination (Kron / star-mesh: eliminate ring 1, solve the centre at step 2, back-substitute ring 1)
  gives the exact Dirichlet minimiser after 2 down + 2 up steps.
- R2. The local inward correction (Gauss-Seidel, ring 1 then centre, from zero) lowers the energy at every step but is
  not exact after 2 steps.
- R3. Gauss-Seidel energy is monotone non-increasing over 20 sweeps and converges to the R1 value.

## Addendum A (2026-12-28, committed before `probe_boundary.py` runs): values vs gradients

Owner card "Try both": the two braid words set the boundary either as values (Dirichlet:
potential 1 on arc A = o0..o4, 0 on arc B = o5..o9) or as gradients (Neumann: the outer
vertices are free, a current +1/5 enters each arc-A vertex and −1/5 leaves each arc-B vertex,
total zero; gauge fixed by Σ over all vertices of potential = 0). Same network, unit weights,
Fraction only.

- B1. The down–up elimination (ring, then centre, then back-substitute) is exact for both
  boundary types.
- B2. Neumann data equal to the Dirichlet solution's own boundary currents reproduce the
  Dirichlet interior up to the gauge constant (Dirichlet-to-Neumann consistency).
- B3. Uniform Neumann currents (±1/5) give interior potential *differences* that are not a
  constant multiple of the Dirichlet ones.

Meaning: if B3 holds, "the two words set the gradients" and "the two words set the values"
are different q-ILP boundary problems unless a Dirichlet-to-Neumann map is chosen; that
choice would then be the owner's.
