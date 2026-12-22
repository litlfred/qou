---
# qou-zfex
$schema: bean/1.0.0
title: 'wave3 triage: 7 producer failures — 3 Phase-6 migration stragglers + 4 timeouts'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:31:03Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-5vkl
---


Branch: claude/anchor-followups-2026-08-08. Wave 3 report:
scratchpad/f64regen3.json (76 of 101 producers run, 1.47 h wall).

## The 7 failures, triaged

THREE were Phase-6 migration stragglers — same root cause class, all now fixed
and verified exit 0:

1. `multiterm_cost_deuteron_psd_gate_probe.py` — `ModuleNotFoundError:
   _precision`. It does `sys.path.insert(HERE)` but `_precision` moved to
   `computations/substrate/`; the file was missing the `import _path_bridge`
   line that every working consumer has (cf. `binding_link_volumes.py:39`).
   FIX: added the bridge import.

2. `phase5/phase2_proton_m_e_hecke_diagnostic.py` — "missing input:
   .../phase5/mass-formula-6term-mpfr-50dps.witness.json", on a file that
   EXISTS at `computations/mass-formula-6term-mpfr-50dps.witness.json`. It used
   the pre-refactor `ASSEMBLY_DIR / "<name>"` join, which looks only beside the
   script. `_path_bridge.witness_path()` exists precisely to replace that idiom
   (its own docstring says so) and `derive_m_p_hecke_path_a.py:95` already uses
   it for the same witness. FIX: switched to `witness_path`.

3. `binding_per_block_magnitude_a3_probe.py` — `ValueError: invalid literal for
   int() with base 10: "'15513064682004775733400041715565838634937585726284'"`
   — note the nested quotes. Line 57 did `mp.mpf(repr(e["chi_lambda"]))`.
   `repr()` is correct on a FLOAT (round-trips all 17 digits) but the witness
   now stores a 50-dps STRING, and `repr("155…")` yields `'155…'`, quotes
   included, which mpmath rejects. FIX: a `_mpf()` helper that reads a string
   directly (also strictly more precise — 50 digits vs 17) and keeps `repr` for
   floats.

   SCOPE, measured not guessed: `mpf(repr(` appears at 155 sites, and 152
   witnesses now carry string-valued `chi`/`y_lambda`/`value` fields. Only sites
   reading a migrated field actually break, so this is NOT a blanket 155-site
   edit — but it is a live class, and more will surface as the wave reaches
   them. Worth a dedicated sweep that pairs each call site with the field it
   reads. Follow-up bean warranted.

FOUR were timeouts at the 900 s cap, none of them bugs:

  `_habiro_coefficient_extract.py`          900 s, 17 witnesses touched
  `extend_even_a_mirror_pair_test.py`       900 s,  2 touched
  `he3_tritium_cosh_asymmetry_diagnosis.py` 900 s,  0 touched
  `mass_at_3A_proper.py`                    900 s,  0 touched

`_habiro` has timed out in ALL THREE waves (f64regen, f64regen2, f64regen3) —
chronic and pre-existing. The other three appear only in wave 3's larger
selection, so they have no baseline.

RULED OUT as the cause of the `mass_at_3A_proper` timeout: my exact-h/δ change
inside the `workdps(max(dps,60))` guard. Measured `atom_braid_word_3A` at
0.000 s per call (20-call loop, sub-millisecond), and `flavor_split_leading` at
0.000 s. The cost is the script's `__main__` sweep — the p(3A) character sum
over ATOMS up to ¹²C, whose own comment says "p(3A) cost grows fast". It runs at
100 % CPU throughout, so it is computing, not hung.

## Why only 76 of 101

Not a global budget — `witness_regen_wave.py` has none. The last four records are
alphabetical in `computations/probes/` ending at `graded_hecke_energy_probe.py`,
so the run was cut mid-list around `probes/h*` and `finishedAt` was written by a
cleanup path. Cause not established; the four 900 s timeouts consumed 60 of the
88 minutes, which is what left so much of the list unreached.

## Next

- [x] fix the three migration stragglers, verify exit 0 each
- [ ] re-run the wave for the ~25 unreached producers plus the 3 fixed
- [ ] run the 4 slow producers separately with a large `--timeout`
- [ ] follow-up bean: audit the `mpf(repr(` sites against string-valued fields



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-08 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## 2026-11-28T19:00Z — claimed (Stability drain, session https://claude.ai/code/session_01Qmmkt91SEt3Ws59KCeuxmR)


## 2026-11-28 — re-measured on main 8841f89 (session_01Qmmkt91SEt3Ws59KCeuxmR); claim released
timeout 300 each: he3_tritium_cosh_asymmetry_diagnosis completes (exit 0, 4 s, 2/2 pass). _habiro_coefficient_extract and extend_even_a_mirror_pair_test are long-compute (exit 124, no traceback, still writing). mass_at_3A_proper was a crash, not a timeout (TypeError: unsupported format string passed to mpf.__format__ at its prints); PR #10125 fixes the display sites; after the fix it is long-compute (D/T/3He rows print, rest goes to the p(3A) sweep). No numbers moved (22 habiro witnesses + he3-tritium regenerated identically in numeric fields, reverted).
Still open: re-run the 25 producers the wave never reached; run the three long ones with a longer budget; audit mpf(repr( sites; mass_at_3A_proper still has --E0 type=float and float(M_P_MEV_VALIDATION) inside M_total (float64 in compute).


## 2026-11-28 — mass_at_3A_proper crash fix merged in PR #10125; remaining items above stay open.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 — mpf(repr( audit done (thread "Drain witness and exact-arithmetic hygiene beans", session https://claude.ai/code/session_0151ZZK1QTmAWw1e9irdJJ2H)
Measured on main at 342af87df4: 106 `mpf(repr(` lines in computations/ (155 in August). Classified each by where its argument comes from:
- Already guarded with `isinstance(x, str)` / `isinstance(x, float)`: derive_q_values, bond_edge_set_selection_probe, per_atom_audit_witnesses, binding_per_block_magnitude_a3_probe, canonical_ordering_dof_probe.
- chi from the pyhecke_native float64 kernel (`chi_q_atomic_all_partitions`): 13 deltalambda / probe sites. Always float, so repr does not break. (They are float64 inputs; that is a separate precision question, not this crash.)
- Witness or JSON reads: gram-matrix-dual `gram_matrix` (float), AME2020 `_ame_entry` keV fields (float), delta-lambda-canonical-residual `q0` (float), qbeta-5two-n6 results `B_qstar` (float), pyhecke LP `to_dict` duality_gap/primal_obj (`float(...)`). None is a string today.
- The rest wrap local floats, snappy volumes, perf_counter timers or comments.
Verdict: no live site reads a string-valued field, so the crash class seen in wave 3 has no remaining instance. Spot run: h1_exponent_location_probe exits 0 (its allPassed false is the committed state too). Item ticked; no code change. Remaining items: re-run the ~25 unreached producers, the long-budget runs.
- [x] follow-up: audit the `mpf(repr(` sites against string-valued fields

## 2026-12-19 — mass_at_3A_proper float64 removed (thread "Run zero-fit benchmarks", PR 15791 commit d5faf3e4a)
- --E0 parsed as mpf; M_total = A * M_P_MEV_VALIDATION without float(). Ran --max-A 2, exit 0.
- Found: qou-mass/_internal mirror is out of sync with computations/ on main (sync-qou-mass-vendor.py --check fails; --apply touches 21 modules and 125 witnesses and adds hecke_exact.py, named_inputs.py). Pre-existing; needs its own PR.
- Still open: re-run the unreached producers; long-budget runs of _habiro_coefficient_extract and extend_even_a_mirror_pair_test.

- 2026-12-22: claimed by thread "Probe lattice stiffness and anisotropy" (long-budget runs).

## 2026-12-22 — long-budget runs done (PR #17209)
_habiro_coefficient_extract: rc 0 in 392 s, FAILURES 0; 27 witnesses, all numbers identical to the committed ones. extend_even_a_mirror_pair_test: rc 0 in 190 s; under convention D the Phi_8 multiplicities are 9/21/25 (A = 6/12/14), so the refined 2floor((A-1)/2) law matches 0/3 (the committed C-frame witness said 3/3); audit-cited only. The "~25 unreached producers" of the 2026-08 wave have no list on record and every later regen wave (162-producer wave5, the 2026-12 precision batches) has run past them; nothing left to do under this bean.
