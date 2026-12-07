# F16t pre-registration — all-n injectivity of TL_n → End(V^{⊗n})

2026-12-01. Lead (relayed owner front "prove R-TL as a theorem"): attempt the all-n induction;
check whether F18's diagram category removes the "basis/dim" citation. Coordinator F20.

**Order of work, stated honestly.** An exploratory sympy run (zero patterns of the entry minor,
n ≤ 7) came first. It found the rule below. What is pre-registered here is the PROOF and its Lean
plan, before any Lean.

Conventions (F20): any field 𝕜, q ≠ 0, cup X = !![0,−q;1,0], cap E = !![0,1;−q⁻¹,0]. For a TL
diagram d:

ρ(d)[x,y] = Π_cups X[x_i,x_j] · Π_caps E[y_i,y_j] · Π_through [x_i = y_j].

## Theorem (all n, every q ≠ 0, no genericity)

The operators ρ(d), d ranging over TL_n diagrams, are linearly independent.

Proof:
- **Pick.** x_d has 0 at the left end of each cup of d and 1 elsewhere; y_d is the same for caps.
- **Diagonal.** ρ(d)[x_d,y_d] = (−q)^{#cups} ≠ 0.
- **Off-diagonal.** Suppose ρ(d′)[x_d,y_d] ≠ 0. X and E vanish on equal labels, so each cup of
  d′ contains exactly one zero of x_d.
  - B1: #cups(d′) ≤ #zeros = #cups(d).
  - B2: if equal, Σ left ends(d′) ≤ Σ zeros(x_d), with equality iff every cup's zero is its left
    end. Then the left-end sets coincide.
  - A half-diagram with no through line under a cup is determined by its left-end set (greedy
    matching). So top(d′) = top(d); likewise for the bottom; so d′ = d.
  - Hence key(d′) < key(d), with key = (#cups, Φ_top + Φ_bot).
- **Triangular ⇒ independent (A).** In a vanishing combination, take a support element of
  minimal key and evaluate at its pick.

Lean plan:
- (A) the abstract triangularity lemma;
- (B1, B2) the cup/zero counting and potential lemmas, independent of how diagrams are encoded;
- (C) the diagram glue: greedy determination and the ρ product formula. This needs F18's
  `TLDiagram` / F20's ρ; it is OPEN until those land.

If TL_n is DEFINED as the diagram algebra (F18), the diagrams are a basis by definition. Then
(A) + (B) + (C) is injectivity with no citation. dim = Catalan is needed only for F20's
surjectivity-by-dimension step.
