# The cup–cap cycle term, exactly

**Date:** 2026-12-11 · **Bean:** qou-brng (positive many-body binding term) · **Scope:** (a) exact derivation plus Lean ring identities; nothing wired · Owner card 2026-12-11 14:23Z, option "Derive cup-cap cycle term" · **Probe:** `computations/probes/cupcap_cycle_term/` (`cycle_term.py`, exact Temperley–Lieb in `tl_exact.py`, output `cycle_term.out.txt` / `.json`) · **Lean:** `QOU/Nuclear/CupCapCycleTerm.lean`.

The bond word is the Temperley–Lieb cup–cap `e = q − σ` (owner ruling 2026-12-07). The Dec 7 probe `computations/probes/bond_word_cupcap/` found that chains read exactly `ln[2]_q` per bond and that the all-pairs routes do not. This audit derives the difference exactly, in `Q(q)`, with no fitted number. The proton pin `q₀` enters only at the last line, to compare with that probe.

## Setting
On the two-row (Convention D) representation the Hecke algebra acts through `TL_n` with loop value `d = [2]_q = q + q⁻¹`. The letters are `σ = q − e`, `σ⁻¹ = q⁻¹ − e`, `σ − h/2 = d/2 − e`. The Markov trace of a diagram is `d^(loops(closure) − n)`. `tl_exact.py` multiplies diagrams with Laurent-polynomial coefficients; there are no floats.

## Results
1. **Trees are additive (connected sums).** A bond between adjacent nucleons puts a cup–cap between two strand blocks. In the closure this is a connected sum, so `τ(c c' e) = τ(c) τ(c')/d` whatever the cells are. A chain of k bonds reads exactly `k ln[2]_q`. Checked exactly: chain3 bare and with all cells, both transports.
2. **The triangle with bare cells is also exact:** `τ · d³ = 1` (over and under). Its strand graph is the path 3–2–6–5, not a cycle.
3. **The triangle with cells: only the middle nucleon matters.** Closing every strand except the middle nucleon's three (3, 4, 5) turns the K3 bond word into `d⁻² Y` with
   `Y_over = e₁ + e₂ − q e₂e₁ − q⁻¹ e₁e₂`, `Y_under = e₁ + e₂ − q⁻¹ e₂e₁ − q e₁e₂`.
   So, for any cells, `τ(word)/τ(free) = d⁻³ R(c_mid)` with `R(c) = d τ(c Y)/τ(c)`. The outer cells drop out by result 1. All 27 cell orders in the arb probe confirm this: the readout depends only on the middle letter. An exact 9-strand computation with all three cells (orders ppn, npn, vnp at q = 11/10) gives the same rational value as R. `τ(Y) = 1/d` (Lean `bare_context_trace`), so a bare middle gives `R = 1`.
4. **The exact cycle factors** (`R` is a rational function of q; full forms in `cycle_term.out.txt`). The readout in units of `ln[2]_q` is `3 − log_d R(c_mid)`:

| middle cell | over | under | arb probe (Dec 7) |
|---|---|---|---|
| bare | 3 | 3 | — |
| v (V³) | 3.0225420892 | 2.9819610752 | 3.0225420892 / 2.9819610752 |
| p | 3.4682838326 | 3.6021084694 | 3.4682838326 / 3.6021084694 |
| n | 3.1097680626 | 3.3802728992 | 3.1097680626 / 3.3802728992 |

   The positive many-body term of the triangle is `−log_d R(c_mid)`: +0.47 / +0.60 `ln[2]_q` with a proton in the middle, +0.11 / +0.38 with a neutron. It comes from the middle cell's two-row (2,1) part: `Y` kills the symmetric block (3), since every term of `Y` contains an `e`.
5. **The ⁴He "D+D pairing a" route with bare cells is a Hopf link.** Its strand graph has the 4-cycle 2–6–5–9. The trace is `τ · d⁶ = (q² + 1)(q⁴ + 1)` (over) and `(q² + 1)(q⁴ + 1)/q⁶` (under). That is `q^{±2}` times the Hopf bracket `⟨Hopf⟩ = q² d² + (q⁻¹ − q) d = d q (q² + q⁻²)` (the closure of `σ²`, mirror for under). Lean: `hopf_closure`, `k4_bare_factor`. This bare cycle term is negative binding (3.53 / 4.42 `ln[2]_q` instead of 6). The quark-disjoint route (each quark strand carries one bond) has a forest strand graph and reads exactly 6 (Dec 7 probe), as result 1 predicts.

## What this says
- With the ruled bond, the many-body term is not a count of merges or loops. It has two exact parts. A strand-graph cycle closes into a link; the K4 route gives a Hopf link, and its bracket costs binding. A bond that passes over or under a nucleon couples to that nucleon's (2,1) block through `Y`, and this is what gives the positive term.
- The K3 route is not symmetric in the three nucleons: the readout depends on which nucleon is in the middle, and on over or under. The physical value needs a rule that is invariant under permuting the nucleons (port placement P3). The candidates are to average R over the middle choice and the transport, or to average the readout. That choice must be made on principle, never by its miss, and is put to the owner.
- Nothing here is wired, and nothing is compared to AME yet. A comparison needs that rule, fixed in a preregistration.

## Literature
- Temperley–Lieb algebra and the Markov trace: Jones, *Index for subfactors* (Invent. Math. 72, 1983); Jones, *Hecke algebra representations of braid groups and link polynomials* (Ann. Math. 126, 1987). Our `τ` is the Jones–Ocneanu trace restricted to two rows.
- Kauffman bracket and loop value `d`: Kauffman, *State models and the Jones polynomial* (Topology 26, 1987). The connected-sum rule `⟨K # L⟩ = ⟨K⟩⟨L⟩/d` (result 1) and the Hopf bracket (result 5) are standard there.
- Jones–Wenzl idempotents (block split of TL_3 used in result 4): Wenzl, *On sequences of projections* (C. R. Math. Rep. Acad. Sci. Canada 9, 1987).
- Partial (conditional-expectation) traces onto a subalgebra: Goodman, de la Harpe, Jones, *Coxeter graphs and towers of algebras* (MSRI Publ. 14, 1989), ch. 2.
No new paper ingested.
