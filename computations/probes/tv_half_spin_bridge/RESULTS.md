# Results: the spin-½ Turaev–Viro bridge with a third strand

Script `half_spin.py`, witness `half-spin.json`. Every edge label is summed over {0, 2} (½ ⊗ ½). Exact local symbols,
evaluated at q₀ = 1.10998 in mpmath.

Partition functions: Z(edge) = 4.0437, Z(face) = 1.0157, Z(tet) = **−18.445** (negative), Z(hinge) = 125.46.

| Cell (ratio to b_pair) | Log bridge L½ | Ratio bridge R½ | Production |
|---|---|---|---|
| face | **−2.99** | −0.32 | 1.2204 |
| tet | 8.04 | 24,894 | 1.4893 |
| hinge / tet | 0.036 | 6.5 × 10⁻⁶ | 0.10621 |

All four predictions held (P1–P4), and neither bridge is a lead.

## Reading (scope a)
With the third strand carried on every edge, both readings give the face the wrong sign again, and the tetrahedron is
5 to 17,000 times off. The tetrahedron's partition function is negative, so its logarithm uses |Z| and loses a sign:
the state sum at these small labels is not a positive weight, which an additive bridge needs.

Together with `tv_log_bridge` (spin 1, log) and `bulk_coefficients_derived` §24 (spin 1, ratio), no labelling tried
(spin 1, or spin ½ with a third strand) and no bridge (logarithm or ratio) derives the production cell ladder from the
Turaev–Viro amplitude. One structural fact stands on its own: **an all-spin-½ complex has no admissible face**
(1 + 1 + 1 is odd), so any spin-½ reading must add a strand. Nothing is wired.
