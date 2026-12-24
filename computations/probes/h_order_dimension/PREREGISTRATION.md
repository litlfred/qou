# Is mass dimension a function of h-order? (preregistered 2026-12-13, before `h_order_dimension.py` ran)

Coordinator request: derive the power-counting cut from h-order. Data so far (PR 14068, PR 14082): the connected
part of a product of vertex words has h-order equal to the number of vertex words (each departs at h¹);
dimension-6 Warsaw classes come out at h² (ψ⁴, H⁶) and h³ (X³, X²H², ψ²H³, ψ²XH, H⁴D², ψ²H²D) under the
Readings of those PRs.

Test: compute, with the SAME vertex words and the same connected-order definition (H_n over Z[h], T² = 1 + hT,
connected part = product of departures D(g) = g − T_{π(g)}), the connected h-order of dimension-4 terms:
- ψ̄Dψ: one D = J₂ − 1 (PR 14082)  — expected order 1
- |D H|²: D·D (two covariant-derivative words) — expected order 2
- quartic gauge W W W W (dim 4) as two cubic vertex words V·V on overlapping strands (Reading, §7 of the vertex-graph audit) — expected order 2
- f f γ: one V — order 1

Hypotheses and verdicts fixed now:
- H1 (linear): dim = 4 + c·(order − 1) for one constant c. Falsified if two dimension-6 classes have different orders (already the case: ψ⁴ at 2, X³ at 3), or a dimension-4 term has order > 1.
- H2 (monotone cut): there is K with every dimension-4 term at order ≤ K and every dimension-6 term at order > K. Falsified if max order over dimension 4 ≥ min order over dimension 6 (= 2).
Prediction: both fail, because h-order counts vertices (coupling order), and in QFT coupling order and mass dimension are independent (the Fermi operator, dimension 6, and the W W W W contact, dimension 4, are both second order in the gauge coupling).
Positive alternative tested in Lean regardless: an h-order cut K bounds the number of vertex words, hence the strand count, exactly as PowerCountingCut does.
Exact arithmetic; no measured value.
