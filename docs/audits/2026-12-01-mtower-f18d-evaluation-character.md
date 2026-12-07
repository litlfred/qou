# M_tower F18d: premise C's two remaining choices — the evaluation character is forced; R vs R₂₁⁻¹ reduces to P+

2026-12-01. Lead task. Owner rule (#10604): *"formalize first.... only reduce fittings from here on
out.. do not add"*. Pre-registered in `computations/probes/mtower/f18d_preregistration.md`.
- Lean: `computations/probes/mtower/f18d_evaluation_character.lean`. lean-direct exit 0, no sorry,
  standard axioms only (propext, Classical.choice, Quot.sound).

Probe only. No paper or production change. Nothing fitted.

## Set-up

Write Y = F ⊗ E. Then Fⁿ ⊗ Eⁿ = Yⁿ, so the quasi-R factor is a power series in the single element Y:

- Θ = Σ c_n Yⁿ, with c_n = q^{n(n−1)}hⁿ/P_n (unbarred);
- Θ̄ = Σ c̄_n Yⁿ, with c̄_n = (−h)ⁿ/P_n;
- P_n = P_{S_n}(q²).

The braid relation forces these coefficients (F18b and F18c).

The scalar slot is derived without using the braid. It is
f = h Σ_m ln(1 + x q^{−(2m+1)}), with coefficients e_n = 1/(hⁿP_n). Its ingredients are:

- the levels (FramingLevels.lean);
- log from extensivity (#10543);
- the factor sign, from P+ (#10554).

## (a) The evaluation character: DERIVED, given the scalar side

- Every character of ℂ[[Y]] is a point evaluation Y ↦ y.
- `fermionic_char` (all n): e_n = (−1/h²)ⁿ c̄_n.
  - So the unique linear functional that sends Θ̄ to E(x) for every x has ℓ(Yⁿ) = (−x/h²)ⁿ.
  - That functional is multiplicative, hence a character.
  - The n = 1 term fixes its scale; that term is the level K₀ = q⁻¹.
- `qweyl_no_char`: on the quantum plane UV = q²VU with q² ≠ 1, every character has χ(U)χ(V) = 0.
  - So the q-Weyl / Heisenberg-double evaluation cannot be the character. **REFUTED** as a route.
  - This is also why the F18 multi-slot Weyl symbol is only linear.
- **Verdict:** "−h²F⊗E ↦ x" is not a free choice. It is the only evaluation that makes the braid-forced
  operator coefficients and the independently derived scalar slot agree.

## (b) R vs R₂₁⁻¹ (polylog sign): REDUCED to P+

- `theta_inv_1..3`: Θ Θ̄ = 1 through order 3. So Θ̄ is the quasi-R factor of R⁻¹, i.e. R₂₁⁻¹ after the flip.
- `bosonic_char` (all n): b_n = (1/h²)ⁿ c_n, where b_n are the coefficients of 1/∏(1 − x q^{−(2m+1)}).
  - So Θ also has a character, Y ↦ x/h², onto the **bosonic** product.
  - Each orientation therefore has its own character: Θ̄ ↔ fermionic E = ∏(1 + xK_m), and Θ ↔ bosonic.
- `unbarred_not_char_on_E`: pairing Θ with OUR E would need μ₀μ₂ ≠ μ₁² (when q² ≠ 1). That is not a
  character. The pairing is rigid.
- So **R vs R₂₁⁻¹ ⇔ fermionic vs bosonic ⇔ the polylog sign.**
  - It is selected by P+, which the owner adopted; the bosonic product turns negative past x = q₀
    (`bosonic_factor_neg`, #10554).
  - It is not new: it is the same choice as P+.
- The stretch principle and the vacuum form S do not select it. Both act on the x ↔ 1/x orientation,
  which is a separate choice; the F18 N3 Gaussian identity is the exact relation between the two
  orientations.

## What remains

Premise C has no choice left of its own. Its numbers are braid-forced (F18b and F18c), its evaluation
is forced (a), and its sign is P+ (b). The x ↔ 1/x orientation stays a separate named choice, as before.
