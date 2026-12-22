# Upstream-edge recording, re-measured (bean qou-orb6)

Measured 2026-12-19 on main. Method: producers that call add_upstream, record_upstream or add_upstream_records (205 in computations/, excluding _deprecated), mapped to witnesses by the witness's own scriptFile (not by name, which was the old method's false-positive source). An edge is recorded when `data.upstream_witness_hashes` is non-empty.

- 318 witnesses have such a producer. 42 (13%) record no edge. The earlier name-based figure was 52 of 165 (32%); it is not comparable.
- This clone is shallow (git rev-parse --is-shallow-repository: true), so "witness predates the declaration" cannot be decided from history here. Of the 42, 10 were computed 2026-12-15/16, so not old.
- Re-running two of the ten settled them as different classes:
  - lambda_scale_rd_c4_categorical: still no edge, correctly. Its add_upstream sits behind `if chi_v21_witness.exists()` and chi-v21-hoefsmit.witness.json does not exist, so nothing was consumed.
  - binding_block_multiplicative: a real ordering defect. add_upstream_records snapshots the list when called, and the call at line 448 ran before load_block_factors_from_witness (line 463) filled it. Fixed here by moving the call after the load; the witness now records its edge to binding-via-interface-knot, with all other data unchanged.
- Not done: the other 8 recent ones were not re-run, and a textual order scan cannot see call order across functions (it flagged only two unrelated files).

## Follow-up: the nine recent cases (same day)
Re-run where possible; the rest read statically.
- binding_block_multiplicative: ordering defect, fixed, witness regenerated (data unchanged).
- delta_lambda_categorical_verification: the same ordering defect (add_upstream_records at line 255, load at 264). Producer fixed here. Its witness is NOT regenerated: a fresh run in this container moved its values at about 1e-12 relative (computed 0.0237579764040170 vs 0.0237579764040148), a data change that needs a re-run in the recording environment (mpmath 1.4.1), not this one.
- lambda_scale_rd_c4_categorical: correct (upstream read only if a file exists, and it does not).
- delta_lambda_fr_identity_phase5c, lambda_scale_derivation_probes_123, qbeta_operator_identification_probe: the producers carry an empty `_UPSTREAM_RECORDS` boilerplate and never call record_upstream or add_upstream, so no edge is correct.
- per_atom_audit_witnesses, chi_lambda_multi_block_first_measurement, run_jones_markov_atlas_all_atoms: could not be run here (no pyhecke_native). Static read: no record_upstream call, so the empty list is correct.
- canonical-isotope-witness-index: the shard builders call add_upstream; the index builder has none, so no edge there is by design.
Net: 2 real ordering defects of 9 recent cases (1 witness regenerated, 1 awaiting a re-run in the right environment); 7 correct as they are.
