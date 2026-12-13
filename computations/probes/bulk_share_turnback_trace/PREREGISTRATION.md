# Bulk edge share as the Markov trace of the turnback (preregistration)

Date 2026-12-13. Thread "Derive deuteron unlike-share from spin-isospin", owner messages 15:34Z ("merge ... try derive", "or something like 1/[2]?").
Committed before any score is computed. Follows PR 14128 (issue 14126), PR 12776 (class `ClosedLinkShareIsFramedAndMirrorInvariant`, assumption A7), the integrality no-go `docs/audits/2026-12-07-edge-share-integrality-nogo.md` and the port-count result `docs/audits/2026-12-07-bulk-edge-share-derivation.md`.

## Derivation to be formalised (Lean, ring-level, no measured value)
Hecke generator σ with (σ − q)(σ + q⁻¹) = 0; turnback E := q − σ (so E² = [2]·E). Markov trace tr linear, tr(1) = 1, tr(σ) = z, convention D: z·(q²+1) = q³.
- D1: tr(E)·(q²+1) = q, i.e. tr(E) = q/(q²+1) = 1/[2].
- D2: tr(σ) + tr(E) = q.
- D3: tr(E) is bar-invariant (q ↦ q⁻¹), z_D is not.
- D4: with s := tr(E) and w := 1/[2], `ClosedLinkShareIsFramedAndMirrorInvariant s q q⁻¹ w` holds (a = b = 0). So A7 follows from the reading below.
- Reading (primary conjecture, class, no instance): a closed (bulk) edge carries the turnback E, an open edge the crossing σ. This is NOT derived here; it replaces the number 1/2 by an element choice.
- Not addressed: the port count (proved 4s ≤ 1 under K4 saturation). 1/[2] contradicts it exactly as 1/2 does; `BulkBondPortHalving` is still needed.

## Arms (2542 nuclides, rows_cache of binding_error_budget; shell, faces, tets, hinges, Coulomb as there)
- P: production R-b, uniform s = 1/2 (control; must reproduce 6.107 % mean / 4.554 % weighted).
- T: uniform s = tr(E) = 1/[2].
- L1: z_D on edges in at most one tetrahedron, 1/2 otherwise (control; must reproduce 2.906 / 2.139 %).
- TL1: z_D = tr(σ) on edges in at most one tetrahedron, tr(E) = 1/[2] otherwise (the σ/E pairing).

## Predictions (made before the run)
- T: mean 6.3–6.7 %, weighted 4.7–5.0 % (worse than P: production already under-binds and 1/[2] < 1/2 by 0.54 %).
- TL1: mean 2.85–3.15 %, weighted 2.10–2.45 %; heavy A >= 60 signed median moves down by 0.2–0.6 points from L1.
- ⁴He unchanged between L1 and TL1 (all its edges are in one tetrahedron).

## Pass / interpretation
No score promotes anything. A derivation counts only through D1–D4; the reading stays a conjecture. Scores are a comparison. If TL1 is within 0.2 points of L1 mean it is reported as "no accuracy cost"; otherwise the cost is reported. Nothing is wired without an owner card.
