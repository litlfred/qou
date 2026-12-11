# F10o pre-registration: the free neutron in the ruled tower mass D

Epic `qou-mfx2`. Lead task 2026-12-01 ~08:53Z ("Assign siblings", owner): move ACCURACY Category 1 `m_n` (−486 ppm,
Conditional) or Category 4 free-n `Q_β` (−58.4 %, Conditional on C1–C3) by the smallest derivation, no fitting
(CAL-1/2/3 only; a less accurate derived route outranks a fitted one). Committed BEFORE any number below is computed.

## Corpus grep (done first; summary)

Both rows inherit one formula, `m_n = m_p + m_e + Q_β`, `Q_β = |ε(V³)|·E₀` (C1–C3, `QOU/Nuclear/DecayConjectures.lean`).
Already proved / recorded, NOT claimed new here: the scored cell is capped, `Q_β/m_e ≤ 3/4` for all q > 1
(`QBetaErrorBudget.lean` `qbetaOverMe_le_three_quarters`), E₀'s 1/h cancels the split's h (`e0_mul_h`); no linear
single-element map gives `m_n > m_p` (`NucleonSplitSingleElement.lean`); the KMS ratio `Z_n/Z_p = q⁻²` with an
underived scale (2026-11-28 Haar–Schwinger audit; `m_e·8G` not promoted); one-sided `E₀·F` unadopted (ruling
2026-11-21 "no reading of E₀·F … is adopted until it is derived"); "Q_β I don't think is a linear map" (2026-11-21).
Not found in the corpus: the ruled tower mass `D` (def:mass-tower-colour-fidelity, vacuum form ruled
2026-11-30) evaluated on the nucleon words for the n–p split.

## The object (no new choice)

`D(W) = Σ_{k≥0} τ(P_k) (f(1) − f(x_k))`, `x_k = 1/R̂_k(W)`, `τ(P_k) = [k+1]/[2]^k`, `f(x) = h Σ_m ln(1 + x q^{−(2m+1)})`,
R̂ in the def's unframed convention (TL route at k = 1, F7 engine `mtower_fusion_engine.py` @ b24c609bd, PR #10545,
for k = 2, 3). Words: `W_p = F2C.WP`, `W_n = F2C.WN` (production nucleon words), electron `W_e = σ₀σ₁σ₀ ∈ B₃`
(AGENTS headline ruling). q = q₀ (proton pin). Truncation K = 1, 2, 3 with the rigorous remainder
`|D − D_K| ≤ f(1)·Σ_{k>K} τ(P_k)` per word (0 ≤ f(1) − f(x) ≤ f(1) on x ∈ (0, 1]).

## Hypotheses (verdict rules fixed now)

- **H1 sign.** `Δ_D := D(W_n) − D(W_p) > 0` at every K ≤ 3 (neutron heavier). Verdict: holds / fails per K; a proof
  of the sign for all k is attempted only if every K agrees (monotonicity of f reduces it to `R̂_k(n) > R̂_k(p)`).
- **H2 unit-free ratio (the scored test).** With the electron in the same tower, `ρ_np := Δ_D / D(W_e)` is
  unit-free and is compared with `(m_n − m_p)/m_e = 2.530 99…` and `Q_β/m_e = ρ_np − 1` with `1.530 99…`.
  INTERPRETATION FLAGS, stated before computing: (i) reading `D(W_e)` as the electron's mass in the same unit as
  the nucleon split is a reading, not a theorem; (ii) whether the tower split is `m_n − m_p` or `Q_β` is exactly
  the open ruling (2026-11-20 / 2026-11-21); both comparisons are shown, neither is selected.
- **H3 MeV (diagnostic only, unscored).** `Δ_D` in units E₀ = m_e/(q₀(q₀−1)) and m_e, both shown (owner
  2026-11-30: E₀ and m_e unscored). Q_β(n) is NOT used as a unit (it is the CAL-2 proxy and the target).
- **H4 q → 1.** `D(W_n) − D(W_p)` and `D(W_e)` at q ∈ {1.001, 1.01, 1.05, q₀}: does ρ_np have a finite q → 1 limit,
  and does the split vanish at q = 1 (ruling 2026-11-22: m_p = m_n at q = 1 is a working assumption)?
- **H5 bound scope.** State whether `qbetaOverMe_le_three_quarters` applies to D (it is a statement about the
  linear T³ split; D is nonlinear in the trace). Verdict by inspection of the Lean statement, not by the numbers.

## Anti-fit discipline

No word, colour cut, unit or orientation is chosen by its result; K = 1, 2, 3 are all reported with remainders.
If ρ_np lands near 2.531 or 1.531, that is reported with the interpretation flags above and NOT promoted; the
ACCURACY rows are not touched by this front. Lean: any finite identity used (e.g. the sign reduction) sorry-free,
no new axiom. Exact arithmetic: mpmath (dps ≥ 60) and arb; no float64.
