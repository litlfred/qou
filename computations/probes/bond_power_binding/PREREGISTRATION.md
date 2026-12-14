# Preregistration: binding when the bond power is chosen by the twist exponent (m = 2) instead of the crossing count (m = 1). Pushed before running.

Owner, 2026-12-14 (exploratory): *what are the bonded binding/mass values when the bond power between two particles is chosen by the twist-exponent cost (m = 2) instead of the crossing count (m = 1)?* Background: `computations/probes/twist_exponent_ilp/PREREGISTRATION.md`, part 2 and "Why the bond power is two". Scope (a), exploratory: no result here enters a proof, a content block or a production producer. No fitting. q is the corpus pin `q_parameter.Q_50_DIGIT_STR`, read as the exact rational it is. Measured values (AME2020, `computations/data/ame2020.json`) appear only as a comparison column, never as an input.

## Step 1: where the bond power enters the corpus binding producers (research, done before this file)

- The dashboard-low path (`computations/mass_binding_dashboard.py`) evaluates every trace form from `tr_m_atom_zn` (`computations/tr_m_atom_via_transfer.py`) on the atom word `atom_braid_word_3A` (`computations/mass_at_3A_proper.py`). That word **does** carry a bond power: keywords `m_pp`, `m_pn`, `m_nn` (default 1), which repeat the single interface letter X = σ_{3k+2} + d (d = 0 for p-p, −h for n-n, −h(1/2 − δ/4) for the colour-weighted p-n) m times. No producer on the dashboard path passes anything but the default 1. The closed-form columns (`_bond_type_L`, `B_sym`, `B_qCLT_fac`, the writhe shift) hard-code one letter per bond: L = −ln(z + d) is the m = 1 case.
- The bond word of the twist-exponent ILP, B = σ₂σ₃⁻¹σ₁σ₂⁻¹ on two windows of bare particles V^k (V = σ₀σ₁⁻¹; `chain_reaction_cascade_probe.bond`), is a **different object**. It appears only in the collision / chain-reaction / twist-exponent probes, and no binding functional is ever evaluated on it.
- So the twist-exponent result (m = 2 for B) does not transfer to the production word by any theorem. Two readings are computed here, both stated as **model choices**:

**Model I (production word, interface power m).** The dashboard's atom word with m_pp = m_pn = m_nn = m, for m = 1, 2. Choice: the ILP's "m" is read as the multiplicity of the production interface letter. Nuclei: ²H (H₆) and ⁴He (H₁₂, chain p p n n, bonds pp, pn, nn).

**Model II (the ILP's own two-particle model).** Particles are bare V³ (the ILP's confined k = 3; no p/n distinction, no averaged letters) on 3-strand windows; free word W_free = ∏ V_i³; bonded word W(m) = W_free · ∏_bonds B_b^m. Choice: A = 2 is read as the "²H analogue" and the open chain A = 4 with three bonds, all at power m, as the "⁴He analogue". The ILP selected m = 2 only for A = 2; using it at A = 4 is an extrapolation and is stated as one.

## What is computed (both models, m = 1 and m = 2)

- tr_M(W) = Σ_λ y_λ χ_λ(W), convention D (y from `y_lambda_su_n_symbolic`, N = 2, ≤ 2 rows), χ_λ from `chi_general_word.chi_all_lambda_any` at **q = Fraction(Q_50_DIGIT_STR)**: exact rationals.
- α = E₀ (tower) = m_e / (q(q − 1)) / (1 − ħ²), ħ = 1 − 1/q, m_e = CAL-1 (`codata_constants.M_E_MEV`, read as an exact decimal). Same α as the dashboard default.
- **B_log = α · ln(tr_free / tr_bonded)**: the trace quantity `B_sym_exact` of the dashboard (the dashboard's headline `B_sym` adds a writhe normalisation, below 1e-3 MeV at ²H/⁴He, which is not defined for m ≠ 1 and is omitted here). The ratio is exact; the logarithm is the one non-exact step (evaluated to 60 digits in an `mp.workdps` context on the exact rational).
- **B_can⁰ = α · (tr_free − tr_bonded)**: exact rational.
- Mass: ΔM = M(m = 2) − M(m = 1) = −(B(m = 2) − B(m = 1)) for each form (the free masses are unchanged by m).
- Comparison column only: B_AME and σ from AME2020.

## Controls (if any fails, the run stops and nothing is reported)

- C1. Σ_λ y_λ f^λ = 1 exactly at n = 6, 12.
- C2. Model I at m = 1: exact tr_bonded and tr_free equal `tr_m_atom_zn(Z, N)` (mpmath, 50 digits) to 1e-40 relative, for ²H and ⁴He.
- C3. Model I: tr_bonded / tr_free equals ∏_bonds (a_m z + b_m) exactly, where X^m = a_m σ + b_m by σ² = hσ + 1 and z = q³/(q² + 1) (connected-sum multiplicativity, extended from m = 1 to m = 2). A failure of C3 is reported as a finding, not a stop.

## Predictions (committed before running)

Reasoned by hand from the closed form (Model I) and from the q = 1 permutation limit and the "why" log (Model II).

- **P1 (Model I, ²H).** B_log(m = 1) ≈ +2.86 MeV (the dashboard's value). At m = 2 the p-n factor is X² = (h + 2d)σ + 1 + d² with h + 2d = hδ/2 ≈ 0, so the factor is ≈ 1 + d² ≈ 1.011 > 1: B_log(m = 2) ≈ −0.05 MeV, **negative (unbound), |B| < 0.3 MeV**. B_can⁰ changes sign the same way, |B_can⁰(2)/B_can⁰(1)| < 0.05.
- **P2 (Model I, ⁴He).** B_log(m = 1) ≈ +8.8 MeV. At m = 2 the factors are pp: 1 + hz ≈ 1.13 (anti-binding), nn: 1 + h² − hz ≈ 0.92 (binding), pn ≈ 1.011; product ≈ 1.044: B_log(m = 2) ≈ −0.18 MeV, **negative, |B| < 0.3 MeV**. |B_can⁰(2)/B_can⁰(1)| < 0.1.
- **P3 (Model II, A = 2).** At q = 1, B is a double transposition in S₆ (χ_(5,1) = 1, cf. 0.96 in `why-bond-power-two.log`) and B² = 1. The SU(2) trace of a permutation is 2^{cycles − n}, so tr(m = 1)/tr_free ≈ 1/4 and tr(m = 2)/tr_free ≈ 1. Prediction: **B_log(m = 1) > 0 and between 3 and 9 MeV (≈ α ln 4 ≈ 5.9); |B_log(m = 2)| < 1 MeV, sign not committed; |B_log(1)| / |B_log(2)| ≥ 5.**
- **P4 (Model II, A = 4).** Same reasoning with three bonds: B_log(m = 1) between 10 and 25 MeV (≈ α ln 64 ≈ 17.6); |B_log(m = 2)| < 3 MeV; ratio ≥ 5.

In words: choosing the bond power by the twist exponent **removes the binding** in both readings: in Model I it turns ²H and ⁴He slightly unbound, in Model II it brings the bond back to near the identity. Against AME (2.2246 and 28.296 MeV) the m = 2 values are further from measurement than the m = 1 values.

## Outcome rule

Each of P1 to P4 is reported SUPPORTED or REFUTED separately, on the stated sign and size bounds. A prediction is REFUTED if any of its stated inequalities fails. No accuracy target against AME is used for the verdict: the AME column is context. The m = 1 vs m = 2 comparison does not adopt either value; nothing is wired.

## Literature

- Jones, V. F. R. (1987), *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. 126, 335–388: the Ocneanu/Markov trace and the property tr(xσ_n) = z·tr(x) used in C3.
- Hoefsmit, P. N. (1974), *Representations of Hecke algebras of finite groups with BN-pairs of classical type*, PhD thesis, UBC: the seminormal form behind the exact characters.
- Wenzl, H. (1988), *Hecke algebras of type A_n and subfactors*, Invent. Math. 92, 349–383: the weights y_λ, vanishing beyond N rows (convention D, N = 2).
- Corpus: `twist_exponent_ilp/PREREGISTRATION.md` (the m = 2 selection); `mass_at_3A_proper.atom_braid_word_3A` docstring (the per-bond product ∏(z + d) at m = 1, measured to 1e-60).

## Disclosure

Before this file was written, one feasibility call (`chi_all_lambda_any` on the Model I words for ²H and ⁴He at m = 1, 2, Fraction q) was run to check that exact characters return in under a second. No trace, binding or ratio was evaluated from it.
