# M_tower F16t: TL_n → End(V^{⊗n}) is injective for every n and every q ≠ 0 (proof; Lean core)

2026-12-01. The lead asked for this, under the owner front *"prove R-TL as a theorem"*:
"attempt the all-n induction … check whether F18's TL category … removes the citation".
Coordinator: F20. Pre-registered in `computations/probes/mtower/f16t_tl_alln_preregistration.md`;
it states that the exploratory zero-pattern run came first. Probe only; no paper content changed.

This PR also carries the F20-convention TL₄ rework (`f16s_tl_injectivity.lean`, any field,
q ≠ 0, minor −q¹⁷). That rework missed the #10714 merge.

## The theorem and its proof (any field 𝕜, q ≠ 0, F20 conventions)

### Setup

- Cup X = !![0,−q;1,0] and cap E = !![0,1;−q⁻¹,0]. Both vanish on equal labels.
- A TL_n diagram d acts by
  ρ(d)[x,y] = Π_cups X[x_i,x_j] · Π_caps E[y_i,y_j] · Π_through [x_i = y_j].

### Steps

1. **Pick.** x_d has 0 at each cup's left end and 1 elsewhere; y_d is the same for caps.
   The diagonal entry is ρ(d)[x_d,y_d] = (−q)^{#cups} ≠ 0.
2. **Off-diagonal.** Suppose ρ(d′)[x_d,y_d] ≠ 0. Then each cup of d′ holds exactly one 0 of x_d.
   - B1: #cups(d′) ≤ #cups(d).
   - B2: if equal, Σ left ends(d′) ≤ Σ left ends(d), with equality iff the left-end sets agree.
   - C: a half-diagram with no through line under a cup is determined by its left ends (greedy
     matching). With top and bottom both equal, d′ = d.
   - So key(d′) < key(d), with key = (#cups, Φ_top + Φ_bot).
3. **A.** Triangular with a nonzero diagonal implies linearly independent.

### Notes

- No genericity hypothesis is needed. Injectivity holds at roots of unity too. Only
  surjectivity onto the commutant (F20's step 4) needs genericity.
- Checked exactly (sympy), as an independent test of the whole argument, with
  `f16t_tl_triangular_probe.py`:
  - n = 1..7 (1 to 429 diagrams): no key violations, every diagonal entry nonzero;
  - the minor determinants are −q, q⁴, −q¹⁷, q⁶⁶ for n = 2..5.

## Lean (`folio/quantum-observable-universe/lean/HeckeTemperleyLieb/RTL/Triangular.lean`, moved from `computations/probes/mtower/f16t_tl_triangular.lean`)

lean-direct exit 0. Axioms are `propext`, `Classical.choice`, `Quot.sound` only; no sorry.

| theorem | content |
|---|---|
| `linearIndependent_of_triangular` (A) | key-triangular with a nonzero diagonal ⇒ `LinearIndependent` |
| `cups_le_zeros` (B1) | disjoint cups, each with exactly one zero ⇒ #cups ≤ #zeros |
| `left_sum_le` (B2a) | Σ left ends ≤ Σ zeros |
| `left_eq_of_sum_eq` (B2b) | equal count and equal sum ⇒ left-end set = zero set |

**(C) the diagram glue: OPEN, waiting on F18 and F20's definitions.** Two facts are needed:
- (i) a half-diagram is determined by its left-end set;
- (ii) ρ(d) is the cup/cap/through product.

Both are routine once `TLDiagram` and ρ exist in Lean.

## The citation question (lead)

- If TL_n is defined as the diagram algebra, as in F18's planar matchings, the diagrams are a
  basis by definition. Then (A) + (B) + (C) prove injectivity with **no citation**.
- "Jones normal form spans, dim = Catalan" is then needed only to identify the diagram algebra
  with the generators-and-relations presentation, and for F20's surjectivity by dimension. It is
  not needed for injectivity.

## Verdict

| item | status |
|---|---|
| injectivity, all n, every q ≠ 0 | **PROVEN on paper; Lean core (A, B) done; (C) glue OPEN** (needs `TLDiagram`/ρ) |
| basis/dimension citation | **removed** for injectivity, if TL_n is the diagram algebra |
