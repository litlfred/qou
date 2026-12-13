# The vertex graph: definition, a small exact enumeration, and what it does not yet give (2026-12-13)

Owner, verbatim (2026-12-13): *"Can't we just enumerate these by saying we have the vertex graph? We know what all of those look like through the generation of gamma gamma and we know what all the vertex operators are and we know all the braid relationships. So from there we know what the possible points for which the observables and the energy can be calculated and the Lagrangian."*

Scope (a): a definition, an exact count, a comparison and a list of premises. Nothing is wired, nothing is Derived, no measured value enters. Preregistration: `computations/probes/vertex_graph_enumeration/PREREGISTRATION.md` (written before the script ran). Script and output: same directory (`enumerate.py`, `results.json`; Python integers only).

## Literature first

- Hilbert-series operator counts: Henning, Lu, Melia, Murayama, arXiv:1512.03433 (fetched 2026-12-13). Verified from the abstract page: the title sequence, for one generation and counting hermitian conjugates, is dimension 5: 2; 6: 84; 7: 30; 8: 993; 9: 560; 10: 15456; 11: 11962; 12: 261485. Not verified here: three-generation counts (the abstract gives none) and baryon-number-violating splits. (The sibling gap table `sm-completeness-infra/gap-table.md` quotes "d=6: 45 without derivatives" for one generation; I did not verify that figure, and it is not the 84 above, which includes derivative-type operators and conjugates. Do not mix them.)
- Hecke algebra basis and multiplication rule T_w T_s = T_{ws} (length up) or T_{ws} + (q - q^-1) T_w (length down): Iwahori–Hecke algebra, standard (Humphreys, *Reflection groups and Coxeter groups*, ch. 7; Kassel, *Quantum groups*). Recalled, not fetched.
- Vertex operators on path graphs: `docs/audits/2026-12-10-vertex-operator-tower-graph.md` (A and B proved, joining conjecture `conj:vertex-operator-tower-graph`).
- Siblings checked, not duplicated: Hilbert-series gap table (torus slice built, non-abelian projection missing), SM gap register (S1–S13), forces catalogue (gravity has no vertex; weak range, EM exponent, strong coupling missing).

## 1. What "the vertex graph" is, precisely

Ingredients the owner names, and the corpus object for each:

| Ingredient | Corpus object |
|---|---|
| generation by γγ | photon γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹; products γγ…γ expand to words in the monomials (alphabet A1 = {1, σ₀, σ₁, V = σ₀σ₁⁻¹}); owner ruling 2026-11-16 adds the alphabet A2 = {V, V⁻¹, L₊, L₋} |
| vertex operators | modes a_m = E_n(aσ_n^m) acting on Bratteli paths (`prop:vertex-operator-path-action`) |
| braid relations | B_n, or its Hecke quotient H_n(q): (σ_i − q)(σ_i + q⁻¹) = 0 |

**Definition (proposed).** Fix a strand bound n and a quotient Q ∈ {B_n, H_n(q)}.
- **Nodes** N_n(Q): the elements of Q reachable from 1 by right multiplication by the alphabet. For Q = H_n(q) at generic q these are the basis T_w, w ∈ S_n. For Q = B_n they are braid elements.
- **Edges**: pairs (w, σ_i^±) with the product. In H_n(q): T_w T_i = T_{ws_i} if ℓ(ws_i) > ℓ(w) (an **up** edge); T_w T_i = T_{ws_i} + h·T_w, h = q − q⁻¹, if ℓ(ws_i) < ℓ(w) (a **down** edge with a loop term h).
- **Particle class** of a node: its conjugacy class (closure), indexed by a partition of n (cycle type).
- **Vertex type**: the pair (class of w, class of ws_i), with direction. "All vertices" = all edges, counted up to this typing.
- **Term**: the proposal in the owner's note is that each vertex type supplies one observable (Markov-trace block y_λχ_λ) and one energy, and the sum over vertex types is the Lagrangian. This is a reading, not a proved map (section 5, P4).

Two things about this definition that the "enumerate" idea needs spelled out:

1. **Strand bound alone does not give finiteness.** Section 2, Q1.
2. **Finiteness comes from the Hecke quotient (or a crossing bound)**, which is a chosen relation, not a consequence of the braid relations.

## 2. Results (exact; `results.json`)

**Q1: γγ words with no quotient (B₃).** Distinct elements of B₃ among words of length k, using the complete invariant (image in SL₂(ℤ), exponent sum):

| k | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| A1 photon monomials | 4 | 12 | 31 | 75 | 174 | 394 | 879 | 1944 |
| A2 γγ alphabet | 4 | 15 | 45 | 122 | 313 | 781 | 1920 | 4683 |

Ratio about 2.2 and still rising. **Result: the unquotiented γγ-word set is infinite and grows exponentially. "All words at a fixed strand count" is not a finite list.** (The preregistered prediction.) Scope (a): this counts words, not the invariant "particle classes", which are conjugacy/Markov classes and could still be finite; I did not count those.

**Q2: Hecke quotient, strand bound n.**

| n | nodes n! | edges n!(n−1) | up | down (carry loop h) | classes p(n) |
|---|---|---|---|---|---|
| 2 | 2 | 2 | 1 | 1 | 2 |
| 3 | 6 | 12 | 6 | 6 | 3 |
| 4 | 24 | 72 | 36 | 36 | 5 |
| 5 | 120 | 480 | 240 | 240 | 7 |
| 6 | 720 | 3600 | 1800 | 1800 | 11 |
| 7 | 5040 | 30240 | 15120 | 15120 | 15 |

Up = down = n!(n−1)/2 is the involution w ↦ ws_i exchanging the two directions: a one-line argument, so this is a theorem for all n, not only a finding. Finite for every n, as expected from dim H_n(q) = n!.

**Q3: vertex types by class pair.** Distinct (class of w → class of ws_i) pairs, which are splits and merges of one cycle:

| n | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|
| ordered | 2 | 4 | 10 | 18 | 34 | 56 |
| unordered | 1 | 2 | 5 | 9 | 17 | 28 |
| with direction | 2 | 6 | 16 | 30 | 58 | 98 |

These do **not** match the catalogue count (36 rows) or any operator count, and are not meant to: this graph sees only classes, with no charge, doublet or colour labels (section 4).

## 3. Does the count of terms become a theorem? Honest verdict

- The count of **nodes, edges and class-level vertex types at a given strand bound in the Hecke quotient is a theorem about a finite graph** (Q2). That part of the owner's idea works, and the n!-style counts are provable for general n.
- The step "so the count of **Lagrangian terms** is a theorem" fails at present, in two places: (i) the class-level graph has far too few labels to see SM terms, and the decoration step (which strands carry which charge, doublet, colour) is exactly where the corpus has named choices N30, N34 to N37; (ii) the map vertex type ↦ term is a reading (P4), and "the list is exhausted" is the statement that every Lagrangian term is some vertex type for some n ≤ N (P3), which is a hypothesis.
- So the enumeration reduces completeness to a **finite, checkable, labelled** question once the decoration is fixed, but it does not remove the premises. That is the same shape as the Hilbert-series route (invariants of the labelled field content), and the two should be compared once the decoration exists: the Hilbert series counts invariants of **given** field content; the vertex graph would generate the field content, the point of the owner's idea. Whether it does is open.

## 4. Comparison with SM counts

| Quantity | Value | Source / status |
|---|---|---|
| SM operators, one generation, dim 5/6/7/8 (with h.c.) | 2 / 84 / 30 / 993 | arXiv:1512.03433, verified from abstract page |
| QOU parameters | 26 | corpus intro, not re-derived |
| QOU catalogue rows | 36 (35 active + row 36) | `StandardModelCompletenessAndObstructions.lean` (Lean statement exists; completeness not claimed) |
| class-level vertex types, n = 3 | 2 unordered (4 ordered, 6 with direction) | this audit |

No numerical match is claimed or looked for; matching a sequence of class counts to 36 or 84 would be selection against the target. The meaningful comparison is structural: the decorated graph's vertex types should project onto the catalogue rows, and any catalogue row with no vertex type, or vertex type with no row, is a finding. That needs the decoration (P6) and has not been run.

## 5. Where the enumeration needs a premise (Conditional, no instance, never Derived)

| ID | Premise | Why needed | Status |
|---|---|---|---|
| P1 | The relation is the Hecke quadratic (σ−q)(σ+q⁻¹)=0 (or a crossing bound), so nodes are finite | Q1: unquotiented words are infinite | Hecke is the paper's convention; a choice, not a theorem about B_n |
| P2 | A particle is a conjugacy/Markov class of a word (the ansatz of 2026-11-18) | classes label vertices | ansatz by owner framing |
| P3 | Completeness: every term of the Lagrangian is a vertex type of G_n with n ≤ N for a fixed N | this is what "exhausted" means | open; N not fixed |
| P4 | Vertex type ↦ (observable, energy) is a well-defined map, one term each | turns the graph into the Lagrangian | reading |
| P5 | Stabilisation: vertex types at n+1 are those at n plus no new ones past N | needed for a finite total | open; Q3 counts grow with n |
| P6 | Decoration: a labelling of strands by charge, doublet, colour, compatible with edges | SM terms are indexed by field content | N30, N34 to N37; open |

Proposed Lean shape (statement only, **not compiled this pass**: the container has no Lean toolchain or cache, so this block is not machine-checked and no `.lean` file is added):

```lean
class VertexGraphComplete (R : Type*) [CommRing R] (n N : ℕ)
    (Term : Type*) (vt : VertexType n → Term) : Prop where
  surj_below : ∀ t : Term, ∃ m ≤ N, ∃ v : VertexType m, vt v = t   -- P3, no instance
```

with the counting theorems (nodes = n!, edges = n!(n−1), up = down) to be proved separately; they need no hypotheses. Lean work is the follow-up.

## 5b. Owner scoping (12:04Z): "we just need the braid relations; these generate the higher actions"

Relations used, nothing else: **R1** braid relation σ_iσ_{i+1}σ_i = σ_{i+1}σ_iσ_{i+1} and far commutation; **R2** Hecke quadratic σ_i² = hσ_i + 1, h = q − q⁻¹; **M1** Markov conjugation (classes = conjugacy); **M2** Markov stabilisation (add a strand with σ_n^±). Optional **R3** Temperley–Lieb quotient (convention D, the three-row weight y_(1³)=0), which at n=3 removes the sign block.

Probes (exact, `higher_actions.py`, `markov_reduce.py`; scope (a)):

- **Higher actions do not make new classes at fixed strand count.** At n=3, the products γ^k of the photon monomials (alphabet A1) have support on 4 of the 6 basis classes T_w at k=1 and on **all 6 from k=2 on**; none appear after. What grows is the coefficient: maximal h-degree 1, 3, 5, 7, 9, 11 for k=1..6, i.e. 2k−1. Powers of one generator obey T^k = a_k T + a_{k−1}, a_{k+1} = h a_k + a_{k−1} (verified exactly k ≤ 8). So under R1+R2 the "higher actions" are the same 6 vertex classes dressed with higher powers of h. This confirms the owner's claim in the finite form: **a finite generating set (σ_0, σ_1, with R1, R2) accounts for every higher term at n=3, as polynomial coefficients on a fixed finite basis.**
- **Independent vertex classes after M1 and M2.** Class-level types (cycle-type pair, direction) that are not obtained by adding a fixed point from n−1: n=2: 2, n=3: 4, n=4: 10, n=5: 14, n=6: 28, n=7: 40 (total 2, 6, 16, 30, 58, 98). **They do not stop appearing**, so M2 alone does not give a finite generating set of vertex classes: each new strand adds new types. A finiteness statement needs the strand bound N (premise P3/P5) from outside the braid relations.
- Wedderburn blocks with at most two parts (what R3 leaves): 2, 2, 3, 3, 4, 4 for n=2..7 (⌊n/2⌋+1). Cycle type and Wedderburn block are both labelled by partitions but are different labellings; I did not map vertex edges to block-level edges.

**Conditional class (statement, not compiled):** `HigherActionsFinitelyGenerated N`: every γγ-generated word in B_n, n ≤ N, equals in H_n(q) a Z[h]-combination of the n! basis elements. This part is a theorem, not a hypothesis (it is the Hecke basis theorem); the hypothesis that remains is P3: all Lagrangian terms live at n ≤ N.

## 6. Next steps (proposals, not done)

1. Compile and add the counting theorems and the class (needs the olean cache restore).
2. Decorated graph for n = 3 (one generation, 3 strands): carry the charge/doublet/colour labels of the slot map (`slot_forced`) on the edges, and compare vertex types with rows 1 to 27 of the catalogue.
3. Compare with the Hilbert-series count at the same decoration (sibling thread).
4. Class count of the unquotiented γγ words (Q1 counted words, not classes): does it stabilise?
