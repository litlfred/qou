# Weinberg threshold class: premise by premise, Conditional → Derived (beans qou-mr0u, qou-d69e, qou-w5e5)

Date 2026-12-13. Owner, verbatim: "ask siblings to pursue threads to close condtional->derived", and
"we will also need to distinguished between "condtional" vs "identification" ... it's not a lean
provable assertion. its a term defintion ... but we need to be careful". Scope: the class
`TwoStageWeinbergThresholdRGClass`, the k = 14 Fit `M_R = M_Z (q0^2 - 1)^-14`, and the accuracy row
`ew_cartan_sin2tw_boundary` (blocker `alpha_1 = alpha_2`, audit PR #14074 §6). No measured value enters
any proof.

## Literature first
One-loop running and its matching: Georgi-Quinn-Weinberg 1974; Machacek-Vaughn 1983 (beta coefficients);
Amaldi-de Boer-Furstenau 1991; Mohapatra-Senjanovic 1975/1980 and Chang-Mohapatra-Parida 1984 (two-stage
left-right). Fixing the two scales from low-energy couplings by a linear solve is the standard matching
programme; nothing new is claimed for the method.

## The class has no physical premise in its fields
Every field of `TwoStageWeinbergThresholdRGClass` is an equation "variable = one-loop formula". Any values
satisfy it once the variables are set to the formulas, so an instance at the physical point proves
nothing by itself (the existing `ℤ` witness shows this). The physics is in the inputs. Ledger:

| # | Premise | Status after this pass | Evidence |
|---|---|---|---|
| A | One-loop beta coefficients for given matter content | Cited (textbook) | Machacek-Vaughn; cleared forms in `sm_and_lr_cleared30_beta_identities` |
| B | `Tr(T3^2)/Tr(Q^2) = 3/8` on one generation | Derived (Lean) | `AnomalyFreeHyperchargeUniqueness`, `ElectroweakConditionalDischarge` §4 |
| C | `alpha_1 = alpha_2` at `M_U` | **Identification** (owner ruling 2026-12-13 13:56Z) | `boundary_crossing_unique`: the crossing scale is unique, so this can serve as the definition of `M_U` |
| D | `N_g = 3` | Conditional (S3 premise, beans qou-x4qm, qou-gen3) | gap register S3 |
| E | `N_H = 2` below `M_R` (Type-B two-channel Higgs) | Named choice (#13260) | not derived here |
| F | Left-right group above `M_R` and its scalar set (bidoublet / doublet D-parity / triplet) | Named choice | conjecture block says "remain open" |
| G | The scale pair `(M_R, M_U)` | **Forced, not free** | `twoStage_scales_linear_system`, `twoStage_scales_unique` (below) |
| H | `k = 14` in `M_R = M_Z (q0^2 - 1)^-14` | **Fit; superseded by G** | picked from the menu {Markov², 12, 14, 15} by closeness to sin^2 theta_W (`weinberg_two_stage_chiral_threshold_probe.py`) |
| I | `M_U = Lambda_EWB` | Menu choice; superseded by G | PR #13905 |
| J | Inputs to G: `alpha_U`, `alpha_EM(M_Z)`, `alpha_s(M_Z)` | Their own statuses (Kashaev `alpha_U` Conditional; derived `alpha_EM`; upward-RG `alpha_s` arms) | PR #13905 |

## New Lean (sorry-free, lean-direct exit 0; axioms propext, Classical.choice, Quot.sound)
- `twoStage_scales_linear_system`: inside the class (same `N_g` on both sides),
  `invA3 - inv_aU = B3 (t_UV + t_IR)` and `3 invAEM - 8 inv_aU = C_UV t_UV + C_IR t_IR`, with
  `C = 5 B1 + 3 B2`.
- `twoStage_scales_unique`: over a domain, with `B3 (C_IR - C_UV) ≠ 0` the pair `(t_UV, t_IR)` is unique.
- `twoStage_det_triplet_nh2`: for 3 generations, `N_H = 2`, triplet content the determinant is `-75600`.
- `boundary_crossing_unique` (`WeinbergPeriodFamilyReduction.lean`): the `alpha_1 = alpha_2` scale is unique
  when `b1 - b2 ≠ 0`.

## Consequence
Once `alpha_U`, `alpha_EM(M_Z)`, `alpha_s(M_Z)` and the content (D, E, F) are fixed, `M_R` and `M_U` are
determined. So premise H (k = 14) cannot become Derived. It is either equal to the forced value or the
instance does not exist. PR #13905 solves this system on derived couplings. In the triplet, `N_H = 2` cell
with the Kashaev `alpha_U` it gives k_R = 16.956, and the other cells are not integers. So the derived
replacement for k = 14 exists, and with it sin^2 theta_W(M_Z) becomes a prediction: 0.210 to 0.221 at one
loop and 0.2246 at best at two loops, against 0.23122. That is a scope-(a) negative. The Conditional row
therefore cannot be promoted to Derived with a matching value. The most it can become is
"Derived scales, named choices E and F, prediction misses by 3-9 %".

## Identification vs conditional (owner's distinction) for `ew_cartan_sin2tw_boundary`
- B is a theorem (a trace ratio).
- C is not a Lean-provable assertion. It says what `M_U` *is*: the scale at which hypercharge and
  `SU(2)_L` are normalised by one trace form. `boundary_crossing_unique` shows the definition picks at most
  one scale. Read this way, `sin^2 theta_W(M_U) = 3/8` is Derived (B) at a defined scale (C), and the
  row's open content is entirely where `M_U` lies (G and J), i.e. the running.
- The care the owner asked for: an identification must not carry predictive weight. Under this reading the
  3/8 boundary predicts nothing about `M_Z` until `M_U` is located by G, and G misses. So relabelling C
  as an identification does not make the M_Z comparison Derived. Proposed on an owner card; not applied.

**Ruled 2026-12-13 13:56Z (owner card, option "Identification").** `alpha_1 = alpha_2` at `M_U` is a
term definition of `M_U`, not a conditional premise. Consequence: the 3/8 value at `M_U` is Derived
at a defined scale (`boundary_crossing_unique` makes the scale unique). The `M_Z` comparison of
`sin^2 theta_W` stays Open, because locating `M_U` from the derived couplings misses (PR 13905).
