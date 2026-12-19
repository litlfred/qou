# Bond-word readings: where "share = trace" is used, what is consistent, what is proved (2026-12-18)

Bean qou-h1e0 (W6). Asked by the owner 2026-12-18 14:27Z: "where do we use share = trace of bond word? … deep
analysis of impact of all these options? what is consistent? what can we prove from them?"
Lean: `QOU/Nuclear/BondWordReadingsTrace.lean` (this PR, sorry-free) and `QOU/Nuclear/RuledBondShareTrace.lean`
(PR 15449). No measured value enters any statement. Error scores are quoted for orientation only; no reading is
chosen by its error.

## Literature first

Jones (1983, 1987): the Ocneanu/Markov trace on the Hecke algebra with `tr g = z`; at the Jones value it factors
through Temperley–Lieb, where `E_i E_{i±1} E_i = E_i` and `tr E = 1/δ`, `δ = [2]`. Kauffman (1987): loop value
`δ`. Corpus: `BondShareTreeVsCycle`, `BondShareCycleLength` (bean qou-iqgk), `TurnbackTraceShare` (2026-12-13),
`BulkEdgeShare` (port conservation, 2026-12-07), `BondFundamentalPortConjecture` (W6), integrality no-go
(`computations/probes/edge_share_integrality_nogo/`), qou-brng cup–cap cycle term (#13472, #14137).

## 1. Where "share = trace of the bond word" is used

| Place | Reading | Letter |
|---|---|---|
| `BondShareTreeVsCycle` (qou-iqgk) | **R2**: share = factor the bond letter puts on the trace of the network ("the one reading the corpus defines") | crossing `g` |
| `BondShareCycleLength` | R2 for a cycle of any length | `g` |
| `TurnbackTraceShare` + Conditional row `binding_turnback_bulk_share` (TL1) | **R1**: share = trace of the edge's own word | `σ` on open edges, `E` on bulk edges (class `ClosedEdgeCarriesTurnback`, no instance) |
| qou-brng #13472 / #14137, `cupcap_cycle_term/tl_exact.py` | log of the whole-network trace (R2 summed) | `E` (ruled) |
| M1 closing-cell factor | R2 | `z_D` for a crossing, `1/[2]` for a cap |
| PR 15449 `RuledBondShareTrace` | R1 under the ruling | `E` everywhere |

Production (R-b, `strong_contact_budget_mev`) does **not** use a trace: its share ½ is the named choice W6 /
`BondShareIsContactCount`. Call that **R0**. Port counting (`BulkEdgeShare`) is **R3**.

## 2. Exact three-strand factors at `(q²+1) z = q³`

All proved in `BondWordReadingsTrace.lean` (values at q₀ in brackets).

* Tree bond: `g` gives `z_D` [0.613]; `E` gives `1/[2]` [0.497].
* Triangle of cup–caps: `(q²+1)·tr(E₀E₁E₀) = q`, the trace of one `E`. The closing `E` has factor **`[2]`** [2.011]
  (`close_factor_E`). Triangle of crossings: closing factor `(q⁴+1)/q³` [1.841] (from qou-iqgk).
* Mixed triangles: `(q²+1)²·tr(g₀g₁E₀) = −q³` and `(q²+1)²·tr(E₀E₁g₀) = −q`; both **negative** for `q > 0`
  (`tr_ggE_neg`, `tr_EEg_neg`).
* Normalised bond `P₀ = E/[2]`: trace `1/[2]²` [0.247], classically **¼** (`idempotent_share`).
* At `q = 1`: `1/[2] = ½`. Production's ½ is the classical limit of the ruled R1 share.

## 3. Consistency of each combination

| Letter \ reading | R1 (own trace) | R2 (factor in network) |
|---|---|---|
| **E everywhere** (ruling as is) | uniform `1/[2]`; mirror-invariant (A7 ✓); `q→1` gives production's ½. **Clashes with port conservation** (`BulkEdgeShare`: `4s ≤ 1` under P1) unless `BulkBondPortHalving`, same as ½. | positive; tree `1/[2]`, closing `[2]`, so a cycle anti-binds in a log readout (matches #13472's wrong-sign cycle term). Under the P1 strand routing no strand cycle forms and R2 reduces to R1. |
| **P₀ = E/[2] everywhere** (ruling, normalised) | uniform `1/[2]²` → ¼: **consistent with port conservation** (saturated bulk share). Mirror-invariant. | positive (scalar multiple of the E column). |
| **σ open / E closed** (relaxed ruling, TL1) | consistent; open-edge weight `z_D` not bar-invariant (A7 is for closed links only, so allowed). Needs a core-definition change. | **inconsistent**: any face whose edges mix letters has negative trace, so no positive weight. |
| **σ everywhere** (pre-ruling) | `z_D` uniform; contradicts the ruling. | tree `z_D`, closing `(q⁴+1)/q³` (qou-iqgk). |

R0 (½ as a number): not a trace value at `q₀` (integrality no-go); excluded by port conservation unless
`BulkBondPortHalving`. It is the `q = 1` shadow of "E everywhere + R1".

## 4. What follows

1. Keeping the ruling, the two consistent options are **E + R1** (½-like, needs a port-halving premise) and
   **P₀ + R1** (¼-like, port-consistent). They differ by the normalisation `e = [2]P₀` already in the ruling, so the
   open item shrinks to one bit: does a bond's share see `e` or the idempotent `P₀`?
2. The relaxed ruling only survives with R1. With R2 (the corpus's defined reading) it gives negative weights on
   mixed faces.
3. R2 with E makes cycles anti-bind, which is the qou-brng finding. It is not a source of the missing binding.

Not done: cycles longer than three for `E` (the qou-iqgk length formula is for `g`); a derivation choosing `e`
vs `P₀`.
