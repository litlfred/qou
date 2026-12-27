---
# qou-joia
$schema: bean/1.0.0
title: 'q-NS probe arithmetic: 16 of 17 compute in float64 — wider than the two witness-tier beans, and the directive that scopes it postdates them'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-09-14T08:11:29Z
updated_at: 2026-11-29T10:25:57Z
parent: qou-a3n3
targets:
    - 'conj:levi-degeneracy'
---

Measured 2026-09-14 on `main`-equivalent tree, while answering a
"where does the q-NS arc stand" question. **Not acted on** — filed rather than
swept, per AGENTS.md §"ASK THE OWNER BEFORE CHANGING THINGS".

## The measurement

    computations/qns_*.py                          17 probes
      import mpmath                                 1
      import math (float64), no mpmath             16

The one exception is `qns_levi_lock_beta_exact_probe.py`.

## Why this is not already covered by `qou-xwjs` / `qou-o227`

Both existing beans are about **witnesses**: `qou-o227` (completed) is
"three new q-NS probes carry raw float64 without declaring `precision_tier`";
`qou-xwjs` (todo) is "the 5 (now 6) qns exploratory probe witnesses carry
float64 — mpf-carry the summary fields at the producer or record a probe-tier
disposition; NEW-dirty on the ratchet". Five `qns-*` witnesses are in
`computations/raw-float64-baseline.json` accordingly.

That is the **serialization** surface. This bean is the **arithmetic** surface:
whether the probe *computes* in float64, which AGENTS.md §"PROBES ARE NOT
EXEMPT" rule 1 forbids independently of what the witness writes. 6 tracked vs
16 measured.

**Both beans predate the directive that scopes them.** `qou-o227` and
`qou-xwjs` are dated **2026-08-15**; the owner directive making probes
non-exempt is **2026-08-18**. So they are not stale so much as written under the
earlier rule — which is exactly why the wider surface has no tracker.

## What this does NOT establish, and the distinction is load-bearing

**I have NOT shown that float64 rounding corrupted any `qou-a3n3` SF
conclusion.** Do not read it that way and do not write it that way.

What the corpus *does* already carry is one instance where the exact route
overturned a recorded conclusion in this exact family — and the mechanism was
**not** rounding. `qns_levi_lock_scaling_probe.py` recorded
`beta_fit = 0.99628` for the anti-parallel-pair Levi channel;
`qns_levi_lock_beta_exact_probe.py` shows the closed form is exact algebra —
`C_L = (2Γ/π)(1+ε)/ε`, so `β = 1` on the nose — and that `0.99628` is a
**finite-window least-squares artifact dominated by its coarse end** (secant
exponent `0.96293` over `[10⁻¹,10⁻²]`, `0.99999996` over `[10⁻⁷,10⁻⁸]`,
`1.0` over `[10⁻¹⁹,10⁻²⁰]`).

That matters for `conj:levi-degeneracy` specifically: `0.99628` sits inside
**window C**, where the trichotomy's regularity verdict is explicitly
*undetermined*; `β = 1` is **branch B (regular)**. So the recorded fit read the
channel as undetermined when the corpus's own formula says regular — still
scope (a) and still conditional on the lock formula `C_L = Γ/(πν_q)`, which is
a model input, not derived.

The probe's own header states why it used mpmath: *"the whole point here is a
discrepancy in the 3rd decimal place, which float64 slope fitting is exactly the
wrong instrument for."* The lesson is about **fit-vs-closed-form posture**, and
exact arithmetic is what made the posture visible — not that the digits were
wrong.

## Blast radius, in what-a-reader-sees terms

The float64 probes are the evidence base for the SF-series entries of
`.beans/qou-a3n3` (EPIC, in-progress, reopened) — SF2/SF3 (no finite unforced
structure blows up in-model), SF5 (pile-up is unit-dependent; the two
normalisations give **opposite** answers, and the epic blocks on that owner
call), SF6 (amplitude-form step refuted for small ε), SF10 ("phases weaken the
tail" refuted). Each is recorded **scope (a)**, which is correct and is not
what is in question here. What is in question is that several of them turn on
small differences at small ε — the same regime where the β fit misled.

## Options

1. **Nothing.** The default. The 16 stay, the ratchet keeps flagging the 5-6
   witnesses, and the SF conclusions stand as scope-(a) records. Costs nothing;
   leaves the arithmetic surface untracked once this bean is read.
2. **Re-run the ε-sensitive SF probes under mpmath and compare.** Bounded — the
   probes are small and fast — and it either confirms the conclusions (which is
   worth having, since they are load-bearing negatives) or finds another fit
   artifact. Does not require changing any recorded verdict up front.
3. **Migrate all 16 to mpmath.** Largest, and mostly mechanical; but a shell
   model is a caricature whose *own* fidelity is the dominant uncertainty, so
   exact arithmetic on a caricature buys less than option 2's targeted check.

**Recommendation (judgement, not a finding): option 2, and only for the probes
whose conclusion turns on behaviour as ε → 0** — SF5 and SF6 are the two the
β artifact most resembles. Option 3 is the kind of blanket sweep the
ask-the-owner rule exists to stop.

## Round 74 Progress (PR #8509)
- De-vacuified and proved genuine Lean 4.24.0 theorems in PR `litlfred/qou#8509` (C1 `ffa6f4009ea1d8bfb9fcdb4c0721e486e42a5dca`, C2 `521dae553af743d7b8435ff34bef6f8099a8afcf`, 80-dps mpmath witness verified, 0 static audit findings).

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Still live. #8509 merged and names this bean, but it touched only Lean files, not the q-NS probe arithmetic, so the float64 finding is unaddressed.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-22 — re-measured (thread "Probe lattice stiffness and anisotropy")
On main: 17 of the 25 computations/qns_*.py files use math and no mpmath; 4 use mpmath. Read qns_amplitude_step_probe: it is an RK2 time-stepping simulation (thousands of steps, T = 50 eddy), and its header declares the float64 exploratory tier on purpose. For these, the step-size error dominates float64 rounding, so an mpmath port costs a lot and buys little. Whether the q-NS simulation probes are exempt from the no-float64 rule is an owner call, not a mechanical drain. Not claimed.
