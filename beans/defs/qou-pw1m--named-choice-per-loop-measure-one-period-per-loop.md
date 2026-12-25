---
# qou-pw1m
$schema: bean/1.0.0
title: 'N-table candidate: per-loop measure = one period per loop (Betti route) covers α_EM and meson loops'
status: todo
type: task
priority: normal
tags:
    - named-choices
    - alpha-em
    - meson
created_at: 2026-12-25T16:30:00Z
updated_at: 2026-12-25T16:30:00Z
parent: qou-nt00
---

For the N-table swarm. No row is changed by this bean; changing the register needs Carl's own card.

**Finding (thread "Explain the meson genus and α/π scale", PR 19355, Lean `QOU.EightfoldWay.PeriodWeightGrading`).** With π a free Laurent variable T (period weight = T-degree), trace values have weight 0 (`isPWeight_C`, `realise_rescale_C`). An L-loop amplitude C(t)·m^L has weight L·w, where w is the weight of the per-loop measure (`amplitude_weight`). So the π^(−L) per loop is **not forced by the trace**. It is decided by one definition: the Betti-route measure μ₁ = 1/(p·b₁) (`PerLoopMeasureBettiRoute.bettiMeasure`, Carl's adopted route, Dec 4). `realise_bettiLoop_eq_bettiMeasure` shows that the Laurent loop of weight −1 is exactly that measure.

**One choice, two places.**
- α_EM one loop: the Form B Habiro norm [2]_q/(8p) = [2]_q·μ₁(Bring); compare F7's "8πH = [2]_q". The α_EM two-loop audit (PR 19332, 2026-12-25) reduces its premise D to the same per-loop share Φ.
- Meson EM loop: the torus restriction [2]_q·μ₁(T²) = [2]_q/(2p) (PR 19322, `MesonSwapAndScaleUniformity`).

**Suggested register entry (for Carl's card, not applied):** "Per-loop measure: each loop is normalised by one period, averaged over b₁ cycles". It is currently implicit (a premise of `GermPeriodShare` / the Betti route) rather than a counted N row. Making it explicit would count +1 named choice and retire the separate implicit premises in F7 and in the meson EM row.

Related: card cmsg_01CLiYvjTLE97k3bqmy2GDQMNQFfd4uQ55XMvm4wintZpS (meson q-reading wiring) is still open.
