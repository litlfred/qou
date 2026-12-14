# q-order (h-order) of dimension-6 operator classes from braid-relation generators (2026-12-13)

Bean `qou-ase8`. Scope (a): exact computation and readings. Nothing wired, no Derived claim,
no measured value in any statement. Takes over `2026-12-13-q-order-of-dimension-6-operators-handoff.md`.
Preregistration: `computations/probes/dim6_h_order/PREREGISTRATION.md` (committed before the run).

Owner, verbatim: *"Do the other ones have a high order of Q power? We can't just ignore them"*,
*"And we don't need everything. We just need the braid relations."*, *"These generate the higher actions."*

## Answer first

1. **Each generating vertex word has h-order exactly 1** (h = q − q⁻¹): V = σ₀σ₁⁻¹, the photon word,
   W = σ₀⁴, σ₀⁶, σ₀⁸ all depart from their classical permutation at order h¹. Long torus words are
   **not** more suppressed than short ones. Positive reduced words (σ₀, the electron σ₀σ₁σ₀) have
   order ∞ in the positive section: the braid relations alone fix them, the quadratic relation never fires.
2. **A whole product is not more suppressed.** The plain order of a product of generators stays 1
   (V³: 2). So if one looks only at the full element, dimension-6 composites do *not* carry high powers of h.
3. **The new part of a product is.** The connected part of g₁⋯g_k (inclusion–exclusion over which
   factors are replaced by their classical section) equals D(g₁)⋯D(g_k), the product of departures, so
   its h-order is **at least the sum of the factor orders**, with equality exactly when the product of
   leading symbols in Z[S_n] is nonzero. This is the owner's "sum over the generators used".
   Since every generator has order 1, **connected h-order = number of generator vertices**.
4. **Some higher actions vanish instead of being suppressed.** In B₃ (words of length ≤ 4) 32 ordered
   pairs of the 39 distinct leading-symbol classes multiply to zero in Z[S₃], and in all 32 the full
   connected product D(x)D(y) is **exactly 0**, not merely of higher order. Example: x = σ₀²σ₁⁻¹,
   y = σ₀⁻¹σ₁⁻¹σ₀⁻¹ (leading symbols c − 1 and −(1 + c + c²), c a 3-cycle).
5. **Four of the eight dimension-6 Warsaw classes have no corpus realisation** (gaps, not suppression):
   ψ²H³ and ψ²XH need a Yukawa vertex word, H⁴D² and ψ²H²D need a covariant-derivative word.

## 1. Definition (fixed in the preregistration)

H_n over Z[h], T_i² = 1 + hT_i (repo convention), T_i⁻¹ = T_i − h. The **braid relations** make
π ↦ T_π (product along any reduced word) well defined (Matsumoto's theorem); this positive section is
the classical lift. ord₊(w) = h-valuation of w − T_{π(w)}; ord₋ uses the mirror section
π ↦ product of T_i⁻¹ along a reduced word. The quadratic Hecke relation is the only source of h.
Crossing count and strand count are separate columns and are not h-order.

Order of a product: plain ord₊(xy) ≥ min(ord x, ord y, 1), never additive in general.
Connected part: C(g₁,…,g_k) = Σ_S (−1)^{k−|S|} ∏_j (g_j if j∈S else T_{π(g_j)}) = ∏_j D(g_j).
val_h(C) ≥ Σ_j ord(g_j) because Z[h] valuations add on products; equality iff ∏_j L_j ≠ 0 in Z[S_n],
L_j the coefficient of h^{ord(g_j)} in D(g_j) at h = 0. (Elementary; checked on every product below,
0 failures; Lean: `ConnectedHOrder.prod_hpow_mul`.)

## 2. Words (exact, `h_order_results.json`)

| word | strands | ord₊ | ord₋ | top h-degree |
|---|---|---|---|---|
| σ₀ | 2 | ∞ | 1 | 0 |
| σ₀⁻¹ | 2 | 1 | ∞ | 1 |
| V = σ₀σ₁⁻¹ | 3 | 1 | 1 | 1 |
| V² | 3 | 1 | 1 | 3 |
| V³ (Borromean core) | 3 | **2** | 2 | 5 |
| electron σ₀σ₁σ₀ | 3 | ∞ | 1 | 0 |
| W = σ₀⁴ | 2 | 1 | 1 | 3 |
| σ₀⁶ (Z closure word) | 2 | 1 | 1 | 5 |
| σ₀⁸ (H closure word) | 2 | 1 | 1 | 7 |
| photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹ | 3 | 1 | 1 | 1 |

Cross-checks against the corpus: V³ has order 2 with no h¹ term, consistent with the factorisation
V³ = γ(0,0,qh)·γ(0,0,−q⁻¹h) (two photon words each carrying one h). The top degree 2k − 1 of V^k
agrees with the sibling vertex-graph result (PR #14058: h-degree of γ^k grows as 2k − 1). Degree
(top power) and order (bottom power) are different gradings; suppression is the order.

## 3. Dimension-6 Warsaw classes (Grzadkowski et al. 2010, eight classes)

Tree/loop column: Arzt–Einhorn–Wudka, for weakly coupled renormalisable completions.
The generator assignment is a **Reading** chosen by me from the standard tree/loop topology, so the
agreement "tree → h², loop → h³" is **built in** (connected order = vertex count); it is not a prediction.
What is computed is that each factor contributes exactly 1 and that no zero divisor intervenes.

| class | AEW | product of generators (Reading) | connected h-order | status |
|---|---|---|---|---|
| ψ⁴ | tree | W(0,1)·W(1,2), shared strand | 2 | Reading |
| ψ⁴ | tree | V(0,1,2)·V(1,2,3) | 2 | Reading |
| H⁶ | tree | σ₀⁸·σ₁⁸ | 2 | weak Reading: σ⁸ is a closure word of T(2,8), not a vertex word |
| X³ | loop | V·V·V | 3 | Reading (handoff note) |
| X²H² | loop | V·V·σ₀⁸ | 3 | weak Reading |
| ψ²H³ | tree | needs Yukawa vertex word | — | **Gap** |
| ψ²XH | loop | needs Yukawa vertex word | — | **Gap** |
| H⁴D² | tree | needs covariant-derivative word | — | **Gap** |
| ψ²H²D | tree | needs covariant-derivative word | — | **Gap** |

Controls: σ₁⁻¹σ₁⁻¹ and far-commuting V(0,1)V(3,4) both give connected order 2, plain order 1.

## 4. What this answers, and what it does not

* "Do the other ones have a high order of q?" Not as whole elements (plain order 1). Their genuinely
  new (connected) part has order equal to the number of generator vertices: h² for the tree classes,
  h³ for the loop classes, under the Readings above. At q₀ this is a comparison number only
  (h ≈ 0.209); no suppression claim is made in any proof.
* "We just need the braid relations." Confirmed in this sense: the braid relations fix the classical
  section; h enters only through the quadratic relation, once per non-reduced crossing pair.
* Not answered: whether the eight Warsaw classes are the right target at all (counting thread),
  the dimension grading of a vertex word (no dictionary word ↦ mass dimension exists), and the four gaps.

## 5. Literature (first; none re-fetched this session: arxiv.org is blocked and none is in `library/`)

* B. Grzadkowski, M. Iskrzyński, M. Misiak, J. Rosiek, *Dimension-six terms in the SM Lagrangian*, JHEP 10 (2010) 085, arXiv:1008.4884 (Warsaw basis, 59 operators in 8 classes).
* W. Buchmüller, D. Wyler, Nucl. Phys. B268 (1986) 621.
* C. Arzt, M. B. Einhorn, J. Wudka, *Patterns of deviation from the SM*, Nucl. Phys. B433 (1995) 41, hep-ph/9405214 (tree vs loop generated classes).
* N. Craig, M. Jiang, Y.-Y. Li, D. Sutherland, *Loops and trees in generic EFTs*, JHEP 08 (2020) 086, arXiv:2001.00017 (refines AEW).
* A. Manohar, H. Georgi, Nucl. Phys. B234 (1984) 189 (naive dimensional analysis).
* H. Matsumoto, C. R. Acad. Sci. Paris 258 (1964) 3419 (reduced-word independence); Kassel–Turaev, *Braid Groups*, GTM 247, ch. 4.

Bibliographic details are from memory and should be checked before any citation enters content.

## 6. Open items

* Lean (added 2026-12-13, owner "add lean"): `QOU/StandardModel/ConnectedHOrder.lean`, generic ring with
  central h, sorry-free, `lean -DautoImplicit=false -s 65536` exit 0, axioms at most `propext`.
  Proves: the inclusion–exclusion connected part equals the product of departures (two and three factors),
  the product of `h^vᵢ·Eᵢ` is `h^(Σvᵢ)·ΠEᵢ` (connected order ≥ sum over generators), cross-block products
  vanish, and the departures of σ⁻¹, σ², σ⁴ are `-h`, `h·T`, `h·(2T + h + h²T)` (order 1). The H_n
  algebra itself is not built in Lean; the Warsaw dictionary stays a Reading.
* Exact vanishing of the 32 zero-divisor pairs: explained, see §7.
* Gaps: a Yukawa vertex word, a covariant-derivative word.

## 7. Why the 32 pairs vanish exactly (added 2026-12-13, `zero_divisor_irreps.py`)

Each departure D(w) was evaluated in the three irreducible representations of H₃
(trivial T ↦ q, sign T ↦ −q⁻¹, the 2-dimensional one), exactly in Fractions at q = 2 and q = 3.
In **all 32** pairs the pattern is the same: one factor vanishes on the trivial and sign
representations and is invertible (rank 2) on the 2-dimensional one; the other factor is zero on
the 2-dimensional one and nonzero on trivial or sign. 16 pairs have the 2-dimensional factor first
and 16 have it second.

So the two departures live in different Wedderburn blocks of the semisimple algebra H₃ (generic q),
and a product of elements from different blocks is zero. The vanishing higher actions are exactly
the **cross-block products**: a departure supported on the 2-dimensional (mixed-symmetry) block
composed with one supported on the one-dimensional (symmetric / antisymmetric) blocks. No pair
within one block vanished. Checked at two values of q, not proved for all q; the block argument
holds wherever H₃ is semisimple (q² not a primitive 2nd or 3rd root of unity).
