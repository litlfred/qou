# Pre-registration: a quantum replacement for Vol(4₁) in the muon relation

Thread "Make the muon relation fully quantum" (2026-12-07). Source: conjecture audit
2026-12-07 (`muon-lepton-relation`: "mixes a classical invariant with a q-deformed one").
Nothing here is wired; no measured value enters a proof or a Lean file.

## Disclosure (read first)

An exploratory scan of three candidates at the proton-pinned q₀ was run *before* this file
was written (numbers in `probe.out.txt`, section "exploratory"). Those numbers are not
preregistered tests. The predictions below are first-order expansions, worked by hand
before the confirmatory run, and the confirmatory tests are (i) the q → 1 scaling of each
candidate and (ii) the 100-dps evaluation against the bar.

## Question

`conj:muon-lepton-relation` states m_μ/m_e = Vol(4₁)/ħ_q², ħ_q = 1 − q⁻¹. Vol(4₁) is the
q → 1 limit; ħ_q is deformed. Which q-object of 4₁, evaluated at a real q > 1, replaces
Vol(4₁) in the same chart as ħ_q, and what does it do to m_μ?

## Literature (read first)

- Corpus: K4a `real_gt_one_not_rootOfUnity` — Kashaev, coloured Jones at e^{2πi/N} and
  Turaev–Viro at e^{2πi/r} are not defined at real q₀ (2026-12-06 audit). Excluded as
  value carriers at q₀; no new test.
- Corpus, route 1 (2026-11-29 carrier-gap audit): −log(x; p)_∞ = Li₂^J(x)/ħ_q exactly,
  p = q⁻¹, Li₂^J(x) = Σ xⁿ/(n·[n]_p), [n]_p = (1 − pⁿ)/(1 − p). The Faddeev–Kashaev
  quantum dilogarithm at real q in the ħ_q chart.
- Faddeev–Kashaev 1994 (pentagon Ψ(V)Ψ(U) = Ψ(U)Ψ(−VU)Ψ(V), UV = qVU); Thurston:
  S³∖4₁ = two regular ideal tetrahedra, shape ζ₆ = e^{iπ/3}, Vol = 2·Cl₂(π/3).

## Candidates (fixed now)

- **Q_J (derived, chart-consistent).** Q_J(q) = 2·Im Li₂^J(ζ₆), so
  Q_J/ħ_q = −2·Im log(ζ₆; q⁻¹)_∞ exactly: one quantum dilogarithm per tetrahedron,
  in the ħ_q chart. Relation: m_μ/m_e = Q_J(q)/ħ_q².
- **Q_S (quantum-dimension, bar-symmetric alternative).** Q_S(q) = 2·Σ sin(nπ/3)/(n·[n]_q),
  [n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹), the quantum dimension of the n-dimensional U_q(sl₂) irrep.
  Not in the ħ_q chart (its own chart is q − q⁻¹); kept as a labelled alternative.

## Predictions (first order, by hand)

- **P1.** Q_J = Vol + ħ_q·(π/3 − Cl₂(π/3)) + O(ħ_q²). Coefficient ≈ +0.03226 > 0, so
  Q_J > Vol and the relation moves m_μ up by ≈ +0.16 % at q₀ (muon-only reading).
- **P2.** With q = eᵗ, Q_S = Vol + (t²/3)·(Cl₂(π/3) − √3/2) + O(t⁴), coefficient ≈ +0.0496,
  so Q_S > Vol and m_μ moves up by ≈ +0.027 %.
- **P3 (two-pin reading).** If the same replacement is made in the proton pin
  m_p/m_e = 2·(V/ħ_q²)·F_Bor − 12, then m_μ/m_e = (m_p/m_e + 12)/(2·F_Bor(q₀')) exactly
  (Lean target), so V enters m_μ only through the moved q₀'. The shift is the muon-only
  shift times D = −(∂ log F_Bor)/(∂ log(V/ħ_q²) + ∂ log F_Bor) at q₀, |D| ≈ 0.13.
- **P4 (noncommutativity inventory).** The muon relation contains no 6j symbol and no
  vertex operator; its only q-object is ħ_q. The only noncommutative evaluation upstream
  is the Markov trace tr_M(β_Bor) in the proton pin. Q_J is the scalar (eigenvalue) shadow
  of Ψ(U); its noncommutative content is the pentagon, which a single-scalar relation does
  not test.

## Bar

- **B1 (structural, must hold):** candidate → Vol(4₁) as q → 1, with the predicted
  first-order coefficient confirmed by scaling at q = 1 + 10⁻ᵏ, k = 2..5.
- **B2 (accuracy, decides adoption):** at q₀, |m_μ/m_e relative residual| ≤ 2.112 × 10⁻⁷
  (the current Conditional residual), in either reading. Predicted: both candidates fail
  B2 in both readings, by roughly 10²–10⁴.

A B2 failure is scope (a): these candidates alone do not keep the accuracy. It does not
refute the quantum relation, which is a modelling choice for the owner.
