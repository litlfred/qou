# Which closing forms can a fundamental strand have?

2027-01-01. Question of the owner: are the axioms of a fundamental strand the analogue of (semi)simplicity, and
can they be generalised? Direction chosen: closing rules other than the antisymmetric one, and whether the
axioms force that one. No page text or definition is changed here. No measured value is used.

Axioms: N0, N1, N2, W2, W3 of `def:fundamental-object`; W0, W1 of `def:quantum-observable-universe`.
*Closing form* means the coform `η` and the volume form `π` of degree `k`. `n` is the number of states.
Everything is over an algebraically closed field unless a line says otherwise.

Status words: **Lean** (compiled, no `sorry`), **page** (already proved in the paper), **hand** (proof written
here), **check** (exact arithmetic, one prime, low degrees), **cited** (source read by an earlier session or known
from memory, as stated), **open**.

## 1. Answer

1. **Degree two: the form is forced.** It is `x⊗y − q·y⊗x` with `q ≠ 0`, `q² ≠ −1`. The value `q = −1`, the
   symmetric pairing, is allowed. At `q = ±1` the crossing and the symmetry are not forced.
2. **Degree three and more: the form is not forced.** The simplest example is `xyz+yzx+zxy − p(xzy+zyx+yxz)` with any unit `p`.
   It satisfies N0, N1, N2, W2, W3 over every commutative ring that contains a primitive cube root of unity and in which 3 is a
   unit (section 3, A). Sklyanin's elliptic form, the quantum orthogonal group with a charge (checked on the strand only, low degrees), and
   twisted forms are further examples.
3. **What does force `SL_k`:** two eigenvalues of the crossing, a trivial top exterior power with nothing above it,
   and a `q²` that is not a root of unity. Then the strand has the representation category of quantum `SL_k`.
   The conditions of `def:standard-model` (Hecke and elementary) imply these. In this audit "S0" means both, although on the page "elementary" stands
   in the sentence before the clause labelled S0. Neither of the two can be dropped.
4. **Even then, for `k ≥ 3` the form in coordinates is not unique.** The category is that of `SL_k`; the fibre can be a
   twisted one.

So the five axioms are not the analogue of "simple". They are closer to "one irreducible object with a
volume". "Hecke and elementary" is the condition that selects the type `A`.

## 2. Degree two

**Two states.** `prop:fundamental-strand-degree`, items 1 and 3 (**page**): N0 gives `n ≤ 2`, N2 excludes `n ≤ 1`. The
universal Hopf algebra of a non-degenerate form exists for every `n` (Dubois-Violette and Launer; in the corpus
`MathlibExt/BilinearFormHopf.lean`), but for `n ≥ 3` its vacuum ring grows at least like `2^t`.

**The form.** Up to basis a non-degenerate form on two letters is `x⊗y − q·y⊗x`, or the Jordan form
`x⊗y − y⊗x + y⊗y`. (In characteristic two, `x⊗x + y⊗y` is the Jordan form.)

- N0 and N2 hold for both: the ring of one non-degenerate relation in two letters is regular (**cited**, `zhang1998`).
- *N1 gives a loop value `δ ≠ 0` and only scalar endomorphisms* (**hand**). By `def:fundamental-object` a
  morphism `∅ → Y ⊗ Y*` whose closed value is zero vanishes. So closing is an injective linear map from
  `End(Y)` to the field, and the identity has a non-zero value. Here `δ = −(q + q⁻¹)`, so `q² ≠ −1`. For the Jordan form
  `δ = −2`, which is zero in characteristic two.
- *W3 excludes the Jordan form* (**Lean**, `MathlibExt/ClosingForms/JordanForm.lean`, `jordan_crossing_sq`): over a
  domain with `2 ≠ 0`, a crossing that slides past the Jordan pairing, has it as eigenvector and satisfies the
  braid relation is its own inverse.

**The crossing.** If `δ² ≠ 4`, that is `q² ≠ 1`, it is `a + a⁻¹·(cup-cap)` with `δ = −(a² + a⁻²)`
(**page** and Lean, `thm:crossing-from-loop-value`). At `q = −1` the same form of the crossing is allowed but not forced. At `q = 1` it
is its own inverse, so W3 excludes it and the crossing must be another one.

**Another crossing at `q = 1`.** Take the diagonal matrices of `SL_2` together with the swap `x ↦ y, y ↦ −x`, and the crossing
`t` on `x⊗x`, `y⊗y` and `t⁻¹` times the exchange on `x⊗y`, `y⊗x`. Its eigenvalues are `t, t⁻¹, −t⁻¹`. The operators on
the fibre are in Lean since 2026-12-23 (`BridgeASimpleFibreNotHecke`). Added here:

- W2 holds with `c = −t⁻¹`, `s = t`. N1 holds, because the swap leaves only scalar endomorphisms and `δ = −2`. N0
  and N2 are those of the polynomial ring.
- The category is that of all representations of this group. Its crossing comes from the bicharacter `t^{ab}` on the
  weights. It is a crossing of the whole category because `(−a)(−b) = ab` (**hand**). The time is `t^{a²}`. W0 is then general
  (`RibbonHopf`, #22500). W1: next item.
- Over which rings (**hand**): `t` any unit with `t² ≠ 1`, and 2 not a zero divisor (so that `δ = −2` gives N1). N0 and N2 are item 4 of `prop:fundamental-strand-degree`, over every
  ring. The integral is the constant term on both components. For the ordinary product it is invariant and detects every element over
  every ring, so W1 holds, by `RibbonHopf.observability` (Lean, #22500).
- Finite version: the dicyclic group of order `4m`, where `t` must satisfy `t^{2m} = 1`, `t² ≠ 1`, so `m ≥ 2`. **Check** 1 is `m = 3`, `t` of order six.

So the universe of a degree-two strand can have a symmetry smaller than `SL_2`, also a finite one.

## 3. Degree three and more: examples that satisfy the axioms

All of these have, in degree three, `1, 3, 3, 1` mixed partials and a ring of the size of the polynomial ring (**check** 2, 3, 5: degree 6).

**A. Sklyanin's form** `η = a(xyz+yzx+zxy) + b(xzy+zyx+yxz) + c(x³+y³+z³)`, with `π` the determinant.

*The ring.* Let `R` be a commutative ring in which 3 is a unit, with an element `w` such that `1 + w + w² = 0`. In characteristic three this is impossible:
`(w−1)(w²−1) = 3` (**Lean**, `three_eq`), so there `w = 1` in every field.

*The category.* Let `H` be the Heisenberg group of order 27, generated by `x_i ↦ w^i x_i` and `x_i ↦ x_{i+1}`. Its centre is `{1, w, w²}`. Take all
representations of `H` on finitely generated projective `R`-modules, not only those made from the strand. Since 3 is a unit, each of them is the sum of its parts of
degree `i` modulo 3, on which the centre element `w` acts by `w^i`, and morphisms keep the degree. Set, on parts of degrees `i` and `j`,

- crossing = `w^{ij}` times the exchange; time = `w^{i²}`.

Then, for the whole category (**hand**):

- *Braiding and Time.* `w^{ij}` is multiplicative in `i` and in `j`, and `(i+j)² = i² + 2ij + j²`.
- *W0.* A dual has degree `−i`, and `(−i)² = i²`. Duals are the usual ones.
- *Frame.* The aether is the ring `A` of functions on `H`, with `H` acting by conjugation. The centre acts trivially on `A`, so `A` has degree 0 and crosses
  everything by the plain exchange. So the operations of `A` are the usual ones, `T_A = 1`, and relation (1) of `def:quantum-universe` holds
  because `A` is commutative.
- *W1.* The integral is the sum of the values. It is invariant, and it detects every element, because `A` contains the function that is one at a single
  group element. No division by 27 is used.
- *The other clauses of a model.* `End(∅) = R`, and the multiplication of `A` splits, so its kernel exists. The descent clause puts no condition on a model (Lean, on main since #22551;
  the requests #22528 and #22548 themselves are open).

*If 2 is not a unit*, `π` is the exterior power of the annex (`x⊗x = 0`), which is the one the definition links; it is not the universal quotient of `def:strand-degree`, where
only `2·x⊗x = 0` follows.

*The strand* has degree 1, so its crossing is `w` times the exchange and `s = w`, `c = −w`.

| Axiom | Holds for | Status |
|---|---|---|
| `η`, `π` are morphisms | all `a, b, c` | **Lean**: `sklyanin_shift`, `sklyanin_clock` |
| N1 | all `a, b, c`; 3 not a zero divisor | **Lean**: `no_hidden_charge` |
| W2, all three clauses | all `a, b, c` | **Lean**: `det3_crossing_left`, `det3_crossing_right`, `normalised`, `one_sub_value_isUnit` |
| W3 | all `a, b, c`; `w² ≠ 1` | **Lean**: `crossing_sq_ne` |
| N0, pairing clause | all `a, b, c`: there is no pairing, as the centre acts on `Y⊗Y` by `w²` | **Lean**: `no_pairing` |
| N0 and N2, `c = 0`, `a` and `b` units | every commutative ring | **Lean**: `cyclic_eq_quantumForm`, `noetherAxioms_cyclic`, from `noetherAxioms_of_quantumForm`, which was already on main; for `a = 1`, and a unit factor of `η` changes nothing |
| N0 and N2, `c ≠ 0` | `(a:b:c)` is, over every residue field, none of the twelve points `(1:0:0)`, `(0:1:0)`, `(0:0:1)`, `a³=b³=c³` | **cited**, `artin-tate-vandenbergh1990`; one parameter also in **check** 2 |
| N0 at the twelve points | fails: the ring is `⟨u,v,w⟩/(u²,v²,w²)` or `⟨u,v,w⟩/(uv,vw,wu)`, with `3·2^{t−1}` states | **cited**, Smith, arXiv 1112.5809 (abstract read); **check** 6 to degree 6 |

So for `c = 0` the strand uses no cited theorem. What is not in Lean is the category: the five bullets above, and the passage from the matrix identities to
morphisms.

*Every degree `k ≥ 3`* (**hand**). The same works with a primitive `k`-th root `w`, `k` a unit, the weights `p_{ij}` of `quantumForm` depending only on `j − i` modulo `k`
(with `p_d p_{−d} = 1`, and `p_{k/2} = 1`), and the group generated by the diagonal matrices of order `k` and determinant 1 and the cyclic shift, with one
sign when `k` is even. Then `c = −w`, `s = w`, and N0, N2 are the same Lean theorem.

*What it looks like.* For `p = 1` even the closing form is the antisymmetric one, and the symmetry is still a finite group. So fixing the form is not enough to get `SL_k`.
The crossing has the two eigenvalues `w` and `−w`, which is the Hecke relation with `q = 1`, `r = w`. The double crossing is the number `w²`, of order three.

*The definition, word for word.* `def:fundamental-object` uses the name "volume form" for two maps.

- W2 is about `π`: "every crossing of two neighbouring strands of `Y^{⊗k}` acts on `π` by one scalar `c`".
- N0 and N2 are about `η`: the ring is `T(Y)/(∂₂η)`, and the chain "is formed […] from the image of `τ(η)`".
- In degree two the snake identities relate the two. "For `k ≥ 3` no relation between `η` and `π` is assumed." In Lean this is `DegreeTwoSnakes`, which is `True` from degree three
  on. So not even the number `π∘η` is fixed. In the example it is `3(a−b)` (**Lean**, `contraction_three`) and may be zero.

So the laws come from one map and the antisymmetry from another. This is the gap. The second one is that W3 accepts a crossing whose square is a number different from one.

*Already in the corpus.* I said in the first version of this audit that there was no construction in the corpus. That was wrong.

- `beyond-by-relation`, row "Elliptic colour": "One fixed crossing satisfies N0, N2, W2, and W3 […] for generic `a, b, c`, by a computer check and not by a
  proof. Whether it lies in a full quantum observable universe is open."
- The owner ruled on 2026-12-29 that Volume I keeps the elliptic case and that the Standard Model axioms exclude it.

New here: N1, W0, W1, Time and Frame, so that question is answered (by hand); Lean instead of the computer check; the case `c = 0` without a citation; and the next point.

*A sentence on that page does not fit this example.* The row says that the elliptic strand breaks two clauses of S0, one being that "the crossing of `W` no longer has two
eigenvalues", and that the exclusion "is a consequence of its clause on two eigenvalues". The crossing above has two eigenvalues, and `[2] = 2`, `[3] = 3` at `q = 1`
are units when 6 is. So it is a Hecke strand by `def:hecke-strand`. **The definition still excludes it, but by "elementary", not by the two eigenvalues.** The clause labelled S0 alone does not. I do not know which
crossing was used in the check of 2026-12-29. `sm-axioms-account`, "What the two eigenvalues exclude", has the same gap.

**B. Quantum orthogonal groups.** Take the vector strand of `SO_q(N)`, with `q²` not a root of unity. Its crossing has the eigenvalues
`q, −q⁻¹, q^{1−N}`. With `c = −q⁻¹` it has an antisymmetric form of degree `N`, which is unique, and `(−c)^{N−1}s = 1` holds with
`s = q^{N−1}` (**check** 3 for `N = 3`, **check** 4 for `N = 4`; eigenvalue of one turn from memory). Its ring is the quantum Euclidean space.

- *Without a charge* it has a pairing with itself. The pairing clause of N0 then gives `N ≤ 2`, so it is excluded for `N ≥ 3`. This
  clause is the only axiom that excludes it: the ring of its volume form satisfies N0 and N2 (**check** 4, degree 5).
- *With a charge of order `N ≥ 3`* (multiply the crossing and the time by an `N`-th root of unity `ζ`) `Y ⊗ Y` has charge two, so it has no pairing
  with the vacuum. Then all five axioms hold at the level of these checks. Not settled: N0 and N2 in all degrees, and W0 and W1 for this
  Hopf algebra. So B is not shown to lie in a quantum observable universe. The crossing has three eigenvalues and
  infinite order. So "elementary" alone does not exclude this example, and only "Hecke" does.

**C. Twisted forms.** In degree three multiply the coefficients of the standard crossing for `x_i⊗x_j`, `i < j`, by `p, p, p⁻¹`
(pairs 12, 23, 13). The crossing has the eigenvalues `rq, −rq⁻¹`, the top exterior power is trivial, and the ring has the commutation factors
`qp, qp, qp⁻¹`. In a standard ring the three factors around the cycle are `q', q', q'⁻¹` in some order, so for general `p` no change of basis gives a standard one
(**check** 5). By section 4 its category is that of quantum `SL_3`.
Ewen and Ogievetsky list 26 classes of quantum `GL(3)`, two of them without a normal ordering (**cited**, abstract of q-alg/9412009 read).
Ohn classifies the quantum `SL(3)` over the complex numbers; none of them has an elliptic ring (**cited**, `ohn2005`,
Theorem B, read by an earlier session).

## 4. What forces `SL_k`

**Theorem (hand).** Let `K` be a field and `Y` a strand with a dual in a `K`-linear braided category with a faithful monoidal functor to finite-dimensional
spaces and `End(∅) = K`. Suppose

1. the crossing of `Y` has the two eigenvalues `rq` and `−rq⁻¹`, and `q²` is not a root of unity;
2. for the scalar `−rq⁻¹`, `Λ^k Y ≅ ∅` and every antisymmetric map on `k+1` copies is zero, with `k ≥ 2`.

Then the morphisms between tensor powers of `Y` are the combinations of crossings, `π` and its antisymmetric coform. So the sector of
`Y` is the representation category of quantum `SL_k`, with a fibre functor that may be a twisted one. If `Y` has a volume form of degree `k`, its coform
is a multiple of the antisymmetric one.

*Proof.* The idea: a vacuum state hidden in an irreducible piece would not notice a strand going around it, and that forces the whole piece not to notice it.

Since `q²` is not a root of unity, the Hecke algebras are semisimple. So `Y^{⊗m}` is a sum of pieces `S_λ`, one for each Young diagram `λ`. By
2 the pieces with more than `k` rows vanish, those with at most `k` rows do not, and removing a full column does not change a piece.
For `λ` inside the rectangle with `k` rows and `j` columns, `S_λ ⊗ S_λ'`, with `λ'` the complement, contains the piece of the full rectangle, which is `≅ ∅` and not
zero. So `S_λ ≠ 0`.
Let `O` be the Hopf algebra that the crossing defines on the fibre, with the determinant set to one. Its comodules
have the same pieces, and there `S_λ` is simple, because the crossings span the commutant of `O`.
Setting the determinant `D` to one adds no morphisms: `D` is central, because `Λ^k Y ≅ ∅` and the crossing is natural. Multiplication by `D` is injective, because `S_λ ⊗ D` is
again simple. So no new morphisms appear between equal powers.

Morphisms between tensor powers correspond, by duality (`Y* ≅ Λ^{k−1}Y`), to morphisms `∅ → Y^{⊗m}`, so to morphisms `x : ∅ → S_λ`. Let
`x ≠ 0` and let `M` be the double crossing of `S_λ` with `Y`. By naturality `M` fixes `x ⊗ Y`. Let `T` be the set of `v` in the fibre of `S_λ` with
`M(v ⊗ y) = v ⊗ y` for all `y`. It is the kernel of an `O`-map `S_λ → S_λ ⊗ Y ⊗ Y*`, so it is a subcomodule. It contains the
image of `x`, so it is all of `S_λ`, and `M = 1`. But `S_λ ⊗ Y` is the sum of the `S_μ` with one box more, and `M` acts on
`S_μ` by `r^{2|λ|} q^{2c}`, where `c` is the content of the new box. Different places for a new box have different contents. So there is
only one place with at most `k` rows. That happens only if all `k` rows have equal length, and then `S_λ ≅ ∅`. ∎

*Used and not proved here:* semisimplicity of Hecke algebras (Mathas, Corollary 3.40, in the corpus), the double
commutant for `O`, and the action of `M` by contents (Jucys–Murphy elements). Not in Lean. The rank of the fibre is not used.

**S0 implies the hypotheses.** A Hecke strand has units `[2], …, [k]`. By `prop:strand-dimension-duality`, item 4, `(r^k q)² = 1`. If `q²` were a
root of unity, `r` would be one too. The two eigenvalues are different because `[2]` is a unit (or the double crossing is the number `r²` if `q² = 1`),
so the double crossing would have finite order, and the strand would not be elementary.

**Consequence.** For a strand in S0 the gap between `η` and `π` closes by itself: the coform is the antisymmetric one.
Example A shows that "elementary" is needed, and example B that "Hecke" is needed.

**Degree two.** If `q²` is not a root of unity, the same theorem gives the full quantum `SL_2`, with the form of section 2 and no twist.

### 4a. Which extra condition would do it

None is chosen here. "Form" means that `η` must be a multiple of the antisymmetric coform. Examples are those of section 3.

| Extra condition | A, `η` not antisymmetric | A, `η` antisymmetric | B, charged orthogonal | C, twisted | Result |
|---|---|---|---|---|---|
| H1. Two eigenvalues, `[2] … [k]` units | passes | passes | **excluded** | passes | form not forced |
| H2. Crossings act on `η` by the same `c` as on `π` | **excluded** (Lean, `sklyanin_antisymmetric`) | passes | passes | passes | in A the form is forced, the group not |
| H3. Joining `k−1`, or `1`, letters of `π` and `η` gives the constants of the antisymmetric form | passes when `a − b = 2` (Lean, `contraction_two`, `contraction_contraction`) | passes | `E² = λE` holds; the other constants were not compared | passes | fixes the scale of `η`; excludes only `a = b` among A |
| H4. Every such contraction is a polynomial in the crossings | **excluded** (Lean, `contraction_crossing`) | passes | passes, with degree two in the crossing | passes | as H2 |
| H4'. As H4, and of degree one in the crossing (`k = 3`) | **excluded** | passes | **excluded** | passes | gives a quadratic equation for the crossing and the form, not the group. It gives H1 only if `[2]`, `[3]` are units |
| H5. Elementary (infinite order) | **excluded** | **excluded** | passes | passes | `SO_q(N)` remains |
| H6. All morphisms are generated by the crossings, `π` and `η` | passes for general `a, b, c` in characteristic 0 | **excluded** for the finite group | expected to pass | passes | form not forced |
| **H1 and H5** | **excluded** | **excluded** | **excluded** | passes | **`SL_k`**, by the theorem above, if also nothing antisymmetric lies above the top power |
| H4' and H5 (`k = 3`) | **excluded** | **excluded** | **excluded** | passes | `SL_3`, if also `[2]`, `[3]` are units and nothing antisymmetric lies above the top power |

Reasons (**hand**, unless marked Lean):

- *H3.* The one-letter contraction `E` always satisfies `E² = (a−b)E`. The quantum integers see its rank and scale, not its image.
- *H4 for B.* `E` commutes with the symmetry, and both its sides lie in the eigenspace of `−q⁻¹`, which is irreducible. So it is a multiple of the projector on it. With three
  different eigenvalues this is a polynomial of degree two in the crossing and not of degree one.
- *H4'.* If `E = x + yβ` with `y` a unit and `E² = λE`, then `β` satisfies a quadratic equation. It does not give H1: for quantum `SL_3` at `q² = −1`,
  `E` is of degree one in the crossing, `E ≠ 0` and `E² = [2]E = 0`, but `[2] = 0`. In characteristic zero its double crossing has infinite order, so H5 holds as well,
  and section 4 does not cover it.
- *H6.* A matrix of determinant one that keeps a general `η` keeps its symmetric part, a smooth cubic. So it comes from a projective symmetry of the cubic, and the ones that keep the cubic
  itself form the group `H` of order 27. By Tannaka duality for finite groups the generated category is that of `H`. For the determinant the generated category is that of `SL_3`.
- *C passes everything.* It differs from `SL_k` only in the coordinates, not in the category.

### 4b. Where the repository already says that the axioms give `SL_k`

| Place | Uses | Verdict |
|---|---|---|
| `prop:fundamental-strand-degree` | N0, N2 only: `n ≤ k`, `n = k` for `k = 2, 3` | safe; the examples have `n = k` |
| `rem:fundamental-strand-degree-scope` | "not settled here" on a crossing | safe; settled by A |
| `def:quantum-observable-universe`, prose: "**W2** cuts `GL_q(k)` to `SL_q(k)`, and **W3** enforces non-commutativity (`q ≠ ±1`)" | | **too strong for `k ≥ 3`**. In A the category has a symmetry of order 27 and `q = 1` |
| `prop:tannaka-krein-reconstruction`, scope: the coend "produces a non-commutative coordinate Hopf algebra of `O_q(SL(k))` type" | | **too strong for `k ≥ 3`**, same reason |
| `def:quantum-observable-universe`, `qou-axioms-notes`: the coend of a rank-two universe "reconstructs `O_q(SU(2))`" | | **needs a condition**: true for the coend of the closing form, or for `q²` not a root of unity; false for the swap example of section 2 |
| `qou-axioms-notes`: "the symmetry that preserves the volume form is then a quantum form of `SL(2)` and nothing larger" | the form only | safe; the symmetry of a universe can be smaller |
| `def:flavoured-quantum-observable-universe`: `W` is fundamental of degree three, without "Hecke" | | its conclusions on rank and antistrand are safe; A satisfies the definition, so the `SU(3)` statements that use more than rank three need the extra condition. Not checked one by one |
| `def:standard-model` (S0) | Hecke and elementary | safe, by section 4 |
| `beyond-by-relation`, `sm-axioms-account` | "two eigenvalues" exclude the elliptic strand | the conclusion holds, the reason should be "elementary" (section 3, A) |
| Lean, #22551: `UniverseDatum.exists_fundamentalStrand`, `exists_standardModel` (the swarm manager's working name was `thm:sm-strands-fundamental`) | the standard comodule of `O_q(SL_k)` with its antisymmetric form | safe. They say that quantum `SL_k` satisfies the axioms, not that the axioms give `SL_k`. The "if and only if" in `strand_hiddenFree_iff` and `strandForm_antisymmetric_iff` is about conditions on `q`, `r` for this fixed form |

## 5. Which proved theorems survive

| Theorem | Needs | A: Sklyanin, order 27 | B: orthogonal with charge | C: twisted `SL_k` | `SL_2` diagonal + swap |
|---|---|---|---|---|---|
| Duals (W0, #22500) | a crossing and a time on a Hopf algebra | yes | yes | yes | yes |
| Integral, complete reducibility | proved for `O_q(SL_k)` (#22509) | yes, finite group, char. 0 | known for generic `q`, not in the corpus | yes, same category | yes, char. 0 |
| Schur–Weyl: crossings give all endomorphisms (#22562) | the standard crossing | **fails**: `End(Y⊗Y)` has dimension 9, crossings give 2 | **fails as stated**: dimension 3, Birman–Murakami–Wenzl algebra instead of Hecke | yes for generic `q` (section 4) | **fails as stated**: dimension 3 instead of 2. On two strands the crossings still give all three |
| Koszul bicomplex of the crossing (#22458) | two eigenvalues only | yes, but for the determinant, not for `η` | **no**: three eigenvalues | yes | **no** |
| Chain of the volume form | N2 | yes | yes (check) | yes (check) | yes |
| Coform determined by `π` | two eigenvalues, `[j]` units | **no** | not covered by the proof; true in checks 3, 4 | yes | degree two: yes |
| Binding cost chart (#22557) | Hecke characters, colours as Young diagrams | **no** | **no**: needs characters of the three-eigenvalue algebra | same characters | **no** |

## 6. The other families

"Excluded" refers to the strand whose closing rules are listed, with `k`, `n` as in section 1.

| Family | Closing rules | Excluded by | Status |
|---|---|---|---|
| Orthogonal, `n ≥ 3` | symmetric pairing and volume form of degree `n` | the pairing clause of N0 only | **page**, item 1 of `prop:fundamental-strand-degree` |
| Orthogonal with a charge of order `n ≥ 3` | volume form of degree `n`; the pairing ends in a line | **not excluded** | check 3; excluded in S0 by "Hecke" |
| Symplectic, `n = 2m ≥ 4` | skew pairing | the pairing clause of N0. For generic `q` W2 also fails in every degree `k ≥ 3`, see below | **page**; **hand** |
| `G₂`, `n = 7` | symmetric pairing and a form of degree 3 | N0 twice: the pairing clause, and `n ≤ k` from N0 with N2. W2 does **not** exclude it: `c = −q⁻⁶`, `s = q¹²` | **page**; eigenvalues from memory (Kuperberg) |
| `G₂` with a charge, form of degree 3 | form of degree 3 | `n ≤ k` (N0 with N2) | **page** |
| `G₂` with a charge, form of degree 7 or more | | | **open**, not checked |
| `F₄` (26), `E₇` (56), `E₈` (248) | a pairing and a further form | the pairing clause of N0 | **page**; representation facts from memory |
| `E₆` (27) | cubic form, no pairing | `n ≤ k` (N0 with N2); at `q = 1` also W2, since the form is symmetric | **page**; facts from memory |

*Symplectic and W2.* For generic `q` and `m ≥ 2` the crossing has the eigenvalues `q`, `−q⁻¹`, `−q^{−1−2m}` (from memory). A form with the
last value factors through the pairing at each pair of neighbours. In degree three this gives `ε ⊗ f = f' ⊗ ε`, which is zero for `n > 1`. With
`−q⁻¹` the exterior powers are the primitive ones: they vanish above degree `m`, and the one in degree `m` is not
a line. With `q` there is no last power. So `π` cannot have degree `k ≥ 3`.

**What a general definition would be** (text proposal, not applied). A *strand with closing rules* is an object `Y` with a dual and only scalar
endomorphisms, a crossing with finitely many eigenvalues, and a finite list of closing forms `Y^{⊗k_i} → L_i` into lines, such that

- every closing form is an eigenvector of each crossing, with a normalisation as in W2;
- the morphisms between tensor powers are generated by the crossings and the closing forms;
- N0 and N2 are asked of the *commutative-type* ring of `Y`, the tensor algebra modulo the antisymmetric eigenspaces of the crossing,
  and not of the ring of a pairing.

The last point matters. The ring of a pairing on `n ≥ 3` letters grows exponentially, while quantum Euclidean and quantum symplectic space
have the size of a polynomial ring. For one volume form the two readings agree. With this change the types are: one volume form for `A`; a symmetric pairing with a volume form
for `B` and `D`; a skew pairing for `C`; a pairing with a cubic form for `G₂`. That the second condition returns exactly the
simple types is **open** here.

## 7. Ordinary groups against the universe

| Ordinary group | Universe | Status |
|---|---|---|
| Simple factor `SL_k` | Hecke elementary strand of degree `k` | Existence: Lean, every `k`. Uniqueness of the category: hand, section 4. Coordinates for `k ≥ 3`: several (C) |
| Simple factor `SL_2` | fundamental strand of degree 2, `q²` not a root of unity | form and crossing forced: page, Lean, section 2 |
| `SO_n`, `n ≥ 3` | not a fundamental strand; allowed once it carries a charge | excluded by the pairing clause of N0; with a charge not excluded |
| `Sp_{2m}`, `m ≥ 2`; `G₂`; `F₄`, `E₆`, `E₇`, `E₈` | not fundamental strands in the defining representation | excluded, section 6; `G₂` with a charge and degree ≥ 7 open |
| Finite groups, such as the Heisenberg group | allowed as fundamental strands | example A, and the dicyclic group; excluded by "elementary" |
| Torus | lines | page: a line is not a fundamental strand |
| Product of simple factors | independent strands | Lean (#22551, which contains the open request #22519) |
| Centre shared by the factors | quotient by common charges | with the assembly session; not treated here |
| Unipotent radical | no faithful integral | expected to be excluded by W1 in characteristic zero (a group with an integral is reductive, from memory); not proved here |
| Non-split pieces at a root of unity | not complete reducibility | allowed by the axioms (W1 does not ask `∫1` to be a unit); excluded for `q²` not a root of unity by #22509 |
| "Semisimple" | every strand Hecke and elementary, with lines | the analogue holds under S0, not under N0 to W3 |

## 8. Proposals (text only, for the swarm manager)

1. In `beyond-by-relation` and `sm-axioms-account`, give "elementary" as the reason why S0 excludes an elliptic `W`, and replace "is open" by example A.
2. In `def:quantum-observable-universe` and `prop:tannaka-krein-reconstruction`, restrict the sentences of section 4b to degree two with a condition on `q`, or to Hecke elementary strands.
3. In `fundamental-strand-degree-scope`, replace "Whether a strand with such a form has a crossing that satisfies W2 and W3 is not settled here" by a pointer to example A.
4. State the theorem of section 4 as a proposition after `def:hecke-strand`, once the three facts it uses have a proof or a citation.
5. If a fundamental strand is meant to be of type `SL_k`, "Hecke and elementary" has to be in its definition. Asking only that the crossings act on the
   coform as on the volume form is not enough: it excludes A (Lean, `sklyanin_antisymmetric`) but not B. This is a decision for the owner.

## 9. Literature and limits

An independent check of the version at `7a9bdba4e1` found the Lean files, example A and section 4 right, and asked for six text corrections, which are made here. It added evidence for B
on the strand (`N = 3` at two more parameters, `N = 4` and `5` with the charge, low degrees) and did not check the entries marked "from memory" or "cited", apart from the twelve points.

Read here: abstracts of q-alg/9412009 (Ewen, Ogievetsky), q-alg/9711005 and math/0210244 (Ohn), 1210.5337 (Bichon, Dubois-Violette), 1605.06428
(Chirvasitu, Walton, Wang), 1112.5809 (Smith). Full texts were not reachable. Facts marked "from memory" were not checked against a source. No novelty is claimed.

Corpus search before writing: the 2026-12-13 audit on Hecke rank and dimension, the 2026-12-20 audit on the order-21 group (a symmetric category, so W3 fails there), the 2026-12-23 audit on the crossing, and
`sm-axioms-account`. The first version missed `beyond-by-relation`.

Checks: [`checks.py`](2027-01-01-closing-forms-of-a-strand/checks.py), exact arithmetic modulo 1000003, one choice of parameters each, low degrees. They were written to
confirm the statements above and were not preregistered. Example A as a full model is argued by hand in section 3 and not built in Lean. For B and C no full model is built.
