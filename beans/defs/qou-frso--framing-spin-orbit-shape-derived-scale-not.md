---
# qou-frso
$schema: bean/1.0.0
title: 'Framing spin-orbit: the 2l+1 shape is derived, the scale is not'
status: todo
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T00:00:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-v2g3
targets:
    - 'def:strand-twist-datum'
    - 'prop:spin-orbit-ladder-ribbon-exclusion'
    - 'prop:framing-spin-orbit-belt-scale'
---

First real test of the framing route (`qou-mgq3` option 1), the only path to
{28, 50, 82, 126} not already excluded. One positive, one negative.

## DERIVED, parameter-free: the 2l+1 spin-orbit shape

`def:strand-twist-datum` warns that the per-strand label `T(t)` is a **free**
integer label, so a coupling built on it inherits that freedom — which is why
that bean flagged "fix the descent problem first". **The route does not need
it.** The same block records that the *ribbon* twist is not free: on the n-th
Jones–Wenzl idempotent it acts by `(-1)^n A^{n(n+2)}`, exponent `n(n+2)` = the
Casimir.

And spin-orbit *is* a difference of Casimirs:

    l·s = ½[ C(j) − C(l) − C(s) ],   C(x) = x(x+1)

so the ribbon-twist ratio between the two `j = l ± ½` channels carries exponent
`C(j₊) − C(j₋)`, which is **exactly `2l+1`** for every `l ≥ 1` — verified
symbolically over `Fraction`, `l = 1..12`, zero counterexamples.

`2l+1` is precisely the standard spin-orbit `l`-dependence: the growth with `l`
that pulls the high-`l` intruder down and opens the 28 / 50 / 82 gaps. **Nothing
was chosen to obtain it.** This is a real structural result and it sidesteps the
free-label problem entirely.

## NOT DERIVED: the strength, and the number that says so

The ladder depends on the spin-orbit strength `C` relative to the oscillator
spacing. Taking the twist to an energy gives `C ~ ln(q₀) = 0.10434`, which does
land in the window that reproduces the ladder. The window:

    ≥6 of 7 magic numbers for C ∈ [0.060, 0.195]
    width 0.135 = 46.7 % of the scanned range 0.005..0.30

**~Half of all plausible couplings work**, so membership constrains almost
nothing. This is the `S_leak` precedent in AGENTS.md — *"the flip is produced by
ANY constant strictly between the two values; compute that window and report its
width before claiming the feature is evidence."* Computed: the window is wide.

Verdict: **shape yes, scale no.** Scope (a) on the scale only; the 2l+1 result
is positive and unaffected.

## Two methodology notes, both load-bearing

**The 6/7 is a limit of my criterion, not of the framework.** Closures are read
as the 7 largest energy gaps with false positives counted; that tops out at
6 hits / 1 FP **anywhere** in the (C, D) scan, including at couplings the
literature reproduces all 7 with. Do not quote 6/7 as a measured shortfall.

**My first version of this test was worthless and I ran it before noticing.**
It scored "does each magic number appear among the cumulative sums" — no false
positives counted — and returned **7/7 for essentially every coupling**, because
any level scheme yields dozens of cumulative sums. That is the same
selection-blindness this session found in three other places (the δ²Φ table
tabulating only magic Z; `magic_ladder_member` hardcoded from `MAGIC_LADDER`;
`solve_shell_magic_sdp` refusing non-magic input) — the magic set entering as an
input and being presented as an output. Fourth instance, and the first one that
was mine.

## Next

1. **Derive the energy scale, or show it cannot be derived here.** The whole
   question is now `C/ħω`, one number. The twist gives a multiplicative
   `q^{2l+1}`; converting to an additive energy needs a scale that this probe
   supplies by hand. If the framework fixes it, the route closes positively; if
   it is free, the route yields shape-only and should be stated that way.
2. **Sharpen the closure criterion** before any further scoring, so a real 7/7
   is reachable and the metric stops capping at 6.
3. Do **not** re-attempt `l·s` from a scalar q-oscillator — proved scope-(b)
   exclusion, 2026-07-06 audit.


---

## Round 48 Execution Update (2026-11-16, PR #8181)

- **PR:** https://github.com/litlfred/qou/pull/8181 (`e3a0c2e1773d8a4bc1635ead95154cb8d9babb4d`)
- **Lean 4 Formalisation (`0` `sorry`, `0` `axiom`, wired into `QOU.lean`):**
  - `folio/quantum-observable-universe/lean/QOU/MassTheory/FramingSpinOrbitMagicLadder.lean`
    - `fourCasimir_spin_orbit_diff`, `twoLdotS_eigen_diff`: proves the parameter-free Landé spin–orbit splitting `C(ℓ + 1/2) - C(ℓ - 1/2) = 2ℓ + 1` and `2L·S|_{j=ℓ+1/2} - 2L·S|_{j=ℓ-1/2} = ℓ - (-(ℓ + 1)) = 2ℓ + 1`.
    - `framingSpinOrbitShift_injective_in_scale`: isolates the unfixed radial scale `V_ls`.
    - `hoCumulative_first_seven`, `soIntruderCumulative_magic_upper`, `mayer_jensen_intruder_splits`, `mayer_jensen_ladder_eq_magicList`: proves the pure 3D harmonic-oscillator closures `[2, 8, 20, 40, 70, 112, 168]` vs the high-`j` spin–orbit intruder closures `[20 + 8 = 28, 40 + 10 = 50, 70 + 12 = 82, 112 + 14 = 126]` yielding `[2, 8, 20, 28, 50, 82, 126]`.
- **Probe & 50-dps Witness:**
  - `computations/probes/spin_orbit_magic_rstar_mirror_probe.py`
  - `computations/probes/spin-orbit-magic-rstar-mirror-probe.witness.json`
- **Status:** Kept at `in-progress` pending owner review and PR merge.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8181, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T23:31:27Z)
- **Holder:** ws7-braid-readout (`e98f8bcc`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws7-braid-readout`
- **Branch:** `claude/drain-frso-mgq3-ribbon-spin-orbit-window-20261128`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-04 — Reading R-J (twist on total J) tested; ratio C/D = 2 fails at any scale

Thread "Derive spin-orbit strength from framing twist", branch `claude/project-thread-apl8ju`,
audit `docs/audits/2026-12-04-spin-orbit-strength-from-twist.md`, probe
`computations/probes/spin_orbit_from_twist/` (preregistered).
- Derived (sympy): the q-oscillator rotational term is −ln θ_l at O(τ); putting the spin on the
  same ribbon (rotational term on J) gives C = −2τ, D = −τ, ratio exactly 2 (Nilsson μ = 1).
- At τ = ln q₀: 2/7 hits (exact q-forms), 3/7 (Nilsson form), heavy RMS 10.31 → 19.1 / 42.5. Fails, as predicted.
- Ratio 2 fails at every τ′ (best 5/7); gap test needs μ in 0.10–0.85, MHO ²⁰⁸Pb has μ ≈ 0.34.
  Scope (a), gap criterion. So l·s needs a source independent of the orbit-orbit deformation.
- Status stays todo: the scale C remains underived.

## 2026-12-04 Dirac edge words (PR 11272, 3de7173f4)
Reading R-D (iota_xi = log ribbon twist). Dirac letters keep braid + far commutation, break Hecke quadratic and inverse on all H3/H4 blocks. Only orbit-spin edge sigma^k carries l.s. xi-abs: C=-tau(k+2tau), D=-tau^2, mu=0.0945 (k=2); xi-rel mu=0. Gap: xi-abs 6/7 only at k_N 0.075..0.085 (not adopted); derived k_N=tau(1+tau)=0.115 gives 4/7. Open: the edge-energy unit (what sets k_N in hbar-omega); R-D itself not derived. Stays todo.

## 2026-12-05 — edge-energy unit k_N: one log-energy unit fixes it at ħω, gap test fails (PR #11756, issue #11755)
Preregistered (`computations/probes/edge_energy_unit/PREREGISTRATION.md`, 98f3d1b2f). Premise U-uniform: the corpus already converts the orbital log twist to energy as ħω·(−ln θ_l) (Test A), so with one unit the orbit–spin Dirac edge is in ħω and k_N = τ(1+τ) = 0.115, not free. S1 (undeformed oscillator + exact edge): 4/7. S2 (u_q(3) oscillator at q₀ + edge): C = −2τ(1+τ), D = −τ(1+2τ), μ = 1 + τ + O(τ²), 2/7 — the excluded R-J ratio returns. The 6/7 window would need a second unit 0.65–0.74 ħω; not proposed (selection). Scope (a). Open lead: Clifford action on the categorical Dirac operator (Lichnerowicz D²) as a separate l·s scale (RMF-type). Stays todo.

## 2026-12-07 — sign test excludes the half for the shell term (PR #12953)
On the detrended magic +-2 score the full C = -(q0-1) beats no shell term by 6.4 %; C/2 is 4.9 % worse than no shell term; C = 0 is 22 % worse. With D20 this retires the N43 half as a shell-term candidate. C = -(q0-1) itself is still a premise. Next derivation lead (literature: RMF, nucl-th/0502014; Ginocchio pseudospin): l.s strength = gradient of V - S over (2M - (V - S)), central well = V + S; in the oscillator limit C_sigma/hbar omega = kappa hbar omega/(4 M), kappa = Delta/Sigma. A derivation needs two separate corpus fields; test whether the edge and cell budgets (or ribbon twist vs cell well) are such a pair.

## 2026-12-07 — Dirac tensor mapping (PR #12953, Lean QOU/Nuclear/ReebTensorSpinOrbitReading.lean, sorry-free)
Reading f = (q-1) omega (Reeb cross term as a Moshinsky tensor at the well frequency) with c = -f sigma.L gives C = -2(q-1); the corpus C = -(q-1) holds iff f = (q-1) omega / 2. Sign test: 2C is worse than no shell term (12.83 vs 12.61 on magic +-2), C/2 too (13.27), C wins (11.91). The data bracket C; the factor 1/2 in the tensor frequency is the open premise. Stays todo.

## 2026-12-13 - claimed
Claimed by the kaon-selection thread (session https://claude.ai/code/session_0151ZZJzrha2Ts1fFu2jHdmK) after the N40 backups. Starting from the 12-07 Dirac tensor mapping: preregister a test of the factor 2 (f = (q-1)omega/2) before any run.

## 2026-12-13 - released
Released by the kaon-selection thread: the memory-migration thread has claimed this bean (collision noted by the coordinator).

## 2026-12-13 - claimed
Claimed by the memory-migration thread (session https://claude.ai/code/session_0151ZZJyCab2SUpmfe9FPccN), with the kaon thread's release above. First step: literature on the factor 1/2 in f = (q-1)omega/2 (Dirac RMF spin-orbit strength, pseudospin), then a preregistered probe.

## 2026-12-20: reclaimed (thread "Drain the stability backlog chores")
Reclaimed with the owner's approval (card "Can I take over the stale spin-orbit work item?", option "Yes, take it over", 15:46Z). The claim of 2026-12-13 had gone quiet and the coordinator confirmed that session is not live. Done so far: PR #16202 (exact gap scan; the corpus point C = -(q0-1), D = C/4 passes at cut-off 140 and fails at 168 and 184; the single ribbon is excluded at every cut-off), PR #16234 (prop:spin-orbit-ladder-ribbon-exclusion, sorry-free Lean), PR #16263 (round 1: none of 8 frozen derived pairs gives 7 of 7). Next: round 2, an exact surface term as an independent source for D, preregistered first.

## 2026-12-20: round 2 (PR #16314)
Orbit-orbit term from the u_q(3) oscillator at q0, spin-orbit C scanned exactly over [-1, 0) (exact and first-order forms, cut-offs 140, 168 and 184). No C gives the ladder; the best is 3 of 7. So identifying the oscillator deformation with q0 is incompatible with the ladder for any spin-orbit strength. Open: an orbit-orbit source other than the oscillator deformation at q0.

## 2026-12-20: open gap stated (PR #16314 audit)
Target, from the proved hexagon of prop:framing-spin-orbit-belt-scale: 41/676 < C/omega < 4/53 and 1/53 < D/omega < 11/430. The corpus derives neither strength: both are class hypotheses with no instance (h_so_dirac, h_woods_saxon_ratio). The u_q(3) deformation at q0 gives tau = ln q0, about 4x above the D window, and admits no C (round 2). Released to todo: work resumes once there is a derivation of D (or of tau(q0)) from the axioms. No search over q-functions (it would be fishing).

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
