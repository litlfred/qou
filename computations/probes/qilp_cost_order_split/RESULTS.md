# Results: bond split under the q-ILP cost order (bean qou-6ldx)

2026-12-27. Exact over production's λ_e rationalised to 40 digits at the proton q₀ (as in PR 20820).
Split = fraction of tied optimal placements that use each contact. Data: `results.json`.

| Nucleus | Order | Optimal placements | Bonds | Largest gap at one nucleon | pn share of bonds | pn share of contacts |
|---|---|---:|---:|---:|---:|---:|
| ⁸Be | (a) action first | 2 | 11 | 1.0 | 0.909 | 0.667 |
| ⁸Be | (b) strands fixed | 1 | 12 | 1.0 | 0.667 | 0.667 |
| ¹²C | (a) action first | 7 | 17 | 1.0 | 1.000 | 0.688 |
| ¹²C | (b) strands fixed | 4 | 18 | 1.0 | 0.889 | 0.688 |
| ¹⁶O | (a) action first | 4 | 24 | 1.0 | 1.000 | 0.667 |
| ¹⁶O | (b) strands fixed | 4 | 24 | 1.0 | 1.000 | 0.667 |

C1 (crossings first gives no bonds) is taken from the merged q-ILP audit and was not recomputed.

| Prediction | Result |
|---|---|
| C2: at most 8 optima | **pass** (1 to 7) |
| C3: some nucleon's gap ≥ 0.5 | **pass**: in every nucleus some contact is used by every optimum and another by none (gap 1.0) |
| C4: under (b) pn over-used | **pass** in ¹²C and ¹⁶O; **fails** in ⁸Be, where the pn share equals the contact share (8 of 12 bonds against 12 of 18 contacts). No 3-factor of ⁸Be uses only pn contacts: four nucleons have only two or three pn contacts. |

In ¹⁶O, orders (a) and (b) pick the same four placements: all 24 bonds are pn.
