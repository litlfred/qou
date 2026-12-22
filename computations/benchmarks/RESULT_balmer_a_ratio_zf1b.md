# RESULT — zf1b Balmer Einstein-A ratio (O2)

Preregistration: `PREREGISTRATION_balmer_a_ratio_zf1b.md` (commit 2a1516210).
Prediction committed before the NIST values were read (commit 3190287d3).

| | value |
|---|---|
| Observable | O2 = A(3→2)/A(4→2), H I Balmer α over Balmer β |
| Route | D: exact hydrogen dipole table (PR 15815) + 1/n² ladder; status Selected |
| Prediction (exact) | 10691175744/2041015625 = 5.23816458 |
| NIST ASD | A(Hα) = 4.4101e7 s⁻¹, A(Hβ) = 8.4193e6 s⁻¹ (summed fine-structure rows), ratio 5.23808393 |
| Relative difference | +1.5e-5 |
| Bar | 5 % |
| Verdict | **PASS** |

Data: NIST Atomic Spectra Database, H I lines (Kramida et al.), read from the
rows committed in `computations/data/nist-asd-h1/h1-lines.tsv` by PR 15815,
because the live lines form returned a server error at run time. No bulk mirror.

The residual 1.5e-5 is the size of the fine-structure and reduced-mass
corrections the route leaves out; it is not fitted. O1 (fine-structure
splitting) stays blocked. Credit: the dipole table from PR 15815 unblocked this
observable.
