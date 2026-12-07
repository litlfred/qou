# One Hecke letter moves a paired trace by at most q², so a braid-word orbit cannot carry the lepton ratios (2026-12-07)

Owner's choice (card in thread "Derive the tau mass from H3(q)", 2026-12-07): *"Formalise the bound, then PR"*.
Lean: [`MathlibExt/PairedTraceStepBound.lean`](../../folio/quantum-observable-universe/lean/MathlibExt/PairedTraceStepBound.lean).
Probe (exact sympy over ℚ(q); pre-registration written first): project files `tau-h3-orbit-2026-12-05/` (`prereg.md`, `orbit.py`, `orbit.out`, `report.md`).

## Question

The owner proposed three routes to m_τ with no free parameter: generations as the orbit x_k = C^k x₀ of the
Coxeter element C = σ₁σ₀ (routes A and C), or as powers of a "kernel-exit" element such as 1 − q⁻¹σ (route B),
with mass the paired Markov norm m_k = tr_M(x_k x_k*).

## Theorem (no measured value enters)

Let τ be a tracial linear functional on a star algebra over an ordered commutative ring with τ(x x*) ≥ 0, and s a
self-adjoint element with s² = 1 + (p − p⁻¹)s, p > 0. Then

  τ((sx)(sx)*) = p⁻² τ(xx*) + (p − p⁻¹) r, with 0 ≤ r ≤ (p + p⁻¹) τ(xx*)   (`paired_mul_eq`).

So for q ≥ 1 and a word w of ℓ letters, each σᵢ (p = q) or σᵢ⁻¹ (p = q⁻¹, `heckeLetter_inv`):

  q^{−2ℓ} τ(xx*) ≤ τ((wx)(wx)*) ≤ q^{2ℓ} τ(xx*)   (`le_paired_list_prod`, `paired_list_prod_le`).

The Lean is stated over an ordered commutative ring, with a partner q' satisfying q·q' = 1 in place of q⁻¹, so no division is used.

Proof idea: R = s + p⁻¹ and S = p − s are self-adjoint with R² = (p + p⁻¹)R, S² = (p + p⁻¹)S, R + S = p + p⁻¹ and
s² = p⁻² + (p − p⁻¹)R; then (p + p⁻¹)τ(xx*R) = τ((Rx)(Rx)*) ≥ 0, likewise for S, and positivity gives both bounds.
For the H₃(q) Markov trace the hypotheses are the trace property and
[`prop:markov-gram-star-positive`](../../folio/quantum-observable-universe/mass-theory/markov-gram-star-positive.md);
the instance is [`HeckeTemperleyLieb/MarkovPairedTraceStepBound.lean`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/MarkovPairedTraceStepBound.lean)
(2026-12-07). It builds the block model K × M₂(K) × K of H₃(q) with the orthogonal form on (2,1), proves the Hecke
quadratic and the braid relation there (`heckeLetter_σ₀`, `heckeLetter_σ₁`, `braid`), shows that the convention-D
weights reproduce `H3.TRM` on the normal-form basis (`trM_values`: 1, z, z, z², z², hz² + z with z = q³/(q² + 1)),
and concludes `trM_word_le`, `le_trM_word` and `trM_coxeter_le` (one C-step: at most q⁴).

## Consequences for the τ routes

- One C-step (ℓ = 2) changes the paired mass by a factor in [q⁻⁴, q⁴]; at the proton pin that is [0.659, 1.518].
  The probe found 1.27–1.38 per step for the seeds 1, σ₀ and e = σ₀σ₁σ₀, and Q ≈ 0.337 (near 1/3, the all-equal value).
- A ratio R in one word step needs ℓ ≥ ln R / (2 ln q). *(Comparison only: the measured m_μ/m_e and m_τ/m_μ would
  need ℓ ≥ 26 and ℓ ≥ 14 at q₀.)*
- Route B: multiplication cannot amplify out of a kernel. 1 − q⁻¹σ = (1 + q⁻²)(1 − P), so its powers change the paired
  mass by at most (1 + q⁻²)² per step.
- The owner's exact claims hold in the repo normalisation σ² = 1 + hσ: Δ² = (σ₀σ₁)³ is q⁶, 1, q⁻⁶ on [3], [2,1], [1³],
  so C³ = I on [2,1] with eigenvalues e^{±2πi/3} for every q. The period 3 holds only on [2,1]; in the whole algebra
  x₃ = Δ²x₀.

Status: the bound is proved. It rules out routes A–C as stated (mass = paired trace, generation = a fixed braid word
acting on the state). It does not touch the Koide-resolvent row of `ACCURACY.md`, which takes (m_e, m_μ) as inputs.

## Literature checked

`scripts/library-question-scan.py "Koide lepton mass Markov trace positivity Hecke generator norm"`:
- Jones 1985 (Bull. AMS) and Wenzl 1988 (Invent. Math. 92): positivity of the Markov trace for real q and the
  C*-norm on the Hecke algebra in which σᵢ has spectrum {q, −q⁻¹}. The bound above is the elementary form of
  ‖π(σᵢ)‖ = max(q, q⁻¹) in the GNS representation; held results, cited, not re-derived.
- Koide 1983, Foot 1994: the empirical relation Q = 2/3 and its 45° reading. Used only for comparison.
- Nothing found that states the paired-trace step bound for lepton generations.
