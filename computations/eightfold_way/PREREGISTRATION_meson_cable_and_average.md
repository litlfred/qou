# Preregistration: cabling and relabelling-average readings of m_K²/m_π²

Date: 2026-12-11. Owner message 15:34Z: "strand cabling/averging? check corpus? on cups and caps?".
Corpus inputs: `ColourCableChart` (PR 13461: gluing along an n-strand cable multiplies the chart by
[n+1]/[2]ⁿ, i.e. [n+1] per interface after per-strand normalisation); the relabelling average
(bean qou-3q7t, weights q^{2ℓ}/[A]_{q²}!, used in PR 13472); the cup–cap bond e = q − σ (Dec 7).

## Readings, fixed before evaluation

* **C (cable chain).** A meson is a quark piece and an antiquark piece glued along one cable whose
  width is fixed by the meson's half-sum label: (h − 1) strands, interface factor [h]. So
  R(X) = R(q) · R(q̄_X) · [h_X] · κ, with κ the common per-strand normalisation. K and π share the
  quark piece; h_π = 3, h_K = 4. Question: does R(K)/R(π) = [3][4] follow, or only an iff on R(s̄)/R(d̄)?
* **A (relabelling average).** Each meson's mass is the relabelling average of the trace mass over
  labellings of its strands, with non-negative weights summing to 1 (the q-divided-power weights
  are such at q = 1). The clasp words live on three strands. Question: can the averaged ratio
  reach [3][4], whose value at q = 1 is 12?
* **Cups and caps.** On the two-row representation σ = q − e, so every reading above is already a
  cup–cap (Temperley–Lieb) evaluation; no separate rule is added.

Pass: [3][4] follows with no independent strange input. Only values at q = 1 and ring identities
are used. No measured value. Lean: `QOU/EightfoldWay/MesonCableAverageReadings.lean`.
