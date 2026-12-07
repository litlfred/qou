# QOU analogue of the hydrogen wave-function grid (figure, scope a)

Figure: `figures/ho-shell-orbitals/ho-shell-orbitals.png`; probe: `computations/probes/ho_shell_orbital_grid/ho_shell_orbital_grid_probe.py`.

## Which object is the honest analogue
Hydrogen's grid shows Coulomb eigenstates (n, l, m). The corpus has no Coulomb orbital object: its single-particle structure is nuclear, an oscillator-like well with shells N = 2 n_r + l (`intro-magic-shells.md`, `nuclear_shell_term.py`, `q-deformed-nuclear-models-comparison.md`). The closest analogue is therefore the three-dimensional oscillator eigenstates psi = R_{n_r l}(r) Y_lm, labelled (n_r, l, m), rows N = 0..4.

## Literature first (corpus)
- `q-deformed-nuclear-models-comparison.md`: Raychev's q-oscillator (u_q(3) ⊃ so_q(3)) puts the deformation in an l(l+1) energy term, not in the shapes.
- `intro-magic-shells.md`: closures at 2, 8, 20, 28, 50, 82, 126 come from the spin-orbit shell model; QOU reads them as Schur–Weyl self-duality points.
- `docs/audits/2026-12-05` shell notes (PR 12145): the l·s coupling C = -(q0-1) is a named Reading.

## What the figure does and does not claim
- Reading (a choice): QOU shell states are drawn as undeformed oscillator shapes. q0 enters energies only; so the figure carries no q0-dependent shape, which is itself the finding: in the corpus the deformation does not change the spatial wave functions.
- Not drawn: spin-orbit labelled states (j), the folded-Yukawa well of `nuclear_shell_term.py` (finite-difference, float64-intentional), any q-Hermite deformed shape.
- No number is wired or Derived; no empirical input.

## Precision
Radial R and angular theta tables: mpmath at `set_compute_dps()` (50 digits), 601 points each. Orthonormality residuals of the radial functions (quad to infinity) are below the printed 0 at 50 dps. The 2D image is a 360 px float64 interpolation of those tables, for rendering only.
