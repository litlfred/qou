# H₂: where the heavy second doublet sits, given one doublet in the carrier budget (2026-12-26)

Branch `claude/h2-second-doublet-research-2026-12-26`. Research only: no content block, named-choice
row, baseline or status changes. Follows the F18 audit
(`docs/audits/2026-12-26-f18-higgs-doublet-count.md`, branch `claude/f18-higgs-doublet-count-2026-12-26`),
which found that under N12's carrier reading (W = T(2,4), Z = T(2,6), H = T(2,8); two-component rule;
genus total 6; g ≤ 3) there is exactly one Higgs doublet, and flagged the corpus's heavy second
doublet H₂ as a tension. Owner card 2026-12-26 16:40:18Z: "Research first".

## Preregistration (committed before the findings below)

Written after a label-only grep that located the files mentioning `M_{H_2}` / "(2,1)-hook" (file
names and first lines only); no block body, Lean proof or probe was read in detail before this
section was committed.

| Q | Expected verdict | What would refute it |
|---|---|---|
| 1a. Definition | H₂ is introduced as the (2,1)-hook isotypic component of H₃(q) (the 2-dim mixed-symmetry irrep, Hecke idempotent e_(2,1)), on 3 strands, with **no closed-link carrier word** (no torus link, no genus). | A block assigning H₂ a braid word / closure / genus. |
| 1b. Mass | M_{H₂}^{(k_H)} = M_Z(q₀)(q₀² − 1)^{−k_H}; the step k_H = 2 (≈ 1.69 TeV) is **selected, not derived** (chosen from a range k_H ∈ {0,1,2,3,…} by its fit to running observables such as m̄_b or sin²θ_W, or by a phenomenological bound such as b → sγ). | A theorem singling out k_H = 2 from model structure alone, with no observable in the selection. |
| 2a. Two-component torus link inside the budget | **No**: the budget is full (1+2+3 = 6), a fourth carrier needs genus ≥ 1. | — (proved in F18 audit, `no_fourth_carrier`). |
| 2b. Non-carrier state (Hecke isotypic doublet) | **Yes, consistent**: the hook (2,1) is a 2-dim irrep of H₃, not a closed link; the carrier budget counts closed-link carriers only, so it does not see H₂. It must then also not be counted in N12's "one doublet". | A corpus use requiring H₂ to be a carrier (a knot, genus, mass from a carrier trace). |
| 2c. Carrier above a threshold where g ≤ 3 lapses | **Not supported**: no block states a threshold-dependent window; the window is a statement about sub-saturating links, not an energy. Expected "no corpus basis; would be new math". | A block deriving a scale-dependent genus window. |
| 3. Conflicts on main | **Yes, at least one**: F18 row and/or the d ≤ 4 / beta-slope blocks use N_H = 2 below the threshold (the "N_H = 2 infrared (2,1)-hook Higgs doublets" running, the k_H = 0 "pure two-doublet endpoint") — i.e. counting H₂ as an electroweak doublet active at M_Z. The d>4 UV text (dimension-six matching) is expected **not** to conflict (H₂ integrated out). | No block uses N_H = 2 at or below the electroweak scale. |
| 4. Wording | (A) touches the H₂ definition/row-28 blocks, F18, F21 and the two-stage/three-stage running blocks (state "UV, non-carrier"); (C) additionally retires the beyond-SM running results and the Lean bridges that take M_{H₂} as input. | — |

Expected recommendation: (A), with the explicit statement "H₂ is a Hecke isotypic (2,1)-hook state, not
a closed-link carrier; it is not counted in N_H at d ≤ 4", and the k_H selection flagged as a choice.
