---
# qou-r75d
$schema: bean/1.0.0
title: 'Conjecture: WhiteheadVolumeConjecture'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T01:49:55Z
updated_at: 2026-12-27T13:35:00Z
parent: qou-n4nr
---

QOU/Knot/WhiteheadVolumeConjecture.lean: 1 sorry. Genuine volume conjecture — open.

## Round 79 Formalization Update (2026-11-17)

- **PR**: https://github.com/litlfred/qou/pull/8275 (`15c878c094e65c441587ef0bfb03d3ca8e8ed816`)
- **Lean Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/QuantumThreeStokesAndWhiteheadWindingBrick.lean` (wired into `folio/quantum-observable-universe/lean/QOU.lean`, verified with `lean -DautoImplicit=false -s 65536` exit 0, 0 `sorry`/`axiom`/`native_decide`, 0 findings across all 7 static Lean audits).
- **80-dps Probe & Witness**: `computations/probes/quantum_three_stokes_and_whitehead_winding_brick_probe.py` (`scriptCommitSha: b7b0957534826afd08d6dc085fb417146f29739e`) and `computations/probes/quantum-three-stokes-and-whitehead-winding-brick.witness.json` (`allPassed: true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8275, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — premise check against docs/coordination/owner-rulings.md (main) + Stage 4 progress

Checked against today's owner-rulings ledger: **no superseded premise.** This bean and the
van der Veen Lemma 1 derivation (issue #7912) are pure U_q(sl₂) representation theory on
V_N⊗V_N; they use none of the photon form, virtual photons, γγ letters, T(2,n_s), Markov
convention C/D, the one- vs two-term Lagrangian trace, the electron word, c_2, χ₍₂,₁₎, or any
fitted/CODATA value. The quantum trace used is tr(Δ(K)·X), not the mass-sector Markov trace.

Stage 4 on branch claude/whitehead-jones-assembly-2026-11-21 (sorry-free, lean-direct exit 0):
- QuantumSl2ClaspDeltaF.lean: clasp commutes with Δ(F), scalar on each V_{2n+1}.
- QuantumSl2Decomposition.lean: F-strings are a basis (V⊗V = ⊕ V_{2n+1}); tr(Δ(K)X) = Σ c_j [2(m−j)+1].
- QuantumSl2TwistClaspTrace.lean: tr(Δ(K)·T^a X^c) = Σ_j [2n+1] t^{a n(n+1)} C(n)^c (b = d = 0).
Still open: belt on V⊗V (b ≥ 1 is needed for every Whitehead chain), mirror clasp, framing, 1/[N].
The volume conjecture itself stays OPEN; do not close this bean.

## 2026-11-21 — RT invariant: 1/[N] gap closed (draft #8943, stacked on #8941)

`QOU/Knot/WhiteheadBraidVolumeConjecture.lean` (sorry-free, lean-direct exit 0, standard axioms):
for every braid Markov-equivalent to σ₁⁻²σ₂σ₁⁻¹σ₂, [N]⁻¹·J_N(p)(σ) → whiteheadLinkKashaev N as
σ → e^{πi/(2N)} (punctured), and (2π/N) log‖·‖ of that limit → Vol(W). Remaining: Markov's
theorem (#8902), so the statement covers the Markov class, not yet every braid presentation of
the link. Polynomiality of the normalised invariant not proved (value at the root = the limit).
Bean stays open.

## 2026-11-21: polynomiality (PR #8944)

`QOU/Knot/WhiteheadJonesLaurent.lean`, sorry-free:
- `[N]⁻¹ J_N` for the Whitehead braid's Markov class is `P_N(σ²)` with `P_N ∈ ℤ[q,q⁻¹]` (`braidJonesRT_eq_laurent`).
- `P_N(e^{πi/N})` equals the Kashaev value (`laurent_at_kashaev_point`).
- The volume limit is restated as a limit of evaluations of `P_N`.

Next: the combinatorial Markov theorem (Vogel + Traczyk), coordinated with the PL thread. The conjecture stays open in general, so the bean is not closed.

## 2026-11-21: route 2 (diagram invariant), status

Draft PR #8962. `normValue_eq` is sorry-free: for any model satisfying `Model.Invariant` (R1 up to θ, R2 parallel and antiparallel, R3), the writhe-normalised value is a Reidemeister invariant of diagram codes.

Finding (measured with sympy): the sl₂ R-matrix is not such a model while codes carry no rotation data. A free circle evaluates to |ι| = 2, not [2], and the kink partial trace is diag(q, 2q − q⁻¹). With K = diag(q, q⁻¹) turn weights the four kinks give q^{±2}, and the antiparallel bigon holds with a K^{±1} turn on its over edge plus the compensating boundary turn. Fix proposed: integer turn markers. Owner decision pending (options: turn markers / Markov's theorem / stop). Conjecture remains open.

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No status change; the conjecture for `J_N(W)` itself is open. On `main`: inner-sum limit unconditional (`whitehead_vc_innerSum_half`), polynomiality (#8944), diagram-invariant route (#8962, owner decision on turn markers pending). Remaining: `VdVWhiteheadLemma4` (outer-sum non-cancellation).

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.



## 2026-11-23 — WS4 Consolidation Update (PR #9200)
- Consolidated PL knot topology Part A (`#9072`) + Stage-2 general-position corner perturbation / `Δ`-equivalence (`QOU/MathlibExt/PLDeltaEquiv.lean`, `#9114` / `#8902`, 139 theorems, 0 `sorryAx`) in Ready PR https://github.com/litlfred/qou/pull/9200 (`fed262388bc`). Conjecture remains open.


## 2026-12-15 — library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
P5-generalisation: Whitehead complement is an ideal octahedron; once P5 lands for 4_1 and 5_2 the same pipeline applies to other ideal gluings. Not in current scope; stays open.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Correction to the 2026-11-22 note: `VdVWhiteheadLemma4` is no longer open. `QOU.Knot.FigureEightVolume.whiteheadLink_volume_conjecture` (`QOU/Transcendental/BraidKnotOctonion/WhiteheadVolumeConjectureUnconditional.lean`), with `instance vdVWhiteheadLemma4_holds` and no hypotheses. Its 301-module import cone was rebuilt from source at main b8421f26e5; `#print axioms`: propext, Classical.choice, Quot.sound. What keeps this bean open is the earlier list: the statement for every presentation of the link (Markov theorem or a diagram invariant).



## 2026-12-27 10:53Z claimed
Claimed by 'Build knot-theory Lean layer': the statement for every presentation of the link, through its Markov layer.



## 2026-12-27 12:15Z
Done: litlfred/qou#20690 (whiteheadLink_volume_conjecture_of_braidLink), with the merge manager. Close when it merges.

## 2026-12-27: completed
PR #20690 merged: `whiteheadLink_volume_conjecture_of_braidLink` proves the volume limit for every braid whose closure is the Whitehead link (Markov theorem + `markovEquiv_toTot`). With `whiteheadLink_volume_conjecture` (unconditional, 2026-12-22), nothing on this bean is open.
