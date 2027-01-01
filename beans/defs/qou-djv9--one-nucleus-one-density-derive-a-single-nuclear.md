---
# qou-djv9
$schema: bean/1.0.0
title: 'One nucleus, one density: derive a single nuclear length'
status: todo
type: task
priority: high
tags:
    - structural-gap-audit-2026-12-07
parent: qou-mfx1
created_at: 2026-12-07T21:10:00Z
updated_at: 2027-01-01T18:15:00Z
targets:
    - 'conj:one-nuclear-density'
---

Gaps 3, 6 (structural). One B_pred row uses three densities (Coulomb c=q₀², shell c=1, ladder c_fcc: 0.045/0.085/0.148 fm⁻³); c_fcc² carries π from packing, so no trace identity yields it. m_π/m_e is an independent datum. /mnt/project-files/units-analysis-2026-12-07/report.md F1–F3. Related qou-mbfv, conj:one-nuclear-density.

Done when one density is derived and shared by Coulomb, shell and ladder, and either m_π is derived from (m_e, q₀) or declared a named length.

Source: structural gap audit 2026-12-07 (thread "Audit QOU for remaining structural gaps"; doc https://claude.ai/artifact/P1Ajfn69jUYY4i5jsLomqk), read on main afc93dfbd. Owner 2026-12-07 21:02Z: "Make sure there's an agent dispatch to try to address these gaps and that they are in a milestone, one of the existing ones".

## 2026-12-14 — reconciled (milestone drain batch E, session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Progress not recorded here before: PR #13222 merged 2026-12-11 (Lean QOU/Nuclear/OneDensityOneLength.lean; probe; audit docs/audits/2026-12-07-one-density-one-length.md). m_π is a named length (N47). Owner card 2026-12-07 02:12Z kept production on three coefficients with a one-density Conditional column. Open: one density derived and shared in production. Stays todo.

## 2026-12-19 — claimed (thread "Derive the unbonded-contact binding weight", session https://claude.ai/code/session_0151ZZJxyNLrCSArV8tPUxWQ)
Attempt: is the mean-separation Reading (`SpacingIsPairDensityMean`, d = 3a) forced by any principle that does not already name the mean? Preregistered candidate principles first (`computations/probes/spacing_principles/`), then exact probe and Lean exclusions. Production unchanged.

## 2026-12-19 — result (PR #15928, audit docs/audits/2026-12-19-spacing-principles.md)
Seven preregistered principles for the site spacing from the one density. Only the control (mean separation, `SpacingIsPairDensityMean`) gives d = 3a. Cell-volume / Wigner–Seitz rules reduce to den·d³ = num·√2·π·a³ and are excluded by `QOU.Nuclear.SpacingVolumeRulesExcluded.ne_three_of_volume_rule` (commutative ring, Legendre π² ∉ ℚ as cited hypothesis); touching balls give 4a; site-sum energy has no stationary point. Scope (a) list / (b) shape. The spacing stays a Reading; one density not derived. Stays in-progress → todo for the next attempt (a moment-type principle is the only shape left).

2026-12-19: π² proved irrational in Lean (QOU.Transcendental.PiSqIrrational.irrational_pi_sq, PR 15928 head 110aa6da6). The volume-rule exclusion of P1/P2/P4/P5 is now unconditional at ℝ (ne_three_of_volume_rule_real). Still open: no principle derives d = 3a; it stays a Reading. Status stays todo.

2026-12-19 round 2 (owner "Also d=3a", PR 15928 head 7e1ac7e36): harmonic rest length gives 3a but is the same equation (second Reading); self-consistency f(d)=d has no solution (mean separation always exceeds site distance; d=⟨r⟩₂ is two nucleons about ONE point); entropy-volume cell gives 8.94a. d = 3a still underived. Status todo.

2026-12-19 round 2 (owner "Also d=3a", PR 15928 head 7e1ac7e36): harmonic rest length gives 3a but is the same equation (second Reading); self-consistency f(d)=d has no solution (mean separation always exceeds site distance; d=⟨r⟩₂ is two nucleons about ONE point); entropy-volume cell gives 8.94a. d = 3a still underived. Status todo.

2026-12-19 round 3 (owner "Do all followup", PR 15928 ca4b14324): Lean SpacingRatioFree proves the one-density premises do not fix d/a (mean Reading 3a, mode Reading 2a, no d satisfies both). d = 3a is a chosen functional. Open only for a new premise that selects the functional. Status todo.

2026-12-24 (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3): litlfred rejected the mean-separation reading ("No mean. Not derived.", 07:25Z). Tried strand weights: with (q+1/q)a = lambda and nucleon diameter = sum of three weighted strand lengths, the p-n spacing is 3/2 lambda for every q, but like pairs differ and radii of isotope chains move away from the measured ones; the diameter premise is not from the axioms and is dropped. d stays the assumption N47. litlfred then asked for derivation from first principles (07:39Z): do not test further candidates against data. Files: project files one-radius-2026-12-24/RESULTS-switch-and-strand.md and assumptions-2026-12-24/assumptions.md. The switch to derived terms is on hold, with no PR.

2026-12-24 08:20Z (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3): PR #18818 (issue #18813) proves that one lattice operator does not fix the spacing: every whole number of steps k is allowed and the attraction has no rest length (QOU/Nuclear/SpacingFromOneOperator.lean). N47 stays an assumption. Missing statement: how many steps apart two nucleons must be; needs the two-body operator.

2026-12-24 08:35Z correction (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3): N47 counts as given (named choice). PR #18818 is about the scalar lattice Helmholtz operator only, not the twisted Dirac operator nor the bond e = q - sigma. The earlier line "missing statement: how many steps apart" is withdrawn.

2026-12-26 16:10Z (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3): PR #18818 merged (4781437bbb); issue #18813 closed. N47 remains the choice that gives the spacing.

2026-12-26 23:50Z (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3): PR #20274 (issue #20265) ready: an energy of the total isospin gives helium-4 exactly twice the two-nucleon binding at isospin 0; two bonds sharing a strand cannot both be full. Missing: which pairs count, over/under rule, state of the nucleus, ordinary spin.

## 2026-12-27 — item 4 (ordinary spin) answered in form (PR https://github.com/litlfred/qou/pull/20574)
With spin and isospin channels, B(⁴He)/B(²H) = 3 + 3V₀₁/V₁₀ (Lean QOU/Nuclear/SpinIsospinPairRatio.lean, no sorry); isospin alone gives 2. The channel-split weights give V₀₁/V₁₀ = 0.736, so the ratio is 5.21 against AME 12.72. Pair counting would need V₀₁/V₁₀ = 3.24, the wrong order. Since every pair touches up to A = 4, item 1 cannot help there; the gap points to item 3 (a kinetic or state term). Scope (a). Audit docs/audits/2026-12-27-spin-isospin-pair-ratio.md (a derivation, not blind). Session https://claude.ai/code/session_0151ZZJxyNLrCSArV8tPUxWQ


## 2026-12-27 — item 3 (state of the nucleus) answered negatively within pair counting
Preregistered, exact arithmetic: at A = 4 with S = T = 0 the states split [1111] + [22] + [4], with channel counts (3,3), (3/2,3/2), (0,0). The forced state is the maximum, ratio 5.21 vs AME 12.72. Lean QOU/Nuclear/NuclearStatePairBound.lean. Audit docs/audits/2026-12-27-nuclear-state-pair-bound.md. With items 1 and 4 closed in form at A ≤ 4, the open lever is a non-pair term (kinetic, range, three-body). Bean stays open. Session https://claude.ai/code/session_0151ZZJxyNLrCSArV8tPUxWQ

## 2026-12-27 — where production gets the factor (pointer, no new claim)
Read from computations/binding_block_multiplicative.py on main (run 2026-12-27; numbers are in its dimensionless units, times U_N21 = 4.5004 MeV). Pair part T2: D 0.5895, ⁴He 2.7138, ratio 4.60. ⁴He also has a cell part T_cell = 3.7556 (faces, tetrahedra), so the strong total is 6.4694, a ratio of 10.97 to the deuteron. So production already supplies the missing factor through non-pair cell terms, consistent with items 1, 3 and 4 above. Deriving those cell weights is tracked by qou-6ldx (conj:three-strand-port-cap) and docs/audits/2026-12-13-g4-production-binding-identification-vs-choice.md; not duplicated here.

2027-01-01 18:15Z: claimed by thread "Settle the Coulomb lattice conjectures" to sort conj:one-nuclear-density under the one-rule ruling of 2027-01-01.

## 2027-01-01 result (branch claude/nuclear-density-radius-laws-2027-01-01, on top of PR 22529; not merged, waits for the owner's card)
conj:one-nuclear-density is a choice: now def:one-nuclear-density, with rem:one-nuclear-density-reading.
- New prop:yukawa-profile-second-moment: the unit Yukawa profile of range a has second moment 6a^2, so at a = half the pion length c(A)^2 = c_fcc^2 + (5/2) A^(-2/3), which is 1.374^2 at A = 3. Law H takes q0^2 = 1.232 there, so the two pages cannot use the same profile.
- Open tension found: thm:half-twist-dihedral-framing-and-pion-sphere-ladder and conj:tfcg-half-twist-k2-pion-sphere-unification cite this density but use the radius coefficient 1, not c_fcc.
This bean stays open: no single length is derived.

2027-01-01 18:37Z: the owner tapped "Open it, all 4 rows Selected". PR https://github.com/litlfred/qou/pull/22550 is open and ready; it goes in after PR 22529.
