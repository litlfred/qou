# compute-precision-auditor — session log

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## Session log

One line per audit: what you gated, what the gates returned, any entry above
you confirmed or corrected. Keep under ~200 lines — prune the log, never the
TRAPs.
- 2026-09-01 — bean `t7qv`: split `measurement-hygiene-traps.md` out. **Read that
  file** — six traps, each a claim I had to withdraw: `abs(x) > tol` on a sign-proven
  quantity; single-root bisection with no bracket; an unverified linear solve
  (residual `1.3e-1`); assertion thresholds written from prose; a container reset that
  silently moved the checkout to another branch; `--depth=1` poisoning `merge-base`.
  Two operational facts worth carrying inline, because they change what you compute:
  **the stored f64 `y_lambda` tables set a `~1e-8` floor on anything through
  `load_cost`** (quote seven digits there, not fourteen), and **atom bonds do not
  commute** — insertion order is worth `11 %` at `A=3` and `38-40 %` at `A=4`, so take
  the order from `atom_gen_chains` (interleaved) and quote it with any trace.
  **BEFORE OPTIMISING ANY HECKE TRACE:** convention D zeroes every partition with
  `>=3` rows at *every* strand count. `n=12` is **7 nonzero blocks of 77**, largest dim
  `297`, built in `0.04 s` — `A=4` was believed to need `H_12` and be unreachable; it
  is under a second. `A=5` comfortable (2002), `A=6` sparse (13260), `A=7` out.
  Weights `y_(n-k,k) = [n-2k+1]_q / Z`, `sum(y*dim)=1` at `q0`; exact against
  `load_cost` at `n=9`. Full derivation and cross-checks in the detail file.

- 2026-09-03 (qou-pdg9): exact leading-order coefficients by running the
  duck-typed `Fraction` seminormal pipeline over power series; three traps
  (valuation, constant allocation, `reject_float64_q` vs short decimals) —
  see `exact-series-route.md`.
- 2026-09-04 (qou-btqh): drained the braid-encoding-audit float64 ECHO CHAIN,
  6→0 (option-b 8→0 too, both baseline entries REMOVED). Three lessons worth
  keeping. (1) **Fixing the source clears pass-through echoes automatically,
  but audit-COMPUTED fields do not** — `braid_encoding_audit` reads upstream
  tr_M and also *computes* two relative-error assertions from them; once the
  upstream became strings those assertions must parse to mpf, compute in exact
  arithmetic and fmt the `computed` (add_assertion takes str; `passed` coerces
  with float()). The bean said "6 echoes can't be fixed in the audit" — true
  for the 4 pass-throughs, false for the 2 computed assertions + 1 literal.
  (2) **`option_b` fed the float64 alias `q_parameter.Q` to a lambdified
  trace, then `float()`-cast** — DOUBLE float64-poisoning; fix is
  `set_compute_dps()` + `mpf(Q_50_DIGIT_STR)` fed in, mpf out, fmt. Confirmed
  clean in import-time-dps because `set_compute_dps()` sits at module scope
  ABOVE the `Q0_MPF` constant (the pattern that gate demands). (3) **A content
  block `\approx 1.88432` (6 sig figs) → carry the VERBATIM string "1.88432",
  never fmt-pad to 60** (draining-raw-float64 READ row, confirmed against a
  real `\approx` quote). The hand-maintained `markov-trace-assembly-proton.derivation.json`
  target_value was carried verbatim from its exact-source witness
  (`atomic-tr-m-mpfr-50dps-proton`), `float(new_str)==old_f64`. Also: also
  corrected a stale option_b assertion comparing the D value against the
  retired C reference 1.63315 (failed by 0.25) → 1.88432, now passes. Family
  reds are the documented inherited-main set; the 2 NEW raw-float64 files
  (probe-toroidal-legendre-weinberg-gate, c2-diagonal-insertion) and the 1 NEW
  import-time-dps (probe_toroidal_reeb_deformation.py) are all unmodified
  pre-existing backlog, not mine.

- 2026-09-03 — SM gauge-coupling row (params 14-16). Gate family: **EXIT 1**,
  10 blocking reds, all pre-existing. Four carry-forwards:
  * **`precision-gates.sh` DIRTIES THE TREE** — it regenerates the eight
    tree-measuring audit witnesses it runs. `git checkout -- computations/`
    afterwards, every time; never commit them from a branch (bean `qou-v0t8`).
  * **A bare container needs `pip install mpmath` then
    `pip install -e tools/qou-substrate`** or the family exits **2** with
    "PREFLIGHT FAILED … This is NOT a gate failure. Nothing was examined."
    Exit 2 is neither green nor red.
  * **A producer that HARDCODES its q₀ literal is invisible to three detectors
    at once**: absent from `q0_anchor_manifest.json` (stem lookup never fires),
    witness has no `q0Anchor` (filed `Q0_ANCHOR_MISSING`, not `Q0_FLIP`), and
    `hardcoded_literal_audit` keys only on `codata_constants.py` entries, which
    q₀ is not. Case: `alpha_em_form_ladder_probe.py` carries the **retired**
    muon pin A `1.10997859555733471`; 193 py/lean sites still do.
  * **sympy→`numpy.complex128` is a float64 route no gate sees.**
    `mpf_mixed_arithmetic_audit` looks for mpmath/f64 *mixing*; a producer that
    never imports mpmath and casts exact sympy matrices to `np.complex128` for
    `np.linalg.eigvals` passes it while being f64 end to end. Case:
    `close_321_weinberg_gap.py` — witness declares `engine: sympy`,
    `compute_dps: 70`, carries **127** raw-f64 fields, `det_product:
    -0.9999999999999998`.
- 2026-09-04 — `computations/deltalambda/` q₀ re-pin tranche (qou-9ugp), 23 units.
  Gate family run in full: **EXIT 1, 11 blocking reds, ALL pre-existing** — raw-float64
  ratchet NEW 3 / REGRESSED 3 and every one has **0 commits on this branch**; only 4
  `deltalambda` lines in a 435-line log, none a file I changed. `deltalambda` anchor
  stamps `None` 125 → 105, `proton` 67 → 83, `comparison` 0 → 3, `ambiguous` 0 → 2,
  false `independent` 24 → 23. LP-dual validator: 6 missing-dual witnesses corpus-wide,
  **none** in this directory. Six carry-forwards, the first two new TRAPs:
  * **TRAP — "38 producers carry a literal" was 23.** A `grep -F` on the retired pin
    matches the HISTORICAL NOTE a previous drain leaves behind: 13 of the 38 were
    already fixed and carry the literal only in a comment saying so. Classify by AST
    (comment / docstring / live line) before sizing a tranche. Conversely the same
    grep MISSES a 17-digit transcription (`1.1099785955573347`) — the pin forks at the
    19th digit into three tails, `…4711748…` (he4, 7.3e-18 apart) vs `…4719899…`.
  * **TRAP — `wrap_legacy(...).save()` does NOT stamp `q0Anchor`.** `build()` writes it
    only when the pin is POSITIVELY declared: a `q0_anchor_manifest.json` entry, the
    env var, or **q0 evidence in the payload**. Importing `q_parameter` is not enough
    for this shape. Record `context.q0` AND list the stem, or the witness stays
    `Q0_ANCHOR_MISSING` after a correct migration.
  * **A false `independent` is the signature defect of a hardcoded pin.**
    `c_knot_tau_transfer_artifact` declared `q0Anchor: independent` citing an AST
    import-cone walk that found no `q_parameter` — true of the imports, false of the
    computation, because the pin was typed in. 5 of its 6 published quantities move
    (h, 1/h, μ₀ at 1.11e-7; E_rot, τ-ratio at 3.06e-9); only `C_knot` is genuinely
    q₀-free. An import-cone detector is blind precisely to the producer that freezes
    its pin — the two defects select for each other.
  * **Migrating the CODE does not migrate the WITNESS PROSE.** After the 2026-08-29
    drain, 7 committed witnesses here published `q0_convention: "muon-canonical"`
    beside `q0Anchor: "proton"`, and 5 carried `q0AnchorReason: "producer declared
    q0-independent (q0_anchor=False)"` beside `proton` — the arg was removed, the
    string outlived it, because a preserved top-level key is not re-derived.
  * **`fmt()` on a low-dps value MANUFACTURES digits — the mirror of float64.**
    `mu3_anchor_consistency` runs at `set_compute_dps(40)`; `fmt` renders at
    `OUTPUT_DPS=60`, so `fmt(rel_q*1e9)` invented 20 digits and diverged from truth at
    digit 33. Also `mp.nstr(Q_PROTON, 50)` of a 40-dps mpf padded ten digits into the
    anchor field. Recompute in `mp.workdps` **from the canonical STRINGS**; verify the
    rendering is stable across two working precisions (60 dps was NOT: `…666793612`
    vs `…667054978` at 80/120).
  * **Run the HEAD producer before attributing ANY move.** Two cases here.
    `deltalambda-bareven-b4-magnitude`: 25 of 31 diffs reproduce at HEAD, including a
    verdict flipping "rho3=6.0 (+58%)" → "rho3=2.466 (−35.3%)"; the pin was 4 fields at
    2.4e-10. `he4-binding-k-fingerprint-stage1`: the whole top-10 ranking, a 2.91×
    target and a 1.4% `cp_trace` all reproduce at HEAD — a **stale consumer** of
    `canonical-tr-m-via-chi-cache` whose sibling reading the same field was current.
    Pin sensitivity there is **4.02**, not the 1.2e6 a 1.4%-is-the-pin reading implies.
  * **Two agents on one checkout: use `git commit -- <paths>`, never `add` then
    `commit`.** A sibling's `git commit` swept my staged files into its own message
    while I lost the race for `.git/index.lock`. The pathspec form never leaves
    anything in the shared index. Also: a sibling's untracked-file cleanup deleted my
    `_headcopy_*.py` mid-run and the producer died at `file_content_hash()`.
- 2026-09-05 — beans `qou-brkp` / `qou-49vn` / `qou-16yn`: the tr_M provenance arc.
  **Six traps split into `measurement-hygiene-traps.md`** — all mine, all caught by
  measurement: comparing an input's change date to the consumer's NEW run instead of
  its previous one; reading a commit timestamp as a compute timestamp; a data
  dependency through a witness JSON being invisible to any import-cone audit; a field
  named `convention` that does not carry the convention you mean; reading a truncated
  numeric string as a value; and a stale BASELINE sitting in a source comment that
  reads *"Measured after the fix, with the binary built"*. Plus the BASELINE for the
  +48.1039 % `tr_M` move (a y_λ weight-table regeneration) and the p–n colour-weight
  localisation. **Read that file before auditing any witness-to-witness dependency.**
- 2026-09-12 (`qou-oiz3`, PR #7245): owner directive **"excise float64"**, acting on
  the finding PR #7237 / `qou-t6be` left. Three TRAPs above are new and all three cost
  me a wrong sentence first: mpf-typed-but-float64-valued, the cached-table dps, and
  the per-block bound not transferring to a cancelled total. Four more, worth carrying:
  * **The cited lines are where the previous report LOOKED, not the surface.** Two
    became **nine** sites + the cache. Two of the nine (`atom_markov_trace`,
    `atom_frobenius_norm_sq`) are on a *different leg* of `binding_energy`
    (`binding_from_frobenius_pairing`) that the original framing never reached.
  * **Run BOTH arms before attributing a stale witness.** `uic-binding-a-series` is
    3.9e-15 off; the obvious read is "my change moved it". The baseline arm gives the
    **same value as post-fix**, so it is upstream drift. Cost: a second 21-min run.
    And the arms agreeing is **not** evidence the numbers agree — `binding_energy`
    returns `float(B)`, so the comparison happened after a cast to 53 bits.
  * **A timing in PROSE defeats every field-name mask** (already in
    `measurement-hygiene-traps.md`; hit again). `binding-word-3A-reembedding` "moved"
    in 4 fields, all four wall-clock, two inside an assertion's sentence.
  * **`git checkout -- computations/` is what the gate PRINTS and it eats source
    edits.** Revert the 11 contended audit witnesses BY NAME.
- 2026-09-19 (`qou-oiz3` + `qou-5eg1`, PR #7443): landed both arcs, owner-authorised
  ("measure first AND land now" on both). Five TRAPs above are new. Gates: family run
  **twice** — once on the branch, once with all five changed files materialised at
  `origin/main` in the same tree — **identical 11-red list, 529-line logs differing in 5
  lines**, four of them explained (my file count, +21 long literals from my refreshed
  witnesses, tree-dirtiness) and one **not mine at all** (`numpy-importing files`
  1246 → 623, because a sibling removed two stale agent worktrees between the runs — a
  reminder that the tree a gate measures includes `.claude/worktrees/`). Raw-float64
  ratchet NEW 0 / REGRESSED 0 both arms. Three operational notes: **the exposure
  instrumentation is worth more than the sample** (a call counter decided in one run what
  a 919-witness cone could not); **refresh only witnesses whose BEFORE arm reproduces the
  committed value** — five of eight Arc-B movers carry unrelated upstream drift a refresh
  would sweep into the PR, and `fr-pullback-cosh-h` did not move under my change at all
  yet differs from its committed witness in 73 fields; and **a relative move of 1.000 can
  be nothing** — `hecke-log-decomposition-probe` "doubled" from 1.811e-71 to 3.622e-71,
  which is a residue at the arithmetic floor.
- 2026-09-14 (`qou-6b9y`, PR #7372): extracted the XXZ n-string band the sibling
  probe could not, `E_n(k) = -2(q^n + q^-n - 2 cos k)/[n]_q`. Gates: family run in
  full via `precision-gates.sh --changed` — **EXIT 1, 10 blocking reds, ALL
  pre-existing**; my files appear in **zero** of the 525 log lines, and the branch
  touches nothing else under `computations/`. `probe-float64-guard --strict` clean
  on all three `onedim/` files. Two new TRAPs above, both mine before they were
  caught. Three operational notes: **the gate run reverts the ephemeral-only audit
  witnesses itself** and names the substantive movers separately — revert THOSE by
  name, never `git checkout -- computations/`; **a concurrent sibling on the same
  checkout committed my uncommitted working-tree edit into its own commit**
  (`9534fba59`) while I ran the gates, which is the `git commit -- <paths>` rule
  from 2026-09-04 seen from the other side — commit before a 5-minute gate run, not
  after; and **`q_at(mp.dps)` is the right anchor call for a probe** (proton pin,
  production default) with explicit rational controls beside it.
- 2026-10-13 (#7735 triage, `claude/precision-gates-triage-2026-10-13`): full family on
  `main` `e43d2617f2` = **11 RED**; 10 were already red at the 2026-10-05 boundary
  (raw-float64 went red 2026-10-10, `4dea60d6e5`). Fixed at producers: q0 token (5 probes),
  module-scope dps (8), READ-value / timing / L_inf padding (4), registry literals (5),
  stale E_0 witnesses (3). After: **10 RED** (raw-float64 green), every other count equal or
  lower. Blocked producers worth knowing: `rho_binding_constancy_probe` and
  `saddle_offset_zero_location_probe` CRASH at HEAD; `qbeta_derived_w_overdetermined_test_probe`
  hits tr_m_word_lq Case C (do not chain, see above).
- 2026-10-13 (PR #7785): `aK_v2` float64 -> mpf. Sweep witness padding 45 -> 0;
  gates `--changed` 9 reds = pristine-main's 10 minus `float64-padding`. HEAD
  producer reproduced the committed witness first (0 moves), so all 227 moves
  (max rel 2.3e-14) are the fix. Kernel got 7x FASTER (7m32s -> 1m07s) by
  skipping y=0 (>2-row) shapes. New TRAP above (import reassigns dps).
- 2026-10-13 (PR #7788, owner-authorised sweep): refill ratchet 202→51, value-copy
  35→25, all at the producer. Four TRAPs, each one cost me something:
  * **Emitting `scriptFile` can CREATE a copy-ratchet NEW.** The copy audit drops a
    script's own witness from the carrier set, so `E_INF_7335` fell from 4 carriers
    (SHARED, unreported) to 3 (NARROW, NEW). It was a real copy, so I fixed it with a
    read. Re-measure the copy ratchet after any provenance change.
  * **A typed constant can be a STALE PIN, not just a short one.**
    `atom_braid_active_partitions.HA` was h at an earlier q0 (off by 1.1e-7). It was
    used as a 1e-12 classification tag, so the exact h flips D's verdict
    (allPassed True→False). Run origin/main's producer beside yours before you
    commit a "same value" read.
  * **A batch restore keyed on "finished but not OK" will eat good results if the
    reviewer that defines OK crashes silently** (a missing `.res` file). That cost
    6 re-runs. Make the review step fail loudly and gate the restore on it.
  * **`pkill -f <pattern>` kills the Bash call that runs it** when the pattern is in
    its own command line (exit 144). Use `pgrep -f '[p]attern'`.
  The rest is operational. gmpy2 is absent here, so `pip install --target <scratch>`
  and put it on PYTHONPATH per run. Background tasks die at 30 min unless given a
  long `timeout`. Most refill NEWs are ONE producer each: there is no
  many-witnesses group, and the mechanical groups are by fix SHAPE (manifest,
  near-miss key, save(extra)).
- 2026-10-13 (PR #7791, aK_v2 import-cone refresh, 7 witnesses): only **1 of 7** was a
  clean cone refresh (vhat, 37 fields, 5.35e-15). The two-arm run (parent of the fix
  commit vs HEAD) split the rest: `proton-mass-full-tower` carried both the 5e-15 fix
  delta AND 0.416 drift that predates the fix. `d-from-scratch` (1.43) and
  `cross-check-trM-1ppb` (an allPassed True->False flip) had fix delta 0. Held all
  three. Skipped: mass_formula_6term (li2q guard crash at both arms), six_term_model_b
  (refuses, `qou-imkb`), and term5_aK_audit (>34 min; it never calls aK_v2). **TRAP:**
  a list of "import-cone stale" witnesses is not a list of fix-attributable moves.
  Without the base arm, three would have shipped large drift under a 1e-14 label.
  **TRAP:** the pip editable installs of qou-substrate/pyhecke pointed at a sibling
  worktree (`/home/user/wt-pgt`). Set PYTHONPATH to your own `tools/*/python`. Gates:
  the red set was identical to pristine main (10).
- 2026-10-13 (PR #7792, owner-authorised c_3 provenance trace): proton c_3 typed as
  -2.0693425728 in 7 probes vs -2.06934257711516783787971951725 from every producer
  (`qbeta_ck_cache`, the canonical extraction; re-run reproduces it byte-for-byte).
  Replaced with `qbeta_utils.c3_proton_extracted(dps)`. Two TRAPs worth carrying:
  * **A typed EXTRACTED constant can be checked by the residual it is defined to zero.**
    c_3 := (Q/Q_N2 - 1)/u^3, so the N=3 residual must be ~0; with the typed copy it was
    2.666e-6 ppb, with the extraction 3.4e-42. Cheaper and more decisive than enumerating
    pins/editions, which here reproduced NOTHING (2018 ratio, 2018 m_e, Q_NEUTRON_MEV,
    muon pins, float64 q/m_e/Q, the float64 q grid -1..+8 ulps).
  * **Any extraction through 1/u^k loses ~k*2.07 digits; carry guard digits.** At 60 dps
    c_3 parted from its 70-dps value at digit ~55, and `fmt` would have published the
    rest as manufactured digits. Helper computes at d+15, rounds to d.
  Gates: `--changed` EXIT 1, 9 reds, all pre-existing (none of 8 touched files in log);
  copy ratchet NARROW 212->206. `mcp__github__create_pull_request` not offered and
  `gh pr create` 403s (GraphQL): `gh api -X POST repos/litlfred/qou/pulls --input` works.
- 2026-10-13 (rulings D/E/G/H on #7788 leftovers). **TRAP — a stale tag literal + a bare
  `except` = a vacuous PASS.** `atom_braid_active_partitions` compared letters to a typed
  `HA` 1.11e-7 off at 1e-12; every word raised `ValueError`, `except` stored `None`, and
  "0 active <= bound" passed for months against a 2026-05-25 audit recording the opposite.
  Grep `except Exception` near any threshold test before trusting its PASS. **TRAP — a
  "stale literal" may be DEAD code or in a mismatched normalisation**: `rho_f_categorical`'s
  0.388 fallback is overridden by the peel witness at import; `deuteron_delta_i_audit` is
  dead by construction and pairs D with p/n in another basis. And the "live" 0.5751 the
  ruling cited is itself stale on main (canonical deuteron 0.151968…). Measure what the
  literal actually FEEDS before swapping it. Baseline drains: write `old − measured_fixed`
  by hand, never `--rebaseline` (main carried 51 NEW unstamped / 25 NEW copies).
- 2026-10-13 (`binding_energy` profile, branch `claude/binding-energy-profile-2026-10-13`):
  99.75 % in one Rust call; memoised it byte-identically (²H, ³H, ²H+cvxpy:
  every per-step mpf `_mpf_`-equal). Gates `--changed`: my file in 0 of 609
  lines, raw-float64 NEW 0 / REGRESSED 0. Two TRAPs above (cvxpy dependence;
  conv-D skip inapplicable). The `float(_tr)` narrowing in `atom_character_raw`
  is already on bean `qou-w2vy`; the Frobenius mpf carries a 52-bit mantissa.
- 2026-10-13 (PR #7795, owner-authorised "owning deuteron tr_M"). Canonical = borromean word,
  convention D, proton pin `0.151968339204231607592665697751`; 0.575 is the GROUPED word
  (qou-hu1f ruling 2026-09-05, factor R_quark 3.784816689 reproduced by `intra_order` alone);
  0.388 is grouped + convention C. Three TRAPs, all found by building the full grid
  (ordering × word-pin × eval-pin) instead of reading witnesses:
  * **TRAP — a prefix-keyed anchor map silently retires with its pin.** `tr_m_wenzl_bridge_mpfr`
    keyed muon on `1.10997859555` (retired pin A); the live muon pin C (`…564…`) got anchor None
    and the PROTON y_λ table → muon word/χ with proton y, 1.19e-8 on the deuteron. And the
    parsed-table cache key carried no q, so a proton call answered every later muon call. The
    tell was internal: bridge-vs-peel agreed to 1e-51 at proton and 1e-8 at muon. A pin change
    moves both methods together; a method SPLIT that appears at one pin only is a straddle.
  * **TRAP — env `QOU_Q0_ANCHOR=ideal` vs file suffix `-muon`.** The chi-cache producer and
    consumer built filenames from the RAW env string; the substrate maps ideal/muon/canonical
    to one anchor. Under the documented `=ideal` run the consumer missed every `-muon` cache and
    fell back to proton χ (T/3He/4He) or the GROUPED symbolic caches (p/n/D) — with no error.
    Normalise through `qou_substrate.witness.resolve_q0_anchor`.
  * **Two agents "contradicting" each other can both be right about different FILES**:
    "the chi-cache gives 0.152" (proton witness) vs "0.575" (`-muon` witness, built 2026-08-30,
    before the ordering ruling). Resolve by naming the file, then measure.
- 2026-11-15 (q0Anchor refill slice, branch `claude/precision-anchor-refill-c-2026-11-15`). Two TRAPs:
  * **A manifest `physical_proton` entry is INERT for a producer whose payload records two pins.**
    `build()` stamps payload-first; a payload carrying both a proton and a muon `q` resolves
    `ambiguous`, and only muon/proton are stamped, so the witness stays unstamped. Check with
    `resolve_q0_anchor_payload_first(w, script, require_declared=True)` before choosing the manifest;
    for a two-pin payload stamp `ambiguous` + reason via `save(extra=...)`.
  * **`git checkout -- computations/` after `precision-gates.sh` also reverts UNCOMMITTED producer
    edits.** Commit producer changes before running the gate family, then revert.
- 2026-11-15 (q0Anchor refill slice, branch `claude/precision-anchor-refill-a-2026-11-15`):
  9/21 stamped by re-run. TRAPs: (1) a CORPUS-MEASURING audit (raw-float64 backlog,
  intra-ordering fingerprint) cannot be "stamped, re-run, numbers unchanged" -- its
  counts track the tree; fix the producer, hold the witness. (2) 3 rev_* producers
  already carried q0Anchor in source; their witnesses were simply never re-run. (3) a
  stale CONSUMER shows up as added rows (`rev-edge-relaxation-window` reads the
  k<=12 exact-maximiser witness; committed copy saw k<=10). Run the upstream with its
  committed env (`REV_EXACT_KMAX=12`) first. (4) parallel agents share
  `<scratch>/maturin.log`/`cargo.log`; name logs per agent.
