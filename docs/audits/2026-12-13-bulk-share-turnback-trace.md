# The bulk edge share as the trace of the turnback: tr(q − σ) = 1/[2] (2026-12-13)

Owner, 2026-12-13 15:34Z: "try derive", "or something like 1/[2]?"; 15:42Z "attack options?", "try.... and 1/4 => photon conjugates?". Preregistration `computations/probes/bulk_share_turnback_trace/PREREGISTRATION.md` (main part committed before the run; addendum before the backups). Lean `folio/quantum-observable-universe/lean/QOU/Nuclear/TurnbackTraceShare.lean` (lean-direct `-DautoImplicit=false` exit 0, no `sorry`, axioms propext / Quot.sound, plus Classical.choice on the two ordered-ring theorems). Probe `probe.py`, output `probe.out.txt`, witness `bulk-share-turnback-trace.witness.json`. Scope (a) for everything numeric; nothing wired.

## Literature and corpus first
- Jones, Ann. Math. 126 (1987): the Ocneanu/Markov trace on the Hecke tower is fixed by tr(σ) = z. With z = z_D = q³/(q²+1) (convention D) the Temperley–Lieb quotient is the one the trace factors through.
- Kauffman–Lins, *Temperley–Lieb recoupling theory* (1994): the cup-cap (turnback) E satisfies E² = d·E with d = [2] the loop value; e = E/d is the Jones idempotent, and the Markov trace gives tr(e) = 1/d².
- Corpus: PR 12776 (`ClosedLinkMirrorShare.lean`, assumption A7: the closed share is a framed mirror-invariant share, so equals w = 1/[2]); the integrality no-go (PR on 2026-12-07: ½ is no trace value; 1/[2] and τ(e) are); the port count (`BulkEdgeShare.lean`: 4s ≤ 1 under K₄ saturation, ½ needs `BulkBondPortHalving`); PR 12539 Gibbs level average (0.494 in the bulk, classical limit 3/8, 1/[2] was its decoy D1); PR 12494 (z_D/τ(e) = q²); PR 12425 (one-cell rule z_D, jump underived); PR 12333 (Markov property, open 2-handle factor); A7's audit notes an instance "from the turnback trace" left on an unnamed branch with no PR, now proved here.

## Results (Lean, exact, generic commutative ring unless stated)
| theorem | statement |
|---|---|
| `turnback_sq` | E = q − σ, σ² = (q−u)σ + 1, qu = 1 ⇒ E² = (q+u)·E |
| `trace_turnback`, `trace_open_add_closed` | tr E = q − tr σ; tr σ + tr E = q |
| `trace_turnback_mul` | convention D ⇒ tr E·(q²+1) = q, i.e. tr E = 1/[2] |
| `idempotent_trace_mul` | tr(E/[2])·(q²+1)² = q², i.e. 1/[2]² (→ ¼ at q = 1) |
| `turnback_value_bar_invariant` | 1/[2] is fixed by q ↔ q⁻¹ |
| `zD_not_bar_invariant` | z_D is not (ordered ring, 0 < q ≠ 1) |
| `closedLinkMirror_of_turnback` | under the class `ClosedEdgeCarriesTurnback` (no instance), the closed share is an instance of A7 |

So the open share and the closed share are the traces of the two basis elements of the 2-strand Temperley–Lieb algebra: tr σ = z_D (open, one cell) and tr E = 1/[2] (closed, bulk). They sum to q, both are ½ at q = 1, and only the closed one is mirror-invariant, which is what A7 asks of a closed link. **What is not derived:** that a bulk edge carries E and an open edge carries σ (class `ClosedEdgeCarriesTurnback`, a primary conjecture). This replaces the number ½ by a choice of element; it is a Reading.

## Scores (comparison only; 2542 nuclides; same rows cache as PR 12425)
| arm | bulk share at q₀ | mean % | weighted % | heavy A ≥ 60 mean % |
|---|---|---:|---:|---:|
| P, production R-b | ½ | 6.107 | 4.554 | 4.869 |
| T, uniform tr E | 0.49729 | 6.387 | 4.846 | 5.165 |
| L1 control (z_D on ≤ 1 cell, ½ else) | ½ | 2.906 | 2.139 | 1.921 |
| **TL1 (z_D = tr σ on ≤ 1 cell, tr E else)** | 0.49729 | **2.888** | **2.071** | 1.889 |

Both controls reproduce. TL1 is exactly PR 12539's decoy row D1 (2.888 / 2.071 / 1.889), as the addendum predicted. Predictions: T mean and weighted inside their windows (hit); TL1 mean inside (hit); TL1 weighted predicted 2.10–2.45, got 2.071 (miss, better); heavy signed median moved −0.19 points, predicted −0.2 to −0.6 (miss by 0.01). TL1 costs nothing against L1 and is slightly better.

## The decoy problem of PR 12539
At q₀ the scores cannot tell tr E (0.4973) from the Gibbs level average (0.4940); Gibbs is 0.07 points better weighted. The discriminator is structural, not numeric: the Gibbs average has classical limit 3/8 (`bulk_at_half`, PR 12539), while tr E → ½, the value the production rule and the one-cell rule both take at q = 1. tr E is also a single trace of a named element; the Gibbs value needs a classical count of levels. This does not prove tr E; it says which of the two is a q-deformation of ½.

## Backups (owner "attack options?")
- **B3, Jones–Wenzl, and the port-count ¼.** tr(E/[2]) = 1/[2]², which is ¼ at q = 1: the port count's ¼ is the trace of the normalised idempotent e, and the bulk ½ is tr E = [2]·tr e. The two differ by exactly the loop value [2] (= 2 classically), the closed-loop factor a closed link picks up and an open one does not. This is the sharpest reconciliation found: port conservation counts e (one strand pair), the closed bulk link adds its loop. Not derived: that the loop factor does not consume ports.
- **B1, ¼ as one of four photon wirings.** The ¼ of the port count is the degree ratio 3/12 (K₄ degree over FCC degree), proved with any uniform per-bond multiplicity cancelling (`bulk_share_le_quarter_of_multiplicity`). That the photon wiring class (σ₀σ₁⁻¹ and its flip, mirror, reverse; PR 14123, open) also has four members is, on present evidence, a coincidence of 4 = 12/3 with |Z/2 × Z/2|. The wiring language can restate `BulkBondPortHalving` (a K₄ bond uses all four wirings, a bulk bond one conjugate pair, giving 2·p_bulk = p_K₄ and s = ½), but nothing derives why a bulk bond uses only a pair. Flagged as numerology risk.
- **B2, Gibbs / KMS.** Classical limit 3/8, not ½ (above). Kept as a scored Reading in PR 12539; not a q-version of ½.
- **Two strands per bulk bond.** Excluded as a uniform doubling by `bulk_share_le_quarter_of_multiplicity`; survives only as the degree-dependent halving above, or as the loop factor of B3.

## Verdict
The bulk value 1/[2] = tr(q − σ) is now a proved trace identity under convention D, with the open/closed pairing tr σ / tr E, and it instantiates A7. The element choice (closed edge ↔ turnback) and the ports-versus-loop question remain open, so the bulk share stays a Reading. On the owner's card (option A) TL1 is wired as the Conditional row `binding_turnback_bulk_share`, never Derived. Bean: qou-rnv9 (gap).

## Option C: photon wiring count (preregistered as addendum C before computing)
- **W1 (Lean, `QOU/Nuclear/PhotonWiringShareQuantisation.lean`, lean-direct exit 0, no sorry).** If a share is k/4 (k wirings out of four) and equals the occupancy 3/d of a site of degree d > 3, then 3·4 = k·d, so d divides 12 (`dvd_twelve_of_wiring_share`, no axioms). Above degree 3 the compatible degrees are exactly 4, 6 and 12 (`wiring_compatible_degrees`).
- **W2 (count, `wiring_degree_count.py`, witness `wiring-degree-count.witness.json`).** Site degrees in the evaluator complexes for A = 2..208 run 1 to 12. Degrees 5, 7, 8, 9, 10, 11 occur in every complex from A = 13 up (196 of 196), and the first one appears at A = 6. Share of bond-ends at a W-incompatible degree:

| A band | bond-ends | incompatible | % |
|---|---:|---:|---:|
| 2–4 | 20 | 0 | 0.0 |
| 5–12 | 314 | 147 | 46.8 |
| 13–40 | 5092 | 3525 | 69.2 |
| 41–100 | 34632 | 18262 | 52.7 |
| 101–208 | 151152 | 68750 | 45.5 |

Prediction held. Verdict, as fixed in the addendum: hypothesis W ("share = wirings/4") contradicts the proved occupancy on roughly half of all bond-ends, so it is not an occupancy rule. The ¼ at degree 12 is the degree ratio 3/12, and its match with one wiring out of four is a coincidence (scope a: W alone fails; the wiring class itself is untouched).

## Option B: the loop factor [2] without ports
Attempted, and it closes no gap. The algebra is already proved: tr E = [2]·tr(E/[2]) (`idempotent_trace_mul` with `trace_turnback_mul`). What is missing is a reason that a closed bulk edge carries the unnormalised turnback E rather than its idempotent E/[2] (or a port-weighted multiple). In Temperley–Lieb the two differ only by normalisation, and nothing in the corpus, the port count or the Markov trace picks one; the port count picks E/[2] by construction. So "the loop factor uses no ports" is the same statement as the class `ClosedEdgeCarriesTurnback`, not a separate derivation of it. Scope (a), negative: the question is restated, not answered. It stays in bean qou-rnv9.
