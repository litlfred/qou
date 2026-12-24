# A4 preregistration: is the EM addend's log a Weinberg-sum-rule (DGMLY) log?

**Date:** 2026-12-18 · **Repo:** /tmp/qou @57934ec33 (read only) · written **before** any candidate ratio was evaluated.
Corpus root below: `folio/quantum-observable-universe/` (abbreviated `QOU/` for `lean/QOU/`).

## Target

Model addend on m_K²/m_π²: `(α/π)·(1 + ln x)`, with `x = 1 + ℏ_q = 2 − 1/q = (2q−1)/q`
(`mesonEmProperTimeFactor`, `QOU/Transcendental/EightfoldWay/MesonKaonPionSchwingerBridge.lean`).
DGMLY: `Δm_π² = (3α/4π)·M_V²M_A²/(M_A²−M_V²)·ln(M_A²/M_V²)`.

Conventions: balanced Hecke, `σ² = (q−q⁻¹)σ + 1`, eigenvalues `q` (symmetric) and `−q⁻¹` (antisymmetric)
(`QOU/MassTheory/Backing/MesonKaonPionHeckeSeifert.lean`, `notation/glossary-q-bit.md`). `[n]` balanced q-integers.

## Candidate pairs (all from the corpus; list frozen here)

**Group I: Hecke blocks the corpus itself labels vector/axial or vector/pseudoscalar.**
- **P1** `QOU/MassTheory/AxialCoupling.lean` (lines 33–34: "the vector coupling sees the symmetric channel; the axial coupling sees the standard channel"): `X_V = χ_(3)(β)`, `X_A = χ_(2,1)(β)` (H₃ characters).
- **P2** same as P1 with dimension-normalised characters `χ_λ(β)/dim λ`.
- **P3** parity-odd partner: the sign block `(1³)`, pairs `((1³),(3))` and `((1³),(2,1))`, raw and normalised.
- Word set W for P1–P3 (corpus words): `σ1` (generator); `σ1²` (Hopf, `trm-hopf-sigma1-sq`); `σ1σ2`; `σ1⁵` (`MesonKaonPionHeckeSeifert.lean`); `Δ² = (σ1σ2)³` (`QOU/PreTranscription/T0FullTwist.lean`); `σ1σ2⁻¹` (figure-eight word); `(σ1σ2⁻¹)³` (Borromean); half-Borromean `σ1⁻¹σ2σ1σ2⁻¹` and the three-tube colour sum (`QOU/MassTheory/HeckeH3.lean` `borromeanColorSum`, linear: sum of characters).
- Secondary sweep (reported, flagged as non-corpus words): every word of length 1–4 in `σ1^{±1}, σ2^{±1}`.
- **P4** `QOU/StandardModel/LongWavelengthEffectiveActionSu2AndFluxTube.lean`: vector (J/ψ) block `E_+ = T₁ + q⁻¹` vs pseudoscalar (η_c) block `E_− = q − T₁`. Levels tested: T₁ eigenvalues (`q`, `−q⁻¹`); H_hyp eigenvalues (`±h²[2]`, h = q−q⁻¹); cleared projector traces on S^(2,1).

**Group II: other sym/antisym, bar-even/odd or parity pairs.**
- **P5** H₂ symmetric/antisymmetric idempotents `P_s = (σ+q⁻¹)/[2]`, `P_a = (q−σ)/[2]` under the Ocneanu/Markov trace `tr(1)=1, tr(σ)=z` at the corpus z values `z_D = q³/(q²+1)` (`lean/MathlibExt/ZBarParity.lean`, `mass-theory/bar-parity-split.ts`) and the retired `z = 1` (same file).
- **P6** bar pair of the argument: `(1+ℏ_q, 1+ℏ_{q⁻¹} = 2−q)`, and the bar-even/bar-odd parts of `1+ℏ_q`.
- **P7** ℏ-parity pair `(1+ℏ_q, 1−ℏ_q)`.
- **P8** quantum dimensions of Sym²V / Λ²V: U_q(sl₂) `([3], 1)` (LongWavelength…: `qDim(symSqFund) = q²+1+q⁻²`, `qDim(extSqFund) = 1`) and U_q(sl₃) `([3][4]/[2], [3])`.
- **P9** Hoefsmit axial-distance ±2 entries `a₂ = h/(1−q⁴)`, `a₋₂ = −q⁴a₂` (`braids-and-knots/three-strand-color-winding-rigidity.md`).
- **P10** `QOU/StandardModel/AxialVectorCoincidence.lean`: `[5]/[3]` vs `G(q) = 3−4/[3]`; `d = [3]/[2]²` vs 1; `⟨A⟩ = 2⟨M_V⟩` (ratio 2).

**Group III: corpus Laurent levels that contain the factor 2q−1 but carry no V/A, parity or block label.**
- **P11** `(1−ℏ_q², 1−ℏ_q = q⁻¹)` (`lean/MathlibExt/HbarQCanonical.lean` `one_sub_hbarQSq_mul_sq`).
- **P12** `(η_q = (2q−1)/q³, q⁻²)` (`information-theory/operational-entropy.md`).
- **P13** `(2q−1, q)`: "constituent factor" (`mass-theory/interface-knot-markov-z-numerical.md`) over the symmetric Hecke eigenvalue.
- **P14** `(d_H = (2q−1)²/q³, q⁻¹)` (`QOU/StandardModel/StandardModelCompletenessAndObstructions.lean`), squared form.
- **P15** `(q, 1+ℏ_q)`: Reeb vs additive Planck endpoint (`MesonKaonPionSchwingerBridge.lean`).

**Group IV: physical vector/axial meson masses.** Grep found no model ρ or a₁ level: `eightfold-way/vector-meson-nonet.ts` and `nonet-annular-singlet…` use the PDG m_ρ as a comparator, and "a₁" occurs nowhere. No candidate is recorded here.

## Tests (exact, sympy, rational functions of q; no measured value enters)

- **T1 (ratio identity).** For `r = X_A/X_V`, pass iff `r − s·t ≡ 0` in Q(q) for some `t ∈ {x, x⁻¹, x², x⁻²}`, or `r² − t ≡ 0` for `t ∈ {x, x⁻¹}`, and `s = ±1` (the sign is reported). As a diagnostic only (not a pass), record when `r/x` or `r/x⁻¹` is a monomial `±qᵏ`.
- **T2 (label gate).** A T1 pass counts as a "natural DGMLY pair" only if the corpus itself labels the two levels as a vector/axial (or sym/antisym, bar-even/odd, parity ±) pair, i.e. Groups I–II. A Group III pass is recorded as identity-trivial (the levels are `2q−1` times a monomial over a monomial).
- **T3 (prefactor, no freedom).** For every T1 pass, with no further choice:
  (a) the levels read as M² in units of m_π²: `D(q) = (3/4)·X_AX_V/(X_A−X_V)·ln(X_A/X_V)`, compared as an identity with the model's `1 + ln x` (in units of α/π · m_π²);
  (b) the log coefficient alone: `(3/4)·X_AX_V/(X_A−X_V)` (times 2 when `r² = x`, times 1/2 when `r = x²`) compared with 1, and the required `X_V/m_π² = (4/3)(x−1)/x`;
  (c) the constant: DGMLY has none, the model has 1.
  Equalities in T3 are tested as identities in q. A T3 equality holding only at isolated q is reported as **not an identity** and its roots are listed. They are not compared with any q₀ or data.
- Candidates are never ranked or chosen by numerical closeness. Every outcome goes into `result.md`.

## Known in advance (stated so it is not later counted as a finding)

`x` vanishes at q = 1/2, which is not a root of unity. So any ratio of products of monomials and cyclotomic
q-integers (P8, P10 and the monomial eigenvalue ratios) fails T1 at q = 1/2. The script still checks them.
