# S-polynomial table for the particle braid words: pre-registration

Date 2026-12-04. Written and committed before the probe was written or run.

Owner (project thread, 13:26Z): *"looking at the S poly table we were supposed to build. For the
braids... That might pull out some relations between particles we need."*

## Reading of the request (the agent's, not the owner's)

No earlier plan for an "S poly table" was found (corpus grep of `docs/`, `folio/`,
`computations/`, `beans/defs/`, project files, 2026-12-04). "S-polynomial" is read in the
Gröbner–Shirshov sense used throughout the corpus (`crates/gs-basis`, `jet-stratified-reduction`,
Bokut–Chen, arXiv:1502.06472 §2): the **composition** of two polynomials along an overlap or an
inclusion of their leading words.

## Setting

- `H₃(q)` over `ℚ(q)`, letters `a = σ₀`, `b = σ₁`, deg-lex with `a < b`. Its Gröbner–Shirshov basis
  is `aa → h a + 1`, `bb → h b + 1`, `bab → aba` (`h = q − q⁻¹`); normal words
  `1, a, b, ab, ba, aba`. Inverses are `σᵢ⁻¹ = σᵢ − h`.
- Each particle element is put in normal form; its leading word `LW` is the deg-lex largest normal
  word with nonzero coefficient, `lc` its coefficient.
- **S-polynomials of a pair (f, g)**, both orders:
  - overlap: `LW(f) = x·u`, `LW(g) = u·y` with `u` a proper nonempty suffix/prefix:
    `S = f·y / lc(f) − x·g / lc(g)`;
  - inclusion: `LW(f) = x·LW(g)·y`: `S = f / lc(f) − x·g·y / lc(g)`.
  `S` is then reduced to `H₃` normal form.

## Particle list (words as ruled or carried in the corpus; every assignment is an ansatz)

| label | element | source |
|---|---|---|
| `V` | `σ₀σ₁⁻¹` | photon chiral vertex (ruling 2026-11-18/20) |
| `γ(φ)` | `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` | the photon, weights symbolic |
| `e⁻` | `σ₀σ₁σ₀` | electron (ruling 2026-11-21) |
| `e⁺` | `σ₀⁻¹σ₁⁻¹σ₀⁻¹` | `C(e⁻)` |
| `μ` | `σ₀⁴σ₁⁻¹` | least-crossing ladder (ruling 2026-11-28) |
| `τ` | `σ₀⁶σ₁⁻¹` | T(2,6) link class (ruling 2026-11-29, supersedes the 2026-11-28 least-crossing word σ₀²σ₁⁻¹σ₀σ₁⁻¹; corrected 2026-12-04 after the first run used the superseded word) |
| `β_Bor` | `(σ₀σ₁⁻¹)³ = V³` | proton Borromean core |
| `4₁` | `V²` | figure-eight |
| `L₊` | `σ₀σ₁` | meson binding pair (ruling 2026-11-28) |
| `M` | `(σ₀σ₁)²σ₁σ₀` | full meson word (closes to T(2,5)) |
| `T₃` | `σ₀³` | trefoil backup lepton |

## What counts as a relation (fixed now)

- **R1** `S = 0` in `H₃`: the pair's composition is trivial.
- **R2** `S` is a nonzero `ℚ(q)[φ]` multiple of one particle element of the list, or of `1`.
- **R3** the content (gcd of the coefficients) of `S`, factored; cyclotomic factors in `q` are
  reported (`q ± 1`, `q² + 1`, `q² ± q + 1`, `q⁴ − q² + 1`, ...).
- **R4** the Markov trace of `S`, convention D (`z = q³/(q²+1)`), factored; a zero trace is
  reported.
- Every nonzero `S` is also written in the particle basis `{1, σ₀, σ₁, V, V⁻¹, e⁻}`.

Nothing is evaluated at `q₀` and nothing is compared with a measured value. Since every braid word
is invertible in `H₃`, the two-sided ideal any word generates is all of `H₃`; so completing to a
full Gröbner basis of `⟨f, g⟩` is expected to be trivial and is not the object here. The table is
of the raw compositions.
