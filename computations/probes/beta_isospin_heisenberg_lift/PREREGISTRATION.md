# Preregistration: isospin step from the Heisenberg lift of the mixed-simplex count (written before any number)

Issue #12862, route B part 2 (owner card 2026-12-07 13:49Z, "Do all of these"). Scope (a), comparison only; nothing fitted or wired; AME2020 is the comparison target only.

## Idea

The production strong part counts **unlike pairs** with a diagonal indicator [ℓ_i ≠ ℓ_j]. That operator does not commute with the isospin lowering operator T₋, which is why it breaks charge symmetry (cusp at N = Z). Its isospin-invariant lift replaces the indicator by the operator 1 − P_ij, with P_ij the swap of the two isospin labels (P = (1 + τ_i·τ_j)/2). In the label basis the diagonal of 1 − P_ij is exactly [ℓ_i ≠ ℓ_j]. So:

* **Fact to verify (E1):** the uniform average over all labellings with Z protons (the trace over the T_z sector divided by its dimension) of the lifted edge operator equals route C's S_A-averaged edge count. So route C is the infinite-temperature average of the lift in the T_z sector. This is checked exactly (rationals) for every A ≤ 10, every Z.
* **Route B step:** the lifted operator H = Σ_e c_e (1 − P_e) commutes with total isospin, so its spectrum splits by T. The isospin step for a β⁻ transition (Z, N) → (Z+1, N−1) at fixed A is E_x = E₀(T_d) − E₀(T_p) with the sign of the split in `QOU.Nuclear.BetaAnalogIsospinSplit.qbeta_analog_split`, E₀(T) the lowest eigenvalue of the binding operator in isospin sector T (largest binding).

## Scope

Edges only (pair term with weight b_pair − b_like as on main) for A ≤ 12 on the production FCC complex of size A: exact diagonalisation on the T_z = (N − Z)/2 sectors (dimension C(A, Z) ≤ 924). Face, tetra and hinge terms need three- and four-body isospin projectors; they are left for a second addendum.

## Arms and checks

- **E1** (above): pass if equality holds exactly for all A ≤ 10.
- **E2:** the lifted H commutes with T₋ (matrix check, A ≤ 8, exact).
- **T1 (comparison):** on the measured β⁻ transitions with A ≤ 12, compare the per-conversion edge step of three arms against the edge share of the need: (a) p_pref placement, (b) S_A average, (c) lift ground-state isospin step. Report mean and rms. Pass for (c) if its rms is below both (a) and (b). The small sample (A ≤ 12) makes this a lead at most.

The lift is a Reading (the strong part is assumed to see isospin pairs through the swap operator); it is not derived here.

## Clarification (before the run)

"Edge share of the need" in T1 is made concrete as follows. Each arm's total step is route C's P2 step (S_A-averaged face, tetra and hinge terms plus the Pauli ladder, as in PR #12867) with only the **edge** term taken from the arm: (a) p_pref edge step, (b) S_A edge step (this is P2 itself), (c) lift edge step. T1 compares rms(need − total step) and the median |ΔQ|/Q over the A ≤ 12 transitions. Eigenvalues are computed in float64 (numpy) on matrices with exact rational entries; E1 and E2 are checked in exact rationals. Float64 is a comparison tool here, and no eigenvalue is reported as exact.
