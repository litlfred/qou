# Attack A1′ report: magnetic responses that depend only on the B₃ class of the photon

2026-12-18. Preregistration: `PREREGISTRATION.md` (written 19:36Z, before any A1′ script existed; its
disclosure lists the facts h1–h6 I had worked out by hand). Probe: `class_response_probe.py` (reuses
`../attackA1/g_factor_probe.py`), output `class_response_probe_output.txt`. Post hoc (explanatory only):
`posthoc_c5u_split.py` → `posthoc_c5u_split_out.txt`. Lean: `LeptonGFactorClass.lean`.
Exact arithmetic throughout (sympy over ℚ(q); ℚ[x]/Φ₂ᵣ for roots of unity; ℤ/N). α is symbolic;
no measured value enters any statement; nothing was fitted; every candidate tested is reported.

Leptons `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ_ℓ = σ₀⁶σ₁⁻¹`; photon = B₃-class of
`1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`, magnetic direction `V = σ₀σ₁⁻¹`. Mass `m` as in A1.

## 1. Verdicts

| candidate | R0 class function | T1 ρ(e)=ρ(μ)=ρ(τ)=1 ∀q | T1u universal | T2 D4c (conj.) | T2 D4s (sandwich) / C5 |
|---|---|---|---|---|---|
| C3 (ii) centre-valued trace π_Z, generic q | pass | **FAIL** (e passes; μ, τ fail) | fail | c ≡ 0 (FAIL) | c(e) ≡ 0; c(μ), c(τ) vanish at q=1 (FAIL) |
| C1 (i-a) B₃ image at q = e^{iπ/r} | pass (= π_Z there) | **FAIL** at r = 4, 10; at r = 6 e, μ pass, τ fails | fail | c ≡ 0 | = C3 at those q (c(1) undefined: no q = 1 point) |
| C2 (i-b) SL(2,ℤ/N), N=2..10 | pass | **FAIL** for N ≥ 3; pass at N = 2 (= S₃, the q = 1 limit) | fail for N ≥ 3 | c ≡ 0 | rationals ≠ 1/2, mixed signs |
| C4 (iii-L) linear GDH-type spectral functional | pass | **FAIL** (identical to C3) | fail | c ≡ 0 | = C3 |
| C5u (iii-Q) quadratic, bar-unitary | pass | **PASS, but vacuous** | pass | — | c(1) = 3 ≠ 1/2 (FAIL); right sign at q=1 |
| C5s (iii-Q) quadratic, real-q self-adjoint | **FAIL** | FAIL (μ, τ) | fail | — | c(1) = 3 ≠ 1/2 (FAIL) |

Overall: **negative.** No candidate gives a non-vacuous lepton-universal g = 2, and none gives a
Schwinger-like first correction. Every preregistered prediction held (§4).

## 2. Results, with status

**Theorem (block characters; Lean `tr_electron_21`, `tr_muon_21`, `tr_V_21`).** In the `(2,1)` block,
`χ(e) = 0`, `χ(μ) = −h(1+h²)(h²+3)` (`h = q − q⁻¹`), `χ(V) = 1 − q² − q⁻²`. Exact computation also gives
`χ'(τ_ℓ) = −(q²−1)(q⁴+1)(q⁸+1)/q¹⁷`.

**Theorem (no-go for class-level responses; Lean `class_response_universal_forces_scalar`).** Let
`F(ℓ, x) = Σ_λ w_λ(x) χ'_λ(ℓ)` be any response that is a class function of the lepton, i.e. any trace on
`H₃(q)` in ℓ. If it is lepton-universal (`F(ℓ,V) = κ·m(ℓ)` for ℓ = e, μ, and for τ_ℓ when the `(1³)` block
is allowed), then `w_λ(V) = κ y_λ` in every block, i.e. `F(·, V) = κ·m`. The lepton's structure then
decouples from the photon. Proof: `χ₍₂,₁₎(e) = 0` fixes `w₍₃₎`, then μ fixes `w₍₂,₁₎`. With all three blocks,
the e/μ/τ character matrix has determinant
`−(q−1)²(q+1)²(q²+1)Φ₃(q)Φ₆(q)Φ₁₂(q)/q²⁹ ≠ 0` (exact), so τ fixes `w₍₁³₎`. The Lean statement covers the
corpus two-row trace (`[CommRing R] [NoZeroDivisors R]`, no division).
Consequence: **for any class-level vertex, T1 holds iff the vertex acts as the scalar κ(V)·1 with κ(V) = κ(1).**
π_Z(V) = E₍₃₎ + E₍₁³₎ + ½(1 − q² − q⁻²)E₍₂,₁₎ is not scalar (`χ₍₂,₁₎(V)/2 = 1` only at `[3]_q = 0`).

**C3 (ii), exact.** `ρ(e) = 1`;
`ρ(μ) = (q¹⁴+3q¹⁰−q⁸+3q⁶−3q⁴+2q²−1)/(2q²(q⁸+q⁴−q²+1))`,
`ρ(τ_ℓ) = (q¹⁴+2q¹⁰−q⁸+q⁶−2q⁴+2q²−1)/(2q²(q⁸−q²+1))`, both 1 at q = 1.
At q₀ (orientation only): 1.4743 and 1.5631, so class-averaging makes the muon defect *larger* than A1's 1.338.
The representative dependence found by A1 is gone (R0 exact zeros), as intended.

**C1 (i-a), exact cyclotomic enumeration.** The image of B₃ in the `(2,1)` block at `q = e^{iπ/r}`, r = 3..12, is
finite only for r = 4 (|G| = 48), r = 6 (48) and r = 10 (240). (Cap: 20 000 elements. r = 3 is the
non-semisimple point `[3] = 0`.) This agrees with Jones's known finiteness list for B₃; the list was recalled,
not ingested from a source. At each finite point the explicit group average `|G|⁻¹Σ gVg⁻¹` equals
`π_Z(V) = (trV/2)·I` exactly. So C1 is C3 specialised (h4). At r = 6, ρ(μ) = 1 because `χ₍₂,₁₎(μ)` has the
factor Φ₁₂(q); ρ(τ_ℓ) ≠ 1 there.

**C2 (i-b).** The trace is the permutation character on (ℤ/N)², since the qou mass has no SL(2,ℤ/N) form.
- N = 2: ρ = 1 for all three leptons, because SL(2,ℤ/2) ≅ S₃ is the q = 1 case and every lepton maps to a
  transposition.
- N ≥ 3: no universality. For example, N = 3 gives ρ = 7/3, 7/3, 2/3 and N = 5 gives 5/3, 2, 10/3.

The full table is in the output file.

**C4 (iii-L).** I took a positive spectral functional over the levels of the lepton block, with weights y_λ,
and gave it the only class-invariant linear magnetic strength, χ_λ(V)/d_λ. The result equals C3 exactly for
e, μ and τ_ℓ. (The electron levels are ±q⁻⁶, which confirms h1.) **Theorem (by h3/h4):** any functional that is
linear and class-invariant in the photon factors through π_Z, so a linear GDH-type sum rule adds nothing to (ii).

**C5u (iii-Q, bar-unitary `σᵢ† = σᵢ⁻¹`, `q† = q⁻¹`).**
- **T1:** ρ ≡ 1 for every lepton and every q. **Vacuous:** `uu† = 1` for every braid u (Lean
  `quadratic_response_unit`), and σ₀ and σ₁ in place of V also give ρ = 1. The response cannot tell the
  magnetic direction from the electric ones.
- **T2:** the second-order coefficient relative to the tree value is
  - `c(e) ≡ 3`;
  - `c(μ)`, `c(τ_ℓ)` are degree-32 rational functions (output file) equal to 3 at q = 1;
  - at q₀ (orientation only), c(μ) = −2.91 and c(τ_ℓ) = −4.40.

  Post hoc split: each of the three photon directions contributes exactly 1 at q = 1, and for every q for the
  electron. So c(1) counts photon directions: it has the right sign but is not 1/2.

**C5s (iii-Q, real-q `σᵢ* = σᵢ`).**
- **R0 fails.** The conjugates by σ₀ and σ₀⁻¹ change F(μ) and F(τ) by nonzero terms ∝ (q²−1)³. σᵢ is not unitary
  for this *, so the response is not a class function.
- **T1 fails.** ρ(e) = 1, but ρ(μ) and ρ(τ) are not identically 1 (0.979 and 0.975 at q₀).
- **T2:** c(e) = (q²+2)/q², and c(1) = 3 for all three leptons.

**T2, D4c (A1's conjugation dressing): theorem.** Every trace kills `XXV − 2XVX + VXX` (Lean
`character_double_commutator`; only cyclicity is used, and nothing is commuted). So c ≡ 0 for every class-level
linear response (C1–C4). The exact output agrees: c_c = 0 for C3 and for every N in C2.

**T2, D4s (sandwich γVγ with Ward subtraction γγ).**
- C3: c(e) ≡ 0. c(μ) and c(τ_ℓ) are exact rational functions (output file) with c(1) = 0. At q₀
  (orientation only) they are −0.89 and −1.03.
- C2: rationals such as −16/7 and 5/4, with mixed signs and none equal to 1/2.

## 3. Lean

`LeptonGFactorClass.lean` (namespace `QOU.StandardModel.LeptonGFactorClass`) is ring-first:
`[CommRing R]`, plus `[NoZeroDivisors R]` for the no-go. It uses no ℝ, no division and no `Matrix`: a
2×2 block is a 4-tuple, and `q` is a unit given as `q * qi = 1`. Verified with
`PATH=/root/.elan/bin:$PATH bash scripts/lean-verify.sh …/LeptonGFactorClass.lean` from `/home/claude/qou`:
**exit 0, sorry-free** (against the restored Mathlib oleans; `lake` was not run). It contains
`S1_mul_S1inv`, `tr_electron_21`, `tr_muon_21`, `tr_V_21`, `class_response_universal_forces_scalar`,
`character_double_commutator` and `quadratic_response_unit`.

## 4. Preregistered predictions vs outcome

N held, with nonzero determinant. C3 T1 FAIL held, as did C1 = π_Z with T1 FAIL. C2 FAIL held for N ≥ 3; N = 2
passes, as the q = 1 reasoning implies. C4 = C3 held. C5u vacuous pass held. C5s R0 fail held. D4c c ≡ 0 held.
D4s c(1) = 0 for C3 held. Not predicted: c_s,C3(e) ≡ 0 for all q, the C5 value c(1) = 3, and the r = 6
coincidence ρ(μ) = 1.

## 5. What this means, and what would change it (owner decisions)

1. The no-go shows that a class-function definition can only reach lepton-universal tree g = 2 by making the
   magnetic vertex a scalar. That makes "g = 2" a normalisation rather than a derived result, as in C5u.
   A non-vacuous T1 needs a response that is **not** a trace in the lepton. Examples: one nonlinear in ℓ's
   spectrum (GDH-proper energy denominators 1/ω_n, which leave ℚ(q) through logarithms), or one that uses
   structure beyond H₃, such as a spin/helicity grading the photon class does not yet carry. Neither was tested.
2. With a class-level vertex, A1's conjugation dressing is identically invisible. The other dressings give
   c(1) ∈ {0, 3}, and these values are fixed by the S₃ limit (transpositions, X² = 1) or by counting photon
   directions, never 1/2. This agrees with A1's T4: the Schwinger 1/2 needs structure that survives q → 1 and is
   not captured by S₃ cycle counting, for example a derived photon propagator or loop measure (A1 §5.2).
3. Choosing a contraction measure α/(6π) instead of α/π would turn C5u's 3 into 1/2. That is a fit, so it is
   **not** proposed; it is recorded so that nobody mistakes it for a result.
