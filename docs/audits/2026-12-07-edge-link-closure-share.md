# Edge share keyed to the closure of the edge link (2026-12-07)

**Issue:** qou#12610 · **Probe:** `computations/probes/edge_link_closure/` (preregistration committed first, 47c2b9ce6) · **Scope (a).** Nothing wired, nothing Derived, no measured value enters any statement; AME2020 is the comparison boundary only.

## Literature first

Turaev–Viro (Topology 31, 1992) weight an interior edge by w_j² = dim_q(j) and a boundary edge by w_j, so that gluing restores the interior weight; Kirillov–Balsam (arXiv:1004.1533) state the same convention for polyhedral cells. In the FCC nearest-neighbour (tet-oct) honeycomb every bulk edge is surrounded by tetrahedron, octahedron, tetrahedron, octahedron (Coxeter, *Regular Polytopes* §4.7), with θ_tet + θ_oct = π. These sources give a **class** (is the edge's link closed?) and no share value. Corpus: L1 (PR 12412, edges in at most one tetrahedron get z_D, 2.14 % weighted, no source); z_D = q²/[2]_q (PR 12417).

## What was tested

Per edge: t_e tetrahedra, o_e complete octahedra (all six sites c ± e_i present), closed fraction φ_e = (t_e θ_tet + o_e θ_oct)/2π. Rules with no free parameter, endpoints 1/2 = z_D(q = 1) and z_D = 0.6127:
- **TB**: open link (φ_e < 1) → z_D, closed → 1/2.
- **TF**: s_e = z_D^(1−φ_e)·(1/2)^(φ_e), the geometric interpolation by closed fraction.

Class counts (no AME input): A = 4 all t1o0; A = 16 and 40 have no t2o1 edges, so TB = L1 there; A = 56 has 30 t2o1 edges of 222; A = 208 has 151 t2o1 and 2 t2o0 of 961. No edge has t_e = 0 and o_e = 0.

## Results (2548 nuclides, same filter and evaluator as PR 12412)

| rule | mean % | weighted % | mean signed MeV | A ≤ 20 | 21–59 | A ≥ 60 | ⁴He % | D(⁸Be) MeV (AME −0.09) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| S0 production 1/2 | 6.41 | 4.56 | −47.8 | 22.89 | 11.36 | 4.87 | −28.73 | +4.39 |
| L1 (reference) | 3.25 | 2.14 | +5.9 | 21.91 | 6.13 | 1.92 | −23.67 | +5.56 |
| **TB** | 3.72 | 3.13 | +27.6 | 22.05 | 5.29 | 2.61 | −23.67 | +5.82 |
| **TF** | 3.60 | **2.12** | −9.9 | 21.78 | 7.71 | 2.11 | −24.74 | +4.91 |

Light rows (MeV, S0 → L1 = TB = TF except ⁴He): ²H 1.139 → 1.396 (AME 2.225), ³H 5.956 → 6.672, ³He 5.187 → 5.903, ⁴He 20.167 → 21.599 (L1, TB) or 21.295 (TF). At A ≤ 3 every edge has t_e = o_e = 0, so all three rules give z_D.

Residual projection of B_AME − B_pred on (A, A^(2/3), (N−Z)²/A, Z(Z−1)/A^(1/3)), MeV per unit shape, diagnostic only: volume +1.92 / +1.65 / +1.34 / +1.71, surface −1.31 / −2.25 / −1.97 / −1.97, asymmetry −10.3 / −9.96 / −9.13 / −9.80, Coulomb −0.20 / −0.19 / −0.18 / −0.19 (S0 / L1 / TB / TF).

## Verdict against the bar

- **TB: negative (scope a).** Weighted 3.13 % fails B1 (≤ 2.24 %). Marking every open-link edge z_D over-binds heavy nuclei (+27.6 MeV mean): the (100)-facet edges, which have both tetrahedra but an open octahedron, are not where the extra share belongs.
- **TF: passes the preregistered bar** (B1 2.12 % ≤ 2.24 %; B2 light 21.78 % vs L1 21.91 %; B3 ⁴He −24.7 %). It is the first rule at L1's weighted level that comes from a sourced class (edge-link closure) with no count threshold. It is worse than L1 on the unweighted mean (3.60 vs 3.25 %) and in the 21–59 band (7.71 vs 6.13 %). It is a **Reading**: the endpoints 1/2 and z_D and the geometric interpolation are not derived, and Turaev–Viro supplies the class only.
- Predictions (i)–(v) held as written: TB = L1 in the bulk and at A ≤ 40; TB over-binds heavy (3.13 % in the predicted 2.0–3.5 % window); TB = L1 at ⁴He; TF lies between S0 and TB in the signed mean; the volume coefficient of the residual stays positive (+1.3 to +1.9 MeV) for every rule.

## What this says about the extensive term

No edge-class rule closes the extensive deficit: under every rule the residual keeps a positive volume coefficient and a surface coefficient of the opposite sign, so the edge share trades surface against volume rather than adding an extensive term. The asymmetry coefficient (−9 to −10 MeV) is untouched by any edge rule; that is the qou-o16c gap, not this one. The mass-tower thread (PR 12607) checked whether its cut law separates closed from open interfaces: it does not (the one [k+1] per interface is the same for every interface); a closed loop under the Markov trace would contribute a quantum dimension [2], not z_D. So the value map stays open on both routes.

## Next

TF needs a compiled Lean class (edge share as a function of link-closure fraction, no instance) before it could be a Conditional row, and an owner go. The open item is a derivation of the endpoint values per closure class, for example from a Turaev–Viro state sum on the tet-oct honeycomb with octahedral 6j-type cell weights.

## Follow-up 1: six-port cell budget (W6) for the extensive term, negative (scope a)

Preregistration `computations/probes/edge_link_closure_w6/PREREGISTRATION.md` (committed before the run). Under the contact budget (PR 12115) the edges are already uncapped, so W6 (`BondUsesOneFundamentalPort`, a port budget of 6) acts only on the face, tetrahedron and hinge cells. Recomputing every cell cap with 6 ports:

| rule | mean % | weighted % | mean signed MeV | residual volume coeff. MeV |
|---|---:|---:|---:|---:|
| TF (cells on 3 ports) | 3.60 | 2.12 | −9.9 | +1.71 |
| TF6 (cells on 6 ports) | 62.6 | 66.5 | +708.7 | −5.99 |
| S06 (edges 1/2, cells on 6 ports) | 58.8 | 63.0 | +671.0 | −5.76 |

The bulk cell caps double (degree 12: min(1, 6/12) vs min(1, 3/12)), and the cells then over-bind by about 2.7 MeV per nucleon beyond the missing extensive part. W6 on the cells fails both bars; the extensive term is not a port-count change on the cells. ⁴He is unchanged (degree 3), as predicted.

## Follow-up 2: N = Z odd-odd staggering, negative (scope a)

Lead from the light-nuclei thread (PR 12670). Preregistration `PREREGISTRATION-oddodd.md`. On the 13 odd-odd N = Z nuclides ¹⁰B … ⁵⁸Cu with four even-even diagonal neighbours, Δ = B(Z,N) − ¼ΣB(Z±1,N±1), mean: S0 +3.88, L1 +3.86, TB +3.82, TF +3.83 MeV; AME −1.85 MeV. No edge rule flips the sign; they move Δ by under 0.06 MeV, as predicted. The wrong-sign N = Z cusp comes from proton/neutron placement and the like/unlike pair weights, which every edge-share rule shares. Output `computations/probes/edge_link_closure/oddodd.out.txt`.

## Lean class for TF (owner card 2026-12-07 02:05Z, "Do all three")

`QOU/Nuclear/EdgeLinkClosureShare.lean`: `EdgeShareLogAffineInClosure L a b` (log share affine in the closed fraction φ, from `a` open to `b` closed), **no instance**. Proved under the class, over an ordered commutative ring with abstract logarithms: `open_link`, `closed_link`, `convex_form`, `strictAnti_of_lt` (share falls as the link closes when `b < a`), `between_endpoints`, `agrees_with_step_on_endpoints` (TB and TF agree at φ = 0, 1). lean-direct exit 0; axioms propext, Classical.choice, Quot.sound; no `sorryAx`. No measured value appears. This is the class a Conditional row would need; nothing is wired, and wiring waits on an owner go.

## Follow-up 3: the closed-link endpoint from mirror symmetry (owner card 02:05Z, "derive the endpoint values")

Preregistration `computations/probes/edge_link_closure/PREREGISTRATION-mirror.md` (committed before the run). A bulk edge's site symmetry has mirror planes through the edge; a mirror is the bar involution q ↦ q⁻¹, so a closed-link share should be bar-invariant and built from the open value z_D = q²/[2]_q and its mirror z̄_D = q⁻²/[2]_q. Two combinations were fixed in advance: **G** = √(z_D z̄_D) = 1/[2]_q = 0.49729 (framing cancels, quantum dimension stays) and **M** = (z_D + z̄_D)/2 = 0.50816. With G, TF reads s_e = q^(2(1−φ_e))/[2]_q: every edge carries 1/[2]_q, and the framing q² in proportion to the open part of its link.

| rule | mean % | weighted % | mean signed MeV | A ≤ 20 | 21–59 | A ≥ 60 | ⁴He % |
|---|---:|---:|---:|---:|---:|---:|---:|
| TF (closed 1/2) | 3.60 | 2.12 | −9.9 | 21.78 | 7.71 | 2.11 | −24.74 |
| **TF-G** (closed 1/[2]_q) | 3.69 | 2.18 | −12.5 | 21.79 | 7.83 | 2.20 | −24.77 |
| **TF-M** (closed bar average) | 3.44 | **2.11** | −2.3 | 21.77 | 7.35 | 1.98 | −24.66 |
| TB-G | 3.64 | 3.00 | +26.0 | 22.05 | 5.33 | 2.50 | −23.67 |
| TB-M | 4.01 | 3.52 | +32.4 | 22.06 | 5.17 | 2.97 | −23.67 |

**Verdict.** TF-G and TF-M both pass the bar; the step forms fail (as TB did). So in the TF form the closed endpoint can be taken from the open one by mirror symmetry, with no loss on the table: both endpoints then come from z_D alone. The table does not choose between G, M and 1/2 (2.18, 2.11, 2.12 % weighted); it weakly prefers M. Two predictions failed: both passed (I predicted at most one), and M scored better than G (I predicted G closer). This is a **Reading**: the step "a closed link forces a bar-invariant share" is a symmetry argument, not proved, and the choice of mean (G or M) is open. If the step were proved for G, the edge rule would be s_e = q^(2(1−φ_e))/[2]_q, with the framing living only on the open part of the link; the Lean class `EdgeShareLogAffineInClosure` already covers it with a = log z_D, b = −log [2]_q.

## Follow-up 4: edge rules on the one-density Coulomb base (diagnostic)

Lead from the three-radii thread (PR 12687): with Coulomb read from the one nuclear density (site sum, E_C(²⁰⁸Pb) 556 → 781 MeV), production binding goes 6.1 → 16.2 % and the change is all Coulomb. Preregistration `PREREGISTRATION-one-density.md` (committed before the run). Coulomb replaced by `coulomb_site_sum`, production shell kept.

| rule | mean % | weighted % | mean signed MeV | A ≥ 60 | residual vol / surf / Coulomb coeff. MeV |
|---|---:|---:|---:|---:|---|
| S0 | 16.52 | 16.66 | −177.1 | 16.40 | +1.80 / −1.69 / +0.03 |
| L1 | 11.58 | 11.66 | −123.4 | 11.39 | +1.53 / −2.64 / +0.03 |
| TB | 9.69 | 9.63 | −101.7 | 9.27 | +1.22 / −2.36 / +0.05 |
| TF | 13.01 | 13.13 | −139.3 | 12.82 | +1.59 / −2.36 / +0.04 |
| TF-M | 12.37 | 12.42 | −131.7 | 12.12 | +1.50 / −2.19 / +0.03 |
| TB-M | 9.32 | 9.19 | −96.9 | 8.84 | +1.16 / −2.19 / +0.05 |

All three predictions held: S0 reproduces the audit's V5 Coulomb-only number; the ranking reverses (the step rules that over-bind on the production base are best here); no rule gets below 9 % weighted. Two things this adds: (1) on the one-density base the Coulomb coefficient of the residual is about zero for every rule, so that Coulomb has the right shape and the whole shortfall is strong; (2) the strong shortfall is then 97 to 177 MeV mean, with a positive volume coefficient (+1.2 to +1.8 MeV per nucleon) and a negative surface one under every edge rule. If the one-density Coulomb is adopted, the strong-volume gap is about three times larger than on the production base, and it is extensive; no edge-class rule closes it.

## Follow-up 5: the closed-link share as the trace of the turnback (2026-12-07)

`QOU/Nuclear/ClosedLinkTurnbackShare.lean` (lean-direct exit 0; axioms propext, Classical.choice, Quot.sound; no `sorryAx`). Two results on the class `ClosedLinkShareIsFramedAndMirrorInvariant` of follow-up 3.

1. **The class is its conclusion.** For `t > 0`, `t ≠ 1`, `t·u = 1`, `w ≠ 0`, the class holds iff `s = w` (`closedLinkShare_iff`). The "framed" and "mirror" clauses add nothing beyond the value, so what has to be derived is `s = 1/[2]` itself.
2. **An instance from one identification.** In any `K`-algebra with a `K`-linear trace (`tr 1 = 1`), a crossing `g` and its inverse `g'` with `g − g' = (t − u)·1`, and the corpus open share `tr g = z_D = t²w`, `w(t + u) = 1`: the turnback `E = t·1 − g` (cap over cup, the link through the edge closed) is fixed by the mirror (`turnback_eq_mirror`: `E = u·1 − g'`), has `tr E = w = 1/[2]` (`tr_turnback`), satisfies `E² = [2]E` under the Hecke relation (`turnback_sq`), and `tr g' = u²w = z̄_D` (`tr_mirror_crossing`). So `tr E` satisfies the class with framing `a = b = 0` (`turnback_closedLinkShare`), and `z_D = t − tr E` (`open_eq_framing_sub_closed`).

So the conjecture reduces to one reading, parallel to the corpus's reading of the open share as `tr g`: **the closed-link share is the trace of the turnback.** That reading is not proved, and the instance does not choose TF-G over TF-M or the production 1/2 on the table; it shows TF-G is the value that reading forces. The arithmetic mean TF-M is not a framed share (`arith_mean_ne_inv_qdim`), so it is not the trace of any mirror-fixed framed element either.

**Literature.** The decomposition of a crossing into the identity and the turnback, with the mirror swapping the two coefficients and fixing both smoothings, is the Kauffman bracket skein relation \cite{kauffman1987}. The Markov trace normalised by `tr 1 = 1` gives the turnback `1/δ` with `δ = [2]` the loop value, and the crossing `q − 1/[2] = q²/[2]`, which is the corpus `z_D` \cite{jones1987}. Nothing here is new as algebra; what is new is the identification of the closed-link share with it.
