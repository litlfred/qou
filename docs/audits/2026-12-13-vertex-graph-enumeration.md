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

## 5c. Lean, compiled (2026-12-13, continuation)

File `QOU/StandardModel/VertexGraphHigherActions.lean`. `lean -DautoImplicit=false -s 65536` exit 0 on the restored cache; `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`. No `sorry`.

| Declaration | Statement | Hypotheses |
|---|---|---|
| `adjoin_le_span` | every element of the subalgebra generated by `s, t` is an `R`-combination of `1, s, t, st, ts, sts` | braid relation `sts = tst`, Hecke quadratic for `s` and `t`; any ring `A`, any `CommRing R` |
| `mul_sub_eq_one` | `s (s − h) = 1`, so `σ⁻¹ = σ − h` is in the same algebra | Hecke quadratic |
| `photon_pow_mem_span` | every power `γ^k` of the photon shape `1 + φ₀s + φ₁t + φ₀₁ s t⁻¹` lies in the six-word span | as above; `φ` free symbols |
| `tower_expect_pow` | `E(x s^{n+1}) = (f_{n+1}(h) z + f_n(h))·x` | `E` linear, left `x`-module map, `E 1 = 1`, `E s = z` |
| `overlap_pow` | `x s^{n+1} = f_{n+1}(h)·(x s) + f_n(h)·x` | Hecke quadratic |
| `VertexGraphTermsBelow` | premise P3 (every term is a vertex type at strand count ≤ N) | **class, no instance** |

This is the owner's "we just need the braid relations; these generate the higher actions" in its proved form at three strands: the relations alone send every higher word to six classes with polynomial coefficients. It is the Iwahori–Hecke spanning argument (Humphreys §7.1), not new mathematics; linear independence of the six is not proved and is not needed for the claim. `f_n` is the corpus continuant `heckeCont` (`CompositeT29ThresholdInstability.lean`), reused, not duplicated.

## 5d. Owner idea A, "braid as a graph, tower when it goes through an interaction" (preregistered, run)

Preregistration `PREREGISTRATION_TOWER.md` (committed before the script ran); script `tower_vertex.py`, output `tower_vertex_results.json`; exact sympy, `h` and the Markov parameter `z` symbolic (no convention choice enters). Bosons as the corpus two-strand words W = σ⁴, Z = σ⁶, H = σ⁸; fermion words electron σ₀σ₁σ₀, photon V = σ₀σ₁⁻¹, a bare strand.

| Placement | Result (all three fermions, all three bosons) | Prediction |
|---|---|---|
| T1 new strand: include in H₄, boson on the new strand, Markov conditional expectation back to H₃ | `τ_k · f` exactly, τ₄ = h³z + h² + 2hz + 1, τ₆, τ₈ likewise. **Diagonal: no new word, no class change** | P-A1 held |
| T2 overlap: boson on two strands the fermion already uses | `f_k (f σ) + f_{k−1} f`: one class-changing term (by one transposition) and one diagonal term | P-A2 held |
| class set reached in T2 as k = 4, 6, 8 | the same for each fermion | P-A3 held |
| T3 sibling's D, Jucys–Murphy J₂ = s₁s₀²s₁ | J₂ = 1 + h(s₁ + s₁s₀s₁) (agrees with the Yukawa/covariant-derivative thread); E₂(J₂) = (1 + 2hz)·1 + h²z·s₀ | (check) |

Both T1 and T2 are now theorems for any exponent (`tower_expect_pow`, `overlap_pow`).

**Finding (scope a).** Under the braid relations plus the Hecke quadratic, the W, Z and H knots are the **same element up to coefficients**: σ^k = f_k(h)σ + f_{k−1}(h). Passing one through a fermion along the tower gives a coupling (a scalar polynomial in h, z), never a new vertex word. Whether the vertex changes the fermion's class is decided by the **placement** (new strand: never; overlap: always, with weight f_k), not by which boson it is. So this reading does not separate f f′ W (charged, flips the doublet) from f f Z (neutral): both have a charged-like and a neutral-like placement, and the knot exponent only sets the weights. The doublet flip would have to be the overlap placement, and "W overlaps, Z does not" is a choice the algebra does not make. Negative for producing distinct vertex words for the 17 missing rows; positive in giving each knot a definite scalar coupling τ_k once a placement is fixed. The sibling's Jucys–Murphy D is a third placement (new strand passing round the old ones); after expectation it is mixed, like T2.

## 7. Named list of vertex classes for the catalogue (PR 14062, section 3b)

**Particle words** (corpus words, reduced in H_n by the relations; permutation class = cycle type of the image in S_n):

| Object | Word | Strands | Permutation class | Hecke reduction |
|---|---|---|---|---|
| photon chiral letter | σ₀σ₁⁻¹ | 3 | (3) | σ₀σ₁ − hσ₀: support {s₀s₁, s₀} |
| electron | σ₀σ₁σ₀ | 3 | (2,1) | basis element T_{w₀} |
| W | σ₀⁴ | 2 | (1,1) identity | f₄σ₀ + f₃ = (h³+2h)σ₀ + (h²+1) |
| Z | σ₀⁶ | 2 | (1,1) | f₆σ₀ + f₅ |
| H | σ₀⁸ | 2 | (1,1) | f₈σ₀ + f₇ |
| gluon pair | σ₀σ₀ | 2 inside 3 | (1,1,1) | hσ₀ + 1 |
| Borromean core | (σ₀σ₁⁻¹)³ | 3 | (1,1,1) | in the six-word span (`adjoin_le_span`) |
| tower step D (sibling) | σ₁σ₀²σ₁ | 3 | (1,1,1) | 1 + h(σ₁ + σ₁σ₀σ₁) |

W, Z, H have the same permutation class and differ only in coefficients: the relations alone cannot tell them apart as classes.

**Vertex classes** (edges of the Hecke graph, typed by cycle-type pair; one crossing):

| n | Vertex class (λ → μ, direction) | Shape under the reading "cycle = line" |
|---|---|---|
| 2 | (1,1) → (2) length up; (2) → (1,1) length down | 2 cycles ↔ 1 cycle |
| 3 | (1,1,1) → (2,1) up; (2,1) → (1,1,1) down; (2,1) → (3) up and down; (3) → (2,1) up and down (6 directed types; "up/down" is Coxeter length, e.g. s₀s₁s₀ → s₀s₁ is (2,1) → (3) going down) | each changes the number of cycles by exactly 1 |
| 4–7 | 16, 30, 58, 98 directed types (section 2, Q3) | all change the cycle count by exactly 1 |

That every edge changes the cycle count by exactly 1 is a theorem (multiplying by a transposition merges two cycles or splits one). Read as lines, **every elementary vertex has three legs**; a four-leg vertex is a path of two edges.

**Against the 22 target rows.**

| Target rows | Covered by a vertex class? |
|---|---|
| cubic (11): f f γ, f f′ W, f f Z, q q g, W W γ, W W Z, g g g, f f H, H H H, H W W, H Z Z | **shape only**: every class above has three legs (reading). **No class picks out any one of these rows**: the class graph carries no charge, doublet or colour label, so f f γ, f f Z, q q g and f f H are the same class pair |
| quartic (8): W W W W, W W γ γ, W W γ Z, W W Z Z, g g g g, H H H H, H H W W, H H Z Z | **no elementary class**; only as two-edge paths (composites). In the SM the gauge quartics are fixed by the cubic couplings through gauge invariance, and H H H and H H H H both come from one λ, so "quartic = composite" is not contradicted, but it is a reading, not a derivation |
| γ–Z mixing, flavour-changing vertices, ν ν Z | **none**: mixing and flavour need labels (generation is not a strand, catalogue §1d) |

**Classes that cover no row:** none can be said to, since none covers a row uniquely; equivalently, all of them cover only the cubic shape. The decoration (N30, N34–N37) is what would split one class pair into rows; it is the blocker, as in section 3.

## 8. Completeness: where the strand bound P3 can come from (owner, 13:26Z: *"how do completeness?"*)

Lean: `QOU/StandardModel/VertexGraphCompleteness.lean`, `lean -DautoImplicit=false -s 65536` exit 0, axioms only `propext`, `Classical.choice`, `Quot.sound`. Literature first: Baez–Huerta, *The algebra of grand unified theories* (arXiv:0904.1556, ingested at `library/arxiv-0904.1556v2/`), for matter as an exterior algebra; Kyed (2008) and Banica–Vergnioux (2009) for the FPdim/Kesten criterion as cited in PR 14108.

| Route tried | Result | Lean |
|---|---|---|
| Finiteness of each Hecke algebra H_n(q) | **No bound.** Each H_n is finite (n! basis), but new vertex classes appear at every n (§5b), so finiteness at fixed n does not bound n | §5b counts |
| FPdim / Kesten principle (PR 14108) | **No bound.** It fixes the fibre rank (n = 2), not the strand count of a term. The invariants Hom(1, V^{⊗2k}) number C_k ≥ 1 for **every** k, so invariant terms exist at every even strand count | `invariant_count_pos` |
| Matter = Λ(V ⊕ W*) (named choice N35, already in the corpus: `window_complete`, character-completeness audit 2026-12-05) | **Bound on field content, not on terms.** The k-strand antisymmetric piece has dimension C(5,k), zero for k > 5, and splits as Σ C(3,a)C(2,k−a): every matter multiplet lives on ≤ 5 strands | `exterior_rank_vanishes`, `exterior_split`, `exterior_total` |
| Power-counting cut (term mass dimension ≤ D) | **Bound on terms, conditional.** With each field of dimension ≥ 1 and on ≤ s strands, a term has ≤ D fields and ≤ D·s strands (D = 4, s = 3: N = 12; D = 6: N = 18) | `strands_le_of_powerCounting`, premise class `PowerCountingCut` (**no instance**) |
| Candidate "strand count = 2 × mass dimension" (would give the cut with no s) | **Fails.** Holds for the electron (3 strands, dimension 3/2) and W, Z, H (2 strands, dimension 1), fails for the photon (3 strands, dimension 1) and the quark strand (1 strand, dimension 3/2) | none (negative) |

**Do V and W under fusion give exactly the SM multiplets?** Tensor powers (fusion) of V and W reach every irreducible of SU(3) × SU(2), so fusion alone gives infinitely many, not the SM list. The **antisymmetric** (Hecke sign-channel) part Λ(V ⊕ W*) is finite and, with the grading hypercharge, gives exactly one generation; that is already in the corpus as Theorem W (`window_complete`, Derived given N34–N37 and the hypercharge assignment), and it fails for a wider charge window (`window_not_complete_wider`). Not re-derived here.

**Answer to "how do completeness".** Completeness = (i) matter is Λ(V ⊕ W*) (N35, bounds each field to ≤ 5 strands), plus (ii) a power-counting cut (bounds the number of fields per term), plus (iii) the decoration that splits a class pair into rows (N30, N34–N37, §7). (i) and (iii) are named choices already on the register; (ii) is new to this thread and is the one premise not on the register. With all three, the term list at strand count ≤ N is a finite labelled enumeration that a script can check against the 27 SM operator rows. Without (ii), no strand bound follows from the braid relations, the Hecke quotient or FPdim (row 2 above): this is a structural negative, the same status completeness has in the SM, where gauge invariance allows every dimension and the list is closed by power counting.

## 6. Next steps (proposals, not done)

1. ~~Compile the class~~ done (5c). The counting theorems (n!, n!(n−1), up = down) for general n are still to be compiled.
2. Decorated graph for n = 3 (one generation, 3 strands): carry the charge/doublet/colour labels of the slot map (`slot_forced`) on the edges, and compare vertex types with rows 1 to 27 of the catalogue.
3. Compare with the Hilbert-series count at the same decoration (sibling thread).
4. Class count of the unquotiented γγ words (Q1 counted words, not classes): does it stabilise?

## 9. Is mass dimension a function of h-order? (preregistered, negative)

Preregistration: `computations/probes/h_order_dimension/PREREGISTRATION.md`, committed before the run. Probe: `h_order_dimension.py`, results in `h_order_dimension_results.json`. The connected h-order of a word is computed as in PR 14068 (the connected part is a product of D-factors, so its h-order counts vertex words).

| class (reading) | dim | strands | connected h-order |
|---|---|---|---|
| f f γ: V | 4 | 3 | 1 |
| ψ̄Dψ: D = J2 − 1 | 4 | 3 | 1 |
| abs(DH)²: D·D same site | 4 | 3 | 2 |
| abs(DH)²: D·D two sites | 4 | 4 | 2 |
| WWWW: two cubic V | 4 | 4 | 2 |
| ψ⁴: V·V (PR 14068) | 6 | 4 | 2 |
| H⁶: s0⁸ s1⁸ (PR 14068) | 6 | 3 | 2 |
| X³: V·V·V (PR 14068) | 6 | 3 | 3 |

Verdict. H1 (dim = 4 + (order − base)) fails; H2 (some order cut separates dim ≤ 4 from dim 6) fails, since the largest order at dimension 4 is 2 and the smallest at dimension 6 is 2. The same element V·V is read as dimension-6 ψ⁴ in PR 14068 and as dimension-4 WWWW here, so dimension is a property of the reading (decoration), not of the word. h-order counts vertex words, i.e. coupling order. Scope (a): this concerns these readings; a decoration that fixes one reading per word could change it.

What does survive, proved in Lean (`VertexGraphCompleteness.lean`, section HCut, sorry-free, axioms ⊆ propext, Quot.sound): if a product of h-multiples is not divisible by h^(K+1), it has at most K factors (`length_le_of_hcut`), and with at most s strands per factor the total strand count is at most K·s (`strands_le_of_hcut`). So "truncate at fixed h-order" is a valid finiteness cut, and it is one the corpus already uses, but its list is ordered by coupling order and mixes mass dimensions. It is not the renormalisable (dim ≤ 4) list, so `PowerCountingCut` is not replaced by it.

## 10. Decorated finite enumeration at D = 4 against the 27 rows (preregistered, passes)

Preregistration: `computations/probes/decorated_enumeration/PREREGISTRATION.md` (committed a916d9f2a, before the run). Probe: `decorated_enumeration.py`; results `decorated_enumeration_results.json` (D = 4) and `decorated_enumeration_d5_control.json` (D = 5). Exact integer arithmetic; invariants counted by the Weyl-group formula on weight multisets of Lorentz × SU(3) × SU(2), hypercharge summed to zero. Runtime under 1 s.

Premises: P1 matter Λ^even(colour ⊕ weak*) with Y = b/2 − a/3 (N35/N36, N37 sign, `window_complete`); P2 SU(3) × SU(2) × U(1)_Y with the colour ε invariant (N34); P3 one scalar doublet on one weak strand (1,2,+1/2), the single-doublet premise of rows 21–23, not forced by P1; P4 PowerCountingCut D = 4; P5 h.c. counted once, IBP, no equations of motion.

| result | value |
|---|---|
| distinct classes (h.c. paired) | 18 |
| rows 1–27 produced | all 27, **0 misses** |
| rows 11–20 (gauge currents) | 10 pairs (field, group): Q×3, u^c×2, d^c×2, L×2, e^c×1, ν^c none |
| invariant multiplicity of every class | 1 |
| extras | exactly the three predicted: the constant (dimension 0), θ for SU(2), θ for U(1) |
| unmapped classes | none |

The extras are dropped in the SM for reasons outside the enumeration (the constant is not a vertex; the U(1) θ is a total derivative with no topological charge on R⁴; the SU(2) θ is removable with the B+L anomaly). No other class appears.

Control at D = 5: the only new non-derivative classes are L L H H (the Weinberg operator, once, agreeing with the corpus's `exhaustive_matter_higgs_singlets_d4_and_d5`) and ν^c ν^c H†H; the derivative classes H L ν^c† D (×2) and ν^c ν^c D² are equation-of-motion redundant, which P5 does not remove.

**What this shows, and what it does not.** Given P1–P5, the 27 rows are the complete list of renormalisable terms, and the list is produced, not declared (in `StandardModelCompletenessAndObstructions.lean` it is declared by hand as `QouOperatorClass`). The selection comes entirely from the labels (P1–P3) and the cut (P4). **The braid relations and the Hecke structure play no role in this count at D = 4**: every class has multiplicity 1, and no vertex-graph fact entered. So "enumerate the Lagrangian from the vertex graph" reduces, at D = 4, to "enumerate from the decoration plus power counting". The vertex graph would matter only for what the corpus adds beyond these premises (couplings, the h-order structure of §9). Premises not derived here: P3 (why one doublet, and why on a weak strand) and P4 (the cut, a new row for the N-table). No Lean was added for the count: it is a character computation, and the Yukawa part is already a `decide` exhaustion in the corpus file named above.

## 11. Does the bidoublet vacuum fix the single Higgs doublet? (negative for the count; partial for which strand)

Question (coordinator): does `def:higgs-bidoublet-vacuum` (PR 14105: X_H = A ⊗ A*, vacuum = coevaluation, Schur forbids a vacuum on a simple doublet), with Λ^even matter, force exactly one scalar doublet? Preregistration `computations/probes/higgs_count/PREREGISTRATION.md` (written before the run, committed with it). Probe `higgs_count.py`, results `higgs_count_results.json`. Lean `QOU/StandardModel/VertexGraphHiggsCount.lean` (exit 0, axioms: propext only).

- **T1, count: not forced.** The non-vanishing of the vacuum point uses only an exact pairing and 𝟙 A ≠ 0. `family_vacua_ne_zero`: for any index type (one, two or more doublets), every A i ⊗ B i carries a nonzero coevaluation. The definition is per object and gives no bound. (With n isomorphic copies the vacuum points on (⊕A_i) ⊗ (⊕A_i)* form an n²-dimensional space, Hom(1, X ⊗ X*) ≅ End X.) The corpus itself carries a second doublet as active row 28 (`typeBSecondHiggsKineticAndMass`).
- **T2, which strand: not forced by the definition.** The same lemma holds for the colour strand (3,1,−1/3); Schur and the zig-zag do not distinguish it from the weak strand. The coevaluation is also gauge invariant, so on its own it breaks nothing.
- **T3, Yukawas: partial positive.** Among the six odd-degree scalars on Λ^odd(colour ⊕ weak*), only the weak strand (1,2,+1/2) has D = 4 Yukawas with all of u, d, e, ν (Q u^c S, Q d^c S†, L e^c S†, L ν^c S). The colour strand couples Q Q, Q L, u^c d^c, u^c e^c, d^c ν^c (baryon-number violating); the others couple to at most two pairs.

Verdict: the bidoublet definition does not force one doublet. The minimal extra condition found is: "a single scalar on Λ^odd whose Yukawas give every charged fermion and the neutrino a Dirac mass". That selects the weak strand uniquely (T3) and, being a minimality clause, sets the count to one. It is a premise, not a theorem; it should go on the register beside PowerCountingCut.

## 12. Relaxing P3: two doublets at D = 4 (QOU variant, row 28)

Run: `NH=2 python3 decorated_enumeration.py …` (second doublet with the same labels as H), results `decorated_enumeration_2hdm_results.json`. The 27 rows are unchanged (0 misses). **13 new classes** appear, against 2 corpus rows (28 kinetic + mass of H₂; 29 portal):

| class | count | corpus row |
|---|---|---|
| H₂†D²H₂, H₂†H₂ | 1, 1 | 28 |
| H†H H₂†H₂ (two contractions), H H H₂† H₂† (+h.c.) | 2, 1 | 29 (portal) |
| (H₂†H₂)² | 1 | none |
| H†H₂ (mass mixing), H†D²H₂ (kinetic mixing) | 1, 1 | none |
| H H H† H₂†, H H₂ H₂† H₂† (odd in H₂) | 1, 1 | none |
| H₂ Yukawas: Q u^c H₂, Q d^c H₂†, L e^c H₂†, L ν^c H₂ | 4 | none (flavour-changing neutral currents if present) |

A symmetry H₂ → −H₂ would remove the last seven and keep six: rows 28 and 29 plus the H₂ self-quartic, which no row lists. Whether the corpus's Type-B reflection acts this way is not checked here.

## 13. Does H_3(q) give the second doublet a sign flip? (preregistered, negative)

Preregistration `computations/probes/h2_sign/PREREGISTRATION.md` (committed before the run); probe `h2_sign.py`, results `h2_sign_results.json`; exact arithmetic at q = 2. H sits on the (3) block and H₂ on the (2,1) block (rows 21, 28). The central involution u = 1 − 2e_(2,1) of H_3(q) (checked idempotent, central, u² = 1) is the natural candidate for H₂ → −H₂. In H_6(q) the product u ⊗ u on two field slots does **not** commute with the joining crossing T_3 (42 nonzero terms in the commutator), nor with the block-swap word T_3T_2T_4T_3. So the block sign is not conserved when two slots interact; H_3(q) alone gives no Z₂ forbidding the seven H₂-odd classes of §12 (mass and kinetic mixing, two odd quartics, four H₂ Yukawas). Scope (a): this concerns the block sign under a bare crossing. A symmetry that removes these terms would be a new premise, or would have to come from structure not tested here (for example, a specific choice of which vertex words are allowed).

## 14. Adding q(x) and the metric (preregistered; rows 33 and 34 found, 32 and 35 outside, as predicted)

Preregistration `computations/probes/qx_gravity_enumeration/PREREGISTRATION.md` (74cfc159c, before the run). Probe `qx_gravity_enumeration.py`, results `qx_gravity_results.json`. Added blocks: φ = δq(x), a real singlet of mass dimension 0, cut at φ-power ≤ K = 2 (power counting alone does not bound a dimensionless field, so an h-order cut is required); curvature R, traceless Ricci, Weyl C_L, C_R (dim 2). D = 4, one doublet.

| result | value |
|---|---|
| classes in total | 75 (h.c. paired) |
| the 18 SM classes | unchanged |
| classes containing φ | 52 (every SM class with room × φ, φ²; potential φ, φ²) |
| row 34 (local q(x) skein) | ↔ (∂φ)², produced once |
| row 33 (Regge gravity) | ↔ Einstein–Hilbert R, produced once (Regge calculus is its discretisation) |
| further gravity classes | R², Ric₀², C_L² (+h.c.: Weyl² and Pontryagin), R H†H, R φ^k, and φ-dressings; 19 in all |
| row 35 (Reeb KMS dissipation) | not produced: dissipation is not a Hermitian Lagrangian monomial; needs doubled (closed-time-path) fields |
| row 32 (three-nucleon force) | not produced: nucleons are not in the field list (at quark level it is a dimension-18 contact) |

Reading. With q(x) and the metric added, rows 33 and 34 are members of a 75-class list, not the whole of it. The corpus's beyond-SM rows are therefore a selection from the allowed terms; the count alone does not say why these and not, for example, R H†H (non-minimal Higgs–curvature coupling) or φ F² (a q(x)-dependent gauge coupling). Derivatives acting on curvature are handled covariantly and their commutators (higher curvature) ignored at this order.

## 15. Dimension-6 cut: where rows 30 and 31 sit (preregistered; matches the Warsaw basis)

Preregistration `computations/probes/dim6_enumeration/PREREGISTRATION.md` (committed before the run). Run: `decorated_enumeration.py dim6_raw.json 12` (D = 6, one doublet, ν^c included), output `dim6_raw.json`, `dim6_raw.txt`; 60 s.

- **D = 5:** L L H H once (row 30, Weinberg) and ν^c ν^c H†H; two derivative classes that the equations of motion remove.
- **D = 6, non-derivative classes (EOM-independent): 55**, of which 40 without ν^c. These match the one-generation Warsaw basis (Grzadkowski–Iskrzynski–Misiak–Rosiek 2010) class by class: X³ (G³, W³, each with its dual), X²H² (8 real), H⁶ (1), ψ²H³ (3), ψ²XH (8), and the four-fermion operators, 25 baryon-number conserving (ll 1, qq 2, lq 2, ee, uu, dd, eu, ed 1 each, ud 2, le, lu, ld, qe 1 each, qu 2, qd 2, ledq 1, quqd 2, lequ 2) plus 4 baryon-number violating (duq, qqu, qqq, duu). The other 15 involve ν^c. The 30 derivative classes are not compared, since P5 imposes no EOM (Warsaw keeps 10 after EOM: H⁴D² 2, ψ²H²D 8).
- **Row 31** (Pati–Salam contact (Q̄γ^μL)(L̄γ_μQ)) is, after a Fierz rearrangement, a combination of the two (L†L)(Q†Q) contractions (lq(1), lq(3)). It is one class among 55.

Reading. The counting machinery is checked against the literature at D = 6. The corpus's rows 30 and 31 are each a correct member of the D = 5 and D = 6 lists, but the count does not select them: at D = 6 it also allows the four proton-decay operators and 50 others. Selecting row 31 is the corpus's threshold argument, which is outside the count.
