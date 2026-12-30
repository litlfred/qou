---
# qou-mc2c
$schema: bean/1.0.0
title: "Mass-class per-component [2]_q^{-c} definition drift vs def:mass-identity on braid-trace-never-zero and vacuum-volume-scale-not-mass"
status: todo
type: bug
priority: high
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - mass-endomorphism
targets:
  - "prop:braid-trace-never-zero"
  - "prop:vacuum-volume-scale-not-mass"
  - "def:mass-identity"
created_at: 2026-12-30T00:46:00Z
updated_at: 2026-12-30T00:46:00Z
---

## Defect (surfaced during S2 Wave-2 cold `proof-narrative-lean-equiv` review, 2026-12-30)

1. **`[2]_q^{-c}` per-component normalisation drift between paper `def:mass-identity` and Lean `MassTraceMarkovClass.massClass`:**
   - Paper `def:mass-identity` (`folio/quantum-observable-universe/mass-endomorphism/mass-identity.md:44`) defines the mass class of an $n$-strand braid $\beta$ whose closure $\widehat{\beta}$ has $c = c(\widehat{\beta})$ link components as
     $$\mathfrak{m}([\beta]) = (1+q^2)^{n-c} q^{-(n-c)-2w(\beta)} \int_A \rho(\beta) = [2]_q^{n-c} q^{-2w(\beta)} \int_A \rho(\beta),$$
     dividing by $[2]_q^c$ so $c$ unlinked components evaluate to $1$.
   - Lean `jonesFn` (`folio/quantum-observable-universe/lean/BraidKnotOctonion/JonesNormalisation.lean:189-193`) and `MassTraceMarkovClass.massClass` (`folio/quantum-observable-universe/lean/QOU/Torsion/MassTraceMarkovClass.lean:422-430`) instead compute
     `massClass n b = [2]_q^n * q^{-2 * writhe b} * tr_M(b) = [2]_q^c * m([b])`,
     omitting the $[2]_q^{-c}$ factor (agreeing with `def:mass-identity` only on single-component knots $c = 1$; on the $n$-strand identity braid $1_n$ where $c = n$, `massClass n [] = [2]_q^n` whereas $\mathfrak{m}([1_n]) = 1$).

2. **Two downstream `proved here` blocks affected:**
   - `folio/quantum-observable-universe/mass-endomorphism/braid-trace-never-zero.{ts,md}` (`prop:braid-trace-never-zero`):
     * Part 1 of `.md` asserts $\mathfrak{m}([1_n]) = 1$ for every $n \ge 1$, whereas `MassTraceMarkovClass.massClass_eq_one` (`MassTraceMarkovClass.lean:436`) holds only at `n = 1` because `massClass` lacks $[2]_q^{-c}$.
     * `.ts` `lean.ref` (`QOU.Torsion.MassTraceMarkovClass.massClass_ne_zero`) covers only the $\mathfrak{m} \neq 0$ clause of Part 2 (note `qou-elww` under `qou-pcit` tracks bundling `braidTrace_ne_zero` + `massClass_eq_one` on unmerged commit `899b6db599f2`, but does not reconcile the $[2]_q^{-c}$ factor).
   - `folio/quantum-observable-universe/mass-theory/vacuum-volume-scale-not-mass.{ts,md}` (`prop:vacuum-volume-scale-not-mass`):
     * `.md` writes $\mathfrak{m}([\beta]) = [2]_q^{n-c} q^{-2w(\beta)} \operatorname{tr}_M(\rho_n(\beta))$ with $[2]_q^{n-c}$, while `QOU.Torsion.VacuumVolumeScaleNotMass.vacuum_volume_scale_not_mass` (`folio/quantum-observable-universe/lean/QOU/Torsion/VacuumVolumeScaleNotMass.lean:51-57`) applies `MT.massClass` (`[2]_q^n`).

## Done when
- [ ] `massClass` (or a component-normalised mass-class definition parameterized by closure cycle count `c = closureCycles n b`) and the prose/Lean statements of `prop:braid-trace-never-zero` and `prop:vacuum-volume-scale-not-mass` match `def:mass-identity` identically on `[2]_q^{n-c}` vs `[2]_q^n` (consulting owner per `skills/local/ask-owner-before-changing.md` if any prose formula changes).
- [ ] `braid-trace-never-zero.ts` points `lean.ref` to a single sorry-free bundled theorem covering all stated clauses of `prop:braid-trace-never-zero` for all $n \ge 1$.
- [ ] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on both blocks.
