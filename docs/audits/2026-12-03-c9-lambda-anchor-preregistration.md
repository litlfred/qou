# C9-Λ round 2: anchor principles and physics readings (preregistration)

Written 2026-12-03 ~22:15Z, before the round-2 probe was written. Round 1 is
`2026-12-03-c9-lambda-preregistration.md` / `2026-12-03-c9-lambda-scale-principles.md` (P1–P7).
Issue #10846.

## The point this round starts from

The KMS state is fixed by the dimensionless modular data: inverse temperature 1 for the
generator `−ln ρ`. Λ only converts free energy `F = −Λ·L(Z)` into MeV. The only dimensionful input
in the model is `m_e` (CAL-1). So a forcing principle has to be an **anchor**: an equation that
makes some energy the model already computes in units of Λ equal to a multiple of `m_e` that the
model fixes. Under one temperature, an anchor `m_e = F_X = −Λ·L(Z_X)` gives

    Q_β / m_e = −2·L(q) / L(Z_X)          (independent of Λ)

so the question becomes which corpus object `X` is the anchor. Exact agreement needs
`L(Z_X)/L(q) = −1.3063…` at the proton pin. This is formalised (Lean, division-free) in this round.

## Candidates fixed before computing (readings are labelled; none enters a proof)

| id | principle | Λ/m_e | expectation |
|---|---|---|---|
| A1a | **electron anchor**, one temperature including CAL-1: `m_e` is the KMS free energy of the electron word `σ₀σ₁σ₀` (owner ruling: electron ∈ B₃) in the normalised Markov state, convention D (`z = q³/(q²+1)`, `tr 1 = 1`) | `−1/ln tr_D(σ₁σ₂σ₁)` | about −63 % (hand estimate `tr ≈ 0.691`) |
| A1b | same with the mirror word `σ₀⁻¹σ₁⁻¹σ₀⁻¹` | `−1/ln tr_D(…⁻¹)` | different from A1a; the choice of chirality is not forced |
| A1c | same, framing-corrected: divide by `tr(σ)^3` (writhe 3) | | a normalisation choice |
| R1 | **dimensional transmutation (reading)**: `Λ = m_e·exp(1/(β₀ g))` with `g` a corpus coupling. The corpus has no derived `β₀`, so report the `β₀` each `g ∈ {ln q, h = q−q⁻¹, ℏ_q = 1−q⁻¹, (q^½−q^−½)²}` would need | — | no `g` needs an integer or corpus-fixed `β₀`; not forced |
| R2 | **modular period (reading, Tomita–Takesaki / Unruh)**: the physical KMS period is `2π`, so `Λ = 2π·m_e` | 2π | about −14 % |
| R3 | **Hagedorn (reading)**: Λ is the inverse growth rate of the state count; the volume conjecture gives growth `Vol/(2π)` per level of `𝓑₃`, so `Λ/m_e ∈ {8G/(2π), 2π/(8G)}` | | both far off; 8G itself needs the level unit `2π` chosen |

Prediction: no candidate that is forced lands within 1 %. A1a is the one candidate that is
forced by the same rule as P1 (one temperature) plus the CAL-1 anchor, so if it misses, one
temperature is excluded at scope (a) with **both** available anchors (E₀ and the electron), and
the two anchors disagree with each other, which is a consistency test of one temperature itself.
