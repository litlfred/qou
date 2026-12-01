# F10m pre-registration: a conjugation- and Markov-invariant fidelity via the bar anti-involution (no numbers)

Owner: "prioritize chipping away at the polylog mass tower binding, Stokes and derivation gaps. Fill in everything
that you can" (relayed by the lead, 2026-11-30); F10l card "Keep, flag presentation-dependent". Epic `qou-mfx2`.
Committed BEFORE any computation. Probe only; a result returns as a card.

## Candidate (lead)

The KL-type bar anti-involution: σ_i* = σ_i⁻¹, q ↦ q⁻¹ on scalars, extended anti-multiplicatively. It is
semilinear over Q(q), so the real-q linear obstruction of F10l (Lean unitary_dagger_obstruction) does not apply. On
the production letters, every nucleon letter is σ − λh with λ ∈ {0, 1, 1/2} (checked on the words), so
(σ − λh)* = σ⁻¹ + λh = σ − (1 − λ)h: * reverses the word and maps λ ↦ 1 − λ (σ − h/2 is self-dual). W* is exact.

Derived before computing:
- **Conjugation:** y*y = 1 for braid words y, so (yWy⁻¹)*(yWy⁻¹) = y(W*W)y⁻¹ and every trace is invariant.
  Lean: the abstract identity in a monoid with an anti-involution.
- **Stabilisation:** (Wσ^{±1})*(Wσ^{±1}) = σ^{∓1}(W*W)σ^{±1} closes to closure(W*W) ⊔ an unknot, so J_k(W*W) gains a
  factor [k+1] while J_k(W) is unchanged. The lead's [k+1]ⁿ·J(W*W)/J(W)² therefore changes by [k+1]². The invariant
  normalisation is **R̂*_k(W) = [k+1]^{2−n}·J_k(W*W)/J_k(W)²**, which is 1 on the 1-strand unknot.
- **Base ring:** [k+1]^{n−2} sits in the DENOMINATOR for n > 2. Prediction: R̂* leaves the base ring, unlike R̂.
- **Genuine braids:** W*W = 1, so R̂* = ([k+1]/J_k(W))². That is a function of the coloured Jones alone with no
  paired-word content. Only the mixed (averaged) Hecke letters give R̂* fidelity content.
- **Cauchy–Schwarz:** * is not positive at real q, so no bound is expected. Report the sign and size of 1/R̂*.

## Tests (k = 1 TL route with the def's unframing; k = 2, 3 F7 engine on n ≤ 4)

T1 conjugation (by s₀^{±1}) and T2 both stabilisations on p, n, G, s₀s₁⁻¹s₀ and s₀²s₁: is the ratio 1 to working
precision? T3 the sign and size of 1/R̂*. T4 R̂* vs the def's R̂ on p, n at q₀ (ratio; the order in h is not computed
unless cheap). T5, only if T1 and T2 pass: ²H/⁴He chart-free ratios at K = 1 (whole word, F10j(c) set-up), ratios
first.

Fallback, assessed without computing: averaging R̂ over the conjugacy class up to a length bound L. Prediction: not
canonical, because the result depends on L and the class is infinite.
