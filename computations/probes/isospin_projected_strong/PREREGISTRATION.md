# Preregistration: isospin projection of the strong ground-state placement (written before any number)

Issue #12862. Agreed with the thread "Close the strong binding shortfall" (PR #12901), which owns the placement. Scope (a), comparison only: nothing fitted or wired; AME2020 is the comparison target only.

## Why

PR #12901's ground-state placement gives good absolute binding (4.48 % mean) but a poor β⁻ step (63.3 % median, PR #12867 addendum 2). The S_A average gives the reverse (25.45 % and 24.5 %). An isospin-invariant strong operator should give both: the size from a correlated state, the slope from its isospin.

## The lift (each operator's diagonal on a labelled product state is the classical indicator)

- edge, unlike pair: 1 − P_ij (P the isospin swap). Exact.
- face, 1 or 2 protons of 3: (3/2)(1 − Π_sym), Π_sym the projector on total T = 3/2 of the three sites. Exact (diagonal 1 on mixed, 0 on pure).
- tetra, exactly 2 protons of 4: 3 Π₀, Π₀ the projector on total T = 0 of the four sites. Exact (Π₀ is S₄-invariant, so its diagonal is 1/3 on each of the six T_z = 0 states and 0 elsewhere).
- hinge, both tetrahedra with 2 protons: **Reading** 9 · ½{Π₀(t₁), Π₀(t₂)}. Its diagonal is not forced to be the classical product; the deviation is reported.

Weights, TF edge shares, octahedra, shell and site-sum Coulomb exactly as in PR #12901 (`computations/probes/strong_ground_state_placement/probe.py`).

## The state

φ = PR #12901's ground-state placement (product state, T_z = (N − Z)/2), projected onto isospin T = |T_z| (projection after variation, Peierls–Yoccoz 1957; Ring–Schuck §11.4). With c = cos(β/2), d^T_{TT}(β) = c^{2T} and ⟨φ|R_y(β)|φ⟩ = c^A, so

E_T = (2T + A + 2) Σ_cells w_cell ∫₀¹ c^{1 + 2T + A − k} K_cell(c) dc,

with K_cell(c) = ⟨φ_cell| O_cell r(β)^{⊗k} |φ_cell⟩ a polynomial in c (even powers of s = sin(β/2)). Every integral is an exact rational.

## Checks and pass criteria (fixed now)

- **E1 (exact):** the formula equals ⟨φ|H P_T|φ⟩/⟨φ|P_T|φ⟩ from explicit matrices for every A ≤ 8 and every Z, on the actual complex (rational caps 1).
- **E2:** the edge, face and tetra lifts commute with T₋; their diagonals equal the classical indicators (exact).
- **B1 (absolute binding, 2,542 nuclides on PR #12901's base):** mean |ΔB|/B ≤ 6 %.
- **Q1 (β⁻ step, 1,009 transitions, same need, ladder and Coulomb as PR #12867):** median |ΔQ|/Q ≤ 30 % and below the ground state's 63.3 %.
- Pass on both B1 and Q1 means the lift reconciles size and slope; it stays a Reading until the lift itself is derived.
