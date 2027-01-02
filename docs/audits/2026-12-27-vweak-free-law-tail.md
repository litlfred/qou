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
- The 1/π is not settled by the measure alone; see the next section, which fixes the
  Green-function constant from a source.

**Status.** Scope (a): this narrows a premise and excludes nothing. `JacobianModeEquipartition`
becomes "the readout uses μ_Ar", which is a sharper premise but still a premise.
`BringZeroModeScaleIdentification` stays Conditional, and so does v_weak. Nothing is wired. A Lean
statement would need harmonic forms on compact Riemann surfaces, which Mathlib does not have; the
finite-dimensional part (Step 2 as a fact about a Hermitian form and its real part) could be
stated, but that is not done in this pass.

## Follow-up: the Arakelov–Green normalisation from a source (2026-12-29)

**Source.** de Jong, *Arakelov invariants of Riemann surfaces*, arXiv:math/0312357v2, §2,
pp. 4–5, ingested as the referenced entry `library/arxiv-math-0312357v2/` (no text held; the
arXiv licence allows arXiv distribution only). It restates the definitions from Arakelov (1974)
and Faltings (1984), so the two papers themselves are no longer needed for this step. With
holomorphic forms orthonormal for (i/2)∫ω∧η̄, μ = (i/2g) Σ ω_k ∧ ω̄_k, and G is the unique
non-negative function with:
(i) G² smooth, and G vanishing to order one exactly on the diagonal;
(ii) ∂_Q ∂̄_Q log G(P, Q)² = 2πi μ(Q) for Q ≠ P;
(iii) ∫ log G(P, Q) μ(Q) = 0.

**Correction to the previous section.** That section quoted Poincaré–Lelong as
(i/π) ∂∂̄ log|z|² = δ. That is off by a factor 2. With dd^c = (i/2π) ∂∂̄ (d^c = (i/4π)(∂̄ − ∂)),
the correct forms are (i/2π) ∂∂̄ log|z|² = δ, equivalently (i/π) ∂∂̄ log|z| = δ. Check: for
real f, (i/2π) ∂∂̄ f = (Δf/4π) dA, and Δ log|z|² = 4π δ. The error was mine; nothing else used
the wrong constant.

**What (i)–(iii) fix.** Applying dd^c to (ii) gives dd^c log G² = δ − μ as currents. The
diagonal term comes from (i). In real form, Δ log G = 2π (δ − μ/dA). So Arakelov's normalisation:
- uses the multiplicity-one local model, G ~ |z|;
- states its curvature equation on log G²;
- in Poincaré–Lelong units, has a unit source and the canonical measure with weight exactly 1.

The Cauchy kernel that inverts ∂̄ on this normalisation is K(P, Q) = (1/π) ∂_Q log G(P, Q)². Near
the diagonal it is (1/π) dz/z, the standard Cauchy kernel, since ∂̄(1/(πz)) = δ. Its ∂̄ is
δ − μ, up to the factor 2i from dz̄ ∧ dz = 2i dA. So on Arakelov's normalisation, the Cauchy
pairing carries exactly 1/π, and the zero mode it subtracts is μ_Ar with unit weight. The other
choice, (1/2π) ∂ log G², is not Arakelov's: it would give weight 1/2 to both the source and μ.

**What it gives.** The open slot `ArakelovCauchyPairing` asked whether Arakelov's normalisation
picks 1/π or 1/(2π). It picks 1/π, with μ_Ar at unit weight. With the previous section, each
real harmonic mode then carries (1/π)·(1/b₁) = 1/(8π) for Bring (g = 4), the μ₁ in the
2026-12-18 table.

**What it does not give.** It does not show that the v_weak readout is the Arakelov Cauchy
pairing. That stays the premise, now stated as a standard object rather than as a constant. The
2026-12-18 note that −∂_t and −∂_A readouts differ still stands. `BringZeroModeScaleIdentification`
stays Conditional, and so does v_weak. Nothing is wired, and no number moves. Scope (a). The
conjecture bean qou-vewd stays open (Rule 13a).
