# Majorana scale M_R: the second root of the σ = +1 vev equation (bean `qou-mrsc`)

Owner card 2026-12-19 13:55Z: "Both, second root first". This file is written before any comparison is run. The candidate and the comparison below are fixed here, and the result section is added after the single run.

## Preregistration (written 13:58Z, before computing)

- **Equation.** The σ = +1 vev equation, cleared: `−c H α³ + H α² + T α − 1 = 0`, with `T = T_EW = q[2]/2·[4][6][8] + 1/π`, `H = [2]/(8π)`, `c = h²`, `h = q − q⁻¹`, at the proton pin `q₀`. These are the definitions in `ElectroweakBringSchwingerBridge.lean`; none of them changes.
- **Roots.** `α_v` is the small root in the window `[0, 2/T]`, and it gives the vev `v = m_p / α_v`. `α₂` is the other positive root (the one near `1/h`).
- **Candidate.** `M_R := m_p / α₂`. This is the same map from coupling to scale that gives the vev, applied to the second root, with no extra factor.
- **Comparisons (each run once, both reported whatever they show):**
  1. The implied exponent `k* = log(M_Z / M_R) / log(1/(q₀² − 1))`, against the fitted `k = 14` (owner ruling 2026-12-15, labelled a fit).
  2. The light mass `m_ν3 = m_D² / M_R`, with `m_D = m_τ` (the corpus's existing Dirac carrier for row 3, a choice recorded in the 2026-12-18 audit A6), against `√Δm²₃₁ ≈ 0.050 eV`.
- **Verdict rule.** The candidate is a negative (scope a) if `M_R` is not at least `10¹⁰ GeV`, because then `m_ν3` comes out above 1 eV and fails the cosmological bound. No alternative map (a power of `α₂`, a different prefactor, or the other root of the derivative) is tried after the run, because that would be selecting against the target.
