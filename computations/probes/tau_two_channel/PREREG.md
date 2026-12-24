# PREREG: the two-channel τ, V + h·x₂ (2026-12-15, written before the run)

Owner card 2026-12-15, "Which reading of the dropped τ vertex should I preregister and test?",
chosen: "Two-channel τ: V + h·x2".

## The exact identity (proved in Lean, GenerationTwistTrace.tower_split)
In any ring where s² = h·s + 1 with h central, s^(k+2)·t = s^k·t + h·s^(k+1)·t. With s = σ0,
t = σ1⁻¹ this is the tower recursion x_{k+2} = x_k + h·x_{k+1}. For the connectors (k = 1),
σ0³σ1⁻¹ = V + h·x₂ with V = σ0σ1⁻¹ (μ connector, monodromy RL, m004) and x₂ = σ0²σ1⁻¹ (monodromy
R²L, m009). For the full words (k = 4), τ = μ + h·x₅ (x₅ = σ0⁵σ1⁻¹, monodromy R⁵L).

## Rules tested (fixed now, no free parameter; the μ channel keeps the volume rule Vol/ħ²)
Mass is additive over the channels of the split. The h-channel carries its census volume and
p further Jackson directions (p = 0, 1, 2 reported, no selection):
  C(p):  m_τ/m_e = Vol(RL)/ħ² + h·Vol(R²L)/ħ^(2+p)               (connector split)
  F(p):  m_τ/m_μ = 1 + h·ħ^(−p)·Vol(R⁵L)/Vol(R⁴L)                 (full-word split, ratio form)
Volumes are SnapPy census periods (b++ words), not measurements.

## Disclosure
While drafting I saw the rough size: with h ≈ 0.21 the h-channel is small, so C(0) and F(0) give
m_τ/m_μ near 1.3. The run decides; nothing is changed after it.

## Pass criterion
|m_τ/m_μ / 16.82 − 1| < 1 % at the production q0 (proton pin); scan over q reported. A pass is
at most Selected. Measured values only in the final comparison, never in a proof.
