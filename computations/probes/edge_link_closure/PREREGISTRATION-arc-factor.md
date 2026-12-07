# Preregistration: the equal per-cell factor q^(−1/2) (written before any derivation attempt)

Follow-up to qou#12781 / PR 12827. Coordinator relay of the owner's standing direction ("derive rather than assume"). Exact, Lean; no scoring, no measured value.

## Question
Under gluing (`EdgeShareGluing.CellGluing`) the log edge share is L(t, o) = a + t·x + o·y, and closing the link fixes only 2x + 2y = b − a. PR 12827 left open why x = y, which with the mirror endpoint (b − a = −2 log q) is a factor q^(−1/2) per closed cell.

## Routes tested, with predictions written now
1. **FCC symmetry.** Is there a symmetry of the tet-oct honeycomb fixing an edge and mapping one of its tetrahedra to one of its octahedra? Prediction: **no** (tetrahedra and octahedra are not equivalent cells), so the honeycomb's symmetry does not force x = y.
2. **Turaev–Viro.** Do TV state-sum edge weights force x = y? Prediction: **no**. TV weights an edge by its own label only, w_j on the boundary and w_j² in the interior, whatever cells surround it; that is the step rule TB (open / closed), not a per-cell factor.
3. **Link-locality.** If the edge weight depends only on which arcs of the abstract link (a 4-cycle) are present, additively, and is invariant under the link's rotation, then x = y follows. Prediction: **yes**, proved exactly in Lean, and with the mirror endpoint the per-arc factor is the unique positive w with w⁴ = q⁻², i.e. w = q^(−1/2). Link-locality is a new hypothesis class, no instance.
4. **Pivot / KMS (PR 12833, `lower_kms`).** Prediction: the KMS twist of one full transport of the lowering vertex, q⁻², equals the closed/open ratio 1/[2]_q ÷ z_D = q⁻² exactly; but `lower_kms` is about a full turn and does not divide it into four, so on its own it **does not** give x = y. It gives a reading of the mirror endpoint, not of the split.

## Verdict rule
If only route 3 succeeds, the factor q^(−1/2) is **Conditional on link-locality** (one class, no instance), not Derived; say so, and name what would discharge the class.
