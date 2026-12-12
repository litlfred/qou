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

## Addendum: relabelling average (corpus technique), preregistered
Owner, 2026-12-11 10:12 ET: "see corpus on braid averaging techniques". The corpus technique is the relabelling average of bean qou-3q7t (`2026-12-05-braided-averaging-connected-channel.md`). The trace is conjugation invariant, so only the labelling-dependent part is averaged, over the A! labellings. The primary weight is q^{2ℓ(v)}/[A]_{q²}!, the q-divided-power denominator (owner ruling 2026-12-04), and the arm is uniform. Here the labelling-dependent part is which nucleon sits in the middle. Over and under transport is the mirror q ↔ q⁻¹ on the bond, which is the open orientation bit χ (owner tap 2026-12-05, "adopt nothing"), so both are reported. Preregistration: `computations/probes/cupcap_cycle_term/PREREGISTRATION.md` (commit 722c9b5b44, before any number). Probe: `k3_relabel_average.py`.

| nuclide | over, primary | under, primary | AME |
|---|---|---|---|
| ³H (p n n) | 9.503 MeV (+12.0 %) | 10.187 MeV (+20.1 %) | 8.482 |
| ³He (p p n) | 9.865 MeV (+27.8 %) | 10.411 MeV (+34.9 %) | 7.718 |

| prediction | outcome |
|---|---|
| P0 bare cells give 3 E0 ln[2] = 8.860 MeV | holds |
| P1 primary vs uniform under 2 % | holds (≤ 0.06 %) |
| P2 charge symmetry \|B(³He) − B(³H)\| < 0.3 MeV | **fails** over (+0.36), holds under (+0.22). The sign is the wrong way: the strong part binds ³He more, because R_p < R_n |
| P3 ³H within 10 % (primary, either transport) | **fails** (12.0 % at best) |

Reading: the triangle already overshoots ³H with bare cells (8.86 MeV against 8.48), and the cell term adds about 0.6–1.3 MeV more. So the K3 route with three full cup–cap bonds over-binds the A = 3 nuclei. That is evidence against reading every nucleon pair of a triangle as a full bond. It does not count against the exact cycle term itself. Nothing is wired.

## Addendum 2: the triangle under port rule P1 (owner card "Use the port rule"), preregistered
Rule P1 of the derived port placement (one strand pair per bond, `ThreeStrandPortCapDerivation.lean`): every quark strand carries at most one bond. Bonds (0,1) on strands 2–3, (1,2) on 5–6, and (0,2) from a free strand a ∈ {0,1} to b ∈ {7,8}. The four strand choices are averaged uniformly (Haar, `S3HaarUniformThreePortPlacement.lean`), then the relabelling average is taken as before. Preregistration: Amendment 1 (commit 4e7457db7e, before any number). Probe: `k3_port_rule.py` (arb, 200 bits).

| nuclide | over, primary | under, primary | AME |
|---|---|---|---|
| ³H | 8.891 MeV (+4.8 %) | 8.940 MeV (+5.4 %) | 8.482 |
| ³He | 8.915 MeV (+15.5 %) | 8.955 MeV (+16.0 %) | 7.718 (strong part only in the model; no Coulomb) |

| prediction | outcome |
|---|---|
| Q1 bare cells read exactly 3 ln[2]_q for every strand choice and transport | holds (all eight). The strand graph is a matching, so result 1 applies |
| Q2 ³H within 10 % | **holds** (4.8 % / 5.4 %) |
| Q3 \|B(³He) − B(³H)\| < 0.3 MeV | **holds** (0.025 / 0.015 MeV): the strong part is charge symmetric |

Reading: once the port rule is respected, the cycle term almost vanishes. The cell term is 0.004–0.031 `ln[2]_q` (at most 0.09 MeV), and A = 3 binding is essentially three bonds at `E0 ln[2]_q` = 2.953 MeV each. The positive many-body term of the corpus K3 route came from breaking P1, not from the triangle itself. The remaining ³H excess (+0.41 MeV) is the per-bond scale: the same bond gives 2.953 MeV for the deuteron against AME 2.225. That is a pair question, not a many-body one. Nothing is wired.

## Addendum 3: ⁴He under port rule P1 (owner card "Check 4He, then close bean"), preregistered
This uses the corpus quark-disjoint (Tait) route, where every strand carries exactly one bond, with the relabelling average over the orders of p p n n. Preregistration: Amendment 2. Probe: `he4_port_rule.py`.

| transport | L / ln[2]_q (primary) | B | AME |
|---|---|---|---|
| over | 5.903 | 17.43 MeV (−38.4 %) | 28.296 |
| under | 5.978 | 17.65 MeV (−37.6 %) | 28.296 |

| prediction | outcome |
|---|---|
| R1 bare cells exactly 6 ln[2]_q | holds |
| R2 cell term \|L − 6\| ≤ 0.15 | holds (−0.10 / −0.02; at A = 4 the cell term is slightly negative) |
| R3 within 10 % of AME | **fails** (−38 %), as predicted |

## Conclusion for qou-brng
Under the ruled bond word and port rule P1, the bond network is additive. Trees and matchings read exactly one `ln[2]_q` per bond, and the cycle and cell corrections are at most about 0.1 `ln[2]_q` at A = 3 and 4, with either sign. So **the bonds supply no positive many-body binding term**. The data still need one. ³H comes out +5 % and ⁴He −38 %. AME's ratio B(⁴He)/B(³H) = 3.34, while bonds give 6/3 = 2. That leaves about 10.6 MeV at A = 4 that pair bonds cannot give. The earlier positive "cycle" term came only from routes that break P1. This many-body deficit is a four-body (or saturation) effect outside the bond network; compare the M1 coupler's four-body Brunnian letter (bound u₄ ≤ 1.97 MeV, too small to close it) and bean qou-h1e0 (strong deficit).

## Addendum 4: spin-½ nucleon cells (owner "try closing", preregistered, Amendment 3)
Each nucleon cell is the central idempotent P_(2,1) = 1 − p₃ (spin ½), with P_(3) (spin 3/2) as the contrast arm. The routes are the same P1 routes. Probe: `spin_half_cells.py`. With central cells, over and under agree exactly.

| A | P_(2,1) (spin ½) | P_(3) | AME |
|---|---|---|---|
| 2 | 2.953 MeV (+32.8 %) | 2.953 | 2.225 |
| 3 | 8.399 MeV (**−1.0 %**) | 9.343 (+10.1 %) | 8.482 |
| 4 | 15.77 MeV (−44.3 %) | 19.33 (−31.7 %) | 28.296 |

S1 (⁴He within 10 %) **fails**. With spin-½ cells ³H lands at −1.0 %. That was not a bar, it is reported as found, and nothing was tuned. The spin-½ projector lowers the per-bond readout at A = 3 (2.84 ln[2]_q for three bonds) and more at A = 4 (5.34 for six). So the ⁴He gap grows to about 12.5 MeV. Bonds plus nucleon cells cannot close it. Production closes ⁴He (29.3 MeV) only by adding four face cells and one tetrahedron cell to the six bonds. Under the cup–cap ruling the corresponding object is the closing-cell skein of the M1 coupler (PR 13469: τ(σ) = q² τ(e)). The open step is to evaluate the ⁴He tetrahedral network with spin-½ vertices exactly (a Kauffman–Lins Tet evaluation), not as a product of bond factors.

## Addendum 5: the nucleus as one TL network with trivalent nucleon vertices (Amendment 4), negative
Each nucleon is the TL_3 element that joins its three lines (V = e₁e₂; arm e₂e₁), and the bonds are the P1 cup–caps. Everything is computed exactly (`trivalent_network.py`).

| A | ratio (exact) | readout | AME |
|---|---|---|---|
| 2 | q/(q²+1) | 1 ln[2]_q, 2.953 MeV | 2.225 |
| 3 | −q⁵/(q²+1)² or −1/(q(q²+1)²) | **negative trace: reading 3 fails, no readout** | 8.482 |
| 4 | (q⁸ − q⁶ + q⁴ + 1)/(q²+1)³ (or its mirror) | 1.90–1.92 ln[2]_q, 5.6 MeV (−80 %) | 28.296 |

T1 **fails**. Joining the quark lines at the vertex collapses the network: the free cells already have a single loop each, and bonds can only merge loops. The triangle even gives a negative trace. So the ⁴He gap cannot be closed inside the cup–cap TL network by bonds (six ln[2]_q), by spin-½ cells (−44 %), or by trivalent vertices (−80 %, A = 3 not positive). What remains is a cell term outside the bond network: production's four faces plus one tetrahedron. Deriving that belongs with qou-h1e0 and the Wigner full-twist route (qou-8d6i). As the M1 coupler notes (`ClosingCellCrossingSkein.lean`, PR 13469), under the cup–cap ruling a closing cell carries caps, so production's z_D factor does not reappear unless a network produces it, and none of the networks tried here does.
