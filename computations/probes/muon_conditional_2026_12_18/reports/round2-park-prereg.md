# Round 2 preregistration: Park's exact torsion formula specialised to 4₁

Written 2026-12-18 **before** the closed-form prediction below was evaluated to high precision or compared with `attackA/tp.json`, `attackA/tm.json`.

**Disclosure.** The round-1 constants c₊ ≈ −1.01296, c₋ ≈ +1.01463 and the tail envelope ≈ e^{−0.53N} are printed in `attackA-torsion.md`, which I read first. The spin-structure ↔ theta-characteristic assignment below was fixed by the modular-consistency argument in §2 before I estimated anything. After fixing it I did a two-digit mental estimate (η ≈ e^{−πτ/12}, θ₁₀ ≈ 2e^{−πτ/4}), which agreed to about 1 %. No alternative assignment was evaluated. The high-precision check (≥ 50 dps) has not been run.

## 1. Statement used (Park, arXiv:1712.08270, Geom. Topol. 23 (2019), Thm 5.1, odd symmetric powers)

For a cusped hyperbolic M₀ with cusp tori T_i, an **acyclic** spin structure, ρ^k = Sym^k ∘ (SL₂ℂ lift of the holonomy fixed by the spin structure), and n ≥ 2:

  |T(M₀, ρ^{2n−1}) · ∏_i θ₀₁(0, τ_i) η(τ_i)^{−1}|^{−1} = |exp((1/π)(n² − 1/12)·𝕍(M₀)) · G_n(M₀)|,

with:
- θ₀₁(z, τ) = Σ_n exp(πi n²τ + 2πi n(z + 1/2));
- η(τ) = e^{2πiτ/24} ∏_{m≥1}(1 − e^{2πimτ});
- τ_i = v_i/u_i, the cusp modulus of (m_i, l_i), Im τ_i > 0;
- G_n = ∏_{m≥n} R(σ_{−(2m+1)}, m + 1/2) = ∏_{[γ]} ∏_{m≥n} (1 − q_γ^{m+1/2}), with q_γ = e^{−(ℓ_γ + iθ_γ)} and the half power fixed by the spin lift;
- Park normalises the basis so that ε_{m_i} = −1, where ε = sign of the trace of the lift.

These hypotheses were read from the arXiv PDF through a fetch tool, which returned quoted statements, not the PDF itself.

The even-power companion (Thm 1.1) has (1/π)(n² − n + 1/6) and the factor ∏η(τ_i)². It is not needed here, because the data are even-dimensional, so the power N − 1 is odd.

## 2. Specialisation to 4₁ (the derivation, fixed now)

- **Dimension.** N = dim = 2n, so k = 2n − 1 = N − 1. Then (1/π)(n² − 1/12) = (3N² − 1)/(12π) = (N² − 1)/(4π) + **1/(6π)**. The polynomial part is exactly Vol·(N² − 1)/(4π) + Vol/(6π), with no linear term.
- **Sign convention.** The round-1 torsion is the Fox-numerator convention, the inverse of Park's and Menal-Ferrer–Porti's. So log|T_N^{ours}| = −log|T^{Park}| up to the ± sign ambiguity, which the absolute value removes. The Wada torsion of the 2-generator, 1-relator presentation equals the Reidemeister torsion of the exterior, since Wh(π₁) = 0.
- **Cusp data.** One cusp, τ = l/m = 2√−3: SnapPy gives shape 3.4641016151 i. The longitude lift has trace −2 for every lift of a knot's holonomy (ε_l = −1). The meridian has ε_m = +1 for lift + and ε_m = −1 for lift −. Both are acyclic, since the torus has no invariant vector unless ε_m = ε_l = +1.
- **Which theta function (forced by modular consistency).** Park states that the left side does not depend on the basis (m, l). Since |θ_{ab}/η| has weight 0, |θ_{ab}(γτ)/η(γτ)| is |θ_{a′b′}(τ)/η(τ)| with the characteristic permuted by SL₂(ℤ). The spin structure (ε_m, ε_l) is permuted in the same way:
  - T: (m, l) ↦ (m, l + m) sends ε_l ↦ ε_lε_m, and θ₀₁(τ + 1) = θ₀₀(τ).
  - S: (m, l) ↦ (l, −m) swaps the two signs, and θ₀₀ ↦ θ₀₀, θ₀₁ ↔ θ₁₀.

  The only assignment compatible with Park's θ₀₁ at ε_m = −1, and closed under S and T, is

  (ε_m, ε_l) = (−, +) ↦ θ₀₁, (−, −) ↦ θ₀₀, (+, −) ↦ θ₁₀, (+, +) ↦ θ₁₁ = 0 (non-acyclic).

  This is the standard fermion dictionary: a lift sign of + is periodic. The other assignment, with (−, −) ↦ θ₀₁, contradicts S-invariance, since (−, −) is S-fixed but θ₀₁ is not.

### Prediction P1: the constants in closed form

  c₊ = Vol/(6π) + log|θ₁₀(0, 2√−3)/η(2√−3)| = Vol/(6π) + 2 log 𝔣₂(2√−3),
  c₋ = Vol/(6π) + log|θ₀₀(0, 2√−3)/η(2√−3)| = Vol/(6π) + 2 log|𝔣(2√−3)|.

Here 𝔣, 𝔣₁, 𝔣₂ are Weber's modular functions (θ₀₀/η = 𝔣², θ₀₁/η = 𝔣₁², θ₁₀/η = 𝔣₂²), and Vol = Vol(4₁) = 2 Cl₂(π/3) = 2.029883212819307….

τ = 2√−3 is a CM point of discriminant −48, so 𝔣(τ)^{24} and 𝔣₂(τ)^{24} are algebraic integers (Weber class invariants). The constants are therefore

  **c± = Vol/(6π) + (1/12)·log(algebraic number)**,

so the log-algebraic part has no π and no η-transcendental left. The minimal polynomials are to be found by PSLQ/findpoly on the predicted values and checked against j(2√−3) through j = (𝔣^{24} − 16)³/𝔣^{24}. This is an identification of a closed form, not a fit.

Consequences fixed now:
- c₊ + c₋ = Vol/(3π) + log 2 − 2 log 𝔣₁(2√−3), using 𝔣𝔣₁𝔣₂ = √2.
- c₋ − c₊ = log|θ₀₀/θ₁₀|(2√−3).

### Prediction P2: the tail

  ε(N) := log|T_N^{ours}| − Vol(N² − 1)/(4π) − c± = log|G_{N/2}(4₁)| = Σ_{[γ]} Σ_{m ≥ N/2} log|1 − ε_γ e^{−(m+1/2)(ℓ_γ+iθ_γ)}|.

- The product runs over oriented primitive closed geodesics, so each unoriented geodesic counts twice: γ and γ⁻¹ have the same complex length.
- ε_γ = ±1 is the spin sign, read from the trace of the lift: tr ρ̃(γ) = ε_γ·2cosh((ℓ + iθ)/2), principal half-length.
- Lift − multiplies ρ̃(γ) by (−1)^{[γ]}, where [γ] ∈ H₁ = ℤ.

**Decay rate:** |ε(N)| = O(e^{−ℓ₀(N+1)/2}), with ℓ₀ = 1.0870701449957… (the shortest geodesic of 4₁; complex length 1.08707 ± 1.72277 i, from SnapPy). The rate is ℓ₀/2 = 0.5435 per unit N, with oscillation phase e^{−iθ₀(N+1)/2}, θ₀ = 1.72277.

**Lift-independence of the tail** holds iff every geodesic of length ≤ ~3 has even [γ]. To be read off, not assumed.

## 3. Pass criteria (fixed)

- **P1** passes iff |c±^{pred} − c±^{data}| ≤ 10⁻¹². The data constant is read at N = 60, where the round-1 analysis bounds |ε| < 10⁻¹³; I will also report it using the predicted ε(60) subtracted.
- **P2** passes iff the predicted G_n, summed over geodesics with ℓ ≤ L (L ≈ 6, chosen for convergence before looking), matches the data residual ε(N) for every even N with 10 ≤ N ≤ 60. The tolerance is 1 % of |ε(N)| or 10⁻⁴⁰, whichever is larger. For N < 10 the truncation error is reported, not judged.
- **Failure handling.** If P1 fails, I do not try the other theta characteristics to find one that fits. The failure is reported as-is and the derivation is re-examined.

## 4. Muon implication (only the four round-1 identifications C1–C4 of `attackA-prereg.md`, no new ones)

The relative corrections δ_i are recomputed with c± replaced by its closed form, at q₀ = 1.1099785827513808076, ħ = 1 − 1/q₀. They are compared with δ* = −2.112×10⁻⁷ (σ = 0.22×10⁻⁷). Expected from round 1: unchanged FAIL by 10⁴–10⁶, since the closed form only names the constant. For C3, the exact tail ε(N) at N = 10, 12 is reported in closed form (geodesic sum).
