---
# qou-q4yr
$schema: bean/1.0.0
title: 'GAP: discharge the three topology hypotheses of EssentialSeparatingLinkCount'
status: todo
type: task
priority: normal
created_at: 2026-11-29T18:00:55Z
updated_at: 2026-11-29T18:00:55Z
parent: qou-5tog
---

Follow-up from PR #10129 (merged 2026-11-29 by the owner). Owner ruling 2026-11-28 ("dont cite w/o proof. build out lean"): the topology behind the two-component generation filter is carried as explicit unproved hypotheses, not citations.

File: folio/quantum-observable-universe/lean/QOU/BringsSurface/EssentialSeparatingLinkCount.lean, section 5. Three hypothesis classes over the abstract `LinkData` structure, none with an instance:

1. `SubsurfaceClassification` (curves on surfaces): a two-component link's minimal Seifert surface embeds in Σ_g with weakly / strictly essential boundary iff `WeakAdmissible` / `StrictAdmissible g (genus)`. Includes the disk / annulus facts and the connected-or-split complement of Σ_{h,2}.
2. `StallingsHomogeneous`: a homogeneous two-component 3-braid closure has minimal genus `braidSeifertGenus 3 w`.
3. `AlternatingAlexanderGenus`: the ladder closures e, μ, τ are alternating with Δ_e = 1, Δ_μ = 1 + t₁t₂, Δ_τ = (t₁−1)(t₂−1), and the genus in orientation ε = ±1 is span Δ(t, t^ε)/2.

Conditional theorems that consume them: `ladder_strict_embeds`, `ladder_weak_embeds`, `ladder_strict_both_orientations`.

Proofs are being built on draft PR #10156 (topology-infrastructure thread, branch claude/topology-infra-2026-11-28). Already proved there: the Hopf band annulus (`QOU.MathlibExt.PL.closure_cobound`).

Done when: each class has an instance proved from #10156's PL results (or the class is replaced by the theorem), so the three conditional theorems become unconditional; lean-direct exit 0; #print axioms standard only. Stays open while any of the three is unproved (AGENTS.md 13a).

Generation-count result, unchanged by this: strict 2, weak unbounded, not 3.
