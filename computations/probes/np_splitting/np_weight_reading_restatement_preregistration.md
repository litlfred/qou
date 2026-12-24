# Preregistration: the n–p traced volume restated on the fibre weights

Date 2026-12-19, written before the probe first runs. Owner card 2026-12-19 15:39:00Z
(card cmsg_011bkBLBMGfXd4kzKFRJBWKuHb1P59kA46FBojn7a6KBHj), verbatim option
"Restate on weights" on "How should the n–p block treat its crossing-type flavour rule?".
Bean qou-q1a4. Audit docs/audits/2026-12-19-ud-distinction-along-gamma-gamma-chain.md.

## Construction (fixed before running)

Flavour is the weight of the strand in V = C² (owner ruling 2026-12-05): d on e₁ (K = q),
u on e₂ (K = q⁻¹). The neutron udd is the weight space with two e₁ (the (2,1) space), the
proton uud the space with one e₁ (the (1,2) space). For a 3-strand braid word β the
per-state quantum trace of nucleon N is Tr_{W_N}(K^{⊗3} β)/dim W_N (owner ruling
2026-12-05, per-state expectation), and the weight-reading traced volume is its log
modulus. ΔΦ_w = Φ_w(udd) − Φ_w(uud). Δm = α·|ΔΦ_w| under (H_α), α = m_e·8G unchanged.

## Prediction (not blind)

The 2026-11-15 audit (docs/audits/2026-11-15-np-splitting-error-budget.md §13) already
found the level-2 weight ratio n/p = q^{±2}. So the prediction is: ΔΦ_w = 2 ln q exactly, for
every word whose plain trace on the weight space is nonzero, including the half twist
σ₁σ₂σ₁ and the γγ word V³ = (σ₁σ₂⁻¹)³; Δm ≈ 0.78 MeV at q₀, about −40 % against CODATA.
The crossing-type value (1.0541 MeV, −18.5 %) is replaced, not kept as a second route.

## Checks

1. Exact (sympy, generic q): plain traces equal on the two weight spaces for the half twist,
   V³ and σ₁σ₂; ratio of quantum traces equals q².
2. Plain traces nonzero at q₀ for the words above.
3. Δm and the relative residual at the proton-pinned q₀, mpmath 70 dps, reported as a
   comparison only.
