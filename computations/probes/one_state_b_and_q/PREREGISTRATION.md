# Preregistration: one state for binding and for the β⁻ / α Q steps

**Date:** 2026-12-07 · **Bean:** qou-s1gi (milestone qou-mfx1), gap 5 ("one nucleus is read in two states") · **Scope:** (a) comparison probe; production unchanged, nothing wired, nothing fitted · Committed before any number of this probe is computed.

## Question
On the carried base C\* (strong-fixes probe: F1 Markov like/p–n ratio + F2 one word order; TF edge shares; octahedra OV-any; site-sum Coulomb; shell on the result; minus the Pauli ladder), the strong part is read in one placement state for binding (arranged ground state) and in another for the β⁻ step (S_A average). For the owner's choice of ONE state, score binding B, the β⁻ Q and the α Q with **the same state in all three**, i.e. Q is computed from the arm's own B table:

* Q_β⁻(Z, N) = Q_n + B(Z+1, N−1) − B(Z, N), Q_n = m_n − m_p − m_e (the constant of PR #12867's `beta_conversion_charge_symmetric/probe.py`, comparison side; it is common to every arm and cancels between arms);
* Q_α(Z, N) = B(Z−2, N−2) + B_AME(⁴He) − B(Z, N) (convention of `alpha_q_structure/diagnose.py`: ⁴He is not in the model's set, so the measured ⁴He binding is used and the score isolates the parent–daughter step).

## The observable and the states
For a nuclide (A, Z) and a proton placement s on the A-site ball, S(s) = Σ_edges share_TF · (b if mixed else b·R) + W_F·#mixed faces + W_T·#(2p2n) tetrahedra + W_H·#hinges (production weights; b = b_pair; R = R_F12 = 0.934654… from `strong_fixes_isoscalar/slot1_variants.py`). The rest of B (rest, octahedra, Coulomb, shell, ladder) does not depend on s. A **state** ω_{A,Z} is a probability measure on placements with Z protons, and the arm's strong part is ω(S).

* **(G) arranged ground state:** ω = δ at the best placement found by PR #12901's swap search (`strong_ground_state_placement/probe.py: ground_state`, start `p_pref`), run with the C\* weights; re-scored exactly with mpmath.
* **(E) S_A ensemble:** ω = uniform on all C(A, Z) placements; ω(S) exact by hypergeometric probabilities (`strong_avg` with the C\* weights).
* **(H) hybrid (a Reading):** H(A, Z) = S_G(A, Z0) + S_E(A, Z) − S_E(A, Z0), Z0 = ⌊A/2⌋; S_G(A, Z0) computed by the same search where (A, Z0) is not in the set. H is a number per nuclide, not a priori the expectation of a state; check R below asks whether it can be one.
* **(T) thermal (Gibbs/KMS) ensemble:** ω_τ(s) ∝ exp(S(s)/τ_A), with τ_A fixed by the corpus as the **Pauli ladder level spacing** τ_A = d_A · ε_F^{fcc} · g(A), d_A = 8/(3A) (`pauli_ladder_conditional.ladder_shift`; ε_F^{fcc} and g = `one_density_probe.g_yukawa` as in `strong_light_pauli`). No temperature is fitted; no other τ is scored. Limits: τ → ∞ is (E), τ → 0 is (G). Evaluation: exact enumeration when C(A, Z) ≤ 200,000; otherwise Metropolis on proton–neutron swaps, started at the (G) placement, fixed seed 20261207 (per-nuclide seed = 20261207 + 1000·A + Z), 100 burn-in sweeps + 400 measured sweeps (one sweep = A proposals), standard error by 20 batch means. Literature frame: `docs/audits/2026-12-07-kms-versus-uniform-state-literature.md` (the uniform state is the β = 0 KMS state, the Haar state is β = 1 for the modular dynamics; that audit is about the weak vertex and does **not** fix a placement temperature, so the ladder spacing is this probe's choice, made here before any number).
  *Feasibility rule:* if a timing run (which prints no physics number) projects more than 90 minutes on 4 cores for the full set, T is scored on the fixed subset of all nuclides with A ≤ 60 or A ∈ {96..104, 204..212} and their β/α partners inside the subset, and is reported as a subset.

## Checks and predictions (no bar decides production; this is a table for the owner's card)
* **K0 (reproduction):** the probe's S at `p_pref` reproduces C\*'s B (`strong_fixes_isoscalar/binding-by-arm.json`, arm `B0+F1+F2`) to < 1e-6 MeV on every nuclide.
* **K1 (Lean, by construction):** for any single B table, the β⁻/α decay square commutes, Q_β⁻(Z, N) + Q_α(Z+1, N−1) = Q_α(Z, N) + Q_β⁻(Z−2, N−2); a two-table reading (β from one table, α or B from another) breaks it by a stated defect. Check numerically that the two-state reading of the earlier audits (B and α from G, β from E) has a nonzero defect (report its median |·|).
* **R (is H a state?):** for each nuclide, H is the expectation of some state iff min_s S ≤ H ≤ max_s S (Lean). Report the fraction of nuclides with H > S_G (H above the best placement found). Prediction: > 50 % of nuclides with Z ≠ Z0 (the arranged count has a cusp at N = Z, the average does not).
* **Predictions per arm** (B = median |ΔB|/B over 2,542; Qβ = median |ΔQ|/Q over the transitions of `beta_conversion_charge_symmetric/per_transition.json` with both members in the set; Qα = median |ΔQ|/Q over α parents with Q_α^AME > 0.5 MeV and both members in the set):
  * P-G: B < 4 %; Qβ > 40 %.
  * P-E: B > 20 %; Qβ < 35 %; Qα worse than G's.
  * P-H: B within 1 point of G; Qβ equal to E's exactly (the β step is E's, `hybrid_step`).
  * P-T: B within 1 point of G and Qβ within 5 points of G (at heavy A τ_A ≈ 0.4–0.5 MeV is far below the per-swap gains, so T ≈ G there; it does not reproduce E's β step).
  * P-one: no arm that is a state (G, E, T) has both B < 5 % and Qβ < 30 %.
* Also reported: median |ΔQ| in MeV, signed medians, band medians (A ≤ 16, 17–56, 57–150, ≥ 151), and for T the median batch-means SE of ω(S) and the count of nuclides where the chain found S > S_G + 1e-6 MeV (search-quality check on G).

## Rules
mpmath for every reported number (float64 only inside the search and the Metropolis chain; every reported ω(S) for G is re-scored in mpmath; T's sample means are float64 with their SE). Precision via `set_compute_dps`. No polyfit / lstsq / linspace / argmin. No measured value in Lean. AME2020 is the comparison side only. Nothing wired.
