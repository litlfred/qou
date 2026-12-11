# Preregistration: one combined arm of the winners on top of production arm_4 (C1, C2, C3, D1)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/combined-winners-arm-2026-12-11`
- **Owner card (verbatim, 2026-12-11):** *"Combined arm of the winners (Recommended)"*.
- **Committed:** before any C1, C2 or C3 witness exists and before the D1 `T(T+4)` arm has run. So the rule in §1 was fixed before any component result was seen, and before the combined result.
- **Built on:** production arm_4, `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, arm `arm_4_combined_ln_shared_hf_pauli_y1`.
- **Producer (authored after the component witnesses exist):** `computations/nuclear/combined_winners_arm_probe.py` → `combined-winners-arm.witness.json`.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. 95 / 85 dps, no float64.

## 1. The rule for "won" (fixed now)

A component **wins** if and only if all three of the following hold:

1. its own preregistered **primary** arm has a witness committed from a clean HEAD (two-step SHA stamp, `allPassed = true`) by the time the combined producer is committed;
2. in that same witness, the primary arm's **target metric** is strictly below the recomputed arm_4 reference's; and
3. none of the refutation conditions of its own preregistration fired. Conditions about the target metric are already covered by item 2.

| Component | Preregistration | Primary arm (never the `b` variant) | Target metric (must fall vs arm_4) | Extra refutation conditions |
|---|---|---|---|---|
| C1 (`qou-9t44`) | `PREREGISTRATION_c1_qalpha_b2b4gamma_energy_min.md` | `arm_c1a_table_sph_plus_nilsson_strutinsky_def` | `Q_α` median %, `180 ≤ A ≤ 209` | more than half of the deformed `S` nuclides on a grid boundary; truncation diagnostic > 1 keV |
| C2 (`qou-ik28`) | `PREREGISTRATION_c2_qbeta_blocked_nilsson_orbital.md` | `arm_c2a_blocked_lowest_quasiparticle` | `Q_β⁻` 1,009 odd-A median % | the 1,009 canonical median rises |
| C3 (`qou-sgx8`) | `PREREGISTRATION_c3_otsuka_tensor_monopole_heavy.md` | `arm_c3a_named_heavy_doublets` | `Q_α` median %, `150 ≤ A ≤ 179` | binding 2,548 median rises by more than 0.05 points |
| D1 (`qou-8d6i`) | `PREREGISTRATION_t_t_plus_4_kink_arm.md` (PR #13406) | `arm_t_t_plus_4_kink` | binding 2,548 median % **and** `Q_β⁻` 1,009 canonical median %, both (its preregistration names no single target, so both of the scored quantities that its symmetry term moves must fall) | — |

The `b` variants (`c1b`, `c2b`, `c3b`) are diagnostics. They never enter the combined arm, even if they did better. Choosing between `a` and `b` after the results are in would be selection against the data. A component that has not run by the time the producer is committed is **excluded** and listed as such. It is not waited for or estimated.

## 2. The combined arm (fixed now)

`arm_combined_winners` = arm_4 plus, for each winner, exactly the change of its primary arm, computed with that arm's own formulas, grid and constants:

- **C1:** for `(Z, N) ∈ S`, `B → B − sh_d − db_def + (sh(Z) + sh(N)) − E_def(β*)`. The Pauli and GM `θ₂²` become `θ*²`. `β*` is C1's own grid minimum (the same `E_def`, because no other component changes `c₂`, `c₄`, `ħω₀` or the Nilsson spectrum).
- **C2:** `Q_β⁻ += δB_block(Z+1, N−1) − δB_block(Z, N)` in arm_4's bulk isobaric operator.
- **C3:** `B += (V₀J₂/(2A))(U_p − U_n)²` on the named heavy doublets, for every bulk-phase nucleus.
- **D1:** the symmetry term `D(D+2) → [D² + |D|(|D|+8)]/2`, inside the same prefactor `2a_kin^FCC/(1 + κA^(−1/3))/A`, in the binding map and in the isobaric `Q_β⁻` operator. The `D1` preregistration names the #13355 arm_4 as its base. Its symmetry term has the identical form `2a_kin/(1+κA^(−1/3))·D(D+2)/A` in production arm_4, so the same replacement is made there.

The pieces are additive and act on disjoint terms. C1's minimum does not depend on C2, C3 or D1. So the order of stacking does not matter, and no cross term is introduced. **Nothing is re-optimised in the combined arm.**

## 3. Outputs (fixed now)

Side by side with the recomputed arm_4 reference (which must equal the production witness to 10⁻⁶⁰):

- Binding: 2,548 median and mean %, by `A` band (`< 56`, 56–149, 150–209, `≥ 210`).
- `Q_β⁻`: 1,013 unified and 1,009 canonical medians (%, keV); odd-A, ee→oo, oo→ee and near-magic medians; signed medians (keV) per class.
- `Q_α`: 1,051 median; `A ≥ 150`, 150–179, 180–209, `≥ 210`; signed medians (MeV) per band.
- Rest mass 2,548 median % (the composite mass, as in production).
- The list of winners and non-winners, with the metric values that decided each.

## 4. Expected outcome and refutation

- **Expected.** Each winner's target band keeps most of its own gain, because the pieces act on disjoint terms. The headline medians move by less than the sum of the band gains.
- **Refuted (reported, not tuned) if** the combined arm's value on any winner's target metric is worse than arm_4's.
- Nothing is promoted. The production row stays arm_4 until the owner answers the card *"promote to production?"*.
