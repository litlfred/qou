# α_s(M_Z): where the −2.37σ of the scored row comes from (preregistered, 2026-12-27)

## Question
The scored row (ACCURACY.md, "Strong coupling α_s(M_Z) & α_s(m_τ)", Selected, note [18]) reports 0.115863 against PDG 2024 0.1180(9), a pull of −2.37σ. Its producer is `computations/standard_model/strong_coupling_upward_rg_probe.py`, published arm `dressed_pure_q0_thresholds`. The IR anchor is Λ_MS^(3) = 327.34 MeV, which is −0.27σ against FLAG (332 ± 17 MeV). The anchor is therefore not where the pull comes from. This probe asks which of the producer's two transport choices carries the pull, and whether either choice is fixed by the corpus or by the literature.

## Literature (read first)
- **Thresholds.** In the MS-bar scheme a heavy flavour is decoupled at a matching scale μ_th, and the matching coefficients contain ln(μ_th²/m_Q²), where m_Q is the heavy quark's MS-bar mass. Bernreuther–Wetzel 1982; Chetyrkin–Kniehl–Steinhauser 1998 (hep-ph/9706430); Schröder–Steinhauser 2006; PDG 2024 QCD review §9.4. The constants this producer uses (2-loop −11/72 and the 3-loop c₃ with n_l) are the coefficients at **μ_th = m_Q(m_Q)**. Inserting them at μ_th = m_τ(q₀) and [3]_{q₀} m_τ(q₀) with no logarithm is the same as asserting m̄_c(m̄_c) = m_τ = 1.777 GeV and m̄_b(m̄_b) = [3]_{q₀} m_τ = 5.409 GeV. That is a statement about the quark masses, not a choice of scheme. The corpus's own values are m̄_c(m̄_c) = 1.2757 GeV and m̄_b(m̄_b) = 4.17579 GeV (ACCURACY.md rows, both Selected).
- **Truncation.** PDG and every running code (RunDec, CRunDec) evaluate at the highest order available. The midpoint of a 2-loop and a 4-loop value is not an estimate of the sum: the series converges, and the 4-loop to 5-loop step at M_Z is about 1e-4 or less (Baikov–Chetyrkin–Kühn 2017; Herzog et al. 2017). The 2-loop result is a coarser truncation, not an equally valid arm.

## The run
This is a throwaway call into the producer's own `_evaluate_upward_flow_arms`, with Λ^(3) = 327.34 MeV (the published dressed anchor, unchanged), M_Z(q₀) and m_τ(q₀) from the producer, and thresholds set to the corpus's own m̄_c(m̄_c), m̄_b(m̄_b). The arm is the 4-loop RunDec one with 3-loop decoupling.

## Predictions (stated before the run)
Prior knowledge: the committed witness already holds the same Λ^(3) run at PDG thresholds (1273, 4183 MeV). At 4 loops it gives 0.118246, +0.27σ. With pure-q₀ thresholds the 4-loop value is the top of the published bracket, about 0.11673. These numbers are known, so this run checks the attribution and the corpus-threshold arm. It is not a blind test.
- **P1:** the corpus thresholds at 4 loops give α_s(M_Z) = 0.1182 ± 0.0003, a pull between −0.1σ and +0.6σ. Falsified if outside 0.1179–0.1185.
- **P2 (attribution):** of the published −0.0021 (−2.37σ), about −0.0015 (−1.7σ) comes from placing the thresholds at m_τ and [3]m_τ, and about −0.0008 (−0.9σ) from averaging in the 2-loop value. The two shares add to the total within 0.0002.
- **P3:** the result moves by less than 0.0001 per 10 MeV change in m̄_c or m̄_b, so it does not hinge on those two Selected values to the precision quoted.

## Limits stated in advance
- The corpus's m̄_b is computed by running with an α_s mid value (`heavy_quark_unification_rg`, arm `type_b_alpha_s_mid`). The quark masses and α_s are therefore a coupled system, and this run does not iterate it to a fixed point.
- m̄_c and m̄_b are Selected rows, so this arm stays Selected. It does not become Derived.
- 5-loop running is not implemented; the literature puts it at the 1e-4 level.
- Nothing is wired. Any change to the scored arm goes to the owner on a card.

## Result (run 2026-12-27, after commit 775fe848d8; predictions not edited)
This was a throwaway call into the producer's `_evaluate_upward_flow_arms` at the producer's working dps, with Λ^(3) = 327.342 MeV, M_Z(q₀) = 91056.54 MeV and m_τ(q₀) = 1776.969 MeV. No file was written.

| thresholds (m̄_c, m̄_b) | 4-loop | 2-loop | 2L/4L midpoint |
|---|---|---|---|
| pure q₀ (1777, 5409 MeV), the published arm | 0.116730 (−1.41σ) | 0.114996 | **0.115863 (−2.37σ)** = the scored value |
| corpus (1275.7, 4175.79 MeV) | **0.118243 (+0.27σ)** | 0.117061 | 0.117652 (−0.39σ) |
| PDG (1273, 4183 MeV) | 0.118246 (+0.27σ) | 0.117070 | 0.117658 (−0.38σ) |
| corpus, m̄_c + 10 MeV | 0.118218 | — | — |
| corpus, m̄_b + 10 MeV | 0.118238 | — | — |

- **P1 held:** 0.118243, +0.27σ, inside 0.1179–0.1185.
- **P2 held for the shares.** Averaging in the 2-loop value accounts for −0.00087 (−0.96σ): midpoint 0.115863 against 4-loop 0.116730 on the same thresholds. Placing the thresholds at m_τ and [3]m_τ accounts for −0.00151 (−1.68σ): 0.116730 against 0.118243 at 4 loops. The sum clause was mis-specified. The shares add to −0.00238, against a total gap of −0.00214. The difference, +0.00024, is the corrected endpoint sitting at +0.27σ rather than at 0. The clause should have been stated against the corrected endpoint, not against the measured value.
- **P3 held:** a 10 MeV change moves α_s(M_Z) by −2.5e-5 for m̄_c and −5e-6 for m̄_b.

**Reading.** The −2.37σ is not in the model's Λ^(3), which is −0.27σ against FLAG. It comes entirely from the published arm's two transport choices. Both run against standard QCD as the literature states it: the thresholds stand in for quark masses the corpus already gives differently, and a 2-loop value is averaged with a 4-loop one. With the corpus's own quark masses at the highest order implemented, the same Λ^(3) gives 0.11824, +0.27σ. The arm stays Selected, because both quark masses are Selected rows and the system is coupled (see the limits above). Nothing is wired. Changing which arm the table publishes is the owner's call.
