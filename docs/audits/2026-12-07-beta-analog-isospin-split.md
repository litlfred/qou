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

## Part 3: isospin projection of the strong ground-state placement (preregistered, `computations/probes/isospin_projected_strong/`)

Lifts with exact classical diagonals: edge 1 − P, face (3/2)(1 − Π_sym), tetra 3Π₀; hinge 9·½{Π₀(t₁), Π₀(t₂)} is a Reading (diagonal deviates by up to 1/4). State: PR #12901's ground-state placement projected onto T = |T_z| (Peierls–Yoccoz projection after variation); every kernel integral is an exact rational. Runs on PR #12901's base (its probe module is imported; this probe depends on that PR).

- **E1 pass:** formula = explicit ⟨φ|H P_T|φ⟩/⟨φ|P_T|φ⟩ exactly (difference 0) for every A ≤ 8, every Z.
- **B1 pass:** absolute binding, 2,542 nuclides, mean 4.20 % (ground state 4.48 %, S_A 25.45 %), median 2.26 %. Signed by band: +40.6 % (A ≤ 16), +9.9 %, −0.6 %, −1.6 %. The light over-binding is the base's (PR #12901 is working on it).
- **Q1 fail:** β⁻ step median 75.0 % (ground state 63.3 %, S_A 24.5 %); with pairing 78.1 %. Mean step 16.76 MeV against a need of 13.79.

**Reading.** Projection adds a small, smooth isospin-dependent gain (about 1 % of the strong part) that improves absolute binding and makes the per-conversion step slightly larger. It does not remove the ground state's overshoot of the step (about 2.4 MeV). The β⁻ slope is set by the placement, not by isospin restoration. So size and slope still come from different states: the correlated placement fits the size; only the uncorrelated (S_A) average fits the step. The open question is why the step sees an uncorrelated isospin arrangement. Candidates: the decaying nucleon is the least-bound one, at the Fermi surface, where the local proton/neutron arrangement is less correlated than in the core. This is a probe question for a later preregistration, not a result.

## Part 4: is the converting nucleon at the surface? (preregistered, `computations/probes/beta_surface_conversion/`)

Single-site flips on PR #12901's ground-state parent placement, no re-optimisation, + Pauli ladder; 1,009 transitions. Mean step (need 13.79 MeV) and median |ΔQ|/Q:

| Arm | step | rms(need − step) | median |
|---|---:|---:|---:|
| K1 surface (lowest coordination) | 9.93 | 4.71 | 80.0 % |
| K2 interior (highest coordination) | −3.25 | 17.38 | 416.6 % |
| K3 all neutron sites | 5.00 | 8.99 | 211.6 % |
| K4 best single flip | 16.39 | 3.37 | 67.5 % |

H1 passes (surface beats interior and the all-site average); H2 fails (80 % > 30 %). The surface flip undershoots the need by 3.9 MeV, the best flip overshoots by 2.6; the need sits between them. A single classical flip on the correlated state does not give the step either. The surface hypothesis is a scope-limited negative; the S_A average (24.5 %, 19.8 % with pairing, PR #12867) remains the only arm near the need. Flip energies are float64 (comparison only).

Note from PR #12901 (not yet used here): with site-sum Coulomb on the actual proton sites, the strong-only ground state clusters protons too much (²⁰⁸Pb E_C 825.3 vs 780.0 MeV for the uniform average); a Coulomb-aware placement is being run there. It may move both the size and the step, and will be scored here when it lands.
