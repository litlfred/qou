# Preregistration addendum: the closed-link endpoint from mirror symmetry (written before any run)

Owner card 2026-12-07 02:05Z ("Do all three"), item "derive the endpoint values". Scope (a), nothing wired. Same evaluator, table and scores as `edge_link_closure_probe.py` (PR 12667).

## Argument tested
A bulk edge of the tet-oct honeycomb has a closed link, and its site symmetry (D2h) contains mirror planes through the edge. A mirror reverses orientation, which in the Hecke/skein algebra is the bar involution q ↦ q⁻¹ (corpus: bar-symmetric vs bar-asymmetric factors, PR 12417; "framing q^k is bar-asymmetric"). So a closed-link share should be **bar-invariant**, built from the open-link value z_D = q²/[2]_q and its mirror image z̄_D = q⁻²/[2]_q. Two bar-invariant combinations, fixed in advance:
- **G** (geometric): √(z_D·z̄_D) = 1/[2]_q = 0.49729 at the pin. The framing q² cancels; the quantum dimension stays.
- **M** (arithmetic): (z_D + z̄_D)/2 = 0.50816.
The production closed value 1/2 = z_D(q = 1) lies between them. With TF's log-affine form, rule **TF-G** reads s_e = q^(2(1−φ_e))/[2]_q: every edge carries 1/[2]_q, and the framing q² is carried in proportion to the open fraction of its link. Rule **TF-M**: s_e = z_D^(1−φ_e)·M^(φ_e). Also the step forms **TB-G**, **TB-M** (open → z_D, closed → G or M), for completeness.

Literature: Kauffman–Lins, *Temperley–Lieb recoupling theory* (1994), bar involution and mirror images; Turaev (1994) ch. I, mirror image reverses q. The open-link value z_D is the corpus's lone-edge share (PR 12185); not re-derived here.

## Bar
A rule makes the closed endpoint **derived from the open one plus mirror symmetry (a Reading of the symmetry step)** if it meets the PR 12667 bar: weighted ≤ 2.24 %, light A ≤ 20 mean within 1 % of L1's 21.91 %, |⁴He| ≤ 28.7 %. Else scope-(a) negative.

## Predictions (written now)
Bulk edges are most edges, so the closed value moves heavy nuclei most: per closed edge G is 0.54 % below 1/2 and M 1.6 % above. TF-G: under-binds slightly more than TF (signed mean ≈ −20 MeV), weighted 2.2 to 2.8 %. TF-M: over-binds (signed mean ≈ +15 MeV), weighted 2.2 to 3 %. I expect TF-G closer to passing than TF-M, and at most one of them to pass. ⁴He unchanged from TF (no closed edges at A = 4).
