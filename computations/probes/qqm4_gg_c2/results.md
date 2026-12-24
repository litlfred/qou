# Results: c₂ of the trace difference on the γγ bond V(2)³ (bean qou-qqm4)

Exact sympy rational functions in q. Markov trace on H₆, convention D, two-row blocks,
tr(1) = 1. Δ(Y) = tr(Y) − tr(Y·V(2)³), q = 1 + ε, c_k = [ε^k]Δ. No q₀, no AME, no fit.
Order of work: PREREGISTRATION.md, run 1, addendum A, run 2, addendum B, run 3 (each
addendum committed before the run it predicts).

## Runs

| Y | c₀ c₁ c₂ c₃ c₄ | Δ(Y) exact |
|---|---|---|
| 1 | 0 0 0 0 12 | h⁴(h²+3)/(h²+4) |
| γγ nucleons V(0)³V(3)³ | 0 0 0 0 12 | −h⁴(h⁴+4h²+3)(h⁶+3h⁴−h²−4)/(h²+4)² |
| production p ⊔ n | 0 0 0 0 0 (c₅ = −12) | ∝ (q²−1)⁵, see run1.out.txt |
| σ₀σ₁, σ₁σ₀ | 0 0 0 0 3 | run2 |
| σ₀, σ₁ | 0 0 0 0 6 | run2 |
| σ₃σ₄, σ₄σ₃ | 0 0 0 −3 −3/2 | run2 |
| σ₁σ₀σ₃σ₄ | 0 0 0 −3/4 −27/8 | run2 |
| σ₂ | 0 0 0 6 −9 | run3 |
| σ₂σ₃ | 0 0 **3** −3 19/4 | run3 |
| σ₃σ₂ | 0 0 **−3** 3 −67/4 | run3 |
| σ₁σ₂σ₃ | 0 0 **3/2** 3/2 1/8 | run3 |

(h = q − q⁻¹. The two closed forms in h were rewritten by hand from the factored q-forms
in run1.out.txt and check: leading (3/4)h⁴ = 12ε⁴.)

## Scorecard

- P1 (c₀ = c₁ = 0 for every Y): **pass**, all 14 words. Reason: V³ − 1 = O(ε²).
- P2 (γγ nucleons: c₂ = c₃ = 0): **pass**.
- P3 (γγ nucleons: c₄ ≠ 0): **pass**, c₄ = 12, the same as Y = 1.
- P4 (production nucleons: c₂ ≠ 0): **FAIL**. c₂ = 0, and Δ starts at ε⁵.
- A2 (c₂ flips sign when the word is reversed): true but empty on split words (0 = −0).
- A3 (some split 3-cycle word has c₂ ≠ 0): **FAIL**.
- B2 (some word with the cross letter σ₂ has c₂ ≠ 0): **pass**. σ₂σ₃ gives +3 and σ₃σ₂ gives −3,
  so the sign flip under reversal holds where c₂ is nonzero.

## What this establishes

1. On the ruled γγ bond, **c₂ = 0 for every nucleon-split word tested** (9 words in
   H₃(0,1,2) ⊗ H₃(3,4,5), the class every two-nucleon binding word belongs to). So the
   bean's c₂ has no analogue on the ruled bond. The binding trace difference starts at
   h⁴ for the γγ nucleons, with leading coefficient 3/4 in h (12 in ε).
2. c₂ is not zero on H₆ in general. It is nonzero, and odd under word reversal, as soon as
   Y carries σ₂, the letter that crosses between the nucleons.
3. Lean (`QOU/MassTheory/GammaGammaBondTraceOrder.lean`, lean-direct exit 0, no sorryAx):
   on the two-dim block of H₃, tr(V) = −1 − h², det V = 1, tr(V³) = 2 − 3h⁴ − h⁶, with
   the quadratic and braid relations proved for the matrices used.

## What is NOT established

- **Why c₂ vanishes on split words is open.** The pre-registered commutator reading
  (A) did not explain it. Hypothesis B is supported by four words, not proved. A Lean
  statement "c₂ = 0 on H₃ ⊗ H₃" would need the Markov trace on H₆, which has no Lean
  model here.
- Δ(1) = h⁴(h²+3)/(h²+4) equals y₍₂,₁₎·(2 − tr V³) with y₍₂,₁₎ = 1/[2]²; the weight is
  read from the corpus's y_λ, and this identity is checked numerically-symbolically here,
  not in Lean.
- n = 6 (A = 2) only. The production cell's ε⁵ start is measured, not explained.
- Nothing is wired. Binding uses the log law B = E₀·log(tr_free/tr_atom); this is the
  trace difference only, and these are records, not predictions.
