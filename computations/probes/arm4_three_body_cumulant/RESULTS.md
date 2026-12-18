# Results: sign of production's connected 3-body cumulant (bean qou-edt7)

The preregistration is [`PREREGISTRATION.md`](PREREGISTRATION.md), pushed in 0ec7fa45d7 before the code. The script is [`cumulant_probe.py`](cumulant_probe.py), which takes about 35 s, and its output is [`cumulant.out.json`](cumulant.out.json). The producer runs unchanged and its witness is not written.

## Verdict: arm_4 escapes the trilemma (b3 > 0)

| MeV | arm_4 (production) | AME2020 |
|---|---|---|
| B(²H) | 2.1827 | 2.2246 |
| B(³H) | 8.4370 | 8.4818 |
| B(³He) | 7.6792 | 7.7180 |
| B(⁴He) | 29.1029 | 28.2957 |
| **b2** | 2.1827 | 2.2246 |
| **b3** | **+1.5100** | +1.4262 |
| **b4** | +9.9667 | +9.2434 |

Production's connected 3-body cumulant is positive and within 6 % of AME2020. Its 4-body cumulant is 8 % high. The bean's statement that neither assembly can give b3 > 0 is true of the Mayer form and of the pairwise-additive log form. It does not cover production since 2026-12-10, because arm_4's light sector is neither of those: it uses simplicial face, tetrahedron and K4-singlet terms, which are not pairwise-additive, and it has no Mayer product.

## Not done

The preregistration also asked for the arm_4 terms responsible for b3. The producer's binding map gives only the total B per nuclide; its light-sector term split lives inside a local function. This probe therefore does not attribute b3 to a term. Doing so needs the producer to expose its light-sector terms, which is a production edit, so it was not made here.

## Scope

This is a diagnostic: nothing is tuned and nothing is wired. The successor question in qou-edt7 still stands. Whether the s10a derivation of the log form has an unstated hypothesis is a question about the corpus's derivation, not about production.
