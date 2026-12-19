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

## Result (one run, 2026-12-19, mp.dps = 50, proton pin q₀ = 1.10997858275138…)

The cubic's roots are −262.7377…, 0.0038107029 (`α_v`, which gives v = 246.22021566 GeV) and **α₂ = 285.6139507937**.

The 2026-12-19 vev σ = +1 audit first said this root was "about 1/h" (4.78). That was wrong, and it has been corrected on PR 15943. The root is about 1/(h²H), and α₂ is not near 1/h.

- `M_R = m_p / α₂ = 3.285·10⁻³ GeV` (3.3 MeV).
- Comparison 1: `k* = 7.0039`. `M_R` is a **light** scale, `M_Z·(q₀²−1)^{+7.0}`, on the opposite side of `M_Z` from a seesaw scale.
- Comparison 2: `m_ν3 = m_τ²/M_R = 9.6·10¹¹ eV`, against about 0.05 eV.

**Verdict: negative, scope (a).** The candidate fails the preregistered rule (`M_R < 10¹⁰ GeV`). The second root of the vev equation, read through the same coupling-to-scale map as the vev, is not the condensate scale. No alternative map was tried.

**Flag, not a claim.** `k*` lands within 0.004 of the integer 7, which is half the fitted 14. A near-integer exponent after the fact is exactly the kind of coincidence the no-fitting rule warns about. It is recorded only so that no later session rediscovers it as a result.

## Five strands: V ⊕ W and V ⊗ W (owner question 2026-12-19 13:56Z)

The question was why only two strands, and not all five of `V ⊕ W` (2 + 3), or `V ⊗ W`.

On `n` strands the full twist acts on the block `λ` by `q^{2c(λ)}`, where `c(λ)` is the total content (Elias–Hogancamp arXiv:1801.00191; the corpus has `prop:full-twist-twists`). The total content is at most `n(n−1)/2`, and it reaches that bound on the one-row shape. The corpus value for the one-row shape is `contentSum_single_row`, in `BraidKnotOctonion/KeystoneModularTwist.lean`. The upper bound itself is standard combinatorics (Macdonald, *Symmetric Functions*, I.1), and it is not yet in Lean.

- For `n = 5`, `|c(λ)| ≤ 10`, so every twist eigenvalue lies in `[q₀⁻²⁰, q₀²⁰] ≈ [0.124, 8.06]`.
- A type-I seesaw with `m_D = m_τ` and `m_ν ≈ 0.05 eV` needs `M_R/M_Z ≈ 7·10⁸`. This number is used only as a labelled comparison and enters no proof. As a twist eigenvalue it would need `c ≈ 98`, which first fits at `n = 15` strands.
- `V ⊗ W` as one object has twist `θ_V θ_W · c_{W,V} c_{V,W}`. On its irreducible pieces that is `q` raised to a small Casimir power, again of order one.

Verdict: scope (a). No twist on the five strands of the `V`, `W` sector supplies the seesaw hierarchy. The cause is that `q₀` is close to 1: a hierarchy needs an exponent of order 100, and nothing in this sector is that large. Unlike route (i) of the 2026-12-18 audit, this argument does not use `k = 14`.

Follow-up: put the bound "total content ≤ n(n−1)/2" into Lean.
