# F10n pre-registration: a hybrid (invariant + Cauchy–Schwarz-positive) fidelity, under the cluster ruling (no numbers)

Owner card "Record R*, research hybrid (Recommended)" (relayed by the lead). Owner ruling (new, relayed): **binding iff
κ_k = x_k(bound)/Π x_k(pieces) > 1, measured against the unlinked baseline.** Epic `qou-mfx2`. Committed BEFORE any
computation. Probe only; a result returns as a card. Anti-fit discipline as in F10m (any sign or orientation
coincidence is flagged, and nothing is selected by AME).

## Objects (k fixed; * the bar anti-involution of F10m)

- R*(W) = [k+1]^{2−n} J_k(W*W)/J_k(W)². Invariant under conjugation and both stabilisations (F10m, exact).
  No Cauchy–Schwarz bound; not in the base ring.
- R*_state(W) = ω̂_k(W*W)/ω̂_k(W)² with ω̂_k = J_k/[k+1]ⁿ, so R*_state = [k+1]^{2n−2}·R*. Conjugation-invariant.
  Under stabilisation (n ↦ n + 1) it changes by the UNIVERSAL factor [k+1]². It satisfies Cauchy–Schwarz
  (R*_state ≥ 1, i.e. x_state = 1/R*_state ∈ (0, 1]) **if** the *-form ⟨x, y⟩ = ω̂_k(x* y) is positive at q₀.
- Unlinked baseline of a nucleus with pieces W_1 … W_A: the split (side-by-side) word, on the same n = Σ n_i strands.

## Hypotheses and PASS/FAIL tests

- **H1 (positivity of the *-form):** is the Gram matrix ω̂_1(T_v* T_w) on H_3 (basis T_w, q₀) positive definite? Also
  check R*_state ≥ 1 on p, n, G, s₀s₁⁻¹s₀, s₀²s₁ at k = 1, 2, 3. PASS means Cauchy–Schwarz holds for the state
  normalisation.
- **H2 (split union):** R*_state(W_1 ⊔ … ⊔ W_A) = Π R*_state(W_i) and R*(⊔W_i) = [k+1]^{2−2A} Π R*(W_i). Exact check on
  the side-by-side words; Lean for the algebra.
- **H3 (the hybrid is the cluster ratio):** because bound and unlinked words have the same n, the strand factor
  [k+1]^{2n−2} cancels, and κ_k = R*(unlinked)/R*(bound) = R*_state(unlinked)/R*_state(bound). So κ_k is (i)
  conjugation-invariant, (ii) invariant under a stabilisation applied to bound and baseline together, and (iii) built
  from Cauchy–Schwarz-positive slot values x_state ∈ (0, 1] when H1 passes. Lean for the cancellation identity.
- **H4 (binding and ratios):** κ_1 per nucleus (²H, ³H, ³He, ⁴He), whole word, T1 and T2 couplers. ²H also at k ≤ 3
  (F7 engine). The cluster ruling's binding test is κ > 1. Chart-free ratios ln κ(A)/ln κ(²H) are reported first
  (AME 3.81, 3.47, 12.72), with M-level numbers after. Prediction: none.
- **Also recorded:** the tautological split R̂ = R*·C with C = R̂/R* (C carries all the presentation dependence;
  not new), and min(R*, 1/R*), a fold that is invariant and lies in (0, 1] but is not CS-derived, so it is a CHOICE.
