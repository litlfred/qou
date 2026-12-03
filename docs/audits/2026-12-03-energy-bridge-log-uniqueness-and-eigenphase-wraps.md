# Energy bridge and decay eigenphase: the log-uniqueness lemma and the eigenphase-wrap probe

2026-12-03. Convention D (z = q³/(q²+1)), proton pin, qou main `2e3eaab67`. Expectations were written before either probe ran (preregistration below). Scripts: [`computations/probes/energy_bridge/`](../../computations/probes/energy_bridge/). Lean: [`QOU/MassTheory/LogEnergyUniqueness.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/LogEnergyUniqueness.lean). Beans: `qou-pdix` (eigenphase), `qou-n93b` (energy bridge). Prompted by an external literature map pasted by the owner on 2026-12-03. Probe 2 is exact over ℚ(q) (sympy). Probe 1 uses mpmath at 60 dps. No AME value is read.

## Probe 1: is c·ln τ the unique additive energy on cut-products?

**Result: yes, but only under three premises that the literature map did not name. The [S] tag moves to those premises; it does not disappear.**

The theorem itself is standard (Cauchy). Suppose g: (0,∞) → ℝ satisfies g(xy) = g(x) + g(y) and g is continuous. Then g = c·ln. Combined with #10484 `chain_paired_tr`, any energy of the form E(x) = g(τ(x†x)) is additive over cut pieces.

Measured inputs:
- **Positivity holds, on the Temperley–Lieb quotient only** (E1.1, confirmed). The two-row weights y(n,r) = [n−2r+1]/[2]ⁿ are positive and the three-row weight is 0. So τ(x†x) ≥ 0, and it vanishes on the three-row ideal.
- **The piece values are multiplicatively independent** (E1.3, confirmed). The five distinct paired piece traces at q₀ are 1.5032 (proton block), 1.2192 (neutron block), 1.1281 (pp letter, = 1+hz), 0.9156 (nn letter, = 1−h(z−h)) and 1.0110 (pn letter). PSLQ finds no integer relation among their logs up to height 10⁶. So the achieved values generate a dense subgroup of (0,∞). On that set, continuity is enough to force c·ln.

What the theorem needs beyond #10484:
1. **The energy depends on the word only through τ(x†x).** Without this, piece-counting functionals such as Σ (number of pieces of type i)·aᵢ are additive too, with five free weights.
2. **g is continuous.** Without it, any ℚ-linear map on the logs of the five values works. Because the values are independent, that is a 5-parameter family.
3. **The trace is fixed.** ln|τ(x)|, ln τ(x†x) and ln τ_{z′} for any other Markov parameter all satisfy the same theorem. The theorem does not choose between them. (Convention D is owner-ruled, so z is not open; plain versus paired is.)

It does not fix c. The scale and sign of c are items 6 and 7 of `mtower-assumed-principles` (unit Q_β, stretch principle).

**Lean [sorry-free].** `eq_mul_log_of_mul_add` and `energy_eq_mul_log`: additive + factors through a positive value + continuous ⇒ c·ln, c = g(e). This turns item 2 (Extensivity) from an unexplained choice of logarithm into the two named premises 1 and 2 above. It is not a derivation of the energy bridge, and the bridge's [S] tag stays.

**On the literature map's Tomita–Takesaki route.** The Ocneanu/Markov trace is tracial by definition (τ(ab) = τ(ba)), whatever its weights. So its own modular operator is Δ = 1 and its modular flow is trivial. Only the paired state ω(a) = τ(x†ax)/τ(x†x) has a nontrivial flow, and no theorem cited turns that flow into the additivity above. Pimsner–Popa entropy measures an inclusion N ⊂ M; it is not an energy of a word. Neither adds to the Cauchy argument.

**On the Kotecký–Preiss claim.** The map says the connected cumulants are "small, ~z(1+hz−z²) ≪ 1". At q₀, z(1+hz−z²) = 0.4612 against z³ = 0.2300, a ratio of 2.005. The one-loop defect is twice the factorized term, not small. So the claim that the polymer expansion converges with no clipping is not supported. Convergence would have to be proved, not assumed.

## Probe 2: is α = (z−1)h/2 the eigenphase of a Markov or Jucys–Murphy wrap on H₃ ⊂ H₄?

**Result: no. Every preregistered expectation held, with zero exact hits.**

α(q) = (q−1)(q+1)(q³−q²−1) / (2q(q²+1)); α(q₀) = −0.04049.

- **E2.1 (structural).** e^{iα(q)} is transcendental over ℂ(q) for any nonconstant rational α(q): it has an essential singularity at q = 0 and q = ∞, where α has poles. Every element of H₃ over ℚ(q) has eigenvalues algebraic over ℚ(q). So no polynomial word in the generators has spectrum {e^{±iα}} identically in q. The bean's `TransferMatrixSpectrum` can only be met by M = exp(iX), with X an element whose eigenvalues are ±α. Probe 2 therefore also tests that.
- **E2.2 Jucys–Murphy.** On V_(2,1), J₂ = σ₁² and J₃ = σ₂σ₁²σ₂ both have eigenvalues q^{±2}. Their determinant is 1, but they are hyperbolic (trace 2.0437 > 2), so there is no real phase. The additive L₂ and L₃ have eigenvalues q and −1/q. The only elliptic element found is σ₁σ₂, with characteristic polynomial λ² + λ + 1 and phase 2π/3, constant in q.
- **E2.3 Markov wrap of J₄.** E_{H₃}(J₄) = q²(q⁴+1)/(q²+1)·Id on V_(2,1), a scalar, as predicted. Any element that commutes with H₃ has a central image, so no conditional expectation of a JM element can produce an eigenphase pair.
- **E2.4.** 21 wraps were tested: E₃(σ₃ b σ₃), E₃(σ₃ b σ₃⁻¹) and E₃(σ₃⁻¹ b σ₃) for b ∈ {1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁, J₃}, plus J₂, J₃, L₂, L₃ and σ₁σ₂. None has eigenvalue ±α, and none has a traceless part with eigenvalues ±α, exactly in ℚ(q). None has det 1 with |tr| < 2, except the trivial identity and σ₁σ₂.

**Where α actually comes from.** α is the O(h) coefficient of ln((1−h/2)/(1−zh/2)), i.e. the log of a ratio of two real numbers. That is an energy-type quantity, not a phase. This fits with the bean's finding that the exact bridge misses badly.

**Context the literature map did not have.** In the bean and AGENTS.md (2026-09-14), the ladder factor cos(α − u/2)(1−u²) is at most 1 for every real α. On every ruled base the ladder needs a factor above 1 (1.20 on the dashboard cell, 1.76 on the order-zero z_D base, 2.40 on the γγ V³ base at 0.3254 MeV). So **no value of α can close qou-cds1**. α is off the L2 critical path. A derivation would still close qou-pdix as mathematics, but it would not move Q_β.

## The other literature-map items (checked, not run)

- **sl₄ webs / Wigner SU(4).** The facts are right: 4-row Schur–Weyl duality kills e_[1⁵], and Λ⁴ of a 4-dim space is the q-determinant singlet. Three claims are wrong or need care:
  - (a) The singlet [1⁴] has quantum dimension 1, the smallest, not the "maximum trace weight".
  - (b) The 4-row quotient needs a different Markov parameter from z_D. That reverses the owner-ruled convention D (y_(1³) = 0); it is not an extension of it.
  - (c) In QOU a nucleon is a 3-strand quark block in H₃A. Wigner SU(4) acts on one label per nucleon, so the duality would sit in H_A, not H₃A. This is a different model, and choosing it because A = 4 is special would be selection against the target.
- **3-strand cabling, "2 × 2 = 4 states".** dim V_(2,1) = 2 is right. But the ribbon twist is central and acts on V_(2,1) as a scalar, so framing adds no second degree of freedom. The count of 4 does not follow. BMW e_i ≠ 0 changes the algebra (BMW → Hecke only at e_i = 0).
- **Projector bridges αP₋ + βP₊.** These carry two new free coefficients, which is a fit. P± are not invertible, so the bond is no longer a braid word. Bean qou-kj4v also records that the symmetric-for-pn assignment ran backwards before.
- **"I_pp = σ, I_nn = σ⁻¹ break charge symmetry"** is correct, and #10484 proves the two norms 1+hz ≠ 1−h(z−h).

## Preregistration (verbatim, written before the probes ran)

Written 2026-12-03 ~13:20Z, before any probe below was run. Convention D, z = q³/(q²+1), h = q − 1/q, proton pin.

### Probe 1 — is c·ln tr_M the unique additive functional on cut-products?

Setting: #10484 `chain_paired_tr`: for x cut into pieces at increasing levels, τ(x†x) = ∏ τ(a_k† a_k).

Expectations (written before running):
- E1.1 The two-row weights y(n,r) = [n−2r+1]_q/[2]_q^n are > 0 for q > 0, and the three-row weight is 0. So τ(x†x) ≥ 0, with equality possible on the three-row ideal. Positivity holds on the TL quotient only.
- E1.2 Uniqueness needs three premises beyond additivity: (a) the energy depends on x only through τ(x†x); (b) that dependence g is continuous; (c) the trace is fixed (z and plain vs paired). Without (b), any ℚ-linear map on the values works. Without (a), piece-counting functionals are additive too.
- E1.3 At q₀ the paired piece traces (proton block, neutron block, pp, pn, nn letters) have no small integer multiplicative relation (PSLQ, height ≤ 10⁶, 50 digits). So the achieved values generate a dense subgroup of (0,∞), and premise (b) on the achieved set is enough to force c·ln.
- E1.4 The constant c (= E₀, with its sign) is not fixed by any of this.
- E1.5 Both ln τ(x†x) and ln|τ(x)| satisfy the same theorem; the theorem does not choose between them.

### Probe 2 — is α = (z−1)h/2 the eigenphase of a Markov or Jucys–Murphy wrap on H₃ ⊂ H₄?

Target: an operator M on V_(2,1) with tr M = 2 cos α, det M = 1 (bean qou-pdix `TransferMatrixSpectrum`).

Expectations:
- E2.1 No element of H₃ over ℚ(q) has spectrum {e^{±iα(q)}} identically in q, because e^{iα(q)} is transcendental over ℂ(q) for nonconstant rational α(q).
- E2.2 JM elements J₂ = σ₁², J₃ = σ₂σ₁²σ₂ on V_(2,1) have eigenvalues q^{±2}. Real, so no real phase. (σ₁σ₂ has eigenvalues e^{±2πi/3}, phase 2π/3, constant in q.)
- E2.3 E_{H₃}(J₄) and E_{H₃}(any element commuting with H₃) is central in H₃, so acts on V_(2,1) by a scalar. No eigenphase pair.
- E2.4 No eigenvalue of the additive JM elements L_k = (J_k − 1)/h, of log J_k, of E₃(σ₃ a σ₃^{±1}) for a in the H₃ basis, or of their H₃-traceless parts equals ±(z−1)h/2 exactly in ℚ(q).
- E2.5 If something matches only at q₀ numerically and not identically, it is a coincidence and will be reported as such.
