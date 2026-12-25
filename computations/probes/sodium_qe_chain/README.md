# Sodium QE chain (preregistered probe)

Preregistration and results: `docs/audits/2026-12-13-sodium-qe-chain-preregistration.md`.
Inputs as run (pseudo_dir pointed at a scratch directory). Pseudopotentials are regenerated
with `ld1.x < ld1_us.in` (ultrasoft, used) or `ld1_paw.in` (PAW cross-check).
Order: `scf_fit.in` (24³ k, la2F) → `scf.in` → `ph_elph.in` (QE 7.4) → `q2r.in` →
`matdyn.in` → `python3 resistivity_from_a2f.py a2F.dos4 7.9325`.
`epw_unrun.in` is the preregistered EPW step, which crashed in both conda-forge builds.
`ph.in` is the plain phonon run used for the N-point check.
