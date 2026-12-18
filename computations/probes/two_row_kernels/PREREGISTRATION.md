# Preregistration: two-row cap on the production trace kernels (2026-12-08)

Owner "Go" (2026-12-08 00:19Z) on the speed-up proposed in thread "Derive the aether network and its shunt". Committed before any code change or run.

**Claim.** At convention D, the Ocneanu/Markov weight y_λ is exactly 0 for every shape λ with three or more rows (`WenzlWeightVanishing`, `QOU/MassTheory/TwoRowBratteliWeights.lean`). The ≤2-row part of the Young lattice is closed downward: every standard tableau of a ≤2-row shape passes only through ≤2-row shapes. So capping `_addable` at row index ≤ 1 leaves every χ_λ with ≤2 rows unchanged. tr_M = Σ_λ y_λ χ_λ is therefore unchanged.

**Change.** An opt-in flag `max_rows` (default `None` = current behaviour) on `chi_monotone_transfer`, `chi_window_transfer` and `reduced_block_kernel`. `tr_m_atom_via_transfer.tr_m_atom_zn` passes `max_rows=2` only on the N = 2 / convention-D path. Paths that read χ for 3-row shapes (by_partition witness rows, SU(N>2) probes) keep the default.

**Test.**
- Compute tr_M with and without the cap for ²H, ³H, ³He, ⁴He, ⁶Li and ⁷Li, plus the largest atom the uncapped kernel finishes in under 10 minutes, all at 50 digits.
- Compare the χ_λ of every ≤2-row λ between the two runs.

**Pass:** |difference| ≤ 10⁻⁴⁸ relative on every value, i.e. equal to the working precision. **Fail:** any larger difference. Then the cap is not exact, and the change is abandoned.

**Speed.** Record wall time before and after for each atom. No ACCURACY.md row may change. If any reported number moves, stop and report.
