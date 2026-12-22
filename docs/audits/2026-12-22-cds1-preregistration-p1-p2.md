# qou-cds1: preregistration of probes P1 and P2 (2026-12-22)

On 2026-12-22 the owner chose *"Preregister and run both"* on the card that offered the plan in
[the literature pass](2026-12-22-cds1-literature-pass-and-probe-plan.md). This file fixes each
definition, check and pass bar **before any probe code exists**. It is committed on its own,
and the probe follows in a later commit. Nothing below may be changed once a number has been seen.

## Common frame (fixed)

- Hecke generators in the Jimbo normalisation: s_i² = h s_i + 1, eigenvalues q and −q⁻¹, h = q − q⁻¹,
  [2] = q + q⁻¹.
- For any normalised linear functional τ on H₃, the label-C reading
  (`QBetaChiralityReduction.lean`; `computations/qbeta/qbeta_label_c_quantum_trace_probe.py`) gives
  Q_β = (h[2]/2) · y · E₀, with y = τ(J), J = (s₁ + s₁⁻¹)/[2]. Since χ₃(J) = 1, χ₁₁₁(J) = −1 and
  χ₂₁(J) = 0, this is y = y₃ − y₁₁₁.
- q₀ is the proton pin, `qou_substrate.constants.q_at()`, and m_e comes from the CODATA 2022 registry.
- E₀ has two columns, both fixed now:
  - **production (primary):** E₀ = m_e / (q₀(q₀ − 1)) / (1 − ħ_q²), with ħ_q = 1 − 1/q₀. This is the
    `E0_tower` form of `computations/qbeta/e0_pole_in_decay_probe.py`.
  - **order zero (second column):** E₀ = m_e / (q₀(q₀ − 1)).
- The comparison value is Q_β from the `codata_constants` registry. It is used for comparison only
  and never enters a definition.

## P1: the symmetrising trace τ₀

- **Object:** τ₀(T_w) = δ_{w,1} on the standard basis of H₃ (Geck–Pfeiffer ch. 7–8), so
  τ₀ = Σ_λ χ_λ / s_λ.
- **Computed:** the 6-dimensional regular representation of H₃, exactly over ℚ(q) (sympy).
  - τ₀(x) is the coefficient of T_1 in x.
  - The central idempotents E_λ come from Lagrange interpolation in the full twist Δ² = (s₁s₂s₁)².
  - y_λ = τ₀(E_λ)/d_λ² = 1/s_λ.
  - The score is y = τ₀(J).
- **Exact checks (all must pass):**
  - The Hecke and braid relations hold in the regular representation.
  - Σ_λ d_λ y_λ = τ₀(1) = 1.
  - τ₀(T_w) = 0 for all five w ≠ 1.
  - τ₀(J) = y₃ − y₁₁₁ computed from the E_λ route.
  - At q = 1, y_λ = d_λ/6, the symmetric-group regular trace.

## P2: the q-Clebsch–Gordan path through isospin 3/2

- **Representations:** U_q(sl₂) irreps V_j in the standard orthonormal basis, with
  E|j,m⟩ = √([j−m][j+m+1]) |j,m+1⟩, and symmetric q-numbers [n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹).
- **Coproduct:** the symmetric one, Δ(E) = E ⊗ q^{H/2} + q^{−H/2} ⊗ E and the same for F, with
  Δ(q^{H/2}) = q^{H/2} ⊗ q^{H/2}. Coupled states are found as the kernel of Δ(E) followed by normalised
  Δ(F) steps, with the Condon–Shortley sign. For real q > 0 the coupling matrix is then orthogonal.
  Kirillov–Reshetikhin (1989) give the closed forms for these coefficients.
- **The path:**
  - Step 1: the nucleon n = |½, −½⟩ couples with one T₊ step of the isospin-1 current, |1, +1⟩, into
    the intermediate |J, +½⟩.
  - Step 2: the intermediate |J, +½⟩ decouples to the proton p = |½, +½⟩ with the current component
    |1, 0⟩.
  - Weight: W_J = |C_q(½,−½; 1,+1 | J,+½)|² · |C_q(½,+½; 1,0 | J,+½)|².
- **Scored:** W_{3/2} alone, as y. The weak current makes one T₊ step through the isospin-3/2, or (3),
  block. W_{1/2}, the isospin-½ path, is reported and never scored.
- **Exact checks (all must pass):**
  - For fixed (m₁, m₂), Σ_J |C_q|² = 1 over ℚ(q), for both steps.
  - At q = 1, every coefficient equals the classical SU(2) Clebsch–Gordan coefficient.
  - Δ respects the U_q(sl₂) relations on V_½ ⊗ V_1.

## Pass bars (fixed)

- **Primary pass**, per probe: |Q_β^pred / Q_β^CODATA − 1| ≤ u² = 7.3 × 10⁻⁵, in the production-E₀
  column.
- **Reported, not a pass:** within 1 %, and the order-zero column.
- **Pre-stated q = 1 expectations:**
  - P1: y = τ₀(J) = −h/[2], since τ₀(s₁) = 0 and s₁⁻¹ = s₁ − h. So y → 0 at q = 1.
  - P2: classically W_{3/2} = (1/3)·(2/3) = 2/9, against the target y ≈ 0.889.
  - Neither expectation is a result until the probe computes it.
- **A miss** is a scope-(a) negative for that object, recorded in the bean.
- **What would not count:** forming a combination of P1, P2 or W_J after seeing the numbers, or
  adding a power of q, a rescaling, a cut or another path. A hit would be a conjecture with a tracking
  bean, and never a proved result until a Lean statement is written and checked.
- **Output:** one witness, `computations/qbeta/qbeta-cds1-p1-p2.witness.json`, written by
  `computations/qbeta/qbeta_cds1_p1_p2_probe.py` at 50 digits.

Preregistered in https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg (bean `qou-cds1`).
