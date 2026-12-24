# Preregistration: the spin reading of the bond letter on ¹⁴C and ¹⁴N

**Date:** 2026-12-03 · **Issue:** #11121 · **PR:** #11125 · owner card (~22:18Z): *"Test spin reading on 14C"*.
Committed before the probe. A **reading**: nothing is wired; κ* = 1.2084 MeV and AME/literature
isospins are comparison columns only.

## The reading

The ruled bond letter V(2)³ deforms a two-state label on each strand. The corpus reads that label
as flavour, which gives the pair weights (edge witness, PR #10965)
w_flav(T=0) = 0.0034676, w_flav(T=1) = 0.0079585 (wrong sign). The **spin reading** lets the same
letter act on spin: by the identical algebra w_spin(S) = w_flav(T = S). Isospin then enters only
through Pauli antisymmetry of each bonded pair in a relative s-wave, P_σP_τ = −1.

## Model (i): Pauli map bond by bond (isospin sites, T3 graph and chain, A = 14)

Each bond's isospin channel inherits the spin weight of its Pauli partner:
w'₀ = w_spin(S=1) = 0.0079585, w'₁ = w_spin(S=0) = 0.0034676. Bond energy
−w'₀Π₀ − w'₁Π₁ = const + (w'₀ − w'₁) T_a·T_b, an isospin antiferromagnet. Reuses the exact spectrum
of `t3_graph_isospin_probe.py`.

- **P1.** ¹⁴N (T_z = 0) has T = 0 and ¹⁴C (T_z = 1) has T = 1 on both the T3 graph and the chain.
- **P2.** κ_eff = E₀(w'₀ − w'₁)·gap/2 on T3 is between 0.004 and 0.007 MeV, i.e. below 1 % of κ*
  (the size problem is unchanged).

## Model (ii): full spin ⊗ isospin sites with Pauli-blocked bonds (small A)

Site space ℂ²_σ ⊗ ℂ²_τ. Bond = −w'₀Π_(S=1,T=0) − w'₁Π_(S=0,T=1) on the SU(4)-antisymmetric pair
space; symmetric pairs (Pauli-forbidden in s-wave) get 0. Exact Lanczos (mpmath, residual bound) in
(S_z, T_z) sectors. Graphs: complete for A = 2, 3, 4 (s-shell); T3 graph for A = 6, 8.

- **P3.** The ground state of every T_z sector has T = |T_z| (integer to 1e-20) for A = 2, 3, 4, 6, 8,
  and ²H's ground state is S = 1, T = 0.
- **P4.** Model (i) and model (ii) give the same ground T in every computed sector.

Arm F (spin reading without Pauli) is analytic: the bond never touches isospin, so every T block at
fixed T_z is degenerate and no isospin is selected. Recorded, not computed.
