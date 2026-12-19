# Witness-copy class D, read on 2026-12-19

**Bean:** `qou-g158` · **Audit:** `computations/audits/witness_value_copy_audit.py --list` · **Earlier read:** [2026-09-06 taxonomy](2026-09-06-witness-copy-hand-pass-taxonomy.md)

On main today the audit reports **32 NARROW findings in 24 files**. On 2026-09-06 it reported 232. Routine work drained the other 200, and none of them came from `_deprecated/`. I read all 32.

## Fixed in this PR (4 findings, 3 files)

Each one typed in a value that a live producer writes to its witness. The fix reads the witness instead. Each value is the same string as before, so no result changes. The audit drops to 28.

| file | value | now read from |
|---|---|---|
| `probes/qbeta_5two_n6_cable_qstar_probe.py` | `REF_B4`, `REF_B5` | `qbeta-5two-higher-cable-qstar` / `qbeta-5two-n5-cable-qstar`, `data.qstar_test_N{4,5}.B_qstar` |
| `probes/qbeta_3bp8_w2_direct_sheet_probe.py` | `TOWER_REF` | `qbeta-3bp8-sigma12-substrate`, `data.entry_values.S11.value` |
| `probes/qbeta_multiblock_ck_lambda_probe.py` | `Q_N2` | `mn-delta-pn-qbeta-habiro-cascade-probe`, `data.Q_beta_N2_MeV` |

## Stale copy, not fixed (1)

`probes/qbeta_closed_form_wiring_n4_to_n10.py:178` types `BASELINE_N4_ppQ = 1.7916878279761012e-11` and says it comes from `qbeta-1ppq-achieved.witness.json`. That witness **no longer holds this number**; the only remaining match is inside an audit witness. The copy has already drifted, which is exactly the failure this audit exists to catch. Re-sourcing it needs whoever owns the probe to decide which current field is the N=4 baseline, so I left it.

## Not defects (27)

- **Matches against an audit witness only (circular), 13.** Examples: `codata-corpus-vintage-scan`, `drifted-witness-copy-audit`, `fitted-labelled-canonical-audit`, `codata-2022-downstream-staleness`. These audits record literals they *found in code*, so the code is the source and the audit is the copy. The constants involved are CODATA reference values (μ_p in nuclear magnetons ×4, E_h in eV ×2, Ry ×2, m(³He) ×2), which belong to the CODATA audit. Two `ka_additive_cluster_derivation_probe` targets and one `qbeta_delta_net_four_values_probe` consensus are in this group too; the latter's own comment says nothing live carries that value.
- **Self-test fixtures (class B), 4.** `witness_raw_float64_audit.py` ×2 and the two generic sample points `1.2345678901234567` / `0.81234567890123456` in `qbeta_hoefsmit_stage_b_per_block_ck_probe.py`.
- **The probe's own subject (class C), 5.** `peel_anchor_identification_probe.py` ×3 holds "the four numbers bean qou-8x1l recorded, verbatim". `the_qbeta_bridge_table…_probe.py` holds a published figure it audits. `ka_additive_cluster_derivation_probe.py:112` is the stated target.
- **Measured data, coincident match, 2.** `50492160000.0` is a half-life entry in two nuclear tables.
- **Known constant used as a cross-check, 1.** `Vol(5₂) = 2.828122088330783` in `sm8w_bring_ngen3_ckm_tau_probe.py`, compared to a fresh Bloch–Wigner computation at 1e-14.
- **CODATA moment copied from a sibling probe, 2.** `master_atlas_jacobian_80dps.py` and `af_layer.py`. Both are reference constants.

The circular group is a scanner false-positive class: an audit witness that harvests literals from code should not count as a producer. I am noting it rather than changing the scanner here.
