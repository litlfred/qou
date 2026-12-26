# Preregistration: dn2m stage 24, a smooth pairing cutoff one shell period wide

Written 2026-12-26 and committed before any stage-24 number was computed. Owner card tap 16:10:10Z (card
`cmsg_01CLiYvjTLE97k3bqmy2GDQM7TP912E6STgxNTutqx7erm`), verbatim option *"Try deriving the window again"*: "One more
preregistered stage on the quantile reference before any restatement." It follows stage 23 (outcome X: the 1/mw
tail law failed T1, with s growing about like mw^0.45). The ±10 window stays in production. Bean qou-11j1.

## Literature

A smooth pairing cutoff in place of a sharp window is standard in mean-field + BCS work: Bonche, Flocard, Heenen,
Krieger and Weiss, Nucl. Phys. A443 (1985) 39; Krieger, Bonche, Flocard, Quentin and Weiss, Nucl. Phys. A517 (1990)
275. Both use a Fermi-function factor on each level's gap. Here the factor is an error function with the same
Gaussian width as the Strutinsky density g̃, so no new constant is introduced.

## Derivation (the claim)

Stage 23 traced the window drift to the gap-equation tail Σ_{|j|>mw} δ_j/ξ_j², where δ_j = e_j^ref − e_j is the shell
oscillation of the levels about the smoothed counting function. A sharp edge at mw samples that oscillation at one
point, so the tail term oscillates with mw. T1 failed for that reason, not because of the 1/mw law.

If each level's pairing is weighted by f(ξ) = ½ erfc((|ξ| − Λ)/γ), with γ the Gaussian width of g̃ (one oscillator
shell period, ħω₀), then the edge averages δ_j over a full shell period. The oscillating part of the tail is then
suppressed by the Gaussian, roughly by exp(−π²γ²/(ħω₀)²), and only the smooth part, O(1/Λ), is left. So the
prediction is δP(Λ) = δP∞ + c/Λ + o(1/Λ), with c smooth in Λ.

## Method (fixed now)

- Env `DN2M_LN_CUT=smooth` in `deformed_oscillator_dn2.py`, on top of `DN2M_LN_FP=1` and `DN2M_LN_REF=quantile`.
- For particle number M, with Fermi midpoint λ and local doublet spacing d̃ (order-0 Gaussian density at λ), set
  Λ = mw·d̃ and γ = width (the g̃ width passed to `pairing_corrections`).
- Every level with |ξ| < Λ + 5γ, in either the discrete or the quantile spectrum, enters both sides. The two sides
  use the same index range, clipped at the spectrum's ends. Each side's weight is f evaluated at its own ξ.
- BCS/LN with a state-dependent gap Δ_k = f_k Δ:
  - E_k = √(ξ_k² + f_k²Δ²) and u_k v_k = f_k Δ/(2E_k);
  - the gap equation is Δ = G Σ f_k u_k v_k;
  - the number equation and the LN λ₂ formula use these u_k, v_k unchanged.
- G is renormalised on the reference at Δ = Δ̄: 1/G = ½ Σ f_k²/√(ξ_k² + f_k²Δ̄²).
- δP = −(E_corr(discrete) − E_corr(reference)), as before.

## Arms

c1bP (Thomas set, stage-19 tables, LN at its fixed point, quantile reference, smooth cutoff), at mw = 24, 32, 40,
48, 64, 80, 98 and 128. Production gets no new arm.

## Tests, on per-entry δP/Δ̄ for M ≥ 48 (same form as stage 23)

- **T1, tail law.** s(a, b) = median |δP(b) − δP(a)| / (1/a − 1/b), over the successive pairs (24, 32), (32, 40),
  (40, 48), (48, 64), (64, 80), (80, 98) and (98, 128). It passes if every s is within ±30 % of their median.
- **T2, limit.** δP∞(a, b) = δP(b) + (δP(b) − δP(a))·a/(b − a). It passes if median |δP∞(64, 98) − δP∞(98, 128)|
  ≤ 0.01 Δ̄.
- Information only, not a test: the median |δP(smooth, mw) − δP(sharp stage 22, mw)| at mw = 40 and 98.

## Outcomes, fixed now

- (D) T1 and T2 pass. The window is derived away: δP∞ is a window-free pairing correction. The restatement of
  conj:deformed-level-pairing-shell and any change to numbers of record go to Carl on a card. The scores are
  reported but play no part in the choice.
- (T) T1 passes and T2 fails. The law holds, but the limit is not yet stable at these Λ. Record it; nothing is
  adopted.
- (X) T1 fails. The smooth cutoff does not remove the edge oscillation. Record it, and the window stays a named
  constant; the restatement card then offers the three named premises again.
