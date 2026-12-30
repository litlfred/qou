---
# qou-slfm
$schema: bean/1.0.0
title: Length/Time Reconciliation (Reeb Flow, Computation Time, E = m c_q^2, L_cal) & Bekenstein-Hawking Entropy via Light-Cone (LCQ) Approach
status: in-progress
type: feature
priority: high
created_at: 2026-11-23T21:31:08Z
updated_at: 2026-12-30T11:50:00Z
parent: qou-s028
---

Related beans: qou-mumr, qou-5uj7, qou-jfx8, qou-apma, PR #9207. Queued for active research & synthesis (owner override 2026-11-23: ignore 'do not start'). Check pushed branch notes (kms-length-dynamics-2026-08-31, sdp-analysis-light-cone-recursion-2026-09-16, speedoflight-generic-promotion-2026-09-05, port-8096-reeb-holonomy-laplacian-2026-11-20, and #9207 UnifiedClockScaleLayers.lean §7c) plus beans qou-mumr, qou-5uj7, qou-jfx8, qou-apma. Reconcile Reeb flow step count (ell_P = 1), computation time, E = m c_q^2, and L_cal; test whether Bekenstein-Hawking horizon entropy S_BH = A/(4 ell_P^2) follows from minimal crossing / light-cone (LCQ-like) boundary channel counting with zero empirical inputs in formal proofs. Ask owner before opening any math PR.


## 2026-11-23 — Worker 28 Synthesis, §7c Lean Module & 80-dps Probe/Witness Pushed (`origin/claude/reeb-length-time-bh-lcq-20261123`)

- **Branch pushed (PR held per owner math-PR gate):** `origin/claude/reeb-length-time-bh-lcq-20261123` (HEAD `4066c5cee5f`, pre-registration `abf50e8ddd6`).
- **§7c Generic Lean 4 Module (`0` sorries, `0` `ℝ`, standard axioms `[propext, Classical.choice, Quot.sound]` only, `0` vacuity/borrowed-name/collapsed findings):**
  `folio/quantum-observable-universe/lean/QOU/GravitySpacetime/ReebLengthTimeAndLightConeEntropy.lean` (27 theorems + zero-instance Rule-13a primary conjecture class `LCQHorizonPunctureAreaConjecture`).
  * Reconciles `hbarQ q = 1 - q⁻¹` (share), `planckTick q = (hbarQ q)⁻¹` (tick), `normalisedCircuitLength q = 1`, `reebCompTime q N = N * hbarQ q`, `horizConeRadius q N = N * q⁻¹`, `causalSpeed q = (q - 1)⁻¹ = q⁻¹ / hbarQ q = planckTick q - 1` (`lieb_robinson_cone_slope`), `categoricalEnergy q m = m / (q - 1)²` (`qou-91w7`), and generic-field gravitational identities `G_q * (hbarQ q / causalSpeed q)² = 1` AND `hbarQ q * G_q / (causalSpeed q)³ = q`.
  * Formalizes Tomita-Takesaki tracial KMS obstruction (`tracial_kms_grading_trivial`, `hecke_quadratic_grading_trivial`) vs density-weighted discrete KMS swap (`density_weighted_discrete_kms`) and Woronowicz `O_q(SU(2))` modular clock (`oqsu2_modular_clock_iterate`, `β_mod = 2 ln q_0`).
  * Formalizes Layer-III `L_cal` boundary rescaling of `LipSeminorm` (`rescaleLipInv_dualBound_iff`) and exact `L_cal`-cancellation in dimensionless ratios, `c_q`, and `A / (4 ℓ_P²)` (`calibration_cancels_in_observables`).
  * Proves exact `TL_{2m}(q)` Catalan singlet counts (`tlSingletDim_odd`, `tlSingletDim_even`, `catalan_step_recurrence`) and two-sided exponential bounds `4^m ≤ (m+1)² * catalan m ∧ catalan m ≤ 4^m` (`catalan_two_sided_exponential_bounds`), Clebsch-Gordan `[2]_q⁴ = C_2 + 3[3]_q + [5]_q`, Woronowicz Haar weights, lock equivalence `S = A/(4 ℓ_P²) ↔ a0 = 4 * s_punct` (`horizon_quarter_area_lock_iff`), un-tuned refutation `unit_puncture_area_misses_quarter_law`, and conditional LCQ derivation `bekenstein_hawking_and_puncture_lock_of_lcq`.
- **Pre-Registered 80-dps Probe, Witness & Report (`q0Anchor = "proton"`, `workdps = 80`, `0` float64):**
  `computations/probes/reeb_length_time_bh_lcq/{PREREGISTRATION.md, reeb_length_time_bh_lcq_probe.py, reeb-length-time-bh-lcq.witness.json, RESULTS.md}`.
  * Honest finding: channel counting fixes `s_Cat = ln 2 = 0.69314718...` (with `-3/2 ln N_Σ` Kaul-Majumdar subleading term), `s_TL(q_0) = ln[2]_{q_0} = 0.69858082...`, and `s_Haar(q_0) = 0.68773318...`, requiring `a_0* = 4 s_punct` (`2.7725887...` or `2.7943233...`). Every un-tuned rational/Sasakian area candidate in QOU misses `1/4` by `≥ 11.1%`, and `hbar_{q_0} = 0.0990817...` differs from LQG Immirzi poles (`0.208619`, `0.237145`, `0.274018`) by `2.11x–2.77x`.
- **Rule 13a status:** Remains `in-progress` because `LCQHorizonPunctureAreaConjecture` (deriving Bisognano-Wichmann `2π/ℏ` + Raychaudhuri `8πG/c³` null focusing on the Lorentzian lift of QOU's twisting CR 3-manifold) is genuinely open.

Phase 1 Ready PR #9240 opened (Issue #9239, 09c8703a892, held unmerged for owner OK); Phase 2 Fefferman 4D Lorentzian CR circle-bundle metric + (2*pi)/(8*pi)=1/4 modular horizon derivation staged on origin/claude/gap4-a0-fefferman-lorentzian-modular-20261123 (dc9894be61b).


## 2026-11-24T21:20:05Z — STALLED-CLAIM TAKEOVER (compute/derivation child session, owner ruling 2026-11-24 '>1 h')
Backing branch origin/claude/reeb-length-time-bh-lcq-20261123 last commit 9fda5b0af02 at 2026-11-24T07:35:52Z (~14 h idle), no PR, no swarm activity in the last hour. Taking over: rebase onto main (post-1e8db432857 categorical Hamiltonian), re-check the energy/speed definitions against QOU.Core.CategoricalHamiltonianLegendre (lightconeSpeed, worldlineEnergy_rest, planckTickChart), re-run the 80-dps probe, lean-direct verify. Math-PR gate (needs-owner-ok) respected: branch is pushed, no PR opened without owner OK.


## 2026-11-24T21:22:50Z — takeover result
All 5 commits of the old branch are already on main (the Lean file was moved to QOU/Core/ReebLengthTimeAndLightConeEntropy.lean by 559a7210bf5, the reservoir refactor), so there was no code to carry over. Follow-up: PR #9402 (draft) adds QOU/Core/ReebHamiltonianChartBridge.lean, which identifies causalSpeed/planckTick/categoricalEnergy with 1e8db432857's lightconeSpeed/planckTickChart and with worldlineEnergy at rest. The bean stays in-progress because the conjecture LCQHorizonPunctureAreaConjecture is still open (Rule 13a).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 — claimed by thread "Get length from unit ε and pressure" (relay from sibling thread)
Not new math. Bridge to this bean from the length series (PRs 13879, 15795 and the proton-radius gap statement docs/audits/length-dimensional/2026-12-19-proton-radius-gap-statement.md): a length is a unit times a pure number; ε, P = q+1/q−2, vertex operators and q-roots add no unit. So L_cal is the only length unit, consistent with `calibration_cancels_in_observables`. Remaining open: LCQHorizonPunctureAreaConjecture (Rule 13a), and the pure number r_p/(ħc/M_p) ≈ 4.0 (underived). Math-PR gate (needs-owner-ok) stands: no PR opened. Next: check whether Reeb step count ℓ_P=1 fixes the pure number; will preregister before any probe.

## 2026-12-19 16:10Z overlap check (coordinator ask)
PR 13817 (SM-36 operator audit) is a labelling audit, scope (a), no length content: no overlap. Its reported spectral gap 2 ln q is dimensionless; turning it into a length needs the energy unit (L_cal), which agrees with the length-series result that no ε, pressure, vertex or q-root supplies a unit. Backup qou-ar1m not yet started.

## 2026-12-23 — claimed by thread "Restate five open investigations in Lean"
Owner card tap 07:13:53Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg9UWaMwftwoz9JT4EaQuQ9m), option verbatim *"Restate as Lean statements"*: each open question becomes a precise Lean statement, plainly labelled open; parts that cannot be stated go to fsh-guts. Branch claude/project-thread-qwibc2. No PR without the owner's OK.

## 2026-12-23 — result, thread "Restate five open investigations in Lean"
Lean `QOU/Core/HorizonLockContent.lean`, sorry-free. Over a commutative ring with 2π, ħ, c units, the three laws of LCQHorizonPunctureAreaConjecture have exactly one solution (S, B, A) for every puncture entropy s, so the class as stated is satisfiable for every s and does not restrict it. Exact extensivity S = N·s fails for the Catalan singlet count over every nontrivial commutative ring. Open: an area defined independently of the laws. Without it the conjecture has no content to prove or refute.
Branch claude/project-thread-qwibc2, commit c534adc1dd (no PR yet: needs the owner's OK). Parts with no Lean statement are in fsh-guts/deprecated/docs/2026-12-23-unstatable-parts-of-five-investigations.md.

2026-12-23 11:36Z: merged as PR #18223 (issue #18222). Claim released (in-progress → todo); the open parts are in the result note above.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T15:30Z — epic-owner triage (thread "Drain swarm handover epics")
Re-read against main 801f7d798f. Nothing an agent can close here without an owner choice: the open premise LCQHorizonPunctureAreaConjecture is research; PR 9240 is held for the owner math-PR gate. Left in-progress under the epic owner for tracking; no new compute run.

## 2026-12-27 18:15Z — owner chose "One research pass on an area" (card 18:12Z)
Pass: literature (LQG puncture area, Kaul–Majumdar, Carlip) first, preregistration, then try to define the horizon area A from corpus objects independently of the three laws, and restate LCQHorizonPunctureAreaConjecture so it has content. A chosen area unit is a fit (forbidden). PR to the owner. Fallback offered on the card if negative: retire the class to fsh-guts (needs owner consent at that point). Bean stays open (Rule 13a).

## 2026-12-27 19:00Z — result, thread "Define horizon area for the entropy conjecture" (PR #20935, issue #20934)
Scope-(a) negative, class now has content. `QOU/Core/HorizonCorpusArea.lean` (sorry-free): `LCQHorizonCorpusAreaConjecture` fixes the area N·a₀ first and uses corpus ħ_q, c_q, G_q; it holds iff a₀ = 4qs (corpusConjecture_iff). Five pre-registered corpus areas (q⁻², q⁻¹ħ_q, 1, q⁻¹, q) are all ≤ q for q > 1, so with 4s > 1 (s = ln 2) none passes at any q > 1 (corpusArea_candidates_refuted); an N² area never passes. Probe: needed s is 0.03–0.36 of ln 2. Prereg bafa157ac4. Five papers ingested. Open: a corpus area > q per puncture; retiring the old empty class needs owner consent. PR waits on owner OK (math PR). Stays open (conjecture open).

## 2026-12-29T08:40Z — old class retired (owner card 08:24Z "Retire old class to fsh-guts")
LCQHorizonPunctureAreaConjecture and bekenstein_hawking_and_puncture_lock_of_lcq are removed from QOU/Core/ReebLengthTimeAndLightConeEntropy.lean. The bin copy is fsh-guts/retired-lean/core/ReebLengthTimeAndLightConeEntropy.lean (fsh-guts ad686e2c2c2). Lean-direct exit 0 on both edited files. Ships on PR #21492. Still open (Rule 13a): a corpus area larger than q per puncture, for LCQHorizonCorpusAreaConjecture.

## 2026-12-30 — Wave-2 `qou-5vkl` Reconciliation (`needs-owner-ok` removed; Rule-13a `LCQHorizonCorpusAreaConjecture` research remains)
- **Owner rulings landed on `origin/main` (`1416b836a58e`):** `docs/coordination/owner-rulings.md:206` (`2026-12-23`, PR `#18223`), `docs/coordination/owner-rulings.md:2573,2580` (`2026-12-27`, PR `#20935` landing `QOU/Core/HorizonCorpusArea.lean`), and `docs/coordination/owner-rulings.md:2579` (`2026-12-29`, PR `#21492` retiring `LCQHorizonPunctureAreaConjecture` to `fsh-guts`).
- **Remaining Rule-13a open research (not waiting on an owner card):** Identifying a derived corpus puncture area `a_0 > q` for zero-instance `LCQHorizonCorpusAreaConjecture` (any future math PR remains subject to the standing math-PR gate).
