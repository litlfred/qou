# F18 pre-registration: four dilog routes to close M_tower gaps

Committed before any F18 computation. Owner, verbatim: *"how can we use dilog results to close gaps?"*,
*"explain the "slots" setup more.... do w ened more slots in mass tower? from polylog?"*; lead priority
relay: *"try--- ays to get more slots: … Start w/ what aligned to polylog/corpus/electrical networks"*,
*"Multi-argument polylogs--> per strand (pair?)"*.

Objects (all on main or in the cited audits): f(x) = −Li₂^q(−x) = h Σ_m ln(1 + x q^{−(2m+1)}) = h ln E(x),
p = q⁻², h = q − q⁻¹, E(x) = Σ_j p^{j²/2} x^j/(p;p)_j (F12g), q = q₀ (proton pin, 1.10997858…).
Per-nucleon fidelities at colour k = 1, def chart x = 1/R̂ (f10m `Rdef`) and bar chart x = 1/R* (f10m
`Rstar`). Arithmetic: mpmath ≥ 60 dps; no float64. AME is a diagnostic only, nothing is chosen by it.

Verdict vocabulary: DERIVED / CHOSEN / REFUTED / OPEN-with-route.

## Route 4 (FIRST, lead priority): multi-argument quantum-cluster dilog

**Construction M (fixed here).** Give slot i a quantum-torus variable X_i with X_i X_l = q^{2ε_il} X_l X_i,
ε antisymmetric. The scalar is the Weyl-symbol character χ(X^a) = x^a of the ordered product
Ψ-product ∏_i E(X_i). Since X_i^a X_l^b = q^{abε_il}[X^{a e_i + b e_l}]_Weyl, this is the **Nahm sum**

    Φ_Λ(x) = Σ_{j ∈ ℕⁿ} p^{½ jᵀ(I + Λ) j} xʲ / ∏_i (p;p)_{j_i},     Λ_il = Λ_li = ε_il (i < l), Λ_ii = 0,

and M_bound = h ln Φ_Λ. Pre-registered claims to test:
- M1 (cluster decomposition): Λ block-diagonal ⇒ Φ factorises ⇒ M additive. Exact.
- M2 (convexity sign rule): B(S) = M(pieces) − M(S) = −h ln⟨exp(ln p Σ_{i<l} Λ_il j_i j_l)⟩_E, the
  expectation in the product measure ∝ ∏ p^{j²/2}x^j/(p)_j. Prediction: the connected 3-body u₃ is
  ≤ 0 at second order in Λ for EITHER sign of Λ (variance positivity).
- M3: compute per-subset Ursell u₂, u₃, u₄ (Möbius over sub-nuclei, as f9e) for uniform all-pair
  coupling Λ_il = λ, λ ∈ {−1, −½, +½, +1} (the integer and half-integer quantum-torus values; no
  scan selects anything), both charts. Ratios ³H/²H, ³He/²H, ⁴He/²H against 3.81/3.47/12.72.
- M4 (per-pair variant): one argument per bond x_b (b = nucleon pair), coupling λ between bonds
  sharing a nucleon, 0 between disjoint bonds (cluster decomposition). Prediction: u₃ first order in λ,
  u₄ = 0 at first order, so u₄ > u₃ fails at weak coupling.
- M5 (extensivity): for all-pair coupling λ fixed, B grows like the pair count (∝ A²), not A.
- M6 (canonicity): whether ε is fixed by the braid word. Test: the antisymmetric over/under count
  between strands reduces to the permutation's inversion parity (0 on every pure braid). Prediction:
  canonical but trivial on pure couplers, so a nontrivial Λ needs a choice (linking matrix,
  Kron incidence); state which.
- M7 (Markov / conjugation): Φ_Λ depends on the word only through Λ; report what Λ inherits.

Corpus prior (must be cited, not re-derived): the paste-S12 pentagon cross term was refuted-(a) — adjacent
Hecke letters are not a q-Weyl pair (`SuqHaar.lean`, open-questions table).

## Route 1: modularity (Nahm)

- N1: E(1) = (−p^{1/2}; p)_∞ is, up to a p-power, the eta quotient η(τ)²/(η(τ/2)η(2τ)) (Nahm rank 1,
  A = 1, b = 0: modular). Check numerically, including the τ → −1/τ image.
- N2: the cable generating function under the def's trace, Σ_j τ(P_j)(x/h)^j with τ(P_j) = [j+1]/[2]^j,
  is a rational function of q (closed form). Prediction: modularity selects τ₀ (premise C) over z_D.
- N3: orientation. Prediction: E(x)E(1/x) = θ(x)/(p;p)_∞ (F12e) and Faddeev's Φ_b(z)Φ_b(−z) = Gaussian
  are both symmetric in x ↔ 1/x, so modular covariance cannot choose an orientation; it converts the
  Θ residual into the exact Gaussian h ln²x/(4 ln q) plus the dual-nome q̃ term. Check the size of the
  q̃ term at q₀.

## Route 2: pentagon / quantum exponential

- P1: the quantum-exponential law E(U)E(V) = E(U + V), UV = q²VU, determines the coefficients
  c_n uniquely from c_1 (hence the per-level product). Check the recursion exactly (sympy) for n ≤ 6.
- P2: Markov stabilisation is a trace statement; the pentagon is an operator identity (it gives the
  braid relation / Reidemeister III via Kashaev's R from four Ψ's). Prediction: REFUTED as a route to
  Markov II; per-level additivity DERIVED conditional on the Weyl-pair premise.

## Route 3: Bloch–Wigner / volume

- V1: classical limit h → 0: −2 Im f(−e^{iπ/3}) → 2D(e^{iπ/3}) = Vol(4₁). Compute at q₀ and the
  deviation.
- V2: Re Li₂(e^{iπ/3}) = π²/36 and CS(4₁) = 0. Prediction: no canonical dilog identity outputs the
  integer 12 or the explicit factor 2 of m_p/m_e = 2(Vol(4₁)/ħ_q²)F_Bor − 12; the Vol = 2D(ω) "2" is
  the tetrahedron count of 4₁, which is a different 2.

## Decision rules

- Route 4 passes (c) only if some pre-registered λ gives u₄ > u₃ > 0 in BOTH charts. A pass would be
  reported as "survives", not adopted. If M2's sign rule holds, (c) is REFUTED for construction M.
- Any number within 10% of an AME ratio after the fact is reported as coincidence unless it was a
  pre-registered prediction.
