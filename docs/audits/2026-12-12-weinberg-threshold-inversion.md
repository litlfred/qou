# Inverting the two-stage Weinberg threshold (M_R, M_U) from derived couplings

Bean `qou-mr0u`. Preregistration: `computations/standard_model/PREREGISTRATION_weinberg_threshold_inversion.md`
(written before the first run). Probe: `weinberg_threshold_inversion_probe.py`; witness
`weinberg-threshold-inversion.witness.json`. Scope: (a), a negative on identification; the construction itself is exact.

## Literature first
Fixing the two scales of a left-right model from low-energy couplings is the standard matching
programme (Mohapatra and Senjanovic; Chang, Mohapatra and Parida on LR unification; Amaldi, de Boer and Furstenau
for the leading-log two-loop step already in the repo). The new element here is only that all three inputs are
QOU-derived, so nothing is measured.

## Construction
At one loop the inverse couplings are linear in L_IR = ln(M_R/M_Z)/2pi and L_UV = ln(M_U/M_R)/2pi. With
alpha_em^-1(M_Z) (QOU internal, 128.505), alpha_s(M_Z) (upward-RG witness, 8 arms) and alpha_U^-1 (Kashaev
42.276; backup T_ew 41.765) the system is a 2x2 linear solve. No menu, no selection, no root finder.
sin^2 theta_W(M_Z) is then a prediction.

## Results (120 rows: 2 alpha_U x 8 alpha_s arms x 3 LR models x N_H in {1,2})
1. **Existence.** All 120 rows give M_Z < M_R < M_U.
2. **M_U does not depend on the LR model or N_H.** Colour has the same one-loop slope above and below M_R, so
   ln(M_U/M_Z) = 2pi(alpha_U^-1 - alpha_s^-1)/7 exactly. Kashaev: M_U = 1.11e15 to 1.42e15 GeV over the alpha_s arms
   (primary 1.363e15), exponent k_U = 20.63 to 20.80. T_ew: 7.0e14 to 9.0e14 GeV. The menu value Lambda_EWB = 2.14e15 GeV is 1.5x
   to 1.9x away, and no menu scale lies within 5% of any row (0 of 120, both M_R and M_U).
3. **M_R depends on the LR content**: 5.2e12 GeV (triplet, N_H = 2) to 2.4e14 GeV (bidoublet, N_H = 1) at the primary point.
4. **Integer test (R2).** 0 of 120 rows hit an integer k_U within 0.05. The 10 k_R hits are one cell
   (Kashaev, triplet, N_H = 2, k_R = 16.956, independent of the alpha_s arm) counted ten times, so 1 independent hit in 12 cells,
   against 1.2 expected by chance.
5. **Prediction check (comparison boundary only).** Predicted sin^2 theta_W(M_Z) = 0.2103 to 0.2209 at the primary point, against
   0.23122 +- 0.00004 (pulls -259 to -521 sigma). The previous two-loop shift bound is 0.0014, so one-loop truncation does not explain it.

## Verdict
The inversion is determined and exact, but it identifies no menu scale, and the predicted sin^2 theta_W misses by 0.010 to 0.021.
So no principled construction of (M_R, M_U) from derived couplings reproduces the existing 96-pair table. This is a scope-(a)
negative on the construction at one loop with these three inputs. It does not exclude a two-loop inversion or other inputs.
Nothing is wired. Any row from this inversion would be Conditional on one-loop LR matching and the Kashaev alpha_U.

## Contamination to note
The earlier line "closes sin^2 theta_W to 0.0005" (triplet, N_H = 2, k = 14 with Lambda_EWB) is a menu selection; the inversion
puts the same model at 0.2207 to 0.2214 with M_U 1.1e15 to 1.4e15 GeV, so that closure is not stable under the free inversion.

## Open options (not run)
 - two-loop leading-log inversion (needs a fixed-point iteration, which the repo's no-root-finder rule excludes unless done in closed form);
 - alpha_U from other derived arms; threshold matching at M_Z (on-shell to MS-bar) is not in the inputs.
