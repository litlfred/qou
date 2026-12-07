# β⁻ Q as analog step plus isospin step (route B)

Issue #12862. Owner card 2026-12-07 13:49Z, *"Do all of these"*. Follows route C (PR #12867, `docs/audits/2026-12-07-beta-conversion-charge-symmetric.md`).

## Literature

Wigner 1937 (SU(4) supermultiplets, isospin as a symmetry of the strong force); Bohr–Mottelson, *Nuclear Structure* vol. 1, §1-3 (isobaric analog states, Coulomb displacement energies); Nolen–Schiffer 1969 (the mirror Coulomb anomaly); Jänecke 1965 (isospin dependence of the symmetry energy). The standard decomposition Q_β⁻ = (m_n − m_p − m_e) − ΔE_C + E_x(IAS) is textbook (the isobaric analog state sits ΔE_C − Δm_np above the parent's mass).

## Part 1: analog step (Lean, `QOU/Nuclear/BetaAnalogIsospinSplit.lean`)

Over a commutative ring:

- `analog_same_strong_energy`: if the strong operator commutes with the isospin lowering operator (`StrongIsospinInvariant`, a named Conditional class with no instance), the analog vector has the parent's strong energy.
- `qbeta_analog_split`: Q = Q_n − (C_d − C_p) + E_x, with E_x the isospin step (daughter ground below its analog).
- `qbeta_mirror`: E_x = 0 gives Q = Q_n − ΔE_C, the fifteen-strand ³H form, now for every mirror pair.

The first two terms are direct: no binding difference. All of the hard part of a non-mirror β⁻ Q sits in E_x.

## Part 2: isospin step from the Heisenberg lift (probe `computations/probes/beta_isospin_heisenberg_lift/`, preregistered)

The production edge term counts unlike pairs with a diagonal indicator, which does not commute with T₋. Its isospin-invariant lift is Σ_e c_e (1 − P_e), P_e the isospin swap. Exact checks:

- **E1 pass:** the T_z-sector average of the lift equals route C's S_A-averaged edge count (all A ≤ 10, all Z). So **route C is the infinite-temperature (trace) average of the isospin-invariant lift**, which explains why it restores charge symmetry.
- **E2 pass:** the lift commutes with T₋ (A ≤ 8, exact).

**T1 fails (comparison, A ≤ 12, 14 transitions):** taking the edge step from the lift's ground state in each isospin sector instead of the trace average does not lower the residual: rms(need − step) 5.81 MeV (lift) vs 5.62 (S_A average) vs 5.60 (p_pref); median |ΔQ|/Q 32.3 % vs 32.5 % vs 31.0 %. On light nuclei the three edge readings agree to about 0.3 MeV and the residual is elsewhere (the same light band route C did not help). Face, tetra and hinge terms are not lifted yet (three- and four-body projectors).

## Status

- The analog split is proved, conditional on `StrongIsospinInvariant` (no instance).
- Route C gains a structural reading (trace average of the lift); the ground-state reading is not better on A ≤ 12, a scope-(a) negative.
- Next: lift the face/tetra/hinge terms; test on A up to 16 where sectors stay small enough.
