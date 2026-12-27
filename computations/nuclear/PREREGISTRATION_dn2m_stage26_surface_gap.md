# Preregistration: dn2m stage 26, how much does c1bP lean on the gap premise Δ?

Written 2026-12-27 and committed before any stage-26 number was computed. The conjecture
conj:deformed-level-pairing-shell is Conditional on three named premises (owner card tap 2026-12-26 21:11:49Z). The
window line (W, and G with it) closed with stage 25 (outcome N). This stage looks at premise Δ, the gap
Δ̄ = 3w_tet/√A. The coordinator asked for it, after the owner's "Keep draining" (2026-12-26 22:07:36Z). **Nothing in
this stage can replace the premise.** Replacing it in the paper, or any math PR, needs Carl's own tap. Bean qou-11j1.

## Literature, and whether the alternative can be derived

The standard surface-type alternative is Möller and Nix's average gap, Nucl. Phys. A536 (1992) 20:
Δ̄_n = r_mac·B_s/N^{1/3} and Δ̄_p = r_mac·B_s/Z^{1/3}, where B_s is the surface area relative to the sphere and
r_mac = 4.80 MeV. **r_mac was determined from odd–even mass differences.** It is fitted, not derived, and Koh and
Quentin (arXiv:2405.09013, 2024) still take it as "phenomenologically determined".

The corpus cannot derive it either. docs/audits/2026-12-11-derived-pairing-gap.md finds that the shape of the
pairing energy (GΩ/2 on one shell) is a theorem, but that no model structure fixes the pair strength. The owner's
"bonds are net" ruling (2026-12-24) removes the bond energies as a source.

So in this stage **r_mac is a labelled measured input**, not a derived constant. The surface-gap arm is exploratory,
and its result is never called a derived gap. The 2026-12-25 claim that 3w_tet ≈ 12 MeV "derives" the 12/√A law is a
numerical coincidence and is not used.

## Question (the claim being tested)

The c1bP rows (binding, Q_α, two-mass Q_β) are labelled Selected partly because they inherit Δ̄ = 3w_tet/√A. Is
that inheritance load-bearing? If the A-dependence of the LN gap is changed from A^{−1/2} to the surface form
M^{−1/3} (M the particle number of the species), do the c1bP medians move by more than their own stated limits?
This is a **sensitivity** question. It does not choose between the two gaps, and neither gap is ranked by its miss.

## Method (fixed now)

- New env value `DN2M_GAP=surface` in `dn2m_stage20_ln_fixed_point_probe.py` (the producer of the baseline witness; the same `pk_db` line as stage 19), prep phase only. It changes the per-(M, A)
  LN gap `pk_db` (the one at the `pair_list` comprehension) from 3w_tet/√A to r_mac/M^{1/3} with B_s = 1, still
  divided by the same ħω = hw_bm_pref·A^{−1/3}. r_mac = 4.80 MeV is a labelled literature input.
- B_s = 1 (spherical) is a stated simplification. The tables hold one gap per (M, A) for all deformation grid points,
  so a deformation-dependent B_s would need a different table layout. The stage tests the A-dependence only.
- Only the LN gap on the deformed levels changes, which is premise Δ as named in the conjecture. Production's own
  odd–even pairing term and arm_4 stay as they are.
- Everything else is as in production's c1bP fixed-point rows (#19835): the Thomas set, the stage-19 inputs, LN at
  its fixed point, the ±10 window, and the uniform-ladder reference. Builder: `dn2m_stage20_ln_tables.py` with
  `DN2M_LN_FP=1`. Scoring: `dn2m_stage20_ln_fixed_point_probe.py` with `DN2M_S8_SCORE_ONLY=thomas` and
  `DN2M_S19_MMIN=49`, the same invocation as the `dn2m-stage20-ln-fp` witness.
- The baseline is that witness's c1bP values (production gap), read from main.

## Tests (fixed now)

Changes are surface-gap c1bP minus production-gap c1bP, in percentage points of the median relative error:

- **S1:** Q_α median over the 1051 emitters.
- **S2:** binding median.
- **S3:** two-mass Q_β median on the Z, N ≥ 49 domain.

## Outcomes (fixed now)

- **(L) Load-bearing:** |S1| > 1.0, or |S3| > 1.0, or |S2| > 0.05 points. The c1bP conclusions depend on the shape of
  the gap. Premise Δ stays named, and the c1bP rows keep their Selected label. This is recorded in the rows' notes
  through a later PR, only if Carl taps it.
- **(I) Insensitive:** all three are below those limits. The c1bP conclusions do not hinge on the A^{−1/2} shape.
  This is recorded; premise Δ stays named, because its strength is still not derived.
- Either way nothing is adopted, production is unchanged, and the surface arm is never presented as derived.
