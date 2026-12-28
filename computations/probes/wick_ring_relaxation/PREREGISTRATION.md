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
