# R-TL step (1): the Temperley–Lieb category TL(δ) as planar matchings in Lean

2026-12-01. Owner (relayed): *"prove R-TL as a theorem"*. Coordinator F20; this is step (1).
- Pre-registration: `computations/probes/mtower/rtl_step1_preregistration.md`.
- Lean: `computations/probes/mtower/rtl_tl_diagrams.lean` (namespace `RTL`). lean-direct exit 0, no sorry,
  standard axioms (see the PR for the run).

## The interface (F20's conventions)

| Object | Lean |
|---|---|
| A diagram n → m: a non-crossing perfect matching of n bottom + m top points, read around the boundary as a balanced word | `TLDiagram n m` (`w : List Bool`, length, balance) |
| Finite, and `decide` runs on it | `Fintype (TLDiagram n m)` by an explicit kernel-reducible enumeration (`elemsList`, `mem_elemsList`) |
| The arcs, for building ρ(d) as a product | `TLDiagram.arcs : List (ArcType × ℕ × ℕ)`, with `ArcType = cap / cup / through` and indices on their own side |
| Stacking d₂ on d₁, with the number of closed loops | `TLDiagram.comp : TLDiagram n m → TLDiagram m k → Option (TLDiagram n k × ℕ)` |
| Identity (n through-strands) | `TLDiagram.id n` |
| Hom-spaces and composition weighted by δ^{loops} | `Hom n m := TLDiagram n m → 𝕜`, `compLin δ`, `idHom` |

## What is proved

| Statement | Scope | Lean |
|---|---|---|
| card TLDiagram n m = catalan((n+m)/2) if n + m is even, else 0 | n, m ≤ 4 (`decide`) | `card_small` |
| Stacking stays planar (`comp` is `some`) | n, m, k ≤ 4 (`decide`) | `comp_closed_small` |
| The identity is a two-sided unit with 0 loops | n, m ≤ 4 (`decide`) | `diag_id_small` |
| Associativity: diagram parts equal, loop counts add | n, m, k, l ≤ 3 (`decide`) | `diag_assoc_small` |
| cup 0 → 2, then cap 2 → 0, gives the empty diagram with 1 loop, so the loop weight is δ | — | `cap_cup_loop` |
| Diagram associativity ⇒ linear associativity of `compLin` | **general** | `compLin_assoc` |
| Diagram unit ⇒ linear unit | **general** | `compLin_id_left/right` |
| TL(δ) on objects 0..3 is associative, and unital on objects 0..4 | small | `compLin_assoc_small`, `compLin_id_small` |

A separate run also checked associativity for all sizes ≤ 4 (the `assocOK` checker over `Fin 5`, about
7 min of kernel time). It is not kept in the file, to hold the check time down.

## Injectivity glue for F16's triangular argument (F20's item (ii))

| Statement | Scope | Lean |
|---|---|---|
| A diagram is determined by the set of its arcs' left ends (the open positions of its word) | **general**, all n, m | `openSet_injective` |
| F20's map d ↦ (left ends of top–top arcs, left ends of bottom–bottom arcs), indices on their own side, is injective | n, m ≤ 4 (`decide`) | `capCupLefts_injective_small` |

## Named gaps (not proved)

- **G-planar:** stacking two non-crossing matchings gives a non-crossing matching, for all sizes.
- **G-assoc:** associativity, with loop counts adding, for all sizes.
- **G-capcup:** F20's (cup, cap) left-end map is injective for all sizes. The general `openSet_injective`
  covers all left ends, through-strands included; dropping the through ends is checked only for ≤ 4.
- **G-card:** the Catalan count for all n, m. Mathlib has `DyckWord.card_dyckWord_semilength_eq_catalan`.
  What is missing is the bridge between `balanced` words and Mathlib's `DyckWord`.

These are the general versions of the `decide` checks. With them, `compLin_assoc` and
`compLin_id_left/right` give the full category TL(δ) at once.

## For step (2) (F20)

`TLDiagram.arcs` lists (cap i i′), (cup j j′) and (through i j). ρ(d) is then the product of
E = !![0,1;−q⁻¹,0] over caps, X = E⁻¹ over cups, and δ_ij over through-strands.
