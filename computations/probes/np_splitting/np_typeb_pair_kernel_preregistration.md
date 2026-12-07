# Pre-registration: the type-B boundary generator and Jucys–Murphy pair kernel

Date: 2026-12-03. Issue #10910. Written and committed **before** the probe
`np_typeb_pair_kernel_probe.py` exists.

## Proposal under test (external, unvetted)

Adjoin a boundary generator T₀ to the nucleon braid algebra, with a type-B quadratic relation
and the type-B braid relation T₀σ₀T₀σ₀ = σ₀T₀σ₀T₀. Form the multiplicative Jucys–Murphy
elements J₁ = T₀, J_{k+1} = σ_k J_k σ_k, and the pair kernel

    K = Σ_{a<b} Q_a Q_b (J_a J_b⁻¹ + J_b J_a⁻¹),  Q = diag(2/3, −1/3) per strand (u, d).

The proposal also suggests a quantum symmetric pair (coideal) origin for T₀.

## Set-up (corpus readout, audit `2026-11-21-neutron-heavier-sign.md` §25–§31)

Three strands, V = C², bit 0 = u. Jimbo Ř on sites (i, i+1) in the corpus convention
(`np_gaudin_pair_charge_probe.py`). T₀ = k ⊗ 1 ⊗ 1 with k a 2×2 matrix on strand 0.
Sector readout for a word X: E_s(X) = Tr(K_q Π_s 𝒦 X) / Tr(K_q Π_s X), K_q = diag(q, q⁻¹)^{⊗3},
s ∈ {p (two u), n (one u)}. Words X: the six H₃ basis words T_w and the ruled core
V³ = (σ₀σ₁⁻¹)³. All arithmetic exact over Q(q, parameters) (sympy); no float.

## Predictions

1. **T₀ is chosen, not forced.** The constant reflection equation with the Jimbo Ř has at least
   one continuous family of solutions. Prediction: every diagonal k = diag(a, b) solves it, so
   the type-B parameter Q (ratio of the two eigenvalues) is free. Non-diagonal solutions, if any,
   change the weight and are not compatible with the sector readout.
2. **Classical check.** At q = 1 with k = 1 every J is 1 and 𝒦 = 2 Σ Q_aQ_b: E_p = 0, E_n = −2/3,
   for every word.
3. **Word dependence.** With k = 1 (no boundary, type-A JM) at generic q, E_s(X) is NOT constant over
   the H₃ words: the JM weights are position-dependent, so the kernel does not commute with H₃.
   So the boundary generator is not what makes the kernel word-dependent.
4. **Q dependence.** With k = diag(Q, −Q⁻¹) (or the swap), E_n − E_p depends on Q
   non-trivially. No corpus result fixes Q: the type-B Markov trace (Geck–Lambropoulou) carries a
   free boundary parameter, and the coideal subalgebras of U_q(sl₂) form a one-parameter family.
   So any n–p number from this kernel would be a choice of Q, i.e. a fit if Q were tuned.
5. **Diagonal T₀ is a u/d label on strand 0.** A diagonal k with a ≠ b distinguishes u from d on
   the boundary strand by hand; it is the same kind of input as the hadron-level charge line of
   §31, not a derivation of it.
6. **No unit.** 𝒦 is dimensionless; nothing here supplies the energy or length scale missing from
   the EM term (Δ_EM −0.0375 MeV from the m_e/q² unit against ≈ −0.76 MeV needed). That gap is
   untouched.

## What would change the verdict

- If the reflection equation forced k up to scalar with a ≠ b fixed by q (e.g. Q = q^m), T₀ would
  be forced and Q derived. Then the prediction 1/4 fails and the kernel gives a parameter-free
  n–p number, to be reported with its sign.
- If E_s(X) is constant over all H₃ words at k = 1, prediction 3 fails and the boundary would be
  needed for word dependence.

Any match to a measured number after the fact is labelled post-hoc.
