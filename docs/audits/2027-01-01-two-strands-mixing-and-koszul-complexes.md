# Two fundamental strands: their meeting, their mixing, and their two-sided Koszul complexes

**Date:** 2027-01-01. **Beans:** qou-vwl3 (this question), qou-slcf, qou-flv1. **Kind:** research note. No page text, no definition and no number changes.

**Question** (owner, 2027-01-01): a general statement about two fundamental strands of degrees `k`, `k'`, their mixing, and the invariants of their Koszul bicomplexes, for the model and not as an illustration.

**Setting.** `Y`, `Y'` are strands with duals in a braided category linear over a commutative ring `R`. They have degrees `k`, `k'`, trivial determinants, and crossings with eigenvalues `a, -b` and `a', -b'`. `M` is the double braiding. `⟨n⟩ = a^(n-1) + a^(n-2) b + … + b^(n-1)`. For the quantum SU(k) strand, `a = tq`, `b = t/q`, `t^k q = 1`. "Independent" is `def:independent-strands`.

## Answer in short

1. **Meeting.** Independent strands with scalar endomorphisms meet by one number `r`, and `r^gcd(k,k') = 1`. Every such root occurs: in Lean for two lines whose `k` and `k'` copies are trivial, by hand for the strands themselves. Coprime degrees do not see each other.
2. **Mixing.** Independent strands do not mix: every process splits. Only copies of one strand mix, and they do so by matrices over `R`.
3. **Sum `Y ⊕ Y'`.** The two-sided complex is the tensor product of the two. Degrees, growth and brackets add; volumes, state counts and traces multiply.
4. **Product `Y ⊠ Y'`.** If the parameters match, `q'² = q²` or `q'² = q⁻²`, it has a two-sided complex; its top degree is at most `k k'` if `q + q⁻¹` is a unit, and equal to it under the hypotheses of D5. For `k, k' ≥ 2`, over a field with `q + q⁻¹` and `q' + q'⁻¹` not zero, the parameters must match for this. Over a ring the long complex is excluded only if `q² + q⁻² - q'² - q'⁻²` is a unit (D3). If `k` or `k'` is 1, then `k k' = max(k,k')` and nothing has to match. Its bracket is not a number but the sum of the Jucys–Murphy elements: on the shape `λ` it is `Σ q^(2·content)` over the boxes.
5. **Invariants.** `k, k'`, the two pairs of eigenvalues, and `r`. The Koszul complexes see everything except `r`.

## Status table

Status words: *main* = proved in Lean on main; *Lean* = proved in Lean in this pull request; *hand* = proved below, not in Lean; *computed* = exact ranks over one finite field, no proof; *source* = rests on a cited result; *false* = refuted below.

| # | Statement | Status | Hypotheses |
|---|---|---|---|
| A1 | `M_{Y,Y'} = r·id` | main (`Separated.meets_by_scalar`) | independent, scalar endomorphisms |
| A2 | `r = 1` in degrees 2 and 3 | main (`Separated.independent`) | A1, and volume forms that stay epimorphisms |
| A3 | `r^gcd(k,k') = 1` on `Y ⊗ Y'`; `r = 1` if coprime | Lean (`meet_gcd`, `transparent_of_coprime`, `Separated.meets_by_root`) | as A2, any `k, k'` |
| A4 | every `ζ` with `ζ^gcd(k,k') = 1` occurs | Lean for two lines whose `k` and `k'` copies are trivial (`every_root_occurs`); hand for the strands themselves, with the general step in Lean (`braidEquiv_centralTwist_twice`) | lines: any `R`; strands: quantum SU(k), SU(k') over any `R` |
| A5 | "coprime strands link only through the crossing of a line with itself" | **false** as stated, see below | |
| B1 | every process between `Y`-composites and `Y'`-composites factors through the vacuum; processes side by side split | main (`strands_split`) | independent |
| B2 | `m` copies of `Y` and `n` of `Y'` go to the vacuum only if `k ∣ m` and `k' ∣ n` | **false** in general; hand under the hypothesis in B | |
| B3 | copies of one strand mix by matrices, different ones do not | hand | scalar endomorphisms; no process `Y → Y'` or back |
| C1 | `Λ^n(Y ⊕ Y') = ⊕ Λ^i Y ⊗ Λ^j Y'`, top degree `k + k'`, volume the product | main (`exterior_states_of_a_sum`, `sum_splits`) | exterior powers with duals |
| C2 | `r` does not change these states | main (`mixed_rule_unit`) | `r` a unit |
| C3 | `D² = ∂² = 0`, `D∂ + ∂D = ⟨n⟩ + ⟨n'⟩` | Lean (`two_strands`) | two eigenvalues each; any `R` |
| C4 | exact in bidegree `(n,n')` if `⟨n⟩` and `⟨n'⟩` generate the unit ideal | Lean (`two_strands_exact`) | as C3 |
| C5 | `D` exact in every bidegree except `(0,0)` | hand, from #22481 | quantum SU(k) strands, any unit `q` |
| C6 | `Y ⊕ Y'` is itself a strand with two eigenvalues | **false** unless `a = b = a' = b'` and `r = ab` | `R` faithful on the objects |
| D1 | the crossing of `Y ⊠ Y'` has eigenvalues `aa', -ab', -ba', bb'` | hand | none |
| D2 | the Segre pair `⊕ S^n ⊗ S'^n` and its dual is Koszul, and the dual does not end | source, and hand for the last clause | `k, k' ≥ 2`, a field, both factors Koszul |
| D3 | `Λ(Y ⊠ Y')` dies above degree `max(k,k')` when `q² + q⁻² - q'² - q'⁻²` is a unit | hand | `q + q⁻¹`, `q' + q'⁻¹` units |
| D4 | for `q'² = q²` or `q'² = q⁻²` there is a two-sided complex, with bracket `Σ_i J_i` | Lean (`d_d`, `del_del`, `d_del_add_del_d`, `two_of_crossings`) for `q' = q`; `Crossings.neg` and `Crossings.inverse` reduce the other cases to it | `a b = a' b' = 1`, any `R` |
| D4′ | for `q' = q` no exterior state has degree above `k k'`, and those of degree `k k'` are multiples of one | Lean (`ProductRelations.of_crossings`, `top`, `top_state`) | quantum crossings on `k` and `k'` states, `q + q⁻¹` a unit, any `R` |
| D4″ | that one state is not zero, and it is a volume form | hand, from D5 | as D5 |
| D5 | `Λ^n` splits by shapes in the `k × k'` box | main (`prop:quantum-skew-howe-duality`) | `1 - q^m` units, same `q` on both sides |
| E1 | `k, k', (a,b), (a',b'), r` are invariants of the pair | hand | quantum SU(k) family, `q` not a root of unity |
| E2 | they determine the pair up to braided equivalence | hand for even degrees; *source* needed for odd ones | as E1 |

## A. Meeting

**A3.** Let `M_{Y,Y'} = r·id`, and let `π : Y^{⊗k} → ∅` stay an epimorphism after tensoring with `Y'`. Going around a product multiplies the scalars, so `Y'` goes around `Y^{⊗k}` by `r^k`. Going around `∅` is the identity. By naturality `r^k (id ⊗ π) = id ⊗ π`, so `r^k` is the identity on `Y'`. In the same way `r^k'` is the identity on `Y`. On `Y ⊗ Y'` both hold. Bézout's identity needs an inverse of `r`, but none has to be assumed: `r^k = 1` gives one. So `r^gcd(k,k')` is the identity on `Y ⊗ Y'`. If the determinants are not trivial, the same argument gives `r^k = s`, where `s` is the scalar by which `Y'` meets `det Y`.

**A4.** The comodules of `O_q(SL_k)` are graded by `Z/k`, since the determinant has degree `k`. Let `g = gcd(k,k')` and `ζ^g = 1`. On the comodules of `O_q(SL_k) ⊗ O_q'(SL_k')` multiply the crossing of degrees `(m,n)` and `(m',n')` by `ζ^(m n')`. This is well defined because `ζ^k = ζ^k' = 1`, and it is a bicharacter, so both hexagons stay true. Now `M_{Y,Y'} = ζ·id`. The full turn is multiplied by `ζ^(mn)`, which is unchanged under `(m,n) ↦ (-m,-n)`, so time still moves across pairings. Morphisms are not changed, so the strands stay independent.

**A5, the correction.** Let `L` be a line independent of both strands, with `M_{L,L} = ℓ`. By the argument of A3 with one volume form, `M_{L,Y} = s` with `s^k = 1` and `M_{L,Y'} = s'` with `s'^k' = 1`; nothing forces `s = s' = 1`. Then

`M_{Y ⊗ L^x, Y' ⊗ L^x'} = r · s^x' · s'^x · ℓ^(x x')`.

So coprime strands can link through a line in two ways: by a power of the crossing of the line with itself, and by roots of unity of orders `k` and `k'`. The second way is absent when the sectors are also independent sectors in pairs, as `ThreeStrands` on main asks.

## B. Mixing

"Mixing" can mean two things.

- **Different strands.** `Hom(Y^a, Y'^b) = Hom(Y^a, ∅) ⊗ Hom(∅, Y'^b)`. Nothing turns into something else without passing through the vacuum. Likewise `Hom(Y^m ⊗ Y'^n, ∅) = Hom(Y^m, ∅) ⊗ Hom(Y'^n, ∅)`.
- **Copies of one strand.** For finite free `M`, `N`: `Hom(Y ⊗ M, Y ⊗ N) = Hom(M, N)`, because `End(Y) = R`. If there is no morphism `Y → Y'` or back, then a process from `Y ⊗ M ⊕ Y' ⊗ M'` to `Y ⊗ N ⊕ Y' ⊗ N'` is a pair of matrices, with no off-diagonal block.

**B2.** The rule `k ∣ m` needs more than the degree. Two counterexamples: the vector strand of quantum Sp(4) has degree 4 and pairs with itself (`m = 2`); at `q = 1` the three-dimensional representation of the simple group of order 168 has degree 3 and an invariant of degree 4, Klein's quartic. What is true: if a phase of the category acts on `Y` by `ζ` and `ζ^m - 1` annihilates no nonzero morphism to `∅`, then `Hom(Y^m, ∅) = 0`, because `f = ζ^m f` for every `f`. For quantum SU(k) over a domain that contains a primitive `k`-th root of unity this gives `k ∣ m`. The grading in A4 gives it over every `R`.

**What this says about generations.** If three generations are three copies of the same strands, the only mixing between them is by matrices of scalars, which commute with every crossing. So the crossings do not select a mixing matrix, its size or its entries. It does not say that there are three copies. It also says that no process turns a weak strand into a colour strand. Two generations that were different strands could not mix at all.

## C. The sum

For one strand let `K(p,j)` be `S^p` next to `Λ^j`, with `d` and `∂` as in draft PR #22458: `d∂ + ∂d = ⟨p + j⟩`, and no number is inverted.

**C3.** On `K(p,j) ⊗ K'(p',j')` put `D = d ⊗ 1 + (-1)^j 1 ⊗ d'` and `∂ = ∂ ⊗ 1 + (-1)^j 1 ⊗ ∂'`. Both `d` and `∂` change `j` by one, so the mixed terms cancel in `D²`, in `∂²` and in `D∂ + ∂D`. What is left is `⟨n⟩ + ⟨n'⟩` with `n = p + j`, `n' = p' + j'`. Equivalently `(D + ∂)² = ⟨n⟩ + ⟨n'⟩`: the curvature of the sum is the sum of the curvatures. With weights, `D` and `u ∂ ⊗ 1 + v (-1)^j 1 ⊗ ∂'` have the bracket `u⟨n⟩ + v⟨n'⟩`.

**C4.** If `u⟨n⟩ + v⟨n'⟩ = 1`, the weighted `∂` contracts the `D`-complex. So two strands can be exact together where neither is alone. Example: `⟨2⟩ = 2` and `⟨3⟩ = 3` at `q = 1` over the integers.

**C5.** For quantum SU(k) the `d`-complex of degree `n ≥ 1` is exact for every unit `q`. It is a bounded complex of free modules, so it is contractible, and a tensor product with a contractible complex is contractible.

**C6.** On `Y ⊗ Y' ⊕ Y' ⊗ Y` the crossing of the sum exchanges the two blocks, and its square is `r`. A relation `x² = (a - b) x + ab` there forces `a = b` and `r = ab`. So apart from the symmetric case `Λ(Y ⊕ Y')` is the braided product of `Λ(Y)` and `Λ(Y')`, and not the exterior algebra of one Hecke crossing. The Hecke crossing of degree `k + k'` has a further term `q - q⁻¹` between the blocks, which is not a crossing of the sum.

| Adds | Multiplies |
|---|---|
| degree `k + k'` | volume forms, determinants |
| growth of the vacuum states (N0), as exponents | number of states in each bidegree, generating series |
| bracket, curvature | loop values of `Λ^i Y ⊗ Λ^j Y'`; alternating traces |
| loop value of `Y ⊕ Y'`: `dim Y + dim Y'` | full turns, up to the factor `r^(ij)` on `Λ^i Y ⊗ Λ^j Y'` |

## D. The product

Normalise both crossings to `σ`, `σ'` with `σ - σ⁻¹ = q - q⁻¹`, `σ' - σ'⁻¹ = q' - q'⁻¹`. They act on different factors, so they commute.

**D2, the Segre pair.** The algebra `⊕ S^n Y ⊗ S^n Y'` is Manin's white product, and its quadratic dual is the black product of the duals. A Segre product of Koszul algebras is Koszul (Backelin; see the literature section). Its dual has the series `1/H(-t)` with `H(t) = Σ C(n+k-1, k-1) C(n+k'-1, k'-1) t^n`. For `k, k' ≥ 2` this is not a polynomial: `H` is a rational function whose numerator is not constant. For `k = k' = 2` it is `(1+t)³/(1-t)`, with state counts 1, 4, 7, 8, 8, …. So the Segre pair has no top degree and no volume form. It is not the complex of a strand.

**D3, the exterior pair and when it exists.** Let `Λ(Y ⊠ Y')` be the quotient by `S² ⊗ S'²` and `Λ² ⊗ Λ'²`. Let `P_i` and `P'_i` be the projections to the symmetric parts and `e_i = 1 - P_i`, `e'_i = 1 - P'_i`. A dual vector `w` in degree three satisfies `P_i w = e'_i w` for `i = 1, 2`. With `u = q + q⁻¹`, the Hecke relations say that `P₁P₂P₁ - u⁻²P₁` and `e'₁e'₂e'₁ - u'⁻²e'₁` do not change when 1 and 2 are exchanged. Applying both to `w` gives `(u⁻² - u'⁻²)(P₁ - P₂) w = 0`. If `u² - u'²` is a unit, then `P₁ w = P₂ w`. So in degree `n ≥ 3` only `S^n ⊗ Λ'^n` and `Λ^n ⊗ S'^n` are left, and all is zero above `max(k, k')`. Here `u² - u'² = (q² - q'²)(1 - q⁻² q'⁻²)`. If instead `q'² = q^(±2)`, one can replace `σ'` by `±σ'^(±1)` and assume `q' = q`.

**D4, the two-sided complex for `q' = q`.** Put `h = q - q⁻¹`, `B_i = σ_i σ'_i⁻¹` and `Ψ_i = σ_i σ'_i`.

- Symmetric side: `σ'_i = σ_i`. Exterior side: `σ'_i = -σ_i⁻¹`. `K(p,j)` is the quotient of `(Y ⊠ Y')^{⊗n}`, `n = p + j`, by the first relation among the first `p` strands and the second among the last `j`.
- `d = 1 - B_p + B_p B_{p+1} - …` and `∂ = 1 + Ψ_{p-1} + Ψ_{p-1}Ψ_{p-2} + …` move one strand from side to side.
- They respect the relations because `(1 - B_i)(σ'_i + σ_i⁻¹) = 0` and `(1 + Ψ_i)(σ'_i - σ_i) = 0`. They square to zero because `1 - B_i = (σ'_i - σ_i) σ'_i⁻¹` and `1 + Ψ_i = (σ'_i + σ_i⁻¹) σ_i`.

**Bracket.** `d∂ + ∂d = E + D + h σ_{p-1} E D`, with `E` the `∂`-sum on the first `p` strands and `D` the `d`-sum on the last `j`, since `Ψ - B = σ(σ' - σ'⁻¹) = hσ`. Moving every `σ'` to the front and replacing it by the relation turns each term into a palindrome in the `σ_i`. With `σ_i² = 1 + hσ_i` the sum is `n + h Σ T_(ij)` over all pairs of strands, which is `J_1 + … + J_n`, with `J_1 = 1` and `J_{i+1} = σ_i J_i σ_i`. So

`d∂ + ∂d = J_1 + … + J_n`, a central element, equal to `Σ_{boxes of λ} q^(2·content)` on the part where the `Y`-strands have the shape `λ`.

At `q = 1` it is the number `n`. For one strand the bracket was the number `⟨n⟩`; for a product it depends on the shape, and it is exact on each shape whose sum is a unit. Exchanging the roles of `Y` and `Y'` gives the same with the shape of the `Y'`-strands.

**Top.** For generic `q` the exterior states are `⊕ S_λ Y ⊗ S_λ' Y'` over shapes in the `k × k'` box. The top one is the full box, in degree `k k'`, and is `(det Y)^k' ⊗ (det Y')^k`. So a product of two strands has a volume form of degree `k k'`, but it is not a strand of degree `k k'`, because its crossing has four eigenvalues and its bracket is not a number.

**Computed check** (`docs/audits/scripts/two_strands_product_complex.py`, exact ranks modulo 1000003):

| `(k,k')` | `q'` | `Λ(Y ⊠ Y')` | `S(Y ⊠ Y')` |
|---|---|---|---|
| (2,2) | `q`, `-q`, `1/q`, `-1/q` | 1, 4, 6, 4, 1 | 1, 4, 10, 20, 35 |
| (2,2) | `q²`, `7q` | 1, 4, 6, 0, 0 | 1, 4, 10, 16, 25 |
| (2,3), to degree 3 | `q` | 1, 6, 15, 20 | 1, 6, 21, 56 |
| (2,3), to degree 3 | unrelated | 1, 6, 15, 4 | 1, 6, 21, 40 |

That `d` and `∂` are well defined, square to zero and have the bracket `Σ J_i` was checked on every `K(p,j)` for `(k,k',n)` = (2,2,2), (2,2,3), (2,2,4) and (2,3,3), and also at `q = 1` and at `q` of order six for (2,2,3).

## E. Invariants of a pair

In the quantum SU(k) family: `k`, `k'`, `(a,b)`, `(a',b')` and `r`, with two relations, `a^(k+1) b^(k-1) = 1` and the same with primes. The relation is item 4 of `prop:strand-dimension-duality`, `(r^k q)² = 1`, in other letters.

- *They are invariants.* A braided equivalence that sends `Y` to `Y₁` and `Y'` to `Y'₁` keeps the eigenvalues of the self-crossing and the scalar `r`. The roles of `a` and `-b` are told apart because exterior powers end and symmetric ones do not.
- *What determines what.* `⟨2⟩ = a + b` and `⟨3⟩ = a² + ab + b²` give the set `{a, b}`. The relation fixes the order unless `q⁴ = 1`. So, over a domain, the degree and the brackets determine the parameters of one strand. Loop values and full turns follow.
- *`r` is not seen by the complexes of `Y ⊕ Y'`* (C2). It is seen by the closed link of `Y` and `Y'`, whose value is `r dim Y dim Y'`.
- *Completeness.* For independent strands the category built from both is determined by the two sectors and `r`: processes split (B1), and the mixed crossing is fixed on tensor products by the hexagons and on summands by naturality. Each sector is determined by `k` and `t`. For even `k`, `(a,b) = (t^(1-k), t^(1+k))` determines `t`. For odd `k`, `t` and `-t` give the same `(a,b)`; that they give equivalent braided categories is expected from the classification of Kazhdan and Wenzl, which was not read, so this step needs a source.
- *Without chosen strands.* Replacing `Y` by its antistrand replaces `r` by `r⁻¹` and keeps the rest. So for the pair of sectors `r` counts only up to inverse.

## Instance (2, 3)

`gcd = 1`, so `r = 1`. The sum has degree 5, with the brackets `⟨n⟩ + ⟨n'⟩`. The product `W ⊠ V` has six states. Its exterior complex reaches degree 6, with top `(det W)² ⊗ (det V)³`, only if the weak and the colour parameter satisfy `q'² = q^(±2)`. Otherwise it stops at degree 3. No axiom on main forces the two parameters to be equal (bean qou-vwl3: "Nothing forces the two q's to be equal"), so any use of the shape decomposition for `W ⊠ V` uses this equality as an input.

## Proposals for the page (for the owner, nothing applied)

No new definitions. (1) `prop:independent-strands-meet`, item 3: state `r^gcd(k,k') = 1` for volume forms of any degrees, with (2, 3) as the instance. (2) `prop:exterior-states-of-a-sum`: one more item, C3 with C4. (3) A proposition for D4, next to `prop:quantum-skew-howe-duality`, once it is in Lean.

## Lean

All over an arbitrary commutative ring, with no number inverted.

| File | Content | Needs |
|---|---|---|
| `MathlibExt/StrandsMeet.lean` | A3, the meeting of strands with lines attached (A5), and main's degree 2 and 3 statement as the instance `transparent_two_three` | main |
| `MathlibExt/StrandsMeetExample.lean` | A4 for lines: modules graded by `Z/k × Z/k'`, with a pairing of the two groups as the crossing | main |
| `MathlibExt/KoszulPair/TwoStrands.lean` | C3, C4, and the weighted form of C4 | #22458 |
| `MathlibExt/KoszulPair/ProductPair.lean` | D4 | #22458 |
| `MathlibExt/KoszulPair/ProductTop.lean` | D4′: words in the states `x (i, j)` reduce to strictly increasing words | #22458 |
| `MathlibExt/DualQuasiBialgebra/CentralTwist.lean` | The general step of A4: a crossing times the pulled back crossing of a central grading is a crossing, and strands of degrees `x`, `y` that did not see each other then meet by the value of the pairing. | main |

Four remarks on what these say.

- In `meet_gcd` the scalar `r` need not be a unit, and the conclusion is an equation of endomorphisms of `Y ⊗ Y'`. It gives `r^gcd(k,k') = 1` in `R` only if `R` acts faithfully there.
- In `two_strands` the degrees `n`, `n'` are fixed and the strands are given by their crossings. The top degree `k + k'` is the statement C1, which is on main.
- In `ProductPair` both crossings have the same two eigenvalues, which is `q' = q`. For `q' = -q` take the negated crossings (`Crossings.neg`), for `q' = q⁻¹` the inverse ones (`Crossings.inverse`), and for `q' = -q⁻¹` both. The value of `Σ J_i` on a shape is not proved there.
- `ProductPair` divides by the images of `σ' - σ` and `σ' + σ⁻¹`. These give the symmetric and exterior powers of D3 only if `q + q⁻¹` is a unit.

Not in Lean: A4 for the strands themselves (missing: the map from the two quantum groups to the group algebra of `Z/k × Z/k'`, and that it is central), B2, B3, C5, D1, D3, D4″, E1, E2.

## Papers needed from the owner

None of these could be opened from this environment. What rests on them stays open.

1. B. Vallette, *Manin products, Koszul duality, Loday algebras and Deligne conjecture*, arXiv:math/0609002. For D2.
2. J. Backelin, R. Fröberg, *Koszul algebras, Veronese subrings and rings with linear resolutions*. For D2: a Segre product of Koszul algebras is Koszul. No DOI or arXiv number was found.
3. D. Kazhdan, H. Wenzl, *Reconstructing monoidal categories*. For E2, odd degrees. No DOI or arXiv number was found.

## Literature checked

- Held library (`library-question-scan.ts`, "Koszul algebra Segre product quadratic dual Hecke symmetry"): top hit arXiv:2111.04245, *Twisted Segre products* (listed as referenced, full text not held). Nothing found there for D4.
- Segre products: B. Vallette, *Manin products, Koszul duality, Loday algebras and Deligne conjecture*, arXiv:math/0609002. Search-engine summaries of it say that the white product of quadratic algebras is the Segre (Hadamard) product, that the white and the black product are exchanged by Koszul duality, and that Backelin's thesis shows the white product of Koszul algebras to be Koszul. A second summary says the same of Backelin and Fröberg, *Koszul algebras, Veronese subrings and rings with linear resolutions*. **Neither text could be opened from this environment (arxiv.org is not reachable), so the locators are to be confirmed before anything is cited on a page.** Not formalised in Mathlib or here, as far as a name search shows.
- Classification by `q` and a twist: D. Kazhdan, H. Wenzl, *Reconstructing monoidal categories*. Only second-hand descriptions found; needed for E2, odd degrees.
- D3 and D4: two web searches (quantum matrices, Hecke symmetries, skew Howe duality) gave no statement of the bracket `Σ J_i`. This is not a claim of novelty. The algebra `S(Y ⊠ Y')` is that of quantum `k × k'` matrices, and its Koszul complex has a literature that was not read.
