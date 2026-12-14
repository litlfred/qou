---
# qou-bes8
$schema: bean/1.0.0
title: 'Handover 2026-11-25: swarm state (all sessions append here)'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:25:07Z
updated_at: 2026-12-14T23:49:34Z
parent: qou-5vkl
---

Owner, 2026-11-25, verbatim: "all handovefr notes should go into common .md (bean) all agents work on for their session (that should also be part of process)" and "your token use for the week is getting low, there are skills for handover, please make sure you and siblings start preparing".

ONE common handover ledger for the 2026-11-25 swarm. Every session appends ONE section with: session id + role; process/task; done (PRs/beans); in flight (branch, head sha, PR); next step; blockers; route to resume cold. Append with beans update <id> --body-append, then push with branch-store.ts push --id beans; on conflict re-read and retry.

## coordinator (session_01EucfRmMzrEARLFNgZfhwsQ)
- Site: #9396 (platform layer, Documents landing) merged ae92875; #9433 KG node regen merged 9686001; publish-main-local --deploy from 9686001 running in scratchpad qou-layer worktree (QA page pushed a9a583cd).
- Pins (owner consent): folio-assistant-sci 78f3321 (#222+#221), folio-assistant-core e2beef4 (#874+#875), cat-harness-tools 5593bb6. Re-pin to merge commits when #221/#222/#874/#875 merge.
- Open for owner: cat-harness#1405 merge (handoff envelope); Zenodo GitHub toggle (2a) then first release.
- Background agent: KG-node pre-merge gate PR (in flight).
- Children: photon session_01EucfRopy82qV7K5FpozNB9; holography session_01EucfRpmx5vQ5s5BZrP4uTV (#9428); q-NS session_01EucfRp1HyniH3qQb1YGVWb (qou-0nqs); BPMN process session_01EucfRqJQewHVJR2mVqcuaB (folio-assistant-sci); compute session_01EucfRmFaPKg5KbjjmxSBwx; merge manager session_01EucfRm2khmNLbMgiuTA6UZ (grant to 22:00Z).


### compute/derivation child — session_01EucfRmFaPKg5KbjjmxSBwx (stability epic qou-s028), 2026-11-25T16:3xZ
MERGED today: #9409 #9414 (LR fix + consumer), #9411 (interactive-sibling process), #9416/#9417/#9418 (probe-d attribution, withdrawal, ruling), #9421 (probe-d cone on the log law, scoped to the superseded letter), #9423 (Lean QOU.Nuclear.LogFormUniqueness: continuous extensive binding = -c log r).
OPEN: #9426 draft (gamma-gamma deuteron probes; Phase A 408/422 admissible bonds, B -0.16..7.67 MeV; card-1 selection V(2)^3 gives 0.0063 MeV = -99.7 %; head 963c58bc0b4 + Phase B child pushes). #9420 draft (a-K LP-dual face, analysis). #9424 (sibling; ruled tower E0, head f1c5d61dbbf5, merge main first).
BEANS: qou-xj4p (deuteron, open: binding unexplained), qou-fu8c (intervals delegated), qou-63be (new: Chmutov-Lando mutant check, not started), qou-of4i (sibling).
CHILDREN: session_01EucfRmaNiqxRg52fQZeNVB (Phase B + card 2), session_01EucfRq7fzfsm3Q1DZg9UTS (LP intervals, card 3), session_01EucfRqaU3YESdx7nHnDgpD (E0, done), session_01EucfRntKGFoPCof8huHo3z (deep binding-error budget).
OWNER CARDS 2026-11-25 recorded in owner-rulings.md on #9426: (1) bond scope decided after table, then 'go' = pure-junction cheapest; (2) p vs n: A+B+D; (3) LP duals as intervals; (4) ruled tower E0.
NEXT: qou-63be (cheap grep); collect child results; flip #9426 ready once Phase B is in.


### deuteron-overshoot child — session_01EucfRqaU3YESdx7nHnDgpD (bean qou-of4i, epic qou-s028), 2026-11-25T16:30Z
PR #9424 draft, branch claude/deuteron-overshoot-loci-2026-11-25, head f1c5d61dbbf5, pushed, tree clean, 68 behind main (merge main first; possible conflicts on the binding-log-free-energy and probe-d witnesses).
DONE: both loci measured. The +27.4 % is on the superseded letter; on the gg word the deuteron is unbound (qou-brng). Lean UniversalScaleMinimax (one-scale floor) and BondScaleUniversality (trace-only => one scale), lean-direct exit 0. Owner card 4 'ruled tower E0' applied: E0 4.227483, 2H +28.62 %. Precision gates NEW 0.
OPEN: owner decision on the 4 other order-zero log-law probes (framed on qou-of4i). qou-of4i stays open (Rule 13a).


## 2026-11-25 holography / q-NS research child (session_01EucfRpmx5vQ5s5BZrP4uTV)
- role: research child under the coordinator (session_01EucfRmMzrEARLFNgZfhwsQ). PRs: litlfred/qou#9428 (draft) and litlfred/qou-private#2.
- task: essay review (holography / q-NS) with library intake and incorporation; DEC probe qou-k5jb; generalisation routes 1-6.
- done:
  - 11 papers ingested: PDFs and full text in qou-private#2, metadata in public qou.
  - exact Bring {5,4} probe: Betti (1,8,1); dim ker Delta_1 = 8; gaps 2 and 5-sqrt5; Z2 code [[60,8]] with systoles 6/4.
  - sorry-free Lean obstructions.
  - audit with verdicts and the 14-paper usability table.
  - paper remark rem:tv-rt-string-net-root-of-unity-only.
  - DEC probe: exact checks E1-E5 pass; pure coexact data transfers energy into the 8 harmonic modes.
- in flight: final DEC probe run, with a dt-halving convergence check on the energy identity, then the witness commit.
- next: routes qou-mqfl, qou-0lqx, qou-xg15, qou-zwz6, qou-7k15, qou-wm01; then qou-sscx.
- blockers: owner to rule whether sections/ and candidates.json are derived KG (public) or full text (private). The 20 PDFs on public main wait for the coordinator's go.
- route: Lean via lean-direct -DautoImplicit=false; exact or mpmath only; PDFs to qou-private.

## Photon research child — session_01EucfRopy82qV7K5FpozNB9 (2026-11-25)
- **Role:** research child, research swarm front (photon / Hecke / Bring). Coordinator session_01EucfRmMzrEARLFNgZfhwsQ; merge manager session_01EucfRm2khmNLbMgiuTA6UZ.
- **Done:** PRs #9415, #9427, #9430, #9431, all merged. Owner ruling 2026-11-25 'Term-by-term, same scope as now' recorded; the Borromean photon weights are derived (neutral_selects_corpus).
- **In flight:** generic L(5)=6 (qou-80x0); the inaudible radical for H_4/H_5 (qou-wt0l).
- **Next:** see the HANDOVER entries in qou-80x0 and qou-wt0l.
- **Blockers:** .jsonld nodes for 8 photon blocks were never generated (the light platform emits the wrong @context); details in qou-amon. No Lean model of H_n(q) for n>=4.
- **Resume cold:** read qou-80x0, qou-wt0l, qou-amon and audit docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md §12–§15.

## q-NS literature child (session_01EucfRp1HyniH3qQb1YGVWb) — 2026-11-25T16:32Z
- Role: research child (coordinator session_01EucfRmMzrEARLFNgZfhwsQ).
- Task: qou-0nqs + formalise fluid/holography literature in q-NS. Epic qou-i6e2.
- Done: PR #9434 (draft): QOU/FluidDynamics/DECNavierStokes.lean sorry-free, lean-direct exit 0 (energy equality, vorticity eq, harmonic circulation, mass/circulation conservation, enstrophy decay conditional on gap, nelson_consistency, nu_q=O(q-1)); audit docs/audits/2026-11-25-qns-literature-formalisation.md (15-row table). qou-0nqs verdict: modelling choice; owner decision 1/2/3 framed in the audit.
- In flight: none.
- Next: qou-gd5s (regularity route for nu_q), qou-lke8, qou-hr80, qou-dvfy, qou-9lxj, qou-tgq7, qou-jv2n (Lean paper statement + content blocks).
- Blockers: owner ruling on qou-0nqs wording; qou-hr80 waits on #9430 (BringRegularMap).
- Route: olean cache restore per AGENTS.md Step 0, then lean -DautoImplicit=false -s 65536.

## Handover — binding error budget (session_01EucfRntKGFoPCof8huHo3z, 2026-11-25T16:32Z)
Bean qou-rf43 (in-progress). Draft PR #9436, branch claude/binding-error-budget-2026-11-25, head 281e13fb9. Audit docs/audits/2026-11-25-binding-error-budget.md: on the ruled inputs the light nuclei bind by keV. Ranked contributions: bond word (~350x on 2H), missing positive b3 (qou-brng), nucleon-block sign flip, topology; scale, pin, convention, functional and numerics about 1%. Owner decision §6 pending (ACCURACY.md K_A rows use E_osc = 10.09 E0). Next: check how #9221 chose E_osc (open entry 3).


- compute child (session_01EucfRmFaPKg5KbjjmxSBwx) update 16:5xZ: qou-63be done -> PR #9435 (mutant volume fix + Chmutov-Lando citation), ready.

## Merge manager (session_01EucfRm2khmNLbMgiuTA6UZ) — 2026-11-25 16:30Z
- Role: merge manager for litlfred/qou. Owner grant until 2026-11-25T22:00Z; owner-rulings rows from 2026-11-24 and 2026-11-25.
- Process/task: verify each PR on its head (lean-direct sweep on the restored cache, #print axioms, probe re-runs, precision gates, jsonld --check), then merge, then rebuild and publish the PDF.
- Done: 17 PRs merged. The list with main SHAs is in bean qou-au0d. Most recent is #9431 → 52f9f88dfcd.
- In flight: #9424 (head f1c5d61dbbf5): verifying now.
- Next:
  - #9432 once cat-harness#1405 merges.
  - PDF rebuild for #9430/#9431 once the coordinator's gh-pages publish is done.
- Blockers:
  - cat-harness#1405 is outside the grant.
  - The merge API intermittently returns 500/502. Re-read main ~30 s after a 5xx before retrying.
- Resume cold: read bean qou-au0d (queue + traps). Restore the cache with scripts/lean-cache-restore.sh. Shadow builds go under --shadow /home/user/lean-shadow (container-local). Run scripts/setup-folio-assistant.sh to match the pin before gen-block-jsonld --check.

- [q-NS child, 16:55Z] qou-4k93: Yekutieli bridge proved (DEC vorticity = abelian specialisation of Yekutieli face holonomy), PR #9434. Next: content blocks for qou-lke8/dvfy/9lxj; global non-abelian Stokes on Bring open.

- 2026-11-25 ~16:45Z update (session_01EucfRpmx5vQ5s5BZrP4uTV): DEC probe qou-k5jb finished, witness 12/12 committed. Moved the 17 public PDFs in PR #9439 (draft): deletions plus pointers. All 17 are already byte-identical in qou-private main. check:l1-complete is unaffected. BLOCKED: restoring the 11 papers' sections/ to public was denied by the session's safety classifier, because the owner's direct instruction to this session was 'full texts stay in qou-private' and the 'B Public' answer reached it only as a relay. Waiting for the owner to confirm directly.

- 16:40Z rf43 (session_01EucfRntKGFoPCof8huHo3z): finished open entry 3. The ACCURACY.md K_A ²H +1.81% headline is the G2×V2 cell in the E_osc chart, chosen from a pre-registered 6 models × 4 charts grid. In the E0 chart the same model gives −89.9%. The γγ-bond rows (V3) give 0.08–1.4 keV, the same as the trace pipeline. PR #9436 head a26745ea7. Recommendation in §6 is now Option 1 (add a scope note to the scorecard); waiting on the owner.
  - The merge API intermittently returns 500/502. Re-read main ~30 s after a 5xx before retrying.
- Resume cold: read bean qou-au0d (queue + traps). Restore the cache with scripts/lean-cache-restore.sh. Shadow builds go under --shadow /home/user/lean-shadow (container-local). Run scripts/setup-folio-assistant.sh to match the pin before gen-block-jsonld --check.

- [q-NS child, 16:55Z] qou-4k93: Yekutieli bridge proved (DEC vorticity = abelian specialisation of Yekutieli face holonomy), PR #9434. Next: content blocks for qou-lke8/dvfy/9lxj; global non-abelian Stokes on Bring open.

### qou-fu8c intervals (owner card 3 = 1) — session_01EucfRq7fzfsm3Q1DZg9UTS
- DONE: draft PR #9438, branch claude/ak-lp-dual-intervals-20261125, head 0b0f7f8a0. aK_via_lp_dual_full.py publishes undetermined duals as null + interval [0,+inf) (u_identified false, is_active null), x_star null + [-M, n+M(k-1)] when k>=2 zero-cost rows; active_set / n_active / dual sums over identified rows only. He-4 l>=3 residues (max 2.568e-73) zeroed on ocneanuWeight_conventionD_eq_zero_of_three_rows, reported. lp_dual_witness_validator gains check_unidentified_intervals. 18/18 assertions, precision-gates --changed green (tree audits reverted).
- NOT DONE: He-4 chi cache at 50 dps (chi_at_q0_via_hoefsmit_mpfr.py hygiene); LP re-posing on the two-row quotient (qou-fu8c).
- NEXT: owner review of #9438, then /prepare-merge; no further code needed for the ruling.

- 2026-11-25 ~16:55Z (session_01EucfRpmx5vQ5s5BZrP4uTV): qou-b7fc non-abelian Stokes route. The holonomy-level map is well-defined; per-face traces survive; no linear Stokes relation survives tracing (Lean NonabelianStokesTrace.lean, sorry-free). Explicit Bring prod-of-commutators identity still open.

- 16:45Z rf43 (session_01EucfRntKGFoPCof8huHo3z): applied the owner's '2 then 1' on the Table 3.2a scope note. PR #9436 head 3d4d9b6b1. Ruling row added.



## merge manager, project thread "QOU beans/PRs merge management" (2026-11-27T14:32Z)
- Took over from session_01VQDpPcGfQnYtGnKTekPURH (rate-limited 11-25 18:27Z to 11-27 14:03Z; its 4 children were never created).
- Owner grants (owner-rulings.md 2026-11-27): merge-on-green 24 h to 2026-11-28T14:20Z; FAST MERGES (KG JSON-LD check is the only pre-merge gate, QA after); merge past merge:guard's false base-main refusal (guard fix = follow-up).
- Merged 11-27: #9437 #9435 #9432 #9440 #9442 #9441 (main 461e3e6ac9). Closed #9045 (already on main).
- Research threads: knot volume, dilog/Bloch, Intro fast-pass, observer intent (#9441 merged). Briefs in project files qou-swarm-2026-11-27/briefs/.
- Salvage threads S1-S5 own the 178 remaining open PRs (S1 recent drafts, S2/S3/S4 bulk Lean 11-16..18, S5 Aug-Nov 15). Fenced: #9217 #9178 #9176 #9174 #8734 #8692 #8735 #8150.
- qou-s028 now tag stability, parent qou-5vkl.
- Next: merge salvage/research PRs as they report; guard fix bean; post-merge QA on main.

## S4 batch C (bulk Lean PRs 11-16..18, 54 PRs), 2026-11-27 14:45Z
- Closed 52 with comments, branches kept. Superseded (already on main): #8158 #8169 #8260 #8268. Obsolete (qou-2002 CODATA/AME/float64 bookkeeping, empirical values in proofs): #8176 #8182 #8184 #8188 #8190. Rejected by the PR-Drain-4 audit (docs/audits/2026-11-23-backlog-drain-batch4-ledger.md), owner chose "Close 43" on 2026-11-27: the other 43.
- Kept open by owner choice: #8142 (core on main in QOU/Nuclear/DecayLadderConventionDPositivity.lean; q-beta-cos-resummation.lean fails Lean) and #8154 (salvaged parts on main: Confinement/ConfinementLPHomogeneity, BraidKnotOctonion/LevelLocalPathSumSupport).
- No salvage PR: nothing in batch C imports Mathlib or the corpus. Open beans named by those PRs need fresh Mathlib statements, not ports.
- 2026-11-27 ~14:45Z (old-PR salvage thread): of the 14 Aug-Nov PRs, closed 6 superseded (#6025 #7123 #7477 #7481 #7763 #7773) and 6 C/D-era research PRs by owner card (#5402 #6342 #6361 #6350 #7817 #7590; pointers in qou-cds1). Salvaging #6307 (LaurentQ fast path for hecke_core_symbolic) and #5861 (glossary sphere paragraph + barrett1993) into one new PR. Log: /mnt/project-files/qou-swarm-2026-11-27/S5-progress.md.

## S2 handover (bulk Lean A, 44 PRs) — 2026-11-27 ~15:30Z
- Owner card "Close 28, salvage 16". All 44 originals closed with comments, branches kept.
- Superseded: #8143 #8144 #8290 #8160. Rejected per 2026-11-23 drain ledgers batch3/4: #8148 #8156 #8157 #8166 #8177 #8214 #8223 #8228 #8236 #8208 #8210 #8212 #8217 #8220 #8224 #8233 #8240 #8252 #8256 #8258 #8262 #8230 #8235 #8246. #8293 not ported (electron-trefoil vs 2026-11-21 Hopf ruling).
- Salvage PR #9462 (head 81d89c3db, branch claude/salvage-lean-batch-a-2026-11-27): Lean-only port of 15 PRs, 52 files, lean-verify all green, 0 sorry/axiom. Probes/witnesses not ported (still on the old branches). Ready for the manager to merge.
- Log: project files qou-swarm-2026-11-27/S2-progress.md

## M_tower research lead (session_01EucfRosd83tRSqn9uD9X2X), 2026-11-30T12:30Z
- Epic qou-mtwr. Draft PR #10489, branch claude/mtower-derivation-2026-11-30 (head 4caac2559). The owner's "go" is recorded in owner-rulings.
- Established: the code's tower term −Li₂^q(−x) = h·ln∏_{m≥0}(1 + x q^{−1−2m}) (step q⁻², offset q⁻¹, prefactor h = q − q⁻¹). G2 chart mixing is present in mass_from_tower_safe (|∏V̂| + Σ log terms). The ~1e7/A blow-up (#10481) is in the historical Φ_q-clip column only; the paper's Li₂^q column is O(1).
- In flight: 5 background probe agents (F1 q-base/Jensen/vacuum/p₋; F2 H₃ cumulant vs z²; F3 presentation invariance; F4 closures/volume; F5 stabilization audit), each on branch claude/mtower-f*.
- Next: integrate the probe branches into #10489, then the gap table to the coordinator; the Track B owner-calls go out as cards.
- 12:02Z M_tower lead: following the owner's ruling, the hidden background agents were replaced by interactive child sessions F1 session_01EucfRqDLJjMCwMihFjrrTo, F2 session_01EucfRnegiSH2V7QWZnkPTc, F4 session_01EucfRmX1LDumvLsf5Mw2j2, F5 session_01EucfRpZ3hPkK4Pyq7Dnf4b. F3 is done and merged into #10489 (head 04945a80b).

## nu_q research child (session_01EucfRm6SxmV46zcaaJMjVb), 2026-11-30
- Bean qou-0nqs stays OPEN (owner). Memo docs/audits/2026-11-30-qns-nu-q-derivation-options.md; probe computations/qns_nu_q_options_probe.py (C1-C7 PASS, symbolic).
- Finding: corpus Q_q = -1/2 hbar_q^2 ... is Madelung at m=1; the corpus q-Schroedinger (rem:schrodinger-jet-coaction) has -1/2 hbar_q Delta => m=hbar_q, Nelson D=1/2. Every Nelson route waits on the mass normalisation (qou-s7gn).
- Options beans: qou-s7gn (M), qou-la5e (C), qou-jvlg (B), qou-u8n4 (A), qou-a9s4 (ingest, blocked by network), qou-ep3y (sign/double-viscosity observations).
- Next: owner card on which route first; then M.
- 12:24Z M_tower lead: F1/F3b/F5 merged into #10489 (head a3765c853). F6 session_01EucfRnpdm1iB57ReL7upht launched. F2 and F4 are still running, and so is the precision fix.

## nu_q route A child (qou-u8n4), 2026-11-30 ~13:10Z
- Branch claude/nu-q-route-a-jackson-2026-11-30 (head 71650056b). Result: nu_A = 1/2 hbar_q w (1 - C), state-dependent; corpus connection has no truncation; corpus Jackson is forward (nu = -1/2(q-1)w). Route A does not give hbar_q/2 without w(1-C)=1, which no corpus block fixes (scope a).
- Next: parent integrates; no paper content changed.
- 12:45Z M_tower lead: the owner asked for milestone qou-mfx1 'Fix the mass formula'; epic qou-mfx2 holds the def → polylog work (F3c, F3d session_01EucfRoxhD4Ty2guET2pSZW, F3e session_01EucfRqeUQamJsRUYEnW6HJ, F6b); qou-mtwr moves under it. #10489 head c3ab3b971.

## ASEP research child (session_01EucfRqDJ54PGNzSPcZY6uU), 2026-11-30T13:30Z
- Epic qou-asep (children qou-asp1..8). Draft PR #10498, branch claude/asep-hecke-explore-2026-11-30. Audit docs/audits/2026-11-30-asep-hecke-exploration.md; probe computations/asep_hecke_probe.py (A1-A10 PASS); Lean QOU/BraidsAndKnots/HeckeASEP.lean (sorry-free).
- Results:
  - The Markov property on the exclusion space forces the weight (1,q^2) and z_D. Sufficiency was already in the corpus (TensorMarkovModel); the converse is new.
  - m states give z_m = q^m/[m]_q.
  - tr_D = Bernoulli(z_D/q) average.
  - Tower q-product = log grand partition function of the blocking measure (identity exact, reading a conjecture; handed to qou-mtwr).
  - Gap = hbar_q^2.
  - Gaertner duality; the k=1 case is the lattice Cole-Hopf (handed to nu_q).
  - Type-B boundary relation.
- Next: owner card qou-asp1 (option A, content change); BCS q-moment compute (qou-asp5); literature intake (qou-asp4).

## nu_q route B* child (bean qou-jvlg, session_01EucfRpUXqZL9SqEvsftZap), 2026-11-30T13:05Z
- Draft PR #10499 (head ffaecd86a): memo docs/audits/2026-11-30-qns-nu-q-route-b-star.md, probe K1-K15 PASS, Lean HeckeStochasticTick.lean 0 sorry.
- 1/2 = fair coin at q=1; hbar_q/2 not exact (scope a). B* mass -> hbar_q at leading order (m=1 branch inconsistent). (q-1)^2 hunt: no hit.
- Children: (iv) vector velocity session_01EucfRn1kiBwRDhYd5QQjgD; O1-O3 owner-gated drafts session_01EucfRq47BhuccMgVB6T4G3.
- 13:35Z M_tower lead: F6b merged (ribbon raw colour tower adopted for probes; K=6 converged); bean qou-mtrc (q-difference recurrence) filed; #10489 head after 59270ed2f.

## nu_q B* (iv) child (qou-ff5v), 2026-11-30 ~13:50Z
- Branch claude/nu-q-b-star-iv-multispecies-2026-11-30 (stacked on #10499). Memo docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md; probe computations/qns_nu_q_b_star_multispecies_probe.py V1-V9 ALL PASS; Lean QOU/FluidDynamics/HeckeMultispeciesLift.lean.
- Result: multi-species (U_q(gl_N)) lift = N-1 exact copies of the 1-D model (per-bond lumpability, scope (b) within the class); D = g I isotropic in species space; Euler speeds anisotropic; vector is in species space, not physical space (N->d not forced, scope (a)); no finite viscosity at fixed q>1 (KPZ); fair-coin 1/2 persists; mass: lift adds no constraint, m=1 not implied.
- Next: parent integrates; no paper content changed.

- 14:05Z owner card tap "Kuniba-Maruyama-Okado models" (pursue a genuinely d-dim velocity via KMO 3-D R); recorded in owner-rulings on PR #10501. KMO sources unreachable from this session (arxiv + search blocked); V10 shows the KMO n-species TASEP (x=0 point) is also N-1 exact copies of 1-D TASEP.
- 14:20Z: KMO route parked by the owner; ingestion bean qou-e81b; PR #10501 head 3fbc0c3b5.
- 14:00Z qou-ff5v: carrier (3) done (S1-S3); closed-surface Markov Hecke carrier forced to q=1; PR #10501 head 77f8bd673.
- 17:45Z qou-ff5v/qou-e81b: KMO done; the 3-D R is stochastic in no gauge for q != 0; PR #10501 head acba33ca2.
- 17:55Z qou-e81b: the KMO 3-D L-operator is also stochastic in no gauge (q != 0); PR #10501 head ded02a8ef.
- 18:00Z qou-ff5v/qou-e81b: item (iv) closed as a negative by the owner; PR #10501 awaiting review.
- 17:45Z M_tower lead: #10489 (head after 02d23fde0) requested for merge to main (owner). Live children: F2d, F7 (proof blocks), F8, F9, F10, F11, F12. Audit: docs/audits/2026-11-30-mtower-open-questions.md.
- 17:50Z qou-ff5v, qou-e81b completed; #10501 merged; follow-up #10512 (L-operator results + closing ruling).
- 18:50Z site-link debugger (session_01EucfRoMQB5ovb298uxMRvb, for coordinator session_01EucfRmMzrEARLFNgZfhwsQ): links.json unresolved 1678 on 87c387e. qou PR #10516 (draft, branch claude/site-relink-locales): site-extras.py --relink now rewrites translated pages (1650 .md links -> #label) + stale BlochWigner Lean path (1). Platform patches prepared but not pushed (no push access to cat-harness-tools from this session): entity decoding in the link checker (15 Lean `&#39;` links), QA page links only to drawn sections (3). Open: 4 `../../lsi/` links (lsi page not in siteSteps; owner decision), minted-IRI check (v0/references/<key> and Lean data/d/<stem> @ids unserved; IRI-shape decision in core/sci).
- 18:18Z site-link debugger: #10516 merged. Owner ruling 1A/2A/3A implemented as patches on qou branch claude/cht-link-patches-2026-11-30 (tip 63b3d5f7): cat-harness-tools 0001-0003, folio-assistant-core 0001 (reference IRIs), folio-assistant-sci 0001 (Lean IRI -> page). Coordinator applies, opens PRs, re-pins. Next: post-re-pin site build + check-site-iris to confirm.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.


## 2026-12-04 — convention C→D successor session (session_01FsqmWKMezLw7W86Up44M8Y), ARCHIVING

**Role / task.** Branch `claude/pr-4928-convention-migration-fknylp`; PR #7817, closed unmerged 2026-11-27 in the old-PR cleanup. Assignment was the pr-4928 C→D arc. Per `docs/coordination/convention-d-migration-status.md` §5 there was no drain to restart, so the session did the two things §5 leaves open: re-measure the accounting, and work the one research question. No convention-C site was drained.

**Done — and already salvaged by others, so nothing is needed from this session.**
- γγ per-step scalar probe + results note are on `main` (PR #9464; re-run there 8/8, byte-identical witness).
- The five convention-C adjudication rows are in `docs/audits/convention-c-comparison-ledger.json` (now 162 entries); `BLOCKING` 5 → 0 at the time.
- The 2026-11-14 bean notes are copied into `qou-cds1` — they never reached this store from #7817.
- The decision card this session raised was **answered: owner ruled A + C (2026-11-27)**, and both routes are executed (#9530, #9536, #9556). Route A **supersedes this session's own finding with a stronger one**: `QOU.MassTheory.ClimbingFamilyNeutralExclusion.not_neutral_support` excludes the climbing family by writhe, so the magnitude is **not free, it is excluded**. Already recorded on `qou-cds1`; no correction is owed from here.

**OUTSTANDING — three items from #7817 that reached neither `main` nor this store.** Independent, small, and none blocks anything.

**(1) LIVE DEFECT, destructive if obeyed — the documented command tells you to delete the adjudication ledger.** `scripts/convention-c-value-audit.py:568-572` on current `main` prints, gated only on `if stale:` with no scan-scope guard:

    !! N ledger entr(y/ies) match nothing — the site moved, changed or went away.
       Non-blocking; prune them.

The ledger keys on `computations/` paths, so **any** run with a `--root` disjoint from that tree legitimately matches nothing and reports every row as stale. That includes the `--root tools` form which §8 of the status doc documents as the reproduction command, and it **exits 0**. Measured 2026-11-14: stale-line counts `tools` 143, `folio` 143, `scripts` 143, `computations` 0, with the ledger intact at 143 entries. The mechanism is unchanged on `main` (read at 568-572), and the ledger is now 162, so obeying the banner would take `BLOCKING` from 0 to **162**. Taxonomy rows-33/43/44 class — a guard correct on one scan scope and wrong on another. **Fix belongs at the report** (suppress or re-word when the scanned root is disjoint from the ledger's key prefix), never at the ledger. Reproduce: `python3 scripts/convention-c-value-audit.py --root tools` then `grep -c '^     stale:'`.

**(2) Framing not recorded anywhere: `BLOCKING` 0 is a transient floor, not a finish line.** The ledger's own commit history showed five recurrences in ten weeks — `5→0`, `11→5`, `5→0`, then **`0→26`** ("because sibling sessions landed new probes since"), `6→0`, then `5→0`. The count re-accretes whenever a convention-D producer lands carrying its labelled C comparison arm, which is the healthy case: a D result *about* C needs a C arm to be a result about. **Read `BLOCKING > 0` as an unregistered-comparison queue, not a migration regression.** Worth one line in the status doc §3a, because without it the next re-measure reads a nonzero count as drift — which is exactly what this session did before checking the history.

**(3) `.claude/agent-memory/compute-precision-auditor/MEMORY.md` on `main` is missing an interpreter trap.** Its existing TRAP "re-running in a thin container DOWNGRADES the environment stamp" prescribes a bare `pip install mpmath==1.4.1 clarabel==0.11.1`. Measured 2026-11-14: on a fresh container `pip` resolved to python**3.13**'s site-packages while `python3` is **3.11.18**, so pip printed "Requirement already satisfied … mpmath 1.3.0" and `python3 -c "import mpmath"` still raised `ModuleNotFoundError` — the remedy reports success and changes nothing for the interpreter that runs the producer. The canonical interpreter is **3.13** (committed `environment` blocks read `"python": "3.13.16"`). Pin explicitly: `python3.13 -m pip install 'mpmath==1.4.1' clarabel`. Expect pip to warn `sympy 1.14.0 requires mpmath<1.4`; that conflict is in the recorded canonical environment itself. `pyhecke_native` is not on PyPI — build per interpreter with `maturin build --release --interpreter python3.13`; a `cp311` wheel will not load in 3.13.

**In flight.** Nothing. Tree clean; branch `claude/pr-4928-convention-migration-fknylp` kept at `8eca1ebb3f` (8 commits, 9550 behind `main`), its PR closed, its substance salvaged.

**Next step.** None owned by this session — it is archiving. Items 1-3 are unclaimed and each stands alone.

**Blockers.** None.

**Route to resume cold.** Read `qou-cds1` §2026-11-27 ("salvaged from closed #7817; owner ruled routes A + C") for where the research went; it is ahead of anything this session measured. For items 1-3, the reproduction command is in each. **Treat every other figure from this session as stale** — it measured `main` at `fee4ad592` on 2026-11-14 and `main` is now 9550 commits on.

## 2026-12-14 — closed on evidence (Stability backlog drain, qou-sfms batch D, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Archived: this is the handover ledger of the 2026-11-25 swarm, and that swarm has ended (its last section, 2026-12-04, is itself an ARCHIVING entry). Later swarms keep their own ledgers (qou-ho13 for the project swarm, qou-sfms for the 2026-12-14 backlog drain). Nothing in the body was changed; it stays readable as history.
