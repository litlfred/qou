# The coform forces the Kauffman crossing, given a Hecke relation (2026-12-21)

Bean `qou-evbr`. Owner card 2026-12-21, option *"Lean and proof wording"* ([rulings](../coordination/owner-rulings.md), `DR-1162`).

## Question

The proof of `prop:h3-markov-wenzl-weights` needs the fibre braiding to be the standard one, so that the $q$-antisymmetriser of $\mathrm{H}_3(q)$ is zero on $V^{\otimes 3}$ and the Markov trace factors through $\mathrm{TL}_3$. Rank two (`fibreRank_eq_two_of_chiral`) does not give this: a $\mathrm{GL}(1|1)$-type Hecke braiding also lives on a rank-two space. Does the coform of the fundamental object give it?

## Result

Yes, once the crossing satisfies a Hecke relation. Let $B = \beta_{V,V}$, $\varepsilon$ the volume form, $\eta$ the coform, $U$ the cup–cap, $-s^{-1}$ the eigenvalue of $B$ on $\varepsilon$ (condition 5).

| step | hypotheses | Lean |
|---|---|---|
| $B^2 = aB + b$ implies $B^{-1} = bB + aU$ (quarter turn) | any commutative ring, both snake identities | `MathlibExt.HeckeBraidingSelfDual.rotation` |
| $s = p^3$ | $(B-p)(B+s^{-1}) = 0$, domain, free fibre, two-strand chirality | `QOU.QuantumObservableUniverse.twistScalar_eq_cube` |
| $B = p + p^{-1}U$ | also $p^4 \neq 1$ | `QOU.QuantumObservableUniverse.braiding_eq_kauffman` |
| $q$-antisymmetriser of $\mathrm{H}_3(q)$, $q = p^2$, is zero on $V^{\otimes 3}$ | same | `QOU.QuantumObservableUniverse.antisymmetriser_eq_zero` |

No `sorry`; the axioms used are `propext`, `Classical.choice` and `Quot.sound`.

## What is still a premise

The Hecke relation (`HeckeCrossing p`): that $B$ has a second eigenvalue $p$ and no others. It is not one of the axioms (see also bean `qou-x09d`, item 2). It is a hypothesis of the theorems, not an axiom in Lean.

Exact symbolic checks (sympy, not Lean):

- The Temperley–Lieb crossing on a rank-two fibre satisfies the braid relation, naturality against the coform, and condition 5's crossing rule.
- A diagonal crossing with eigenvalues $t, t, t^{-1}, -t^{-1}$ also satisfies naturality against a nondegenerate coform and condition 5's crossing rule, and has no Hecke relation for generic $t$. So those conditions alone do not imply the Hecke relation. The remaining axioms were **not** checked for this crossing, so it is not a model of the axioms.
- The $\mathrm{GL}(1|1)$ Hecke crossing admits a natural nondegenerate cap only if $q^4 = 1$, and its $q$-antisymmetriser is nonzero unless $q^2 = -1$. At $q^2 = -1$ its eigenvalues $q$ and $-q^{-1}$ coincide and it is the standard crossing, so this agrees with the theorem.

## Literature

- D. Kazhdan, H. Wenzl, *Reconstructing monoidal categories* (1993), `kazhdanwenzl1993`: classification of the categories with the $\mathrm{SL}_N$ fusion rules (the monoidal structures, not their braidings). The result here is the elementary part needed for $N = 2$, proved directly from a self-duality and a Hecke relation, without assuming the fusion rules.
- The crossing $p + p^{-1}U$ is the Kauffman bracket; the zero antisymmetriser is the standard description of $\mathrm{TL}_3$ as a quotient of $\mathrm{H}_3(q)$ (`jones1987`).

## Scope

Changed: the last paragraph of the proof of `prop:h3-markov-wenzl-weights`. Not changed: its statement, the axioms, and every N-table row.
