# PREREG: the multiplicative generation step τ = M₊·μ (2026-12-15, written before the run)

Owner: "try to derive" and, on the card "Which way should we try next on the τ gap?", "A B C".
This is route A.

## Proved structure used
lep_succ_mul_inv / tower_split: the τ word is σ0²·μ (σ0² = M₊, the Hopf meson, = 1 + hσ0).
σ0² has eigenvalues q² and q⁻² on every block (probe lepton_folding_tower), and its trace on the
(2,1) block is q² + q⁻². The cone rigidity (GenerationConeSeries) gives one 1/ħ per extra
direction; the size argument in the audit forces one extra direction for the τ.

## Rules (fixed now; the step acts on the μ mass multiplicatively)
m_τ/m_μ = R · λ / ħ_q, with
  R ∈ {1, Vol(R³L)/Vol(RL)}        (without / with the connector-volume ratio), and
  λ ∈ {1, q², q⁻², (q² + q⁻²)/2}    (the step's eigenvalues and its mean on the 2-dim block).
Eight rules, no free parameter, all reported.

## Disclosure
Already known before this file: R = Vol ratio, λ = 1 is S1 (14.86, −11.6 %). While drafting I saw
that λ = q² with the volume ratio gives about 18.3.

## Pass criterion
|m_τ/m_μ / 16.82 − 1| < 1 % at the production q0; scan over q reported. A pass is at most Selected,
and is reported with its error in ppm against PDG 2024.
