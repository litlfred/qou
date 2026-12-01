# M_tower F12j: what pexp / formal groups buy in the mass-tower derivation

2026-12-01. Owner, verbatim: *"and how do we exploiit pathexp/formal groups in mass tower
derivation?"*. Pre-registered in `computations/probes/mtower/f12j_preregistration.md`.
- Probe: `f12j_pexp_probe.py`, 14/14 PASS (exact sympy; mpmath at the proton q₀, 60 dps).
- Lean: `f12j_chain_ursell.lean`, lean-direct exit 0, standard axioms only, no sorry.
- Coordinated with F18, which takes the multi-argument dilogs and the pentagon.

## (2) The tower IS a plethystic exponential: DERIVED, as an exact reformulation

- **Colour side.** Σ_k [k+1] t^k = PE[(q + q⁻¹)t] = 1/((1 − qt)(1 − t/q)), with Adams
  ψ^k(q) = q^k. The Markov colour weights are its coefficients at t = 1/[2]:
  τ(P_k) = [k+1]/[2]^k (F12c).
- **Slot side.**
  - E(x) = ∏_m(1 + xq^{−(2m+1)}) = λ_x(ch M(−1)), the fermionic (exterior) plethystic
    exponential of the Verma character ch M(−1) = Σ_m q^{−(2m+1)} = 1/h.
  - Its Adams images are ψ^k(ch M(−1)) = 1/(h[k]).
  - So f = h·ln E = Σ_k (−1)^{k+1} x^k/(k[k]), checked to 10⁻⁴⁰.
  - This is where the coefficient 1/(k[k]) of the quantum dilogarithm comes from: it is h·ψ^k
    of the Verma character, divided by k.

What this does NOT do: derive the level combination (A1) or the colour weights. The PE form
reproduces whichever weights are put in. Molien = τ₀ (F12i) and τ(P_k) are both PE
evaluations, at different specialisations. **CHOSEN** for the weights; DERIVED only as a
reformulation.

## (3) Integrality: the λ-ring form is integral in the q⁻¹-adic completion, not in the localised base ring

- The Witt coordinates (the factors 1 + xK_m) lie in ℤ[q⁻¹][x].
- The exterior powers Λ^j(ch M) = q^{−j²}/(p;p)_j are integral q⁻¹-power series (checked to
  order 60 for j ≤ 5).
- The ghost components ψ^k = 1/(q^k − q^{−k}) carry cyclotomic denominators: Φ₂₆ appears at
  k = 13, which is the ℤ/13 obstruction.
- So pexp avoids 1/k and 1/[k], but only in ℤ[[q⁻¹]][[x]]. An infinite product cannot live in
  ℤ[q^{±1}, (q−1)⁻¹, (q²+1)⁻¹].
- **Verdict:** pexp removes the denominators by moving the tower into the q⁻¹-adic completion.
  It does not keep it in the base ring as stated. Whether the def's base ring may be completed
  is a choice.

## (4) Formal-group assembly: ⊕_f is interaction-free, REFUTED as a source of non-pairwise terms

- f(x ⊕_f y) = f(x) + f(y) by construction (checked to 10⁻⁴⁰), so assembling fidelities by ⊕_f
  gives zero binding. It is the log chart, with every interaction removed.
- Multiplying fugacities (×) is what creates interaction. At (0.5, 0.7, 0.9) the 2-body splay
  f(xy) − f(x) − f(y) is −0.7306, and the connected 3-body splay is +0.8171 (ratio −1.12). So
  a ×-assembly of three fugacities has a genuine 3-body term of 2-body size.
- The ⊕_f chart is the coordinate in which that term vanishes, i.e. the "free" reference.

## (1) Cluster expansion: the production bond-by-bond rule fixes the connected parts, REFUTED as the route to the AME pattern

With identical-particle Ursell functions (B₂ = u₂, B₃ = 3u₂ + u₃, B₄ = 6u₂ + 4u₃ + u₄), any
bond-additive chain B_A = (A − 1)b forces **u₃ = −u₂, u₄ = +u₂** (Lean `chain_ursell`).

| | u₃/u₂ | u₄/u₂ |
|---|---|---|
| S-chart (F12f, cell P, K = 4), ³H | −1.000 | +1.364 |
| S-chart, ³He | −0.636 | −0.093 |
| AME (diagnostic), ³H | +0.813 | +3.468 |
| AME, ³He | +0.469 | +4.842 |

- The S-chart departs from (−1, +1) only through the p/n bond asymmetry.
- u₄ > u₃ holds for ³H, but the sign of u₃ is opposite to AME's. So the canonical structure
  does not produce the AME pattern.
- A plethystic log of Z(t) = Σ t^A Z_A needs a choice of Z_A, such as e^{βB_A}, with β
  underived. That is CHOSEN, a free parameter.
- **The lever is the assembly, not the generating function.** A positive u₃ needs a
  genuinely non-chain assembly. Point (4) shows that × on fugacities supplies one (connected
  3-body ≈ −1.1 × the 2-body term). Whether the def assembles nucleons by × of fugacities
  rather than bond by bond is the open question it points to (OPEN-with-route).

## Formalisation (owner rule #10604: "formalize first.... only reduce fittings from here on out.. do not add")

The rule arrived while F12j was in progress. Some numerics ran before the corresponding Lean,
so the finite statements behind each angle are now in `f12j_lambda_ring.lean` and
`f12j_chain_ursell.lean`. All are sorry-free with standard axioms only.

| angle | Lean | statement |
|---|---|---|
| (1) | `chain_ursell` | bond-additive chain ⟹ u₃ = −u₂, u₄ = +u₂ |
| (2) | `adams_trunc` | (q^k − q^{−k})·Σ_{m<n} q^{−k(2m+1)} = 1 − q^{−2kn}: truncated ψ^k(ch M(−1)) |
| (2) | `colour_pe_trunc` | (1 − δt + t²)·Σ_{k<n}[k+1]t^k = 1 − [n+1]t^n + [n]t^{n+1}: truncated PE[(q+q⁻¹)t] |
| (4) | `oplus_additive` | E(s) = E(a)E(c), E > 0 ⟹ f(s) = f(a) + f(c): ⊕_f is interaction-free |

The infinite statements (|q| > 1 limits, q⁻¹-adic integrality of Λ^j) are checked numerically
and are not formalised.

**Under #10604, F12j adds no fitted or selected quantity.** Every verdict is a reformulation, a
refutation, or a removal. The non-chain assembly that the card's option 1 proposes to test
WOULD be a new choice of assembly rule. It is reported as a measurement to run, and is not
adopted.
