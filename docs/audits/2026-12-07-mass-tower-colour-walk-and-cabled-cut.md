# Mass tower: the colour walk from 𝒟², and the colour-k cut (2026-12-07, #12640)

Follows `2026-12-07-mass-tower-filtered-locality.md` (PRs #12607, #12623), whose two named gaps
were: (1) derive the colour walk from 𝒟; (2) the cabled trace for colour `k ≥ 2`. Owner, verbatim:
"Do the probes and follow any leaves you can"; card "Do all of these"; "Ok. Go".

No measured value enters any statement below.

## Literature first

- Jones–Wenzl projectors as `q`-symmetrisers; `P_k` projects onto `Symᵏ V` with quantum dimension
  `[k+1]`: Wenzl, *On sequences of projections* (C. R. Math. Rep. 1987); Kauffman–Lins,
  *Temperley–Lieb recoupling theory* (1994), ch. 3.
- Markov trace as a Plancherel (random-walk) measure on the Bratteli diagram: Jones, *Index for
  subfactors* (Invent. Math. 1983); Goodman–de la Harpe–Jones, *Coxeter graphs and towers of
  algebras* (1989).
- Corpus: `SymmetricRunTail.run_law` (`τ_k = Π p_up(j)`), `ColourTailBound.tau`,
  `QStepIdentities.bal`, `DiracHorizontalVerticalWeights.dirac_split`,
  `CableTrap.cable_trap` / `CableTrapHecke.cable_trap_hecke` (crossing of two 3-cables gives the
  full twist `Δ₃²`), `AtomWordCutTrace.chain_tr` (the one-strand cut law). No corpus file had
  `τ_k` as a sorted-word probability (grep `antidiagonal` + `bal`, `sorted`, `Sym` under
  `QOU/MassTheory`).

## Gap 1: the colour walk (`ColourWalkSortedWords.lean`, standard axioms)

With `x = q`, `xi = q⁻¹`, `T = [2]⁻¹`:

| Theorem | Statement |
|---|---|
| `bal_succ_eq_sum` | `[k+1] = Σ_{a+b=k} qᵃ q⁻ᵇ`: the weights of the sorted monomials of `Symᵏ V`. |
| `tau_sorted_words` | `τ_k = [k+1]/[2]ᵏ = Σ_{a+b=k} αᵃ βᵇ`, `α = q/[2]`, `β = q⁻¹/[2]`. |
| `step_law_convex`, `step_law_ratio`, `step_law_vertical` | `α + β = 1`, `β = q⁻² α`, `α(1 + q⁻²) = 1`. |
| `tau_not_geometric` | `τ₁ = 1`, `τ₂ = 1 − [2]⁻²`: not a constant-rate law `ρᵏ`. |

**Reading.** `τ_k` is the probability that `k` independent steps, each vertical with probability
`α` and horizontal with probability `β`, give a sorted word. The step law `(α, β) ∝ (1, q⁻²)` is
the weight pair of `𝒟²`, since `𝒟 = q⁻¹∇_H + ∇_V` (`dirac_split`). So the colour decay rate
`q/[2] = 1/(1 + q⁻²)` is the normalised vertical weight of `𝒟²`.

**What is derived and what is not.** The step law comes from `𝒟²`. The selection rule "sorted
word" is the `q`-symmetriser `P_k`, which is an input from the Jones–Wenzl structure, not from 𝒟.
`tau_not_geometric` shows the colour law cannot be the survival law of 𝒟 alone, whose raising
weight `q⁻¹` is constant.

## Gap 2: the colour-k cut (named obstruction, not closed)

`chain_tr` cuts a chain where consecutive pieces share **one strand**: `a_k ∈ H(c_{k+1})` and
`a_{k+1} ∈ shifted(c_{k+1})`. At colour `k`, consecutive pieces share a **k-strand cable** that
carries `P_k`. For `k ≥ 2`, no choice of `c` puts the generators of that cable on both sides, so
`chain_tr` does not apply. Corpus `cable_trap` is about two cables crossing, which a chain does
not do.

**The statement needed** (pre-registered here, not proved): for a Markov trace on the Hecke
tower, `a` supported left of and on the shared cable, `b` on and right of it, and `P = P_k` on
the cable,

  `tr(a P b) · tr(P) = tr(a P) · tr(P b)`  (cut through a minimal idempotent).

The expected route is the conditional expectation of the Markov trace onto the cable algebra
`H_k`, together with `P_k H_k P_k = K · P_k` (`P_k` is minimal). With it, the proof of
`chart_chain` should go through with one factor `tr(P_k)` per interface. Whether that factor
matches the `[k+1]` per interface used by `chart_chain_normalised` has not been checked. It needs
left-partial conditional expectations, which the corpus `MarkovTrace` does not carry; the
corpus `CableTrap.MarkovTower` does, so it is the natural setting.
