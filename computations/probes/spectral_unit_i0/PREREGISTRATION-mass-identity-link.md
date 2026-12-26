# Preregistration: linking the mass identity to the mode-2 unit (2026-12-22)

Owner card tap 2026-12-22T15:08Z, thread "Fix the unit behind the linear spectral measure",
option *"Link mass identity to X2Y"* (card `cmsg_01H9cBvdoT3vcjHkS7QAyTqg9mJni1v2ZtLeUhDQ9dMJHZ`).
Follows `docs/audits/2026-12-15-spectral-measure-unit.md` (PR #14938). Written and pushed before
any Lean or probe for this step. No measured value enters any test; `q₀` is not used.

Target: the open step of `conj:linear-spectral-measure`, "why the generator mode `X²Y` carries
`m_e`", read through `def:mass-identity` (`𝔪(ϱ) = ∫_A(u·ϱ)`, categorical trace
`tr(L_ϱ∘Ψ) = ∫_A(u·ϱ·c)`, which is the regular trace of `A` under a fibre functor).

## Literature and corpus (read before the tests)

* Peter–Weyl for `𝒪(SL₂)` / `𝒪_q(SL₂)`: `A ≅ ⊕ₙ End(V(n))` as coalgebras; Woronowicz,
  CMP 111 (1987) 613; Klimyk–Schmüdgen, *Quantum Groups and Their Representations* (1997) ch. 4, 11.
  The Haar state weights block `n` by the quantum dimension `[n+1]_q`.
* Regular trace of a matrix block: `tr(L_a)` on `End(V)` is `dim V · tr_V(a)`
  (standard; e.g. Lam, *A First Course in Noncommutative Rings*, §7 on reduced traces).
* Corpus: `prop:mass-states-classification` (states on `K₀(Rep U_q(sl₂))`: classical
  `[V_k] ↦ k+1` from a fibre functor, pivotal `[V_k] ↦ [k+1]_q`);
  `rem:euler-characteristic-of-the-regular-representation` (`dim_q A = Σ [m]_q²` diverges for
  `q > 1`); `2026-12-07-np-framing-free-unit.md` F1 (electron class mass `[4]/q³`, word
  `σ₁σ₂σ₁`, chiral monomial `q⁻³`).

## Tests and predictions

* **M1 (block masses are the pole weights).** Under the classical state the regular trace of
  the block unit of `End(V(k−1))` is `k²`, so `S₂(x, N) = Σ_{k≤N} x^{k−1}·tr_reg(1_{End(R^k)})`
  and `ℳ₁` is the generating function of the Peter–Weyl block masses under the fibre-functor
  state. Prediction: **proved** (Lean, any commutative ring).
* **M2 (quantum state).** Under the pivotal state the block mass is `[k]_q²` and the
  Dirac-weighted sum `Σ ħ_q q^{−k}[k]_q²` has every term `≥ ħ_q q^{-1}·1` growing; prediction:
  the pole of `conj:linear-spectral-measure` is **only** available under the classical state.
  Recorded as a constraint on the reading, not a refutation of the conjecture.
* **M3 (length coincidence).** The Dirac word `X²Y` and the electron word `σ₁σ₂σ₁` both have
  length 3. Test: does any assignment that is weight-preserving on letters (`X ↦` one crossing's
  identity-channel weight, `Y ↦` the observation weight) send `w(X²Y) = ħ_q q⁻²` to the
  identity-channel weight of the electron (`q³`) or of its mirror (`q⁻³`)?
  Prediction: **refuted for generic `q`**: `ħ_q q⁻² = q⁻³ ⇔ q = 2`, and `ħ_q q⁻² = q³` has no
  solution with `q > 1`.
* **M4 (the unit premise through the class mass).** With the electron class mass `[4]/q³` and
  `c_q = 1/(q−1)`: `I₀² = m_e q²/ħ_q = m_e·q³·c_q`. Prediction: an identity in `ℚ(q)` that is
  **not** a derivation (no corpus result produces the factor `q³ c_q`); recorded so it is not
  adopted silently.

## Outcomes and what each means

* M1 proved: the `k²` weights get a source inside `def:mass-identity` (the categorical trace
  under a fibre functor); the unit stays a premise.
* M3 refuted: the length coincidence is closed as a route.
* If M1 fails, the reading of `ℳ₁` as a Hilbert series stays the only one.
* Nothing is wired; no number moves; the conjecture keeps status `conjecture` unless a test
  derives the unit itself.
