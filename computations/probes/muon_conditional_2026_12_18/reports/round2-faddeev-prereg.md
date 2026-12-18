# Round 2 preregistration: is there a derived real/unitary pairing of the Faddeev readout? (2026-12-18)

Written before any evaluation at q₀ in this round. Disclosure: the author has read synthesis.md,
so the two numbers already seen there (Dec-11 geometric form with ħ ↦ iħ on ħ_q: 1.23×; arithmetic
form: 0.946×) are known. That is why the pass rule below admits only forms **forced by a stated
relation**, and why the look-elsewhere family is fixed here, in full, before anything is computed.
Nothing below is changed after the numbers are seen; later additions are marked "post-hoc" and are
not scored.

## Objects and conventions

- ζ = ζ₆ = e^{iπ/3}, D = D(ζ) = V/2, V = Vol(4₁). c_n := B_{2n}(½)/(2n)! · Im Li_{2−2n}(ζ) (c₀ = D).
- Faddeev's parameter ħ' := 2πib², q = e^{ħ'}, q̃ = e^{−2πib⁻²} (Garoufalidis–Kashaev 1304.2705 §1.1).
  Asymptotic series (Andersen–Kashaev 1109.6295, as used in attack B1):
  ħ'·log Φ_b(z_x) ~ Σ_{n≥0} ħ'^{2n} B_{2n}(½)/(2n)! · Li_{2−2n}(x), x = −e^{2πbz} = ζ.
- Readout per tetrahedron: R := Im(ħ'·log Φ_b) with orientation fixed so that R → D; 2[ζ] doubles it;
  δ := R(2[ζ])/V − 1 (same convention as attack B; carrier V/ħ_q² untouched).
- **Unitary side** (b real, |q| = 1, ħ' = iħ, ħ = 2πb² > 0): f_U(ħ) := 1 + δ_U = Σ (−1)ⁿ c_n ħ^{2n}/D. This is attack B1.
- **Real side** (b² ∈ iℝ, q real, ħ' real): f_R(ħ') := Σ c_n ħ'^{2n}/D. Formally f_R(ħ') = f_U(−iħ').
- Two rules for ħ' at q₀ (as in attack B): ρ1: ħ' = ħ_q = 1 − q⁻¹; ρ2: ħ' = log q.

## Step A: relations examined and what each forces (literature first)

The symmetries of Φ_b act on τ := b² (q = e^{2πiτ}). The unitary line is τ ∈ ℝ₊ (|q| = 1); the real-q
line is τ ∈ iℝ (q ∈ (0,1) or (1,∞)). A real/unitary pairing needs a relation that maps one line to
the other, i.e. multiplies τ (equivalently ħ'²) by ±i (resp. −1).

| # | Relation (source) | Action on τ | Maps real-q line ↔ unitary line? | Forced form |
|---|---|---|---|---|
| L1 | Modular duality Φ_b = Φ_{b⁻¹} (Faddeev 1995, hep-th/9504111; FK 1994) | τ ↦ 1/τ | no (iℝ → iℝ, ℝ₊ → ℝ₊) | none for ħ ↔ iħ; pairs q ↔ q̃ |
| L2 | Inversion Φ_b(x)Φ_b(−x) = e^{iπx²}Φ_b(0)², Φ_b(0) = q^{1/24}q̃^{−1/24} (GK 1304.2705 §1.1) | τ fixed; shape x ↦ 1/x | no | inversion-symmetrised readout; to be shown **identical** to the unpaired one |
| L3 | Conjugation \overline{Φ_b(z)} = 1/Φ_{\bar b}(\bar z) (standard; FK; AK) | τ ↦ \bar τ | no (both lines are mapped to themselves up to τ ↦ −τ) | none |
| L4 | b ↦ −b | τ fixed | no | none |
| L5 | Double sine S₂(z\|ω₁,ω₂): ω₁ ↔ ω₂, homogeneity S₂(cz\|cω₁,cω₂) = S₂(z\|ω₁,ω₂), reflection | τ = ω₁/ω₂ ↦ τ, 1/τ | no (homogeneity leaves τ fixed) | none |
| L6 | GK q/q̃ factorisation, Φ_b = (e^{2πb(x+c_b)};q)_∞/(e^{2πb⁻¹(x−c_b)};q̃)_∞, valid for Im τ ≠ 0 (GK 1304.2705) — includes real q; 4₁: I = −(i/2)(q/q̃)^{1/24}(bG(q)g(q̃) − b⁻¹G(q̃)g(q)) | — | no: pairs q with q̃ (S-dual), both real when q is real | **F-R** (analytic continuation to real q) and **F-S** (= F-R × q̃-factor) |
| L7 | Hermitian structure: FK 1994 (Hermitian q̂, p̂), Faddeev 1995 modular double, Kashaev quantum Teichmüller, AK TQFT: unitary regimes b ∈ ℝ or \|b\| = 1 | on \|b\| = 1: q̃ = \bar q | real q on \|b\|=1 only at τ = ±i (q = e^{∓2π}) | none at q₀ (q₀ ≠ e^{±2π}) |
| L8 | Amphichirality of 4₁: invariants invariant under q ↦ q⁻¹ | τ ↦ −τ, ħ' ↦ −ħ' | no; and R is already even in ħ' | none |
| L9 | Murakami–Tran 2109.04664 Thm 1.1: real ξ > κ, J_N(E; e^{ξ/N}) ~ (√π/2sinh(ξ/2))T(ξ)^{1/2}(N/ξ)^{1/2}e^{NS(ξ)/ξ} | different scaling (fixed ξ = N log q) | no; leading S(ξ)/ξ is not Vol at real ξ; half-integer power of N | none |
| L10 | Corpus Wick pairing (2026-12-11 audit): z = v − v⁻¹ ↦ iz, w = z² ↦ −w; ∇(4₁)(z) = ∇(3₁)(iz) | in the readout: ħ' ↦ i·(…) only in the chart z = 2 sinh(ħ'/2) | it **defines** a real/unitary pair, but it is the hypothesis under test, not an independent relation, and the Conway identity pairs two knots, not one readout with itself | none (disclosure row D-W) |

**Prediction written before computing:** no relation in L1–L9 forces a real/unitary pairing. The
only form forced at real q is the single-sided analytic continuation F-R. If this holds, the result
is a valid negative and F-R is scored.

## Step B: scored candidates (pass-eligible: forced only)

- **F-R** (forced by L6 + "q is real"): δ_R(ħ') = f_R(ħ') − 1, under ρ1 and ρ2; exact object at ρ2:
  the real-q Pochhammer readout t·Θ_{½}(t) (q̃ factor separately bounded).
- **F-S** (L6): F-R plus the q̃ factor; reported as F-R + a bound on the q̃ part.
- **F-I** (L2): the inversion-symmetrised readout; proved identical to the unpaired readout, so it
  inherits the F-R / B1 values and is not a separate number.

**Pass rule.** δ(q₀) ∈ −2.112e-7 × [0.9, 1.1] **and** the form is forced by the stated relation.
Anything else fails. No form, chart, rule or normalisation is chosen after δ(q₀) is seen.

## Step C: disclosure rows (not pass-eligible) and the look-elsewhere family

- **D-W** (L10, the corpus definition): S² = f_R(t)·f_U(θ) with w(real) = −w(unitary), i.e.
  4 sinh²(t/2) = 4 sin²(θ/2), t = log q. Geometric (Dec-11 form) and arithmetic both reported.
- **Look-elsewhere family LE (fixed now, 30 members):** base parameter ħ' ∈ {ħ_q (ρ1), log q (ρ2)}
  × chart u(ħ') ∈ {ħ', 1 − e^{−ħ'}, e^{ħ'} − 1, 2 sinh(ħ'/2), 2 tanh(ħ'/2)} × form ∈ {A, G, H}.
  For a chart u, write f_R as a series g_u(u) and pair g_u(u) with g_u(iu) (the Wick map in that
  chart): A = (g(u) + g(iu))/2, G = √(g(u)g(iu)), H = 2g(u)g(iu)/(g(u) + g(iu)). Every member removes
  the u² term. Reported: the number of members with δ within ±10 % (≈ 1σ) of −2.112e-7. Each member
  is computed exactly to order u⁸ (sympy) and then evaluated (mpmath 60 dps); no member is pass-eligible.

## Computation plan

1. sympy: the c_n in closed form (√3, V); f_U, f_R; the inversion identity Im Li_{2−2n}(1/ζ) =
   −Im Li_{2−2n}(ζ) (n ≥ 1) and the reality of the e^{iπx²}, Φ_b(0)² terms at order ħ'²; the chart
   re-expansions and the A/G/H pairs for all 30 LE members; closed form of the u⁴ coefficient.
2. Exact check of F-R at ρ2 against t·Θ_{½}(t) by direct summation, and the q̃ bound.
3. mpmath 60 dps at q₀ = 1.1099785827513808076: F-R (ρ1, ρ2), D-W, LE (30 rows).
4. Optional Lean (scratch): (1 − x)(L + M + 1) = 0 from (1 − x)L = x, (1 − y)M = y, xy = 1 (the Li₀
   inversion, ring-first) and the Wick-pair coefficient identities over any commutative ring.
