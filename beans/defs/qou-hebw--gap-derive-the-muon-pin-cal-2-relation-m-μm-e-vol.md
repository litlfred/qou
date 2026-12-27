---
# qou-hebw
$schema: bean/1.0.0
title: 'GAP: derive the muon pin — CAL-2 relation m_μ/m_e = Vol(4₁)/ℏ_q² is a calibration, not a derivation'
status: todo
type: task
created_at: 2026-11-28T01:59:16Z
updated_at: 2026-11-28T17:23:42Z
parent: qou-10v9
targets:
    - 'def:mass-identity'
---

Owner 2026-11-28 (cmsg …RqPTJH, …TBxqUe): 'swap everything back to the proton pin unless we can prove that relation'; 'Keep the muon pin as open bean to derive.' Card ruling 01:54Z: keep the relation, labelled a calibration.

Facts: current words e=Hopf σ₀σ₁σ₀, μ=T(2,4) σ₀⁴σ₁⁻¹, 4₁ neutral. Ring ratio from def:mass-identity = (q⁸+q⁴−q²+1)/(q⁶(q⁴+1)), =1 at q=1, ≈0.762 at q₀ (measured 207, comparison only). #9940 growth bound q³/negative crossing. #9945 U(ℏ^k m)=U(m)−k/(q−1). #9952 exponent = order×level. Open: level-n mode k and the inverse weight ℏ^(−2n). Research thread: 'Derive the muon mass relation'. Proton-pin migration: branch claude/proton-pin-migration-2026-11-28; switch QOU_Q0_ANCHOR=muon restores muon for all producers.
