# Attack A1′ preregistration: a magnetic response that depends only on the B₃ class of the photon

Written 2026-12-18, **before** any script for A1′ was written or run. Inputs read: `../brief.md`,
`../synthesis.md`, `../attackA1/PREREGISTRATION.md`, `../attackA1/REPORT.md`,
`../attackA1/g_factor_probe.py` (and its output), `../literature.md` §3.5 (Pascalutsa–Holstein–
Vanderhaeghen, hep-ph/0407313, PLB 600 (2004) 239).

**Disclosure (worked by hand while reading, before this file; no trace was evaluated by machine,
no number at q₀ was computed):**
- (h1) In the 2-dim block `(2,1)` (A1's matrices `S0, S1`), `tr(S0 S1 S0) = 0` for every `q`
  (Δ = σ₀σ₁σ₀ has Δ² scalar and Δ non-scalar, so its eigenvalues are ±; also a direct 2×2 product).
- (h2) With `h = q − q⁻¹`: `σ₀⁴ = (h³+2h)σ₀ + (h²+1)`, `tr(S0S1⁻¹) = −1−h²`, `tr(S1⁻¹) = −h`, hence
  `χ₍₂,₁₎(σ₀⁴σ₁⁻¹) = −h(1+h²)(h²+3)` ≠ 0 for generic q.
- (h3) The centre-valued trace `π_Z(x) = Σ_λ (χ_λ(x)/d_λ) E_λ` kills every commutator, and is invariant
  under conjugation by any unit of `H₃(q)`.
- (h4) Averaging `g x g⁻¹` over a finite group `G` whose span is all of `H₃` (semisimple) is the
  projection onto the commutant = centre, i.e. `π_Z`. So candidate (i) on the Hecke side is (ii) evaluated
  at that root of unity, whenever the image is finite and the algebra is semisimple there.
- (h5) A short linear-algebra argument (the "no-go", N below) — stated as a prediction, to be checked.
- (h6) With the bar anti-involution `σᵢ† = σᵢ⁻¹`, `q† = q⁻¹`, every braid `b` has `b b† = 1`.

## 1. Objects (unchanged from A1; nothing new)

- `R = ℚ(q)`; `H₃(q)`, `σᵢ² = hσᵢ + 1`, braid relation; blocks `(3)`: σ ↦ q, `(2,1)`: A1's `S0, S1`,
  `(1³)`: σ ↦ −q⁻¹.
- Mass `m(w) = [2]³ q^{−2wr(w)} τ(w)`, `τ = y₍₃₎χ₍₃₎ + y₍₂,₁₎χ₍₂,₁₎` (A1 probe machinery, reused).
  `m` is a trace on `ℚ(q)[B₃]` that factors through `H₃(q)` after the writhe rescaling σ ↦ q⁻²σ.
- Leptons: `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹` (= σ₀³L, L = σ₀σ₁⁻¹), `τ_ℓ = σ₀⁶σ₁⁻¹`.
- Photon: the B₃-conjugacy class of `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`; magnetic direction
  `V = σ₀σ₁⁻¹` (standard representative). Conjugation acts on all four terms by the same braid.
- Vertex operators are never commuted: every product is kept in the written order; only the trace
  property of `m` (and of characters) is used.

## 2. Candidates (all are reported, whatever the outcome)

General form: a class-level magnetic response `F(ℓ, x)`, linear in the lepton, with
`F(ℓ, b x b⁻¹) = F(ℓ, x)` for every braid `b`. Reduced response `ρ(ℓ) = F(ℓ, V) / F(ℓ, 1)`.
`g = 2ρ` (A1's D3 convention, fixed once).

- **C1 = (i-a)** Finite image of B₃ in `H₃(q)` at `q = e^{iπ/r}`, `r = 3,…,12`. Enumerate the projective
  image of B₃ in the `(2,1)` block (exact cyclotomic arithmetic, cap 20 000 elements). Where finite:
  `E(x) = |G|⁻¹ Σ_{g∈G} g x g⁻¹` (blockwise; 1-dim blocks are fixed by conjugation),
  `F(ℓ,x) = m(ℓ·E(x))`. Also check `E(V) = π_Z(V)` there.
- **C2 = (i-b)** `B₃ → SL(2,ℤ) → SL(2,ℤ/N)`, σ₀ ↦ [[1,1],[0,1]], σ₁ ↦ [[1,0],[−1,1]], `N = 2,…,10`.
  Class sum `C_V` of the image of V. There is no qou mass trace on SL(2,ℤ/N), so the trace used is
  the permutation character on `(ℤ/N)²` (number of fixed vectors), the most natural char-0 trace of that
  quotient: `F_N(ℓ, V) = Σ_{g∈C_V} fix(ℓg) / |C_V|`, `ρ_N(ℓ) = F_N(ℓ,V)/fix(ℓ)`.
- **C3 = (ii)** Generic `q`: `F(ℓ,x) = m(ℓ·π_Z(x))`, `π_Z(x) = Σ_λ (χ_λ(x)/d_λ) E_λ` (the centre-valued
  trace = trace-form projection onto `Z(H₃(q))`).
- **C4 = (iii-L)** GDH-type, linear: a positive spectral functional over the excitation spectrum of the
  lepton block: weights `p_λ(ℓ) = y_λ χ'_λ(ℓ)` over the blocks λ (and eigenvalues within λ), times the
  only class-invariant linear strength of the magnetic direction in block λ, `χ_λ(V)/d_λ`.
- **C5u = (iii-Q, unitary)** GDH-type, quadratic (|matrix element|² strengths, as in GDH's cross
  sections), with the bar *-structure (h6) that makes B₃ unitary (positivity at |q| = 1):
  `F(ℓ, V) = m(ℓ·π_Z(V V†))`.
- **C5s = (iii-Q, self-adjoint)** the same with the real-q *-structure `σᵢ* = σᵢ`, `q* = q`
  (positivity at real q, where q₀ lives): `F(ℓ, V) = m(ℓ·π_Z(V V*))`.

## 3. Tests

**R0 (requirement, class function).** Replace V by each of `σ₀^{±1}Vσ₀^{∓1}`, `σ₁^{±1}Vσ₁^{∓1}`
(and, for C5, conjugate inside the product correctly). Pass iff ρ is unchanged, exactly.

**T1 (decisive).** `ρ(e) = ρ(μ) = ρ(τ_ℓ) = 1` exactly, for every q (C3–C5: identity in ℚ(q);
C1: at each finite-image root of unity; C2: at each N). Secondary **T1u**: `ρ(e) = ρ(μ) = ρ(τ_ℓ)`
(universality with any constant).

**T2.** One-photon correction, `α` symbolic, loop contraction `ψₐψ_b → (α/π)δ_ab` over the three
photon directions `X ∈ {σ₀, σ₁, V}` (fixed here; no free λ). Two dressings, both reported:
- **D4c** (A1's conjugation): `½[X,[X,V]]`; `c_c(ℓ) = ½Σ_X F(ℓ,[X,[X,V]])/F(ℓ,V)`.
- **D4s** (sandwich `γVγ` with the normalisation `γγ`, Ward-type subtraction):
  `c_s(ℓ) = Σ_X [ F(ℓ, XVX)/F(ℓ,V) − F(ℓ, XX)/F(ℓ,1) ]` (C5: the second-order coefficient of
  `F(ℓ, WW†)/F(ℓ, γγ†)`, `W = γVγ`, divided by its tree value).
`a(ℓ) = (α/π)·c(ℓ) + O(α²)`. **Schwinger-like iff c(ℓ)|_{q=1} = 1/2 for e, μ and τ_ℓ** and c has the
right sign (c > 0 near q = 1). `c(q)` is recorded as a rational function.

## 4. Predictions (made now)

- **N (no-go, h5).** For any `F(ℓ,x) = Σ_λ w_λ(x) χ'_λ(ℓ)` (any class function of the lepton on H₃),
  T1u for e, μ, τ_ℓ forces `w_λ(x) = κ(x)·y_λ`, i.e. `F(ℓ,x) = κ(x)·m(ℓ)`: the lepton's structure decouples
  from the photon. Reason: `χ₍₂,₁₎(e) = 0` fixes `w₍₃₎`, μ fixes `w₍₂,₁₎`, τ_ℓ fixes `w₍₁³₎`, provided
  the 3×3 character matrix of (e, μ, τ_ℓ) is invertible over ℚ(q) (to be checked). Prediction: holds.
- **C3:** R0 pass; ρ(e) = 1 for all q (h1); ρ(μ), ρ(τ_ℓ) ≠ 1 (h2 and N), equal to 1 at q = 1.
  **T1 FAIL.**
- **C1:** R0 pass; `E(V) = π_Z(V)` at every finite-image semisimple root of unity (h4); T1 FAIL at those
  q where `χ₍₂,₁₎(μ) ≠ 0` and `χ₍₂,₁₎(V) ≠ 2`.
- **C2:** no value predicted; I expect T1 FAIL for some N (nothing forces equality).
- **C4:** identical to C3 (prediction), hence T1 FAIL.
- **C5u:** R0 pass; ρ ≡ 1 for every lepton and every q: **T1 PASS, but vacuous** — the same holds
  for any braid in place of V (the electric directions too), so it carries no magnetic information.
- **C5s:** R0 FAIL (not a class function, since σᵢ is not unitary for this *); T1 FAIL.
- **T2, D4c:** `c_c ≡ 0` for every class-level linear candidate (h3; for C2 the class sum is central).
  **T2 FAIL** (no first correction).
- **T2, D4s:** at q = 1 the three leptons all map to transpositions of S₃, and X² = 1 for X = σᵢ;
  I predict `c_s(1) = 0` for C1/C3/C4 → **T2 FAIL**. C2 and C5: no value predicted; expect FAIL.

No measured value enters any criterion. No candidate is chosen or discarded by closeness to data.
q₀ = 11099785827513808076/10¹⁹ (exact rational) is used only for orientation values.
