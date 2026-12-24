# Attack B preregistration: a real-q readout R_q of the Bloch class 2[ζ₆] (2026-12-18)

Written before any evaluation at q₀. Nothing below is changed after the numbers are seen;
any later addition is marked "post-hoc" and is not scored.

## Target and pass criterion (comparison only, no measured value in a derivation)

V = Vol(4₁) = 2D(ζ₆) = 2Cl₂(π/3), ζ = ζ₆ = e^{iπ/3}. ħ_q = 1 − q⁻¹, t = log q.
A readout R_q is scored by δ(q) := R_q(2[ζ])/V − 1, so that R_q/ħ_q² = (V/ħ_q²)(1 + δ).
q₀ = 1.1099785827513808076 is the proton pin, used as given.
**Pass:** δ(q₀) ∈ −2.112e-7 × [0.9, 1.1]. Anything else fails. No candidate, rule,
normalisation or truncation is chosen after seeing δ(q₀); every listed variant is reported.

## Closed list of candidates and their q ↔ (b, N) rules

Two rules for the semiclassical parameter, both reported for every candidate that needs one:
- ρ1: ħ = ħ_q (i.e. 2πb² = 1 − q⁻¹, or 2π/N = 1 − q⁻¹);
- ρ2: ħ = log q (2πb² = log q, or 2π/N = log q; the modulus of the root-of-unity
  parameter q = e^{2πi/N}, resp. of e^{2πib²}).

**B1. Faddeev quantum dilogarithm Φ_b, b > 0 real.** Single tetrahedron with shape x:
z_x = log(−x)/(2πb) (principal branch), readout R^F([x]) = ħ·|log|Φ_b(z_x)||, sign fixed by the
orientation so that the ħ → 0 limit is D(x); additive on classes, R(2[ζ]) = 2R([ζ]).
Expansion source: log Φ_b(w/2πb) ~ Σ_{n≥0} (2πib²)^{2n−1} B_{2n}(½)/(2n)! Li_{2−2n}(−e^w)
(Andersen–Kashaev 2011). Numeric check of the exact Φ_b via its integral representation.

**B2. Andersen–Kashaev state integral of 4₁ at real b.** Z(b) with
log Z ~ V/ħ − ¼ log 3 + Σ_{k≥1} a_k ħ^k, ħ = 2πb², the a_k from the 4₁ series
Φ̂(h) = 1 + 11h/(72√−3) + 697h²/(2(72√−3)²) + … at h = 2πib² (Garoufalidis–Zagier 2111.06645,
Andersen–Kashaev 2011; the 11/72, 697/10368 rungs are certified in the corpus 2026-11-28 audit).
Two normalisations, both reported: B2-full R = ħ log Z; B2-τ R = ħ log(3^{1/4} Z) (one-loop /
torsion normalised, Dimofte–Garoufalidis 1-loop invariant).

**B3. Jackson cone sum (#14384, #14627), F(x) = 2D(ζ₆x).**
- B3a: classical F, cone ℕ², N → ∞ (the Lean double telescope, exact at every q):
  ħ_q² Σ_cone(θ_p²F)(p^{|γ|}) = F(1) − 2F(p^N) + F(p^{2N}).
- B3b: same, finite square a, b < N with the two cutoff rules N = ⌊1/ħ_q⌋ and N = round(2π/log q)
  (the only N ↔ q rules in the corpus: the Jackson step count and Kashaev's root of unity).
- B3c: finite-q weights inside F: F_q(x) = 2 Im Li₂^J(ζ₆x), Li₂^J(x) = −ħ_q log(x; q⁻¹)_∞,
  N → ∞, giving R_q = Q_J(q) (already scored 2026-12-07 in a re-pinned setting; here at fixed q₀).

**B4. Cyclic quantum dilogarithm (q-analogue of Bloch–Wigner).** ω = e^{2πi/N},
D_N(x) = Π_{k=1}^{N−1} (1 − xω^k)^{k/N}, readout R^cyc([x]) = −(2π/N)·log|D_N(x)|, additive.
N tied to q by ρ1 / ρ2 (N is then non-integer: evaluate the all-orders Euler–Maclaurin
expansion; exact products at the two bracketing integers reported as a disclosure).

## What is computed for each

Exact expansion of δ in ħ (sympy, closed forms in √3, π, V, log 3), the first nonzero
correction in closed form and its sign, δ(q₀) at mpmath ≥ 50 dps under each rule, and the
ratio δ(q₀)/(−2.112e-7). No mixture, shift, weight or normalisation beyond those listed.
