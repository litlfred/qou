---
# qou-mlun
$schema: bean/1.0.0
title: 'GAP: mass = |tr_M| needs Frobenius-Hopf structure on H_n/rad'
status: completed
type: task
priority: high
created_at: 2026-12-04T07:53:54Z
updated_at: 2026-12-28T06:31:50Z
parent: qou-mfx1
---

Pairing degenerate under D (exists_nonzero_wtrace_orthogonal); int_A = eps assumed never built; equality with |tr_M| unformalised; 'modulus = bar-even' sentence false (owner excision 2026-11-15), needs consent. Report C.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (commit 26bf9820a, PR #11213): steps 1-2 (quotient, nondegenerate trace) were already proved (MarkovTraceQuotient.lean, TraceQuotGeneric.lean). New BraidKnotOctonion/MarkovQuotientCounit.lean: wtrace_not_multiplicative; no_algHom_eq_quotTrace = Negative (b): trace on H_n/rad never a bialgebra counit (n>=2). singleLevelMass = Reading (definition). Proposed, not made: drop 'assume ∫_A = ε' from the block; consider demoting to definition. OPEN: rho(beta) onto Hecke carrier; H_n/rad ≅ TL_n by relations; any derivation of mass = trace.

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Not closable yet: 26bf9820a (MarkovQuotientCounit.lean) and 2e081f757 are on PR #11213, still OPEN with conflicts. The 'modulus = bar-even' excision needs the owner's consent (card posted in the thread).

2026-12-05 (thread "Prove mass is |tr_M| and step-8 convergence", PR #11794): (1) STALE ITEM: "H_n/rad ≅ TL_n by relations" is already proved on main for every n (TLKernelThreshold.rad_eq_tlKernel_iff, TLKernelEquality, JimboKernelGeneric.tlTraceQuotEquiv); remove it from OPEN. (2) NEW: BraidKnotOctonion/MassAmplitudeCharacterisation.lean, sorry-free, standard axioms: any MarkovTraceFamily whose Jones normalisation survives positive stabilisation has z = z_D (forced) and equals wtrace, so |T.tr| = singleLevelMass. "Mass = |tr_M|" is now a theorem under named hypotheses M1-M5 (linear, normalised, Markov I, Markov II, link-invariant amplitude). OPEN (Reading, not closed): why mass is the modulus of a linear link-invariant amplitude; rho(beta) onto the Hecke carrier. Sibling #11741 holds the counit/Hopf front. Keep open.

## 2026-12-07 — Wenzl-weight audit (thread "Write the Markov trace as weighted characters", branch claude/project-thread-b83pp0)
The Markov trace as a Wenzl-weighted character sum is proved on main at every z: `SeminormalRep.ocneanuMarkovTraceEveryZ` (tr = wtraceW (ocneanuWeight q z)), uniqueness `eq_ocneanuWtrace_of_markov`, Wenzl lattice `ocneanuWeight_wenzlZ`, gl_d case `JimboGL.jimboTrace_eq_wenzl`. New on the branch (sorry-free, standard axioms, preregistered in docs/audits/2026-12-07-markov-row-weight-prereg.md): `RowColumnWeight.ocneanuWeight_row` [k]!·w_(k) = Π_{j<k}(1+zq[j]_{q²}), `ocneanuWeight_col` (z ↦ h−z), `wenzlWeight_row` (level d), and `CableSymmetriser.tr_symL_eq_rowWeight` tr(SymL 0 k) = [k+1]!·w_(k+1) on H_∞ at every z.
Weights are explicit at every z (above), but the gap here is the Frobenius–Hopf structure and why mass is |tr|; the Wenzl weights do not address it. Keep open.

## Claim 2026-12-19 15:10Z (thread "Finish flavour mass PRs")
Claimed as backup after qou-694w. First step: re-measure which OPEN items are still open on main (MassAmplitudeCharacterisation, MarkovQuotientCounit, rho(beta) onto the Hecke carrier), then pick one item.

## 2026-12-19 15:55Z: rho(beta) onto the Hecke carrier is now proved (branch claude/braid-trace-wtrace-2026-12-19)
BraidKnotOctonion/BraidTraceWtrace.lean, sorry-free, standard axioms, lean-direct exit 0, strangler clean. braidTrace_eq_jimboTraceOf (any CommRing, q*qi=1, Ring.inverse(1+q^2)): braidTrace at Jimbo weight (1,q^2) = jimboTraceOf of heckeImageOf beta (skeinCoxAEquivOf.symm of heckeRep beta). braidTrace_eq_wtrace and abs_braidTrace_eq_singleLevelMass over R (generic q). Remaining OPEN: why mass is the modulus of a linear link-invariant amplitude (M1-M5 reading); modulus=bar-even excision consent. Math PR waits on an owner card. Keep open.

2026-12-19 15:45Z: owner tapped Open the PR; PR #16012 (issue #16011) handed to the merge steward. Claim released; bean stays open (M1-M5 reading).



## 2026-12-28 05:18Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).

## 2026-12-28 05:30Z: plan (thread "Correct the q-dilogarithm tower results")
Re-measured on main 30b6beaa4d1: the sentence "modulus = bar-even" is already gone; rem:categorical-mass-markov-framing says the modulus is not the bar-even part. def:mass-identity is ring-valued (owner ruling 2026-11-27), so the modulus belongs to the comparison only; prop:categorical-mass-markov still defines the mass with it.
In work: (1) the Frobenius object V^n ⊗ (V^n)* of a pivotal category: its form is the counit, density u = 1, and the mass of the cycle named by f is the quantum trace of f, so M1-M5 follow; (2) the forms compatible with adding strands are the scalar multiples of this one (answers qou-xapv); (3) for every Markov trace with parameter z, n >= 2, any commutative ring: the descended trace is not the counit of a weak bialgebra either, unless (z-q)(z+1/q) = 0.

## 2026-12-28: done in Lean, text reviewed, waiting for the owner's tap (thread "Correct the q-dilogarithm tower results")
Commit 78ed48828b0 (local, PR to follow after the tap): MathlibExt.InternalEndFrobenius.mass_is_closed_trace, QOU.MassTheory.BraidMassTrace.mass_of_closed_braid, BraidKnotOctonion.QuantumTraceWeakCounit.exists_isWeakBialgebra_iff_quantumDim. Sorry-free; propext, Classical.choice, Quot.sound.
Answer: the mass of the cycle named by an operator on V^n is its closed trace, so it is linear, cyclic and a link invariant after the framing factor; a counit on H_n/rad exists only if [d-1][d+1] = 0.
Still open: prop:categorical-mass-markov defines the single-level mass with a modulus, against def:mass-identity. On the owner's card.

## 2026-12-28: PR 21221 open; second PR drafted
PR 21221 (issue #21220) carries the three results. Lean now: MathlibExt/FreeFiniteDual.lean, BraidKnotOctonion/BraidMassTrace.lean (BraidKnotOctonion.BraidMassTrace.mass_of_closed_braid).
The change "single-level mass = trace, no absolute value" is written and reviewed, and is on the owner's card. Open it only after a tap and after PR 21221 merges.
Follow-on, not in either PR: prop:topological-mass-cat-eigenspace says "by the mass identity, m = |tr(alpha)|", against def:mass-identity (no trace, no absolute value). Restate it for the number |tr(alpha)|.



## 2026-12-28 06:32Z
litlfred/qou#21221 (which also answers qou-xapv) is with the merge thread. Its follow-up, that the single-level mass carries no absolute value, is on the owner's card. Close this bean and qou-xapv when that PR merges.

## 2026-12-28 07:45Z (session_01Qmmkt9PdEQ9PEGgumienYD)
litlfred/qou#21221 is merged: `thm:mass-is-closed-trace`, `thm:mass-of-a-closed-braid`, `prop:markov-trace-weak-counit`, each with proof and Lean. litlfred/qou#21248 (issue #21239, owner tap 06:40Z) makes the single-level mass of `prop:categorical-mass-markov` the Markov trace itself, without the absolute value; ready, waiting to merge.

## 2026-12-28 08:20Z closed (session_01Qmmkt9PdEQ9PEGgumienYD)
litlfred/qou#21221 and litlfred/qou#21248 are merged; the question of this bean is answered. The follow-on, prop:topological-mass-cat-eigenspace still equating the mass with |tr(alpha)|, goes on its own card to the owner.
