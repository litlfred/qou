# Merge-train overwrite audit (2026-12-05)

Read-only audit of what the merge train (PR #11812, 143 commits rebuilt from 34 PRs, plus the
other merges of 2026-12-05) took away from content that was already on `main` or that an owner had
approved. Nothing was restored by this audit and no baseline was raised.

## Method and limits

- **Base** = `ead79b3c9` (`main` immediately before the first train commit, 2026-12-05 10:37Z).
  **Head** = `origin/main` at `8c5ec829f` (11:24Z).
- Three line-set comparisons over every file the 143 `Rebuilt-from` commits touched: (1) lines a
  train commit added that are absent at head; (2) lines present on the base that a train commit
  removed and that are absent at head; (3) key-set comparison for JSON baselines and
  `references.bib`. Lean declaration names were also checked: a train-added declaration whose name
  occurs nowhere under `folio/` at head.
- **Not verified:** no Lean build, no qa-sweep, no precision gate. Hunks lost to a deliberate
  rework (a later commit in the same PR, or a strangler rename) were separated by reading the file
  history, not by running anything.
- **Not a loss (checked, left out):** Lean declaration-level check found 13 train-added names
  missing at head; all trace to a later commit in the same PR that reworked them
  (`BondStrandDecay` 20a1d6dbe, `KashaevHornSplit` 2b1b2f080, `LeptonBundleNahmTauR6L` b6410aea5,
  `width_eq_wkb` owner tap 647f9af6f, `BlochRigidity` wrapper retirement 679e2ef9c). The thousands of
  removed lines in the S-MX / tnz8 / tnza Lean files are namespace renames, not losses.
  `owner-rulings.md` lost 0 lines. `base-ring-baseline.json` lost 0 keys.
- `docs/audits/lean-kg-coverage.json` (10,426 keys fewer) and
  `docs/audits/mathlibext-namespace-baseline.json` (65 fewer) shrank: consistent with the renames and
  with "baselines drain", **not** investigated key by key.

## Loss table

| # | PR (original) | File | What was lost | Last good commit | Overwriting commit | Restore difficulty |
|---|---|---|---|---|---|---|
| 1 | #11539 (train) | `docs/audits/base-ring-exceptions.json` | **97 of 103 exception entries.** File went from 85 entries (base) to 6. 80 base entries and 17 added by train PRs (#11510 `BracketCut`; #11573 `GaussSumSpectralDual`, `HasseDavenportTwo`; #11565 `ConnectorStokesJacobian`, `RydbergContentLadder`; #11601 ten `TL*` files; #11596 `GammaGammaEndpointSelection`; #11638 `OcneanuCoherentTower`). All 97 lean files still exist. | `94b8119d6` (34 entries: base plus 11510 .. 11638) | `9fe54ddcb` (tnz9 batch 1) rewrote the file from the #11539 side | **Easy, mechanical.** Union of the base file and every train-added key; keep the 6 head keys. |
| 2 | #11279 | `scripts/generate-accuracy-scorecard.py` | g_A against FLAG 2024 lattice (`g_A_flag2024`, bean qou-j0m5 owner card), V_us/Cabibbo row, the tau_n outer radiative-correction row and its `neutron-outer-rc-and-ft-ratio-probe` witness load | `8aab8ad75` (tau_n outer), `fb6cb976e` (g_A FLAG) | `647f9af6f` (from #11366) | **Medium.** Two hunks to re-apply; regenerate ACCURACY.md and the dashboard. |
| 3 | #11448 | `scripts/generate-accuracy-scorecard.py`, `computations/scorecard_epistemic_status.py`, `ACCURACY.md`, `accuracy-dashboard.md` | Deuteron counit-skein row (`deuteron_counit_skein`, conj `deuteron-counit-skein-binding`, witness `binding-qhamiltonian-rotational-scale`, B_skein 2.22376 MeV) | `6cf061f1f` | `647f9af6f` | Medium. Owned by the pairing/scorecard thread (already known). |
| 4 | #11363 | `scripts/generate-accuracy-scorecard.py` | Tritium re-score on the production Coulomb (`Q_beta_3H_weyl_2sinh_at_production_*`, `tri_*`; strong charge symmetry chi_pp = chi_nn wording) | `7488e4720` | `647f9af6f` | Medium. |
| 5 | #11366 / #11812 | `scripts/generate-accuracy-scorecard.py` | W6 row (`w6_n`, "bonds on one fundamental port", all A >= 2) and the `w6-reading.witness.json` row; per-row keys for `m_mu`, `m_n`, `delta_m_np`, `m_p`, `m_K/m_pi` element rows in their old form | `0b418637b` | `647f9af6f`, `aaab63189` | Probably deliberate (owner tap "W6 to backup"); confirm. |
| 6 | #11366 | `computations/scorecard_epistemic_status.py` | Conditional rows `deuteron_counit_skein`, `q_beta_composite_production` (0 at head); `colour_fidelity_tower` and `binding_w6_fundamental_port` now `Unclassified` (were `Conditional`); their `ConditionalRowConjectures` entries (`conj:deuteron-counit-skein-binding`, `conj:colour-fidelity-bond-premise`, `conj:bond-uses-one-fundamental-port`) | `6cf061f1f`, `89ddec6612` | `647f9af6f`, `aaab63189` | Other threads own this file. `q_beta_pauli_pairing` is back at head (8c5ec829f). |
| 7 | #11366 | `introduction/accuracy-dashboard.md` | 20 lines: g_A, V_ud, tau_n outer rows, the deuteron counit-skein row, free-neutron split rows (m_n, delta_m_np, Q_beta in the older form), the "with Pauli ladder and T = 1 pairing" row, three "Each row carries two statuses" paragraphs | follows 2 to 4 | `647f9af6f` | Generated from the generator; regenerate after 2 to 4 are restored. |
| 8 | #11505 | `references.bib` (via `folio/schema/references.ts` + `folio/references/`) | **18 bibliography keys**, 17 of them still `\cite`d in content: `boas1954`, `carlson1914`, `chen-zhu-twist-knots-2023`, `chudnovsky1984-contributions`, `futer-kalfagianni-purcell2008`, `ge-meng-wang-yang-2024`, `ginzburg-kumar1993`, `grinspan2002`, `gross-koblitz1979`, `lang1978-distributions`, `lebed2013-braided-systems`, `littlewood1912`, `murakami-double-twist-2025`, `panitch-romo-2026` (0 citations), `titchmarsh1986`, `waldschmidt2004-open-diophantine`, `waldschmidt2006-periods`, `wolfart-wustholz1985`. Commit `1f7474b58` edited `references.bib` directly with no `folio/references/*.json` file, so the train fix-up's regeneration (`9b71f9b97`) dropped them. | `1f7474b58` | `9b71f9b97` | **Easy.** Create the JSON files from the bib text in `1f7474b58`, add `ORDER` lines, regenerate. |
| 9 | #11366 | `computations/probes/mtower_closed_web/closed_web_qilp_probe.py` | 6 added lines (`res` dict fields, `Lsp` build, state-file name by chart); likely superseded | `797af23e6`, `4d44319d6` | later edit | Check with owner thread. |
| 10 | #11248 | `scripts/rust-constant-provenance-baseline.json`, `ingest-reference-datasets.py`, `gen-qou-constants.py` | 33 of 47 baseline lines, 3 and 2 docstring lines | `68834c04b` | later regeneration | **Do not touch the baseline**; only check that the provenance gate is green. |
| 11 | #11655, #11689, #11542 | `docs/audits/transcendental-per-theorem-baseline.json` and `2026-12-04-transcendental-per-theorem.md` | Entries for moved modules (14 + 6 lines) | none needed | strangler moves | Drains by design; nothing to restore. |

## What is fine

- `docs/coordination/owner-rulings.md`: 0 lines lost against base.
- `docs/audits/base-ring-baseline.json`: 0 keys lost.
- Lean declarations: no declaration was dropped by a rebuilt commit that a later commit in the same
  PR did not drop on purpose (13 names checked, 13 explained).
- `QOU.lean` import lines: 3 added lines missing at head, all for modules since moved to `Core`.

## Asks

1. Row 1 and row 8 are the two clean regressions that no other thread is repairing.
2. Rows 2 to 4 and 6 to 7 are one root cause, `647f9af6f` taking the #11366 side of the generator
   and scorecard files. Owner threads should restore from the last good commits listed above.
3. Never raise a baseline: row 10 and the drains in row 11 stay as they are.
