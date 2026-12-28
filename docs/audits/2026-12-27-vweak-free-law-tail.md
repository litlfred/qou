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

## Follow-up: the Arakelov lead (same pass, 2026-12-27 20:15Z)

This section follows the lead named above. It is literature and exact linear algebra only. No
probe is run, and no number moves.

**Sources.** The library holds no copy of Arakelov (1974) or Faltings (1984): `library/INDEX.md`
has no hit, and the only `Arakelov` mentions in `sections/` are in two number-theory papers
(`ant-v14-n7-s-p10`, `arxiv-2111.12409v4`) that use the Arakelov–Zhang pairing and not the
canonical form. The statements below are taken from the standard definitions, not from an
ingested copy. Ingesting Faltings, *Calculus on arithmetic surfaces*, Ann. Math. 119 (1984), is
the step before any of this enters a content block.

**Setting.** Let X be a compact Riemann surface of genus g ≥ 1. Let ω_1, …, ω_g be a basis of
holomorphic 1-forms, orthonormal for ⟨ω, η⟩ = (i/2) ∫_X ω ∧ η̄. Arakelov's canonical form is
μ_Ar = (1/g) Σ_j (i/2) ω_j ∧ ω̄_j. It is a probability measure.

**Step 1 (pointwise).** Write ω = α + iβ with α, β real. Holomorphy (Cauchy–Riemann) gives
β = ⋆α. In a local coordinate, ω = f dz gives
(i/2) ω ∧ ω̄ = |f|² dx∧dy = |α|² dA = |β|² dA, where |α|² is the pointwise norm of the real form.

**Step 2 (orthonormality carries over).** The real part of ⟨ω_j, ω_k⟩ is the Hodge inner product
of the real forms: Re⟨ω_j, ω_k⟩ = ∫ α_j ∧ ⋆α_k = ∫ β_j ∧ ⋆β_k. Its imaginary part pairs α with β.
So when the ω_j are orthonormal, the 2g real forms {α_j, β_j} are an L²-orthonormal basis of the
real harmonic 1-forms H¹(X, ℝ). No rescaling is needed. This follows from the definitions; it
is not machine-checked here.

**Step 3.** Putting the two together,

    μ_Ar = (1/g) Σ_j |α_j|² dA = (1/(2g)) Σ_{k=1}^{2g} |η_k|² dA,

where η_1, …, η_{2g} is the orthonormal real basis {α_j, β_j}.

**What it gives.** Under Arakelov's own normalisation, each of the b₁ = 2g real harmonic modes
carries weight exactly 1/(2g) = 1/b₁, and the weights sum to 1. For Bring's curve, g = 4, so the
weight is 1/8. That is the value the corpus uses for e² in `AbelianZeroModeCoupling`, and the
equal-weight-per-real-mode reading is what the premise `JacobianModeEquipartition` asserts
(`docs/audits/2026-12-18-ew-vev-attack.md`, Round 3).

So `JacobianModeEquipartition` is not a free choice of weights. It is the statement that the
readout uses Arakelov's canonical measure, written in a real orthonormal basis. The equal weight
per mode was already proved from the irreducibility of H⁰(Ω_Bring) as a representation of the
automorphism group. What is new is that the value 1/(2g), and not 1/g, is fixed once the measure
is Arakelov's: the factor 2 counts the real modes, and it is not a convention.

**What it does not give.**
- It does not show that the readout must use μ_Ar. That is the premise, now stated as one
  standard object, not as a weight. The Round 3 note that the value depends on the readout
  (−∂_t against −∂_A) still stands.
- The 1/π is not settled. Arakelov's Green function is normalised so that log G(P, Q) behaves
  like log|z(P) − z(Q)| near the diagonal, and its curvature equation carries a π from the
  Poincaré–Lelong formula, (i/π) ∂∂̄ log|z|² = δ. Taking log|z|² as the local model in place of
  log|z| changes that constant by 2. This is the factor 2 already recorded for the Cauchy kernel.
  Arakelov's normalisation picks one of the two; it does not explain why the vev readout should
  use that one. `ArakelovCauchyPairing` stays open on this point.

**Status.** Scope (a): this narrows a premise and excludes nothing. `JacobianModeEquipartition`
becomes "the readout uses μ_Ar", which is a sharper premise but still a premise.
`BringZeroModeScaleIdentification` stays Conditional, and so does v_weak. Nothing is wired. A Lean
statement would need harmonic forms on compact Riemann surfaces, which Mathlib does not have; the
finite-dimensional part (Step 2 as a fact about a Hermitian form and its real part) could be
stated, but that is not done in this pass.
