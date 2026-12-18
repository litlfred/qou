# Results, addendum C: c₂ = 0 for every A, Z, N on γγ bonds (bean qou-qqm4)

Pre-registered in `PREREGISTRATION-all-A.md` (commit 7fa52f3e414) before the probe ran.
Probe `all_a_shadow_probe.py`, output `all-a-shadow.json`. Exact: permutations, cycle
counts and `Fraction`. No q₀, no measured value.

## Scorecard

| Check | Result |
|---|---|
| C1: A = 2, every split word × every 3-cycle meeting both nucleons | pass (36 words) |
| C2: A = 3, every split word × every 3-cycle meeting ≥ 2 nucleons, patterns 1+2 and 1+1+1 | pass (216 words) |
| C3: some 3-cycle inside one nucleon breaks it | pass (it fails there, so the hypothesis is needed) |
| C4: shadow formula against the exact H₆ runs | pass: split words 0; σ₂σ₃ +3, σ₃σ₂ −3, σ₁σ₂σ₃ 3/2 |
| C5: reduction tested at A = 4, 2,000 seeded pairs | pass |

## What this establishes

**For every nucleus, the ε² coefficient of the trace difference across its γγ bonds is
zero: `c₂ ≡ 0` in (Z, N).** The hypotheses are that each nucleon's word lives on its
own three strands (every two-nucleon and production binding word does) and that each bond
`g·V(s)³·g⁻¹` joins two different nucleons. Any number of bonds and any conjugating
braid `g` are allowed, so chain, K₃ and K₄ bond graphs are all covered.

The argument, in three steps:
1. `V³ = 1 + O(ε²)`, so to order ε² only the q = 1 shadow of each bond enters, and the
   bonds add: `c₂ = 4 Σ_b (tr₁(Ȳ c_b⁻¹) − tr₁(Ȳ c_b))`, with `c_b` the 3-cycle the bond
   becomes at q = 1 and `tr₁(π) = (1/2)^{n − #cycles(π)}`.
2. For `Ȳ` in `S₃^A` and a 3-cycle meeting at least two nucleons,
   `#cycles(Ȳ c) = #cycles(Ȳ c⁻¹)`.
3. Nucleons the 3-cycle does not touch contribute the same cycles to both sides, so step 2
   for every A follows from A ≤ 3, which C1 and C2 check exhaustively.

So the bean's "closed form in (Z, N)" at second order is the zero form on the ruled bond.
The species dependence the bean measured on the superseded interface letters
(2026-09) has no analogue here.

## What is NOT established

- The identification `tr₁(π) = z^{n − #cycles}` (the Markov trace at q = 1) is cited
  (Jones 1987), as in `GammaGammaSplitWordShadow`; it is not formalised.
- Step 1 uses continuity of the trace in q (the same caveat as `trace_diff_bond`).
- The first nonzero order on split words is not derived here. On A = 2 it is ε⁴
  (γγ nucleons, c₄ = 12) or ε⁵ (production p ⊔ n, c₅ = −12), from the exact H₆ runs.
- Nothing is wired. Binding uses the log law on the full functional; this is the trace
  difference's expansion only.
