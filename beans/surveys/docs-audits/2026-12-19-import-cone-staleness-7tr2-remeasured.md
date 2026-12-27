# Import-cone staleness backlog (bean qou-7tr2), re-measured on main 2026-12-19

The 2026-08-30 triage reduced 1,799 import-cone flags to seven module questions. Each one is re-read here against `origin/main` at `c8987eabca`. Method: for each changed **symbol**, find the producers that reference it, then the witnesses those producers write, then compare the witness `computedAt` with the date the symbol last changed. This is the symbol-level test that `qou-a2q5` asks for. A bare module-name import cone is not used. On this shallow clone a stem-matched cone reaches 5,767 files and is useless.

| module (Aug flags) | August verdict | 2026-12-19 |
|---|---|---|
| `pyhecke/constants.py` (1470) | mostly false; 12 `E_HARTREE` producers | 12 files reference `E_HARTREE`. 6 have no witness, 5 have witnesses newer than 2026-08-30, and **1 was stale**: `aufbau-ell-penetration-hartree-pinned`. Re-run here: `E_HARTREE_EV` 27.211467573147633 → 27.211411695916652 eV (−2.05 ppm), `Ry_eV` moves with it, and both assertions still pass. **Refreshed.** |
| `canonical_trm_reference.py` (137) | REAL | **Drained.** No live code carries the 17-digit convention-C literal `1.065306228613167…`. Every remaining hit is a comment, a docstring, or the deliberate `RECORDED_FALLBACK` in `he4_witness_convention_attribution_probe.py`. Of the 30 direct consumers, none has a witness older than 2026-08-30. The six habiro producers that multiplied the literal in (`06788fd463`) are refreshed (2026-11-20 / 11-24 / 12-16) or write no witness. |
| `substrate/hecke_core_symbolic.py` (121) | false | Still false. Its 28 transitive importers have 4 witnesses dated before 2026-08-31, and none of them reads `TR_M_SYM`. |
| `qbeta/qbeta_utils.py` (49) | false | Still false. The August diffs moved no value. The module has changed since then (c_3 re-derivation, 2026-12-06), but that is tracked by the c_3 drift guard (#12516), not by this bean. |
| `probes/_gap_a4_qsafe.py` (17) | false | Still false. The diff was a `sys.path` bootstrap only. |
| `derivation_chain.py` (4) | real, below the 44th digit | Closed. `TR_M_AT_Q0` became a live view on 2026-09-13 (`1ee14c582d`). The one witness older than that, `canonical-derivation-pipeline-compliance`, names `TR_M_AT_Q0` only as a string label and does not read the value. |
| `nucleus_real_sdp.py` (1) | false (provenance only) | Still false. |

**What is left:** nothing from the seven questions. The one genuine mover was refreshed in this PR. That witness's environment block no longer lists `pyhecke_native`, because this container lacks it. The producer does not import it: its imports are mpmath, witness_base, q_parameter, hecke_core and _precision.

**Not addressed (separate class):** `pyhecke.constants.E_HARTREE_EV` is still a float64 downcast (`float(e_hartree_ev_mp())`), and the aufbau producer reads it through `mp.mpf(str(...))`. So its parameters carry only about 16 digits. Reading `e_hartree_ev_mp()` directly would be a precision increase. It is left for a precision bean and is not done here.

`scripts/precision-gates.sh --changed` reports RED gates on this tree. None of them names this witness. The NEW entries are other files already on main.
