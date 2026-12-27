# v_weak fixed point: the free-cumulant tail is inert (bean qou-vewd), 2026-12-27

One research pass on the last v_weak premise, `BringZeroModeScaleIdentification`, owner card
2026-12-27 18:08Z ("One research pass"). Result: **scope (a), inert.** Nothing is derived and
no number moves. The row stays Conditional, and the bean stays open (Rule 13a).

## Literature first

- **Corpus.** `docs/audits/2026-12-18-ew-vev-attack.md` already reads the fixed point as a planar
  Dyson / resolvent equation with R-transform `R(w) = Hw − cHw²` (free cumulants `κ₂ = H`,
  `κ₃ = −cH`; Lean `VevResolventContraction`, `VevFreeLawStructure`). It also names the law behind
  it as a signed free compound Poisson law (`P_rate`), whose content was later reduced to
  `ArakelovCauchyPairing` + `EwLoopContentIsDoublet`. `docs/audits/2026-12-13-vweak-bring-zero-mode-selection-hazard.md`
  counted 300 variants of the slots (sign, carriers, genus, dressing, Habiro term). That count
  never varied the order at which the law is truncated.
- **External.** For free compound Poisson laws and R-transforms, the standard reference is
  Nica–Speicher, *Lectures on the Combinatorics of Free Probability* (LMS LN 335, 2006),
  Lecture 12: a free compound Poisson law with rate λ and jump law ν has `κ_n = λ m_n(ν)` for
  **every** `n ≥ 1`. The library holds no free-probability text (`library/INDEX.md` has no hit
  for Voiculescu, Nica, Speicher, free cumulant or R-transform). The citation is from the
  standard reference, not from an ingested copy.
- **Lead for the next pass.** The 2026-12-18 attack's open slot `ArakelovCauchyPairing` needs
  "equal weight per harmonic form" plus a 1/π from the pairing. Arakelov's canonical volume form
  `μ_Ar = (i/2g) Σ_j ω_j ∧ ω̄_j` (orthonormal holomorphic 1-forms) gives each harmonic form weight
  exactly `1/g` and total mass 1. That is the normalisation the corpus calls `e² = 1/(2g)` and
  lists as not derived. It is not checked here whether the Arakelov Green function on Bring's
  curve supplies the 1/π. That is the next derivation target, and it needs the Arakelov (1974) and
  Faltings (1984) papers ingested first.

## Question

The premise truncates the law at κ₃. Any free compound Poisson law with one jump `x` that
matches `κ₂ = H`, `κ₃ = −cH` has `x = −c`, `λ = H/c²`, and every higher cumulant
`κ_{n+1} = −c κ_n`. Its self-energy is the geometric resummation `Hw/(1+cw)`. Is the truncation
a hidden selection against the target?

## Run

Preregistered first (`computations/eightfold_way/vweak_free_law_tail/PREREGISTRATION.md`,
commit `e1683aa58d2`), then `probe.py`. The first run used mpmath at 60 digits; the committed run uses exact arithmetic (Fractions, a certified rational π bracket, root cuts of width 10⁻⁴⁰, as the strangler requires) and agrees to all 30 printed digits. Proton pin
`q₀ = 1.10997858275138080759`. No measured value enters a root.

| arm | self-energy | N |
|---|---|---|
| A (premise) | `−H w (1 − c w)` | 262.418168858606189555 |
| B (all cumulants) | `−H w / (1 + c w)` | 262.418168858597733211 |

- Relative difference: **3.22 × 10⁻¹⁴**. The first dropped term `H c² w³` is 8.46 × 10⁻¹²
  absolute, and `c w = 1.67 × 10⁻⁴`.
- The 1σ window on `v_weak/m_p` is 267 ppb, so the difference lies **6.9 orders of magnitude**
  below it.
- Arm A agrees with the certified ℚ cut `ewNvProtonCut = [262.4181688584, 262.4181688587]`.

All three preregistered predictions hold (P1 one root per arm, P2 < 10⁻¹², P3 ≥ 4 orders below
the window).

## What it means

The cumulant tail is not a degree of freedom. No measurement can tell the two-cumulant law from
its single-jump completion, so truncating at κ₃ is not a selection against the target. The
premise's content is exactly the values of κ₂ = H and κ₃ = −cH (that is, H, c and σ), the zero
mode 1/π, and the tree. Those slots are where any future derivation has to land. The probe does
not derive any of them. Scope (a): this narrows the premise and excludes nothing.

`BringZeroModeScaleIdentification` stays Conditional, and so does v_weak. Nothing is wired.
