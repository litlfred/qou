---
# qou-96s3
$schema: bean/1.0.0
title: "Bundle omitted already-proved conjuncts in 5 proved propositions (reeb-operations-per-planck, mirror-self-pairing, type-b-folding-half-twist, discrete-energy-circulation, full-twist-block-support)"
status: completed
type: task
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "prop:reeb-operations-per-planck"
  - "prop:mirror-self-pairing"
  - "prop:type-b-folding-half-twist"
  - "prop:discrete-energy-circulation"
  - "prop:full-twist-block-support"
created_at: 2026-12-30T01:22:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defects & Evidence (surfaced during S6 Wave-3 cold `proof-narrative-lean-equiv` review, `origin/main @ 6e5cfaac6633`)

Five `proved here` propositions point `lean.ref` at a theorem covering only part of the `.md` statement while the remaining conjuncts are already proved in sibling Lean declarations (`0` `.md` narrowing needed — pure Lean package-theorem bundling + `lean.ref` update):

| Block (`id`) | Current `lean.ref` (`file:line`) | Omitted `.md` clause(s) & already-proved sibling Lean declaration(s) |
|---|---|---|
| `folio/quantum-observable-universe/mechanics-of-the-aether/reeb-operations-per-planck.{ts,md}` (`prop:reeb-operations-per-planck`) | `qou:QOU.Information.reeb_operations_per_planck_count` (`folio/quantum-observable-universe/lean/QOU/InformationTheory/reeb_operations_per_planck.lean:128-131`) | `.md:9` states *"For real $q > 1$, the per-step phase fraction and circuit count satisfy $0 < \hbar_q < 1 < n_R(q)$"*; `reeb_operations_per_planck_count` bundles only `[CommRing R]` identities, leaving `reeb_operations_per_planck_real` (same file, line 147; note ring/ordered-field boundary if `T0..T4` vs `Transcendental` applies) unbundled. |
| `folio/quantum-observable-universe/mass-endomorphism/mirror-self-pairing.{ts,md}` (`prop:mirror-self-pairing`) | `qou:QOU.BraidKnot.MirrorSelfPairing.selfPairing_mirror` (`folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/MirrorSelfPairing.lean:50-56`) | `.md:7` states *"On the block $[2,1]$ the character of $\beta\beta^{*}$ is $-1 - h^2 = 2 - [3]_q$"*; `selfPairing_mirror` proves only $\tau(\beta\beta^*) = z(z - h)$, while `chi21_beta_mirror` lives unbundled in `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/GaugeHeckeBraidThreeFaithful.lean:212`. |
| `folio/quantum-observable-universe/nuclear-interactions/type-b-folding-half-twist.{ts,md}` (`prop:type-b-folding-half-twist`) | `qou:QOU.BraidsAndKnots.HalfTwist.halfTwist_mul_eq_fold_mul` (`folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HeckeFoldHalfTwist.lean:198`) | `.md:3-5` states 3 items ($\Delta \sigma_a = \sigma_{n-1-a} \Delta$; $\Delta x = \theta(x)\Delta$ and $\Delta^2$ central; for invertible $q$, $\Delta$ unit and $\theta(x) = x \leftrightarrow x\Delta = \Delta x$); `halfTwist_mul_eq_fold_mul` proves only $\Delta x = \theta(x)\Delta$, leaving `halfTwist_mul_σ` (line 188), `halfTwist_sq_commute` (line 217), `halfTwist_isUnit` (line 231), and `fold_fixed_iff_commute` (line 243) unbundled. *(Cross-link: check `qou-elwn` / PR `#21327` before editing `type-b-folding-half-twist` to avoid duplicating in-flight bundling.)* |
| `folio/quantum-observable-universe/mechanics-of-the-aether/discrete-energy-circulation.{ts,md}` (`prop:discrete-energy-circulation`) | `qou:QOU.FluidDynamics.DEC.Complex2.discrete_energy_circulation` (`folio/quantum-observable-universe/lean/QOU/FluidDynamics/DECNavierStokes.lean:212-218`) | `.md:14` states inside Item 2 *"Over an ordered ring with $\nu \ge 0$ this gives $\langle v, \dot v\rangle \le 0$"*; `discrete_energy_circulation` bundles only `[CommRing R]` equalities, leaving `energy_nonincreasing` (same file, line 259) unbundled. |
| `folio/quantum-observable-universe/mass-endomorphism/full-twist-block-support.{ts,md}` (`prop:full-twist-block-support`) | `qou:QOU.BraidKnot.FullTwistBlockSupport.fullTwist_fixed_iff` (`folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/FullTwistBlockSupport.lean:89-92`) | `.md:9` states *"On two strands more is true: ... the only element fixed by $\Delta_2^2 = \sigma^2$ is $0$"*; `fullTwist_fixed_iff` proves only the $n$-strand $\kappa_\mu \neq 0$ block-support equivalence, leaving `twoStrand_fixed_eq_zero` (same file, line 132) unbundled. |

## Done when
- [x] Each of the 5 blocks points `lean.ref` at a single sorry-free bundled Lean theorem conjoining every clause of its `.md` statement (coordinating with `qou-elwn` / `#21327` on `prop:type-b-folding-half-twist`), with `.jsonld` refreshed.
- [x] All 5 blocks pass single-threaded Lean verification, `result-completeness-ratchet.py --check`, and cold independent 4-key `proof-narrative-lean-equiv` attestation.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21717` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21717`](https://github.com/litlfred/qou/pull/21717)** (`Closes #21716`, branch `claude/ub3r-ub4p-bundle-omitted-conjuncts-2026-12-30` @ `b52facc7c1b64161051579e2e8c8e8f65139f8f6` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21717` (`a3a25a050eb`, `f708c473cb7`, owner card `A1` `2026-12-30 ~11:28Z`): bundled omitted already-proved conjuncts across all 5 propositions (`prop:reeb-operations-per-planck`, `prop:mirror-self-pairing`, `prop:type-b-folding-half-twist`, `prop:discrete-energy-circulation`, `prop:full-twist-block-support`), recorded cold 4-key `proof-narrative-lean-equiv: pass` attestations, and archived retired `.qa.json` sidecars to `cat/cat-harness/fsh-guts @ 34cc30693cbe`.
