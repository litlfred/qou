# Tau from the C = σ₁σ₀ orbit with a paired Markov norm: a structural negative (2026-12-03)

Thread "Probe tau mass from H3 orbit". Probe: [`computations/probes/tau_word/c_orbit_paired_norm_probe.py`](../../computations/probes/tau_word/c_orbit_paired_norm_probe.py). Scope (b): the exclusion rests on a proved operator-norm invariant, stated in §2.

## Proposal tested

An external proposal put the three charged leptons on the orbit x_k = (σ₁σ₀)^k x₀ in H₃(q), k = 0, 1, 2, with mass m_k = tr_M(x_k x_k*) at q₀ (convention D, y₍₁₃₎ = 0), and read Koide's Q = 2/3 off the block weights. The success / failure / fit-only criteria were written before any tau comparison: success needed a rule with no free choice of x₀, normalisation or block weight.

## 1. The claimed facts are true (exact, all q)
- Content sum of [2,1] is 0. Δ² = (σ₀σ₁)³ is I on [2,1] and q⁶ on [3].
- On [2,1], C = σ₁σ₀ has characteristic polynomial λ² + λ + 1, so C³ = I₂ and χ₍₂,₁₎(C) = −1 for every q.
- Convention-D weights: y₍₂,₁₎ = q²/(q²+1)², y₍₃₎ = (q⁴+1)/(q²+1)², y₍₁₃₎ = 0.

## 2. Why the orbit fails (a bound, not a fit)
With the corpus star (word reversal, `HermitianSquarePositivity.lean`) the irreps are real symmetric, so
m(x) = tr_M(x x*) = Σ_λ y_λ ‖ρ_λ(x)‖²_F. Left multiplication by C stays inside each block, so
m(Cx) ≤ max_λ ‖ρ_λ(C)‖²_op · m(x). Exactly: ‖C‖²_op = q⁴ on [3] and q² on [2,1]
(C^T C has eigenvalues q², q⁻²). Hence, for every x₀:

  m₁/m₀ ≤ q₀⁴ = 1.518,   m₂/m₀ ≤ q₀⁸ = 2.304.

The comparison values are 206.8 and 3477. The "kernel exit" of Route B cannot happen: left multiplication
never moves weight between Wedderburn blocks, and the [1³] block has weight 0 and stays there.
With the mirror star σ ↦ σ⁻¹ it is worse: tr_M(C^k X C^{−k}) = tr_M(X), so all three masses are equal.

More generally a step word of length L has ‖ρ(w)‖² ≤ q^{2L}, so m_μ/m_e would need a step of at least
26 letters and m_τ/m_e at least 40 more letters than the electron. Choosing such words to match is a fit.
This agrees with `docs/audits/2026-11-27-tau-lepton-word.md` §Growth bound for the one-sided mass.

## 3. The Koide weight observation is already in the corpus
The 0.5054 : 0.4946 split is y₍₃₎ : 2y₍₂,₁₎. It is exact equipartition only at q = 1. For q > 1
Q_TL3(q) = (q²+1)²/(3(q⁴+1)) < 2/3, proved sorry-free as `tl3_strict_departure_from_two_thirds`
(`QOU/StandardModel/S3CirculantKoideTraceIdentity.lean`) and as `KoideQVersion.koide_pivotal`.
At q₀ it is 0.659538, 1.07 % below 2/3. Comparison only: solving that Q with m_e, m_μ gives
m_τ = 1655.2 MeV against 1776.86 (−6.85 %). The paper's τ row stays conditional on the fibre-trace
weight (owner ruling "Wait for F12"; `docs/audits/2026-12-01-tau-koide-wording-impact.md`).

## 4. Other mismatches with the corpus
- The mass in `def:mass-identity` is one-sided (∫_A of the braid, framing-corrected), not tr_M(x x*).
- The owner-ruled lepton words (2026-11-28) are e = σ₀σ₁σ₀, μ = σ₀⁴σ₁⁻¹, τ = σ₀²σ₁⁻¹σ₀σ₁⁻¹ (Whitehead).
  The orbit C^k·Δ gives σ₁σ₀σ₀σ₁σ₀ and σ₁σ₀σ₁σ₀σ₀σ₁σ₀, which have no inverse letters, so it is not that ladder.
- Koide's 2/3 is an empirical relation; nothing here uses it in a proof.

## Free choices the proposal leaves open
x₀ (a 5-dim positive cone), the star, the functional (paired or one-sided), the reading of block weights as
generation norms. Section 2 holds for all of them at once, so none of these can rescue the orbit.
