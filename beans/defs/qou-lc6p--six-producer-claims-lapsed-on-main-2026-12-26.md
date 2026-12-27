---
# qou-lc6p
$schema: bean/1.0.0
title: 'Six producer claims no longer hold on main (sweep 2026-12-26): find the cause, then fix or restate'
status: completed
type: bug
priority: normal
tags:
    - witness
    - compute-accuracy
created_at: 2026-12-26T13:05:00Z
updated_at: 2026-12-26T14:40:00Z
parent: qou-5vkl
related:
    - qou-dr25
---

Found by the producer self-check sweep (thread "Diagonalise the ΔN=2 deformed oscillator", PR #19897). The sweep reran the 408 producers that read any witness changed on main since 2026-12-24 12:00Z. In each of the six below, an assertion or claim fails against today's inputs while the committed witness still says passed. None has been regenerated.

| producer | what fails |
|---|---|
| computations/probes/color_tube_extensive_channel_binding_mass_probe.py | 3 claims (isobaric Q_β preserved; heavy binding deficit < 2 %; rest-mass error < 0.02 %); production baseline now B ≈ 16 % on its measure |
| computations/probes/radial_star_qalpha_and_prolate_wkb_probe.py | radial_star_qalpha_1051_reduces_step_error_and_lifts_exothermic_count |
| computations/standard_model/f18_smeft_d6_warsaw_stu_attack_probe.py | KeyError: M_W_2L_acfw_at_qou_GeV was removed by the F22 strangler (dc36ea373d); the Plancherel M_W is a different quantity |
| computations/deltalambda/a3_units_consistency_probe.py | gap_A = 5.47 against the asserted window (3, 4) |
| computations/qbeta/qbeta_cds1_ladder_on_live_bases_probe.py | asserts the 8G·m_e arm equals the scored Q_β; since 2026-12-03 the scored arm is the ruled electron unit |
| computations/qbeta/qbeta_delta_element_fork_pricing_probe.py | mixed ratio 92.116476 against the hard-coded 92.1058337 |

Done when each is fixed (if a recent merge is in error) or its claim is restated on an owner card, with before and after text.

## 2026-12-26 13:35Z: causes found

- Fixed in PR #19897 (readers left behind by a correct change; no claim moves):
  - f18: missed by the F22 strangler; now reads the Plancherel M_W.
  - qbeta_cds1: reads the 8G·m_e arm by name.
  - fork pricing: reads the baseline ratio moved by #17730.
- Restatement drafted, waiting on the owner's card:
  - colour tube and radial star: site-sum Coulomb of #12890, owner card 2026-12-07.
  - a3 units: c₃ at convention D, owner card 2026-12-19.
- Exact before and after text: /mnt/project-files/producer-sweep-2026-12-26/lapsed-claims.md

## 2026-12-26 14:40Z

Owner tapped "Restate all three as drafted" (14:17:34Z). The restatement is PR #19972; the fixes are PR #19897. Close this bean when both merge.
- 2026-12-27: #19897 and #19972 merged; closing.
