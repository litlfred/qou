---
# qou-mrsc
$schema: bean/1.0.0
title: 'Derive or refute conj:majorana-condensate-scale (Majorana mass M_R of the full-twist condensate Δ² = σ₁²)'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
    - neutrino
    - seesaw
created_at: 2026-12-18T19:30:00Z
updated_at: 2026-12-19T14:20:00Z
parent: qou-8lxd
targets:
    - 'conj:majorana-condensate-scale'
---

Tracking bean for conj:majorana-condensate-scale (folio/quantum-observable-universe/appendix-standard-model/majorana-condensate-scale.ts), added on PR #15465 after owner card 2026-12-18 18:36Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMMbYNrmfBmhmaJjH5jACVkx, verbatim option "Hecke H2, keep Majorana"; consequence "Keep clause 1; identify the condensate as the full-twist pairing and state the M_R scale as a named premise."). Premise: the Majorana mass carried by the full-twist condensate is M_R = M_Z (q² − 1)^{−k} with an exponent k fixed by ring data. Lean class `QOU.StandardModel.MajoranaCondensateScale.MajoranaCondensateScalePremise` (zero instances). Proved around it: `full_twist_eigen_plus/minus`, `full_twist_pow_eigen_plus/minus` (Δ^{2m} acts by q^{±2m} on H₂), `twist_eigen_majorana_no_hierarchy` (the twist eigenvalue alone gives m_ν = q^{∓2} m_D, no seesaw hierarchy), `seesaw_scale_exponent_free` (every k solves the premise plus the cleared seesaw: no ring identity selects k). k = 14 is a fit (owner ruling 2026-12-15). Dossier /mnt/project-files/sm-conditionals-s2-2026-12-18/C-pmns.md §8; audit docs/audits/2026-12-18-sm-conditional-pmns.md §8.

## Done when

A structure beyond H₂ and the seesaw relation (e.g. the strand count of a ruled condensate word in B_n, whose full twist acts on S^λ by q^{2·content(λ)}, or the two-stage Weinberg threshold of ident:two-stage-weinberg-chiral-threshold-rg) fixes k before any comparison with oscillation data, proved with narrative and Lean (no sorry); or a sharp no-go for that structure; or the owner retires the premise to fsh-guts.

2026-12-19 step iii done, PR #15949 (issue #15948). The writhe factor q^{-2w} removes Δ² on the neutrino pair only: ν̄ = Δ⁻²ν, τ(g) = q⁴τ(g⁻¹), both masses 1 (consistent with Majorana). The general trace defect is (q²+1)(τ(Δ²x) − q⁴τ(x)) = (1 − q⁶)(x₁ + h x₂), zero only on the g⁻¹ line. Scope (a): k and M_R are still the named premise. Bean stays todo, because the conjecture is open.

2026-12-19 14:20Z, PR #15949, docs/audits/2026-12-19-majorana-scale-second-root.md. Owner card "Both, second root first". Three routes, all negative (scope a):
- second root of the σ=+1 vev equation (preregistered): M_R = 3.3 MeV, a light scale; k* = 7.004 is flagged as a coincidence;
- five strands of V⊕W / V⊗W: twist eigenvalues ≤ q^20 ≈ 8, but a hierarchy needs c ≈ 98;
- framing anomaly: the local part is the twist θ_λ = q^{c(λ)}; the global part needs a root of unity.
Lead not excluded: Dvali–Funcke 1602.03191 (gravitational θ-term). Still open.

## 2026-12-26

PR 19920: published neutrino rows read the paper's own mass scale (exponent 14), marked Selected (owner tap 13:11Z). The scale itself is still not derived. Audit: `docs/audits/2026-12-26-neutrino-inputs-derivation.md`.

2026-12-26, branch `claude/neutrino-scale-running-exponent-2026-12-26` (preregistered; audit `docs/audits/2026-12-26-neutrino-running-and-exponent.md`). Still open.
- Running included (one and two loop, the paper's own couplings): the k = 14 scale misses the larger splitting by 34 to 42 %, outside NuFIT 6.0 three sigma in all six variants. The 1.6 % agreement is tree level only.
- Lean `MajoranaExponentOrder.lean`: Δ² − 1 = h g, so the ruled condensate supplies exponent 1 and m insertions supply m. If q can be set to 1 with M_Z nonzero, the premise forces k = 0, so no trace, closure or twist power gives k > 0. A derivation needs structure singular at q = 1.
- Owner taps 14:17Z and 14:38Z: the running is in every published neutrino number, and the scale is marked excluded (PRs 19920 and 19986, merged). The exponent stays underived.

## 2027-01-01 claim
Claimed by the thread "Settle the bond share conjectures" (https://claude.ai/code/session_01VQDpPbuJHwREowuM1JUNfh), coordinator ask 18:00Z. Branch `claude/sm-annex-conjectures-2027-01-01`.

**2027-01-01 20:15Z.** Owner tap 19:55:52Z ("Yes, all twelve"). Done in PR #22606, open and ready. Close this bean when it merges.

**2027-01-01 21:56Z.** PR #22606 merged. Closed.
