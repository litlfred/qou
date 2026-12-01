# M_tower F18: four dilog routes to close gaps — one DERIVED step, one sharpened choice, two refutations

2026-12-01. Owner, verbatim: *"how can we use dilog results to close gaps?"* and *"explain the "slots"
setup more.... do w ened more slots in mass tower? from polylog?"*. Lead priority relay: *"Multi-argument
polylogs--> per strand (pair?)"*. Pre-registered in `computations/probes/mtower/f18_preregistration.md`
(committed before any computation).
- Probe: `computations/probes/mtower/f18_dilog_routes_probe.py`, output `f18_dilog_routes_probe.out.txt`,
  22/22 PASS (mpmath 50 dps, sympy exact; no float64; truncation stable at 1e-30).
- Lean: `computations/probes/mtower/f18_overunder_eps.lean`, core Lean, exit 0, no sorry.

Probe only. No paper or production change. AME is a diagnostic; nothing was selected by it.

## The slot setup in one paragraph (owner question)

One slot holds one positive number x, a nucleon's fidelity (x = 1/R̂ at colour k = 1). The slot's mass is
f(x) = h ln E(x), with E(x) = ∏_m (1 + x q^{−(2m+1)}) = Σ_j p^{j²/2} x^j/(p;p)_j, p = q⁻². Read as a
generating function, E counts j identical "quanta" in the slot, each weighted by the symmetriser
normaliser 1/P_{S_j}(q²) (F12g). A nucleus with A nucleons currently has A independent slots, so the mass
is additive, and every binding term has to come from a coupler that changes the x's. "More slots" means a
functional of several x's at once whose logarithm does not split into a sum.

## Verdicts

| Route | Question | Verdict | Evidence |
|---|---|---|---|
| 4 | Multi-argument quantum-cluster dilog: canonical, extensive, u₄ > u₃ > 0? | **REFUTED** for (b) and (c); (a) needs a choice | below |
| 1a | Does modularity fix the orientation x ↔ 1/x (the Θ term)? | **REFUTED** as a selector; it sharpens the residual to an exact Gaussian | N3 |
| 1b | Does modularity fix premise C (τ₀ vs τ_{z_D})? | **CHOSEN**: C ⟺ "the slot at x = 1 is modular" | N1, N2 |
| 1c | Slot constant f(1) | **DERIVED** in closed form | N1 |
| 2a | Does the pentagon derive the level product of E? | **DERIVED**, given a Weyl pair; the ordering of the pair = the polylog sign | P1 |
| 2b | Does the pentagon derive Markov stabilisation? | **REFUTED** as a route | P2 |
| 3 | Do dilog identities produce the 12 or the 2 in m_p/m_e = 2(Vol(4₁)/ħ_q²)F_Bor − 12? | **REFUTED** (neither is output); the Vol tie itself is DERIVED in the classical limit | V1, V2 |

## Route 4 (first): multi-argument quantum-cluster dilog

**Construction.** Give slot i a quantum-torus variable X_i with X_i X_l = q^{2ε_il} X_l X_i, ε
antisymmetric (Fock–Goncharov). Evaluate the ordered product ∏_i E(X_i) with the Weyl-symbol character
X^a ↦ x^a. Because X_i^a X_l^b = q^{abε_il}[X^{a e_i + b e_l}], the result is exactly a **Nahm sum**:

    Φ_Λ(x) = Σ_{j∈ℕⁿ} p^{½ jᵀ(I+Λ)j} xʲ / ∏(p;p)_{j_i},   Λ_il = −ε_il/2 (i < l),   M = h ln Φ_Λ.

This answers the owner's question directly: the multi-slot polylog is a rank-n Nahm sum. Its rank-1
case is our f.

**Checks.**
- (M1) **Cluster decomposition holds exactly.** For block-diagonal Λ (unlinked strands, ε = 0), Φ
  factorises to 1e-40.
- (M6, Lean) **(a) The construction is not canonical through over/under data.** The antisymmetric
  over/under count read from a braid word ignores crossing signs. On two strands it is the length parity
  (`epsTwo_val`, all words). It vanishes on σ₁², on the full twist and on the Borromean word, and it
  respects the braid relation and Reidemeister II (`eps3_*`, `decide`). So on every pure (nuclear)
  coupler ε = 0, and a nontrivial Λ needs a choice, such as the symmetric linking matrix or a Kron
  conductance matrix.
- (M2) **Sign rule: the 3-body term is negative.** Write B(S) = −h ln⟨exp(ln p · Σ_{i<l} Λ_il j_i j_l)⟩
  in the product measure of the E's. A cluster that needs two coupling edges then enters at second order
  with coefficient −h (ln p)² Λ_e Λ_e′ ⟨j⟩ Var(j) ⟨j⟩. That is negative whenever the two edges have the
  same sign. Every computed case has u₃ < 0.
- (M3) **Nucleus table**, uniform all-pair λ = Λ_il, colour k = 1. Per-subset Ursell terms are for ⁴He
  (ppnn), with the AME diagnostic u₂ : u₃ : u₄ ≈ 1 : 0.8 : 3.5.

  | chart, λ | ³H/²H | ³He/²H | ⁴He/²H | u₃/u₂ (pn) | u₄/u₂ (pn) |
  |---|---|---|---|---|---|
  | def 1/R̂, λ = ½ | 2.59 | 3.08 | 5.33 | −0.23 to −0.18 | +0.06 |
  | def 1/R̂, λ = 1 | 2.49 | 2.93 | 4.92 | −0.36 to −0.29 | +0.14 |
  | bar 1/R*, λ = ½ | 2.63 | 2.33 | 4.23 | −0.58 to −0.50 | +0.36 |
  | AME (diagnostic) | 3.81 | 3.47 | 12.72 | ≈ +0.8 | ≈ +3.5 |

  - λ < 0 (the other orientation of ε) **diverges** for 4 nucleons: I + Λ is not positive semidefinite
    (eigenvalue 1 + 3λ < 0). Nahm's positivity therefore fixes the sign of the exchange: only λ ≥ 0
    (ε ≤ 0) is defined for ⁴He.
  - λ = 1 diverges in the bar chart, because x_n > 1.
  - **(c) u₄ > u₃ > 0 fails in every convergent case.**
- (M5) **(b) Extensivity fails.** For A identical slots at λ = ½, B/C(A,2) is roughly constant
  (0.0214 → 0.0164 for A = 2..6) while B/A grows (0.011 → 0.041). With every pair of nucleons linked,
  the binding scales with the pair count. This is a mean-field A², not A.
- (M4) **Per-pair (bond) variant.** One argument per bond, coupled between bonds that share a nucleon.
  - u₃ enters at FIRST order with the sign of λ (+0.060 at λ = ½), so a positive 3-body term is
    available here.
  - u₄ needs two bond–bond edges along a 4-path, so it is second order and negative by M2. So
    u₄ > u₃ fails.
- (Markov / conjugation) Φ_Λ depends on the word only through Λ, so it inherits whatever invariance the
  chosen Λ has. A linking matrix is conjugation- and Markov-invariant. Over/under ε is trivial (M6).
- **Comparison with F9's port functional** (#10576). The port functional is extensive and sees Brunnian
  couplers, with genuine 3-body L ≠ 0 (³H +0.987). The Nahm functional is a pairwise "Hamiltonian" in
  the j's: a Brunnian coupler has Λ = 0 on every pair, so it gives no binding at all, and higher clusters
  arise only as cumulants with the M2 sign. On (b) and (c) the port functional is the stronger candidate.
- Corpus prior, consistent with the above: the paste-S12 pentagon cross term (adjacent Hecke letters as
  a q-Weyl pair) was already refuted-(a) (`SuqHaar.lean`).
- Not computed: the network-aligned Nahm matrix A = I + L_Kron. It is positive definite by construction.
  Its off-diagonals all have one sign, so M2 predicts u₃ < 0 there too. This is an untested route, not a
  result.

## Route 1: modularity

- **N1 (DERIVED).** E(1) = p^{1/48}·𝔣(τ) with 𝔣 = η(τ)²/(η(τ/2)η(2τ)) the Weber function and
  p = e^{2πiτ} (to 1e-40). 𝔣 is S-invariant, so

      f(1) = h (π²/(24 ln q) − ln q/24) + O(e^{−π²/ln q}),   remainder 8.3e-42 at q₀.

  The slot constant (vacuum) is closed-form. Nahm rank 1 with A = 1 is a modular case.
- **N2 (CHOSEN, sharpened).** Under the def's trace the cable generating function is
  Σ_j τ(P_j) y^j = 1/((1 − qY)(1 − Y/q)), Y = y/[2], which is rational in q and so not a modular q-series.
  Under τ₀ (premise C) it is E, which is modular at x = 1. So **premise C ⟺ "the slot generating
  function at x = 1 is modular"**. That relocates the choice into a principle; it does not remove it.
- **N3 (REFUTED as a selector).** To 1e-41 at q₀ (x = 0.2475, 1.69, 5):

      f(x) + f(1/x) = 2f(1) + h ln²x/(4 ln q).

  F12e's Θ term is entirely the dual-nome q̃ piece, of size e^{−π²/ln q} ≈ 1e-41. The modular-covariant
  object, Faddeev's Φ_b with Φ_b(z)Φ_b(−z) Gaussian, is symmetric in x ↔ 1/x, so modularity cannot
  choose the orientation. It does sharpen "orientation modulo Θ" to "orientation modulo an exact
  Gaussian": f(1/x) = −f(x) + 2f(1) + h ln²x/(4 ln q), exact up to 1e-41.

## Route 2: pentagon / quantum exponential

- **P1 (DERIVED, conditional).** E(U+V) = E(U)E(V) with UV = QVU has a unique solution given c₁ (sympy,
  consistent for every k and n ≤ 6), c_n = c₁ⁿ(1−t)ⁿ/(t;t)_n. One ordering of the pair gives Euler's
  1/(x;p)_∞, the other gives (−x;p)_∞, which is our E. So the level product of E (per-level additivity of
  f) follows from the quantum-exponential law, given that the slot variable is half of a Weyl pair.
  Reversing the pair's order exchanges f = −Li₂^q(−x) and Li₂^q(x). The pentagon turns the polylog
  **sign** into an ordering. It does not touch the x ↔ 1/x orientation.
- **P2 (REFUTED as a route).** The pentagon is an operator identity. Through Kashaev's R it gives the
  braid relation and Reidemeister II/III. Markov stabilisation is a statement about the trace (z), so the
  pentagon cannot supply it.

## Route 3: Bloch–Wigner / volume

- **V1 (DERIVED, classical limit).** −2 Im f(−e^{iπ/3}) → 2D(e^{iπ/3}) = Vol(4₁) = 2.0298832.
  - At q₀ the value is 2.0304118 (ratio 1.00026).
  - At q = 1.001 it is 2.0298833.
  - So Vol(4₁) is two slots at the 4₁ shape ω = e^{iπ/3}, one per ideal tetrahedron.
- **V2 (REFUTED).**
  - Re Li₂(ω) = π²/36 exactly, and CS(4₁) = 0 (4₁ is amphichiral). The real part therefore carries no
    integer.
  - Dilog torsion identities output rationals times π². Reaching 12 needs a chosen combination, and many
    combinations reach it.
  - The "2" in Vol = 2D(ω) is the tetrahedron count. It is not the explicit factor 2 of the proton
    identity.
  - Neither 12 nor that 2 is produced. Both stay structural readings (#8967, #8809).

## What this closes, and what it does not

- **Closed:** the multi-slot polylog is a Nahm sum, so the owner's "more slots from polylog" has a
  precise meaning. In that form it is a pairwise interaction in the slot quanta. It cannot make the
  4-body term dominate, and with every nucleon pair linked it is not extensive.
- **Closed:** f(1) has a closed form, and the orientation residual is an exact Gaussian.
- **Closed:** the level product follows from the quantum-exponential law, and the pentagon trades the
  polylog sign for an ordering.
- **Not closed:** the orientation (still a choice); premise C (now equivalent to a modularity principle);
  Markov stabilisation; the proton identity's 12 and 2.
