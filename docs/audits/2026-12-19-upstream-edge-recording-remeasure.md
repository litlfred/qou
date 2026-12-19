# Upstream-edge recording, re-measured (bean qou-orb6)

Measured 2026-12-19 on main. Method: producers that call add_upstream, record_upstream or add_upstream_records (205 in computations/, excluding _deprecated), mapped to witnesses by the witness's own scriptFile (not by name, which was the old method's false-positive source). An edge is recorded when `data.upstream_witness_hashes` is non-empty.

- 318 witnesses have such a producer. 42 (13%) record no edge. The earlier name-based figure was 52 of 165 (32%); it is not comparable.
- This clone is shallow (git rev-parse --is-shallow-repository: true), so "witness predates the declaration" cannot be decided from history here. Of the 42, 10 were computed 2026-12-15/16, so not old.
- Re-running two of the ten settled them as different classes:
  - lambda_scale_rd_c4_categorical: still no edge, correctly. Its add_upstream sits behind `if chi_v21_witness.exists()` and chi-v21-hoefsmit.witness.json does not exist, so nothing was consumed.
  - binding_block_multiplicative: a real ordering defect. add_upstream_records snapshots the list when called, and the call at line 448 ran before load_block_factors_from_witness (line 463) filled it. Fixed here by moving the call after the load; the witness now records its edge to binding-via-interface-knot, with all other data unchanged.
- Not done: the other 8 recent ones were not re-run, and a textual order scan cannot see call order across functions (it flagged only two unrelated files).
