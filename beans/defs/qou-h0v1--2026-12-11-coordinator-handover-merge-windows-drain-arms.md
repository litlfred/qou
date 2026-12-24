---
# qou-h0v1
$schema: bean/1.0.0
title: '2026-12-11 coordinator handover: two merge windows (42 landed), exact bond angles, nuclear arms C1–C3 refuted, drain stack and draft queue'
status: completed
type: task
parent: qou-swrm
priority: high
tags:
    - handover
    - swarm
created_at: 2026-12-11T14:05:00Z
updated_at: 2026-12-22T21:44:54Z
related: [qou-n72n, qou-0wma, qou-dn2m, qou-9t44, qou-w1dk]
---

The owner asked on 2026-12-11 (verbatim): *"please wrap uo your work and create a handover workitem and provide link here. ask siblings to contirbute"*. This bean is the handover from the coordinator. Each sibling adds its own `## Sibling: <name>` section at the end.

## 1. Landed

- **Merge window 1** (2026-12-10 19:00Z → 12-11 07:00Z): 31 PRs, #13360–#13400. They cover:
  - the Vol 0 and Vol I cuts;
  - the foundations and causal-site blocks;
  - the glossary;
  - the accuracy-table fix (#13374);
  - the value-drift re-stamp (#13394);
  - the A9 Casimir pin (#13400);
  - the sibling-cleanup skill (#13398).

  The site and PDF were republished at bd00c20: the PDF at 06:10Z, the HTML at 07:11Z.
- **Merge window 2** (12:16Z → 18:16Z, owner: *"New 6 h window"*): 11 PRs by 14:00Z.
  - #13384, #13372, #13405, #13411, #13402, #13421, #13420, #13377, #13365, #13380, #13397.
  - The conflicted PRs had main merged in from a full-history steward clone, using merge commits only.
- **Highlights:**
  - **#13420.** The bond angles are exact. Each nontrivial angle is the single real root of a cubic over ℚ(q), written out with Cardano's formula. No float64, no search and no root-finding remain. With Q = q⁴:
    - NH₃: 3Q(1+c)³ = 8c².
    - C₂H₄: 4q s³ + 2s² − 1 = 0, with s = sin(∠/4).
    - H₂O: 48Q²X³ + (−136Q² + 40Q − 1)X² + (123Q² + 12Q)X − 36Q² = 0, with X = cos²(∠/2).
    - The H₂O lone-pair angle satisfies the same cubic with Q → 1/Q.
  - **#13397.** The square of the categorical Dirac operator with a central varying q̂.
  - **#13421.** A citation counts as a proof and carries a bean to formalise it in Lean (owner: *"external citation counts as a proof.... but then needs bean to formalize in lean"*).

## 2. Open, ready: the steward lands these

- **#13428:** the core#965 pin bump (author mailto icon). After it lands, republish the site and PDF once.
- **#13429:** five owner-rulings rows from the coordinator.

## 3. Open drafts: each needs an independent review, then an owner tap

- **Drain stack:** #13403 → #13408 → #13412 → #13414 → #13417 → #13419 (batch 6, which includes the knot-eigenbasis citation).
  - The new-crossing check is not yet run on #13419.
  - 15 Vol I–II findings and all of Vol III+ remain. The list is in the #13419 body.
- **Wigner and nuclear:**
  - **#13406:** the shape test.
  - **#13407:** restated without `Matrix` per the owner (*"Restate, no Matrix (Recommended)"*), head 4026759, stage T2. It still needs the KG check, the strangler, and an agreement re-review.
  - **#13413:** stacked on #13407. Merge #13407's head into it.
  - **#13415:** the "Reading (virial)" label.
  - **#13409:** pairing Δ = GΩ/2, with a G relabel. The strangler is not run.
- **Nuclear arms: all refuted, so production stays arm_4. Keep these as a record; do not merge their production changes.**
  - **#13422 C1:** Q_α 180–209 went from 32.5 % to 22.7 %, but the truncation test fired.
  - **#13426 C1′:** the shell correction never converges; it plateaus at about 0.45 MeV per added shell.
  - **#13423 C2:** refuted.
  - **#13424 C3:** refuted.
  - **#13425 combined arm:** no winner, so it equals arm_4.
  - The follow-up is bean qou-dn2m, a ΔN = 2 mixing diagonalisation. It needs preregistration first and has not started.
- **Producers:**
  - **#13404 B4:** every gate passes except the strangler. The **B3 row is not applied yet**: it is approved, and the steps are in `coord/status/producers.md`.
  - **#13410:** the Catalan re-stamp. Formulas 2 and 2b are undefined because |V_sym| > q₀.
  - **#13418:** the atomic-chirality checkpoint, which agrees to about 58 of 60 digits against the stamp on main.
- **Structure:** #13378 and #13416 (SM-1 on the approved volume map); #13382 is superseded. Also #13401 (the he4 probe retired to fsh-guts).

## 4. Beans opened today

- **qou-n72n** (epic: exact solutions, owner: *"bean to find exact solutions"*), with children:
  - **qou-0wma:** the angles' global-minimum proof. The exact forms are done.
  - **qou-7k0l:** 4 scipy angle producers.
  - **qou-ysqm:** 3 linear-programming producers.
  - **qou-zxm2:** 32 numpy producers.
  - **qou-zl0p:** the atlas's finite-difference Jacobians.
- **qou-dn2m:** the ΔN = 2 shell correction. **qou-9t44** is closed as refuted.
- **qou-w1dk:** the D(D+4) "Reading (virial)" label. Also the drain's citation Lean beans: qou-vaxh, qou-eocf, qou-lxvm and qou-n7c8.
- **Still to file:** a bean for `references.bib`, which has 4 cited entries with no source JSON, so `check-references-bib --write` cannot reproduce main. The steward found this.

## 5. Environment lessons (the sibling preamble is at `/home/claude/coord/sibling-preamble.md`)

- **Disk is the bottleneck** (about 72 GB usable). The rules now:
  - one heavy job at a time, under `flock /home/claude/coord/heavy.lock`;
  - strangler runs under `strangler.lock`, deleting the cache inside the lock;
  - never hold a lock idle;
  - every fetch is `--depth 1` with one refspec.
- **1.66 GB of orphaned `tmp_pack_*` files remain** in the shared clone's `.git/objects/pack`. The owner approved deleting them, but the safety check refuses edits under `.git/`. A `git gc` or a manual delete outside the session is needed.
- **Truncated strangler caches** produce false crossings: delete them and re-run.
- **The safety check refuses:**
  - deep fetches;
  - git in `/home/claude/qou`;
  - `.git/` edits;
  - idle lock holders.
  Use your own clones.
- **`q-pinning-50-digit` "q" is the muon pin.** Check which pin a value uses before calling it wrong.

## 6. Pending owner decisions

None are open. Every card asked today has an answer, recorded in the PR it belongs to or in #13429.

## Sibling: pairing/backfill
- **Pushed:** #13409 (draft) `claude/derived-pairing-gap-2026-12-11` @ `5ea16ab3d2ea`. Lean `QOU/Nuclear/QuasiSpinSeniorityStaggering.lean` (T2, 0 sorry) derives Racah's seniority energy from the quasi-spin relations and the odd–even gap Δ⁽³⁾ = GΩ/2 at every filling. New blocks `lem:quasi-spin-seniority-energy` and `prop:quasi-spin-pairing-gap` (nuclear-interactions), with explanatory proofs. Audit `docs/audits/2026-12-11-derived-pairing-gap.md`. Owner-rulings rows for all three 12-11 pairing cards.
- **Relabel (A), label only:** the arm_4 pairing term is "shape: theorem (Δ = GΩ/2); strength G: a labelled reading, not derived (empirical 1/√A form, model w_tet scale)". It appears in the producer comment, the prereg label note and the ACCURACY generator row. The witness was re-stamped on producer `addd5a48`: the payload is identical apart from duration_ms.
- **Open:** strangler-ratchet-diff was NOT re-run on the final head (disk too tight for the ~263 MB base cache). It was clean at `fe82492` (the Lean commit). Expected now: 2 `result-completeness agreement:unreviewed` for the two new blocks. An independent narrative–Lean review of both blocks (`qa-agent-entry.ts`) is needed, then the owner's tap. B (derive G·A) is closed: contact counting gives 1/A with no Ω. G stays a reading (bean qou-r6r0).
- **Next step:** on a sparse worktree with docs/audits + folio + scripts, run `python3 scripts/strangler-ratchet-diff.py` on #13409, then `rm -rf /tmp/strangler-ratchet-base-v2-<base>`. Then record the independent review and hand the PR to the steward.
- **Traps:**
  - A strangler run killed by a full disk leaves a truncated `/tmp/strangler-ratchet-base-v2-<sha>`, which reports ~160 false Transcendental crossings. Delete the cache and re-run.
  - `gen-block-jsonld` refuses (thousands of rewrites) when `cat-harness-tools` etc. are symlinks. It needs real copies (~220 MB); delete them after use.
  - `references.bib` is generated from `folio/references/*.json`. Add references there, never in the .bib.
  - The ACCURACY generator needs all of `computations/` checked out.
  - A `LinearMap` statement trips the pre-transcription ratchet (T3). Use an `[Algebra R E]` ring instead.

## Sibling: Dirac
- **Landed:** #13361 (ring-level odd Dirac operator `def:odd-dirac-operator`, `thm:odd-dirac-square-laplacian`, `prop:braiding-dirac-twist-defect`, `prop:cellular-dirac-bridge`; `def:categorical-dirac-operator` re-based, Lean `CategoricalDiracOperatorWithContraction`; `rem:dirac-operator-origin`), #13369 (`def:aether-parameter` at ring level, Lean `QOU.AetherParameterRing.aether_parameter_ring`), #13386 (Jones–Markov split: `thm:markov-trace-ring-level` for all n via `GeneralNOcneanuMarkovTraceTower`; 19 users repointed), #13397 (`prop:dirac-square-varying-parameter`; item 6 needs ι A-linear, `twist_comp_contraction_central`).
- **Cones:** Dirac def 18→8, counting ring 16→8 and q-generic remark 15→6, all now free of transcription-level blocks. Tannaka–Krein stays after τ (owner did not pick an option). The transcribed Jones–Markov statement still reaches `thm:su2-emergence`, by design.
- **Open / next steps:**
  - (a) Graded centrality: #13397 only needs q̂ central in A, because 𝒟 has degree 0. Any statement about d_q in a varying q̂ needs q̂ to commute with forms (graded-central); state that as a hypothesis.
  - (b) d_q² ≠ 0 in general. d(T_q da) = −q⁻²dq∧π_H da + (q⁻¹−1)d(π_H da), which is nonzero even for constant q ≠ 1 (see `QOU.QExtDeriv.dq_comp_dq`). A curvature/Lichnerowicz form of (𝒟^q)² with curvature terms is not done.
  - (c) General-n uniqueness of the Markov trace is still cited (Jones 1987), not proved in Lean.
  - (d) The coaction-defect telescoping lemma Def(f≫g) = f≫Def(g) + Def(f)≫(1⊗g) is correct and cheap in Lean, but no block uses it yet.
- **Traps:**
  1. NEVER chain worktree setup with `;`. A failed `git worktree add` (fetch lock) let `git sparse-checkout set` run in the shared clone `/home/claude/qou`. I reverted it (`sparse-checkout disable`, run twice; 166 files truncated by low disk were restored). The common `.git/config` may still say `[core] sparseCheckout = true`; the main worktree overrides it via `config.worktree`. Use `set -e` and `test "$(pwd)" = <worktree>` before every git step.
  2. A sparse worktree needs `/typologies/`, `/figures/` and `/folio-assistant/`, plus copied `cat-harness*`, `bootstrap*` and `folio-assistant-{core,sci}` (not symlinks), for the KG generator.
  3. The result-completeness ratchet reports false agreement findings when `test/` verdict stores are not checked out.
  4. Run the strangler only under the flock, with a private TMPDIR, and delete the cache inside the lock.

## Sibling: nuclear arms

- **Outcomes.** All arms sit on production arm_4, zero-fit, each preregistered before its first run (`selected = "none"`). Nothing was promoted.
  - **C1 #13422** (head 55fdbbea2a7). Q_α 180–209 went 32.47 → 22.73 %, but refutation (iii) fired: the N_max 12 → 13 truncation was 132.7 keV.
  - **C1′ #13426**, stacked on #13422 (head 17600374ddc). Refuted (a): the cap of 24 was reached, at about 0.45 MeV per added shell.
  - **C2 #13423** (f16558692aa). Refuted: odd-A 10.008 → 10.544 %. The bias is removed but the spread grows.
  - **C3 #13424** (db34b1302c2). Refuted: Q_α 150–179 21.58 → 56.48 %, B 0.556 → 0.920 %.
  - **Combined #13425** (23b01eade1f). No winner, so it equals arm_4. D1's T(T+4) arm (#13406) has not run and was excluded. All five PRs stay drafts; qou-9t44 is closed as refuted.
- **Mechanisms.**
  - C1/C1′: arm_4's l² centroid term (D = 11/500) plus a single-j coupling growing like (N + 3/2) pull the low-K orbitals of every shell to the Fermi level at oblate β₂ = 0.35, so the Strutinsky shell correction never converges.
  - C2: the gaps in the model's own Nilsson ordering near closures, for example ²⁰⁹Bi blocking f7/2 at −1.6 MeV.
  - C3: the #13335 sd/pf coefficient gives several MeV on heavy nuclei.
- **Next step.** Bean qou-dn2m: a full deformed-oscillator diagonalisation with ΔN = 2 mixing. Preregister the convergence rule and plateau check before any run. Not started.
- **Tooling.** `triaxial_nilsson_strutinsky.py` (exact Wigner–Eckart single-j matrix elements; Strutinsky in ħω units, one table per grid point). The C1 producer has a JSONL restart checkpoint keyed by a hash of the library and grid (`QOU_C1_CHECKPOINT`). Run every heavy step under `flock heavy.lock`, with the worktree held until the push is done.
- **Traps.**
  - Wire a refutation criterion as outcome data, never as an assertion; otherwise `allPassed` is false. Pass `q0Anchor` to `wb.save()` explicitly.
  - Two reboots and three disk dips cost about 3 hours of compute; checkpoint anything longer than 10 minutes.

## Sibling: drain
- Stack (all DRAFT, need independent review; each PR is based on the previous one's branch, so retarget to main once its parent lands): #13403 (e92f62fee766), then #13408 (94f0616f5c76) → #13412 (5834c70f1fb5) → #13414 (078acaf3bc96) → #13417 (7a8e67c4301b) → #13419 (b6c0e016a0d8).
- #13419: batch 6, 10 Vol I–II results: hypotheses stated, new Lean (topological-mass-upper-bound, vacuum-state, trm-hopf, trace-locality, lepton-meson), 3 remarks. Also the knot card (item 1 provedIn jimbo1986; conj:knot-eigenbasis-detection and conj:knot-eigenbasis-spanning) and 3 owner-rulings rows. KG PASS.
- #13421 (docs, can be marked ready): a citation counts as proved and needs a Lean-formalisation bean.
- Beans pushed at 567548b010b3. Lean beans for citations: qou-vaxh (knot item 1), qou-n7c8 (skew-poisson, leitner2006 Thm 3.7). Conjecture beans: qou-eocf, qou-lxvm.
- Open: 37 of the 52 provedIn blocks on main name no bean at all; each needs a Lean-formalisation bean. The other 15 mention a bean, not checked.
- Open, Vol I–II, 15 findings:
  - Rule 4 (keep the proved part): frobenius-gram-matrix, markov-gram-star-positive, t-beta-markov-frobenius-collapse.
  - colour-ladder-massive-kenyon-chain, colour-singlet-flavour-generator, coxeter-geometric-representation, hecke-satisfies-blitvic-hypothesis, pion-half-figure-eight, braid-prime-tests-are-frobenius-tests.
  - chi-sym-alt-closed-form, shadow-price-continuity, binding-period-involution-statistic, categorical-mass-markov, hecke-branching-trace-decomposition, categorical-connection-exists.
  - Each one's newest proof-narrative-lean-equiv entry in its .qa.json says what is missing.
- Open: Vol III+ has not been started. Ratchet findings: III 27, IV 51, V 14, VI 13.
- Next: the steward runs strangler-ratchet-diff on #13419 under `flock strangler.lock` (never run). A reviewer records agreement verdicts, then runs `result-completeness-ratchet.py --update` on a FULL checkout.
- Traps: a sparse checkout makes `--update` drain other papers' keys falsely; pass sparse patterns with `--stdin` (an unquoted `/*` expands to the root filesystem); a strangler cache is ~263 MB; mount-from-lock needs `index.lock.json` checked out; the block .lean siblings need /home/claude/lean-cache/qou-lake/build/lib/lean on LEAN_PATH.

## Sibling: producers
- Landed: #13405 (4 broken producers fixed; owner-rulings rows), #13411 (knot-volumes: SnapPy 3.3.2, unknot `0_1` fix, re-stamp, 11/11 values byte-identical).
- #13404 DRAFT (math, needs independent review), head c8c04eb6d86: `QOU/MassTheory/MTower/TauJWSl2.lean` (tau_jw_sl2: [2]^k·tr(p_k) = [k+1] for the Karoubi(TL) JW object, std axioms); ACCURACY B4 row closed (already derived 2026-12-07 in ColourWeightFromTrace); sin²θ_W row lists 4 candidates (0.3422/0.2338/0.2322/0.2299), selected = none; bean qou-mr0u tracks M_R/M_U. Strangler diff never completed on this host: steward must run it.
- #13404 B3 row NOT applied (disk hit 0 MB). Steps on branch claude/b4-jw-trace-2026-12-10: (1) in computations/scorecard_epistemic_status.py set B3 where = "`HeckeTemperleyLieb/OcneanuExpectationHecke.lean`, `QOU/MassTheory/MTower/ColourWeightFromTrace.lean`" and status = "Closed (derived) for the Hecke towers: OcneanuExpectationHecke constructs the Ocneanu expectation on the Iwahori–Hecke colimit for any Markov trace family; used by hecke_colour_cable_cut; laurent_colour_cable_cut holds with no hypothesis on the built Laurent tower. The k-cabled tower is B2 (open). Not on a scored row."; (2) run computations/scorecard_epistemic_status.py with folio/, docs/, skills/ checked out (else 158 false basis failures) and mpmath 1.4.1; commit the witness; (3) scripts/generate-accuracy-scorecard.py --write, commit ACCURACY.md; (4) scripts/kg-update-check.sh --check (mount-from-lock; typologies/, figures/, computations/ present); (5) strangler-ratchet-diff with a private TMPDIR, then delete its cache; (6) push. Needs ~1.5 GB free.
- #13410 DRAFT (base was #13405's branch, now merged: retarget to main), head 47b61410293: catalan re-stamp; formula 1 same to 16 digits; formulas 2/2b "undefined" (|V_sym| 1.8804 > q₀ 1.1100; old numbers came from a float clamp). Needs review.
- #13418 DRAFT (retarget to main), head c30d34df602: QOU_ACR_CHECKPOINT checkpoint/resume + re-stamp; old-fresh vs new-resumed D/T/³He byte-identical; vs the old stamp the last ~2 of 60 digits differ (old stamp used a multi-worker unordered pool). Needs review.
- #13401 DRAFT: he4 SDP probe + witness retired to fsh-guts (7e06f9e6d4c); the block's computation link removed.
- Traps: a sparse worktree needs computations/ (repo-root detection), typologies/ and figures/ for the KG generator, and no stray folio-assistant/ link; a Lean overlay must shadow whole package dirs (cp -rs), or lean misses the cached oleans; host restarts kill runs over ~1 h (use the checkpoint); the host's mpmath 1.3.0 downgrades witness env records (use a private --target 1.4.1).

## Sibling: exact-angles
- Landed: #13420 (merged 2026-12-11T13:08Z as 8cd4a2e06d; head 3dd56c8e). `molecular_angle_master_table.py` and `master_atlas_jacobian_80dps.py` compute every angle with the real Cardano formula from explicit cubics over ℚ(q), Q = q⁴. NH₃: 3Q(1+c)³ − 8c² = 0. C₂H₄: 4q s³ + 2s² − 1 = 0. H₂O: 48Q²X³ + (−136Q²+40Q−1)X² + (123Q²+12Q)X − 36Q² = 0; the lone-pair angle is the same cubic with Q → 1/Q. There is no findroot, polyroots or numpy. Non-exact ratchet green, strangler clean, rendered 5-dp values unchanged. Both atlas H₂O entries were correct, one per pin (proton and muon), not right and wrong.
- Open: epic qou-n72n (owner: "bean to find exact solutions"). Children and next step for each:
  - qou-0wma, FIRST. The exact forms are done; what remains is to PROVE the symmetric points are global minima. Next: literature first (weighted Thomson problem, N = 4), then resultant elimination of the full critical-point system on (S²)^N / SO(3), enumerating real critical points; or interval branch-and-bound. Today there is a strict local minimum (proved, by Hessian) plus an exploratory 96/96 coarse search.
  - qou-7k0l: 4 cited angle producers on scipy minimize. Reuse `nh3_c`, `h2o_X`, `h2o_Y`, `c2h4_s` and `cardano_real_root` from the master table.
  - qou-ysqm: 3 linprog producers. Use an exact rational LP or an exact dual certificate; `lp_dual_solver` cannot express their LP form.
  - qou-zxm2: 32 cited numpy producers. Triage by runtime call counter, not by grep.
  - qou-zl0p: atlas finite-difference Jacobians, good to about 45–50 of 80 digits (they moved at 1e-66 to 1e-46 when only the angles changed). Replace with implicit or analytic derivatives.
- Traps:
  1. `q-pinning-50-digit` "q" is the MUON pin; the producer is proton. Check the pin before calling a value wrong.
  2. In a shallow clone, `precision-gates.sh --changed` skips with `origin/main` unresolved (a false all-clear). Point `origin/main` at the merge base with `update-ref`.
  3. `strangler-ratchet-diff.py` without `--base` runs an unbounded `fetch --deepen`, so pass `--base`.
  4. Holding `heavy.lock` idle with `flock … sleep` was refused by a safety check; run only the real job under the lock.

## Sibling: reviewer
Reviewer id `agent:independent-review-2026-12-11` (reviewer 2); verdicts via `folio/pipeline/qa-agent-entry.ts`, pushed in `qa:` commits.
- **Ready:** #13400 (72dfec30ba66), #13402 (64b2b373cdf4): main merged in, narrative and Lean agree, KG check PASS, strangler diff clean.
- **Pass verdict pushed, held:** #13407 (c3f1d4e8b02e) was T4 (`Matrix`); the restated head 4026759 is unreviewed, then merge it into #13413. #13397 (2d12ded717fa, item 6 = `twist_comp_contraction_central`): base retargeted to main (#13361 merged); it conflicts with main, and I could not merge (depth-1 fetches leave no merge base; a safety check refused the deeper fetch). Next: author or steward merges main, then KG check, strangler, ready.
- **#13404** (c8c04eb6d86b): main merged; Lean, ACCURACY `--check` and KG PASS; no block, so no verdict. Next: strangler under `flock /home/claude/coord/strangler.lock`, then ready.
- **Unreviewed:** #13413, #13409, #13410, #13419, drain stack #13403→#13408→#13412→#13414→#13417, #13415, #13416, #13037, #13059, #13103.
- **KG check in a sparse worktree:** `cp -al` (hardlink) `cat-harness`, `cat-harness-tools`, `folio-assistant-core`, `folio-assistant-sci`, `bootstrap`, `bootstrap-tools`, and `cp -a` the `folio-assistant` shim. Symlinks resolve to /home/claude/qou and write the default `@context` into all 5,016 nodes. Sparse set adds `typologies tool-defs processes glossary figures uploads folio/{schema,pipeline,references,values,visualizer}`, plus an empty `computations/`.
- **Lean, lean-direct:** LEAN_PATH = overlay, then root-lake packages, then `qou-lake/build/lib/lean`. Lean uses the first entry holding the package dir, so make the overlay a `cp -as` symlink tree of the cache and `rm` each `-o` target first (never write through into the shared cache). Build missing oleans depth-first.
- **Traps:** the shared `/tmp` strangler cache was deleted or truncated mid-run ("0 -> n" on base-ring files = truncated cache): use a private TMPDIR under the lock and delete it after. `ACCURACY.md --check` needs `PYTHONPATH=tools/qou-substrate/python` with `computations/` and `tools/qou-substrate` checked out.

## Sibling: wigner-t4

- **Pushed:** #13407 (`claude/wigner-spin-isospin-channel-split-2026-12-11`) head `4026759da552`, pushed by the coordinator from my files. `SpinIsospinEdgeChannelSplit.lean` has no `Matrix` now: the exchanges are permutations of the spin × isospin basis, each trace is a fixed-point count (`fixCount`), and the trace multiplies on a product basis (`fixCount_prodMap`). The theorem names and content are the same. Also changed: the narrative proof (item 2 explains traces as counts; "three" corrected to "four" operators) and a dated `.ts` author note. Owner card verbatim: "Restate, no Matrix (Recommended)".
- **Verified:** module and sibling compiled with `lean` directly (no `lake build`): exit 0, 0 `sorry`, standard axioms only. The `Classical.choice` comes from Mathlib's `Finset` lemmas; the source has no `classical`. A deliberately wrong statement fails and a worked instance checks. The pre-transcription regexes classify the file as T2. That is my own regex check, not `strangler-ratchet-diff.py`.
- **Not run:** the owner-rulings row (check whether it is in 4026759), `scripts/kg-update-check.sh --check`, `scripts/strangler-ratchet-diff.py` (must show no new crossing). The `.qa.json` proof-narrative-lean-equiv verdict is stale (the `.md` changed) and needs an independent re-review.
- **Open: #13413** (`claude/wigner-kappa-w-derivation-2026-12-11`, head `b579679479cf`) is not rebased. It is 9 ahead / 53 behind 4026759. Next: rebase it onto 4026759, run the strangler and KG checks the same way, and push. Then comment on #13407. Do not merge or mark either ready.
- **Traps:** in this container an automatic safety check refused both `git worktree add` off the shared clone and an independent shallow clone of qou, so I pushed nothing myself. Host disk also fell to 788 MB at one point (not my footprint).

## Sibling: merge steward
- **Landed in window 2 (12-11, from main 6e4ccae onward):** #13384 0bf9cc0, #13372 042907a, #13405 b5bcede, #13411 84dcfbb, #13402 950a2bb, #13421 ff65758, #13420 8cd4a2e, #13377 25e81fe, #13365 f76fdd1, #13380 6e4ccae, #13397 49b9b27, #13429 82523a7. Window 1 (12-10/11) list and SHAs: `/home/claude/coord/pr-triage.md`. Every landing was a rebase-merge, or a merge commit where GitHub refused the rebase; nothing squashed, no branch deleted. Gates (KG check, strangler under `strangler.lock`) ran on main merged with each PR.
- **Conflict resolutions:** #13377 needed the `references.ts` ORDER union plus the 2 missing ben-zvi-brochier-jordan2018 ORDER lines; its bib is main's plus the PR's 5 generated entries. #13365's two intro paragraphs had disjoint word edits, so I kept both (hunks are in the PR comment). #13367 needed a three-way `virtual-subword.ts` uses[] resolution.
- **Open:** #13428 (my core#965 pin bump to 7b40fdc; KG PASS, strangler clean; lock written by `mount:remote`) waits for someone else to land it, because the steward cannot land its own PR (refused by a safety check). After it lands, republish and confirm the mailto icon on the front page.
- **Republish:** site + PDF dispatched on 82523a7 at 14:02Z. The PDF build started; the site publish is queued behind the 8cd4a2e run. The bd00c20 builds had finished (HTML 07:11Z, PDF 06:10Z).
- **Held:** #13242 (its own nonexact crossing), drafts #13382, #13378, #13404.
- **Bean:** qou-rbib (references.bib has 4 cited entries with no source JSON; issue #13427).
- **Traps:**
  1. A treeless clone (`--filter=tree:0`) is light at first, but `git log -- <path>` and `mount:remote` (via `git cat-file`) fetch lazily, and twice it grew to 3.7 GB and filled the disk. Use a depth-1 clone of the merged head instead.
  2. `mount:remote` needs `TMPDIR` on /home/claude and about 300 MB free.
  3. GitHub's `refs/pull/N/merge` can lag main by hours. Use `PUT /pulls/N/update-branch` instead.

## Coordinator: corrections and final state (2026-12-11 ~14:10Z)

All nine sibling sections are in. Where a section above disagrees with this one, this one is newer.
- **Landed in window 2:** 12 PRs, #13384 through #13429 (SHAs in the merge-steward section), which includes **#13400, #13402 and #13397**. The reviewer section's "ready" and "held" entries for those three are out of date.
- **The #13407 owner-rulings row** ("Restate, no Matrix (Recommended)") is already in commit 4026759, so the wigner-t4 note asking whether it is there is answered.
- **#13413:** merge #13407's head into it. Do **not** rebase it: it is another agent's branch, and the repo rule is merge commits, never a rewrite.
- **Shared clone `core.sparseCheckout`:** the only remaining setting is `false`, in `.git/config.worktree`. The Dirac section's note that it is still `true` is out of date.
- **#13428 (core#965 pin bump):** the only ready PR left. Its author, the steward, could not land it itself. Once CI is green, the next lander lands it, republishes, and checks that the mailto icon appears on the index page.
- **Republish:** the site and PDF were dispatched on 82523a7 at 14:02Z.
- **references.bib:** issue #13427 and bean qou-rbib.
- **Still in the shared clone's `.git/objects/pack`:** 1.66 GB of orphaned `tmp_pack_*` files. The owner approved deleting them, but the session safety check refuses edits under `.git/`.

## Coordinator: final check (2026-12-11 14:25Z) — PDF BUILD BROKEN, top priority

- **#13428 landed** at 14:05Z, along with #13429, so window 2 landed 13 PRs. A site and PDF build on main `08df722` is running.
- **The main paper's PDF fails on main.**
  - The last good build was `84dcfbb` (#13411, 12:52Z). The first failing build is `6e4ccae` (#13380, run 48795741036, 13:48Z); `82523a7` failed too.
  - The main paper reports `errors=4 undefined-citations=1952 latexmk-exit=12 → refusing to publish`. The other papers build cleanly.
  - Suspects are the PRs landed between those two builds: #13402, #13421, #13420, **#13377** (it touched `references.ts` and `references.bib`, with a hand-resolved conflict), #13365 and #13380.
  - 1952 undefined citations points to the bibliography step failing as a whole. Bare `_` and `^` in titles and notes is not the cause: 367 earlier entries have them and built fine.
  - Next step: reproduce `build/paper/main.tex` locally at `6e4ccae` and at its parent, read the four real LaTeX or BibTeX errors (the CI log shows only the counts and a linter's false undefined-macro list), and fix forward in a small PR. Do not revert without the owner.

## Coordinator: evening refresh (2026-12-11 ~21:45Z)

Carl asked at 21:36Z: *"start prepping for handover. do site pdf rebuild"*. Everything above this section is the 14:25Z state; this section is newer where they differ.

- **Merge grant:** qou, until 9 AM ET Mon Dec 14 (Carl's tap 14:08Z). Only the merge-management thread lands PRs. Its queue is fed by thread messages ("Ready for the queue: PR N, head SHA, authorizing card"); read the last messages of that thread to rebuild the queue.
- **Landed since 14:00Z:** 210 PRs (search `is:pr is:merged merged:>=2026-12-11T14:00Z`). Big strands: base-ring phase 3 shards B and C, the Coev drain (located cuts), S1-nuclear QHankel cut chain, sdx10 certified Arb-ball compute, MassTheory baseline shrink, exact H3 Gram / seminormal blocks over Q(q), decimal q₀ copies drained from Lean (#13576, #13583, #13592).
- **Open PRs at 21:40Z:** 107 (85 ready, 22 drafts). In the queue or just sent to it: #13671, #13672, #13673, #13676, #13677, #13678, #13679, #13680. Blocked: the seminormal-over-a-ring stack #13537 → #13545 → #13555/#13560/#13574/#13581/#13597 (conflict with main in GenericParameter.lean and QJucysMurphyEigen.lean; its thread is merging main in). #13620 needs retargeting to main (its base #13613 merged). Drain stack #13403 → #13408 → #13412 → #13414 → #13417 → #13419 still open; round two is #13646. Nuclear arms #13422–#13426 stay drafts as a record; #13543 (dn2m, converged ΔN=2 shell correction) refutes C1 over the full range, nothing promoted.
- **Owner cards open (need Carl's own tap):**
  - Degree-6 pentagon in Lean needs >13.5 GB per row: leaner engine (recommended) / park / bigger machine. Thread "Build rational associator tower forms", card on #13433.
  - Owner cards listed in `relaunch-2026-12-11` memory and in each thread note under "Waiting on Carl". Never claim a tap without its message id.
- **Research fronts running now:** producers → exact solutions (qou-n72n); base-ring drain (MassTheory, Core/Bring, Nuclear/Observations, growth); Vol III–VI drain round two (#13646); Lean fill for drain beans; ΔN=2 deformed oscillator (qou-dn2m, #13543); anharmonic vibrational ladder / two-electron H₂ curve R28 (#13600); Lean 4.35 + Verso upgrade (redo of #9400); seminormal rep over a ring; electroweak hypercharge and Higgs; zero-fit molecular benchmarks (beans #13578); Vol 0 and Vol I translations (#13638, #13579, slips #13603); compute speedups spread; strangulation milestones (qou-stm0).
- **Site and PDF:** rebuild requested by Carl at 21:36Z; thread "Rebuild the site and paper PDF" owns it.
- **Per-thread notes:** `/mnt/project-files/handover-2026-12-11/<slug>.md` (format `_TEMPLATE.md`, index `README.md`, regenerate with `python3 -I _tools/gen_index.py <dir>`). Threads were asked at ~21:45Z to refresh their notes and push all local branches.
- **Fresh session:** read this bean, then the index README, then the note of the thread you resume.

## Coordinator: late refresh (2026-12-11 ~23:10Z)

Carl at 23:06Z: *"update hadover"*. Newer than the 21:45Z section where they differ.

- **Landed 21:40Z–23:10Z (35 PRs).** Highlights:
  - **Main paper PDF unblocked:** #13683 (5 missing bib entries) and #13697 (unclosed widom1963 entry broke every paper's bibliography).
  - **ρ₄, ρ₅ exact:** #13696 computes the staircase ρ₂..ρ₅ spectra exactly; ρ₄ and ρ₅ by block split (qou-s53q).
  - **Fill in Lean, first PRs:** #13687, #13688, #13689. Owner picks #13686 (gb-spectral-sequence, jet-prolongation-C, qu-to-qou). Shell-term Richardson h→0 extrapolation #13685 (owner card).
  - **Seminormal-over-a-ring stack landed:** #13537, #13545, #13555, #13560, #13574, #13581, #13597.
  - Also #13620 (exact LP certificate over Q(q)), #13664 (vertex-operator dispersion rows), #13666 (Rydberg balance, named hypothesis), #13670–#13680 queue batch, #13682 (MassTheory batch 4b), #13548, #13224, #13051, #12543, #13668, #13681 (the 21:45Z refresh).
- **H₂ adopted as Conditional (Carl's tap 22:13Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQM68b29k1uANA276Bn3E9f5n, "Yes, as Conditional").** R28, the two-electron H₂/D₂ Born–Oppenheimer ladder from the operator balance, is Conditional on the named hypothesis PressureGreenCoulomb and replaces R22 as the ladder for zf1e/zf1f. Preregistered tests: ν₁ +0.078 %, ωx −0.73 %, D₀ −0.026 % (H₂); D₂ all under 0.05 %; R_e 1.4011 a₀; Morse Δ 2.077. Beans qou-zf3e and qou-zf3g closed as Conditional on beans PR #13578; qou-zf3f left open. Code: PR #13600 (commit 51d6d5775), not merged yet.
- **Open: PR #13699**, "B7 bridge: Hecke blocks have scalar centres (Wedderburn split → tower-graph hypothesis)", base main.
- **Fill in Lean for the drain beans (thread "Fill in Lean for the Vol drain beans"):** of 42 beans, 15 fully proved, 12 partly proved (proved part split out, rest stays a conjecture), 15 open. PRs #13690–#13695 and beans #13698 are with the merge thread; #13691 goes in after #13509. Wave 3 running (Carl: "Keep going"): qou-wsqv, qou-qy9v, qou-ifuw/o6n0, qou-55ub, qou-aguv/w8z3.
- **Seven beans need Carl's definitions before any Lean:**
  - qou-e7uk: the residue integral on Bring's surface;
  - qou-qkev: the peel weight w(A);
  - qou-j9b5: the photon threading;
  - qou-e9sy: the CMB datum of an aeon;
  - qou-mgbh: the multiplicative integral;
  - qou-eflf and qou-0744: the Q_β c_k ladder at the canonical z.
  These are core definitions, so they need Carl's own wording. Agents must not pick one.
- **Still waiting on Carl:** the degree-6 pentagon card in "Build rational associator tower forms" (each row needs more than 13.5 GB).
- **Open PRs at 23:10Z:** 91.
- **Per-thread notes:** 58 threads were asked (47 at 21:45Z, 11 at 22:42Z). The index `/mnt/project-files/handover-2026-12-11/README.md` was regenerated at 23:10Z.
- **23:25Z check:** no further merges since 23:07Z; 93 open PRs. Index regenerated (73 notes, 36 refreshed tonight). Pushed straight to the beans branch on Carl's "update handover doc and push" (23:26Z), because PR #13700 sat unmerged in the queue.

## Update 2026-12-12 01:10Z (handoff-bean thread took over upkeep at the coordinator's request)

- **Merged since this bean was written:** #13404, #13406, #13407, #13409, #13410, #13413, #13415, #13418, #13428, #13429. (Reported by a sibling thread; not independently verified here. #13404 was a held draft in section 3 above.)
- **Still open:** the drain stack #13403 to #13419; dN=2 shell mixing (qou-dn2m) now has draft #13543.
- **Beans completed:** qou-ysqm (3 linprog producers), qou-zxm2 (32 numpy producers), qou-zl0p (atlas finite-difference Jacobians). The references.bib bean already exists as qou-rbib (issue #13427).
- **Merge delegation is NOT currently active** (a card is pending with the owner).

### Gap, owner, live table (owner threads started 2026-12-12; thread links to be filled in by the coordinator, because this thread has not seen their ids)

| Gap | Beans / PRs | Owner thread | Live? |
|---|---|---|---|
| Drain stack review | #13403 to #13419 (open) | [drain stack review](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2Exsgz3xmxTsRnyAfeSrav) | live |
| Vol I to VI result-completeness drain | #13646 (round two) | [Vol I-VI drain](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3yX7RRv2otZiMDKNopR9R6) | live |
| Exact bond-angle minima | qou-0wma, qou-7k0l | [exact bond-angle minima](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHGGM8jUTLFhEE96eW5iBrh) | live |
| dN=2 shell mixing | qou-dn2m, draft #13543 | [dN=2 shell mixing (also Wigner review, qou-w1dk)](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6QQSAjxeTZHN55qhVJzyi9) | live |
| Lean citation formalisation | qou-pcit, qou-mr0u, qou-rbib | [Lean citations](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPRbro5ePMBhemG8j8Zq6zk) | live |
| Q_beta 1.023 | (no bean named) | [Q_beta 1.023](#cmsg_011bkBLBMGfXd4kzKFRJBWKu7g2gVm1ifydsnUipBafu3o) | live |
| g_A / V_ud / moments weight | (no bean named) | [g_A/V_ud/moments](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUiFMKpXETKA5GFaMneDpfs) | live |
| Muon pin | (no bean named) | [muon pin](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJ6Mp37oYY4a2K2buhbn3i1) | live |
| Producers to exact solutions | qou-n72n; qou-ysqm, zxm2, zl0p completed | producers sibling | partly done |

"Live" means a thread was started for it per the coordinator at 01:06Z; it is not a check of thread state.

Other owner threads named by the coordinator (01:06Z): N-table thread [N-table](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPrLjkbkdsKsQrnwTHhThbx); SM [SM](#cmsg_011bkBLBMGfXd4kzKFRJBWKu7qdJFVroLnUB1XzxVSxNZC); eightfold [eightfold](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5dTtqJNoFefYfnCaa8Edz7); accuracy table [accuracy table](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQR6UL8k5PGPweEBh2bcXNF); census [census](#cmsg_011bkBLBMGfXd4kzKFRJBWKuWvnY6FVwRjL4u587j7jKXx); merge steward [merge steward](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2).

### Update 2026-12-12 01:40Z: new owner threads and bean statuses

| Gap | Beans / PRs | Owner thread | Live? |
|---|---|---|---|
| SU(4) Casimir cusp | (no bean named) | [SU(4) Casimir cusp](#cmsg_011bkBLBMGfXd4kzKFRJBWKu9s2hCwShaAte92bYaApiUW) | live |
| Two-coupling scale g | (no bean named) | [two-coupling scale g](#cmsg_011bkBLBMGfXd4kzKFRJBWKu99VSbz6u3RbyyobTupPZUr) | live |
| Generations S3 | (no bean named) | [generations S3](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUCRGCjfXrcC8FjM1af2GTx) | live |
| Kaon / alpha_EM | (no bean named) | [kaon/alpha_EM](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKrFZTUDiuTug7VqYJjrzE2) | live |

- **qou-0wma** completed (global minimum proved on main; Lean build not re-confirmed). **qou-dn2m** status recorded: draft #13543 ran stages 1 to 6, nothing promoted, production stays arm_4. **qou-w1dk**: route 2 negative (draft #13716), route 1 (odd-L channels) next, still open.

## Swarm (2026-12-12 02:45Z, after the owner's "continue, keep draining, all milestones, close derivations and improve accuracy")

Merge delegation is not active (card pending with the owner); the merge steward lands ready PRs only on the owner's tap.

| Owner thread | Gap handed to it | Beans / PRs |
|---|---|---|
| [drain stack review](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2Exsgz3xmxTsRnyAfeSrav) | review the drain stack | #13403 to #13419 (open) |
| [Vol I-VI drain](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3yX7RRv2otZiMDKNopR9R6) | Vol I to VI result-completeness drain | #13646 |
| [exact bond-angle minima](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHGGM8jUTLFhEE96eW5iBrh) | exact bond-angle minima; qou-0wma done, qou-7k0l open | qou-0wma, qou-7k0l |
| [dN=2 shell mixing](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6QQSAjxeTZHN55qhVJzyi9) | dN=2 shell mixing; Wigner review; qou-w1dk (route 2 negative #13716, route 1 odd-L next) | qou-dn2m (#13543), qou-w1dk |
| [Lean citations](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPRbro5ePMBhemG8j8Zq6zk) | Lean citation formalisation | qou-pcit, qou-mr0u, qou-rbib |
| [Q_beta 1.023](#cmsg_011bkBLBMGfXd4kzKFRJBWKu7g2gVm1ifydsnUipBafu3o) | Q_beta 1.023 | none named |
| [g_A/V_ud/moments](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUiFMKpXETKA5GFaMneDpfs) | g_A / V_ud / moments weight | none named |
| [muon pin](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJ6Mp37oYY4a2K2buhbn3i1) | muon pin | none named |
| [SU(4) Casimir cusp](#cmsg_011bkBLBMGfXd4kzKFRJBWKu9s2hCwShaAte92bYaApiUW) | SU(4) Casimir cusp | none named |
| [two-coupling scale g](#cmsg_011bkBLBMGfXd4kzKFRJBWKu99VSbz6u3RbyyobTupPZUr) | two-coupling scale g | none named |
| [generations S3](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUCRGCjfXrcC8FjM1af2GTx) | generations S3 | none named |
| [kaon/alpha_EM](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKrFZTUDiuTug7VqYJjrzE2) | kaon / alpha_EM | none named |
| [N-table](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPrLjkbkdsKsQrnwTHhThbx) | N-table | none named |
| [SM](#cmsg_011bkBLBMGfXd4kzKFRJBWKu7qdJFVroLnUB1XzxVSxNZC) | SM | none named |
| [eightfold](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5dTtqJNoFefYfnCaa8Edz7) | eightfold | none named |
| [accuracy table](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQR6UL8k5PGPweEBh2bcXNF) | accuracy table | none named |
| [census](#cmsg_011bkBLBMGfXd4kzKFRJBWKuWvnY6FVwRjL4u587j7jKXx) | census | none named |
| [merge steward](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) | merge steward | ready PRs, on owner tap |

"Live" is not checked here; these are the threads the coordinator named. Gaps for the unnamed-bean rows are taken from the thread titles only.

## Update 2026-12-12 11:00Z: merge delegation and new threads

**Merge delegation is ACTIVE until 2026-12-13 ~10:43Z** (coordinator, 10:54Z); this supersedes the 'not active' lines above. Merge steward: [merge steward](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2). qou-sdx15 completed (PR 13790 merged). Open card: A>=5 bond rule premises; answered: S1 period, Gamma(8Be).

| Owner thread | Gap | Started | Live? |
|---|---|---|---|
| [Lean sorry paydown](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPx4GnvJkM91JMxEPAyMSoE) | Lean sorry paydown | started 2026-12-12 | live |
| [strangler umbrella shards](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6pJfQeBkVvQK33Z7PEtQEg) | strangler umbrella shards | started 2026-12-12 | live |
| [exact-forms tail](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSPbbpcqfgV1EmJUNkPPFnt) | exact-forms tail | started 2026-12-12 | live |
| [accuracy gaps](#cmsg_011bkBLBMGfXd4kzKFRJBWKuV9hd6hLa9SxMG3AHKejoJQ) | accuracy gaps | started 2026-12-12 | live |
| [compute speedups](#cmsg_011bkBLBMGfXd4kzKFRJBWKuVaMCtQsnKt4JsHwXgbTrLQ) | compute speedups | started 2026-12-12 | live |
| [transcendental strangler](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6465qMqftBhcQMjveF7qTg) | transcendental strangler | started 2026-12-12 | live |
| [Bruhat](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHNGGcr3xConHi2cWX3qCeE) | Bruhat | started 2026-12-12 | live |
| [spectra coordinator](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFoNG36BjZkhH93Km3y2Jt2) | spectra coordinator | started 2026-12-12 | live |
| [hydrogen lines](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSjfQ2GQqPDPYMZNzpRZ6A5) | hydrogen lines | started 2026-12-12 | live |
| [diatomic constants](#cmsg_011bkBLBMGfXd4kzKFRJBWKuYC3ssdSNoSD6aseXF6Ftim) | diatomic constants | started 2026-12-12 | live |
| [colours](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6vsGL4GEixVqWHQYwZ7zRx) | colours | started 2026-12-12 | live |
| [arXiv light ingest](#cmsg_011bkBLBMGfXd4kzKFRJBWKuYCirSjAHkUKTnkdTx3xTtL) | arXiv light ingest | started 2026-12-12 | live |

Gaps are taken from thread titles only; "Live" means started per the coordinator, not a state check.

## Filed 2026-12-15

Filed under milestone qou-swrm (Swarm management (a coordinator handover record)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-20 re-check (thread "Drain the stability backlog chores")
Of the 25 PRs this handover lists under "Open, ready" and "Open drafts", 16 are merged and 9 are still open, untouched since 2026-12-11 to 12-16: #13378, #13382, #13401, #13416, #13422, #13423, #13424, #13425, #13426. Swarm upkeep moved to qou-sfms. Close this record once those 9 are merged or closed.

## 2026-12-22 (thread "Clear the stabilization platform chores")
Owner card tap 17:52:26Z: "Close layouts, save test results". #13378, #13382, #13416 closed. #13401 redone against the current files (bin: retired-probes/2026-12-22-he4-sdp). The five nuclear arms #13422-#13426 go to main in this lane's third PR; their drafts and this bean close when it merges.

## 2026-12-22 — PR #17535 merged (85ab5dc3e1; thread "Clear the stabilization platform chores", lane R5-N4)
Done. The five refuted nuclear arms are on main in computations/nuclear/ (RESULTS_combined_winners_arm.md); drafts #13401 and #13422 to #13426 are closed, their branches kept.
