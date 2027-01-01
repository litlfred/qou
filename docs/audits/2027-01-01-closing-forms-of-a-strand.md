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
2. **Degree three and more: the form is not forced.** Sklyanin's elliptic form, the quantum orthogonal group with a
   charge, and twisted forms are examples.
3. **What does force `SL_k`:** two eigenvalues of the crossing, a trivial top exterior power with nothing above it,
   and a `q²` that is not a root of unity. Then the strand has the representation category of quantum `SL_k`.
   The conditions S0 of `def:standard-model` (Hecke and elementary) imply these. Neither of the two can be dropped.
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
  (`RibbonHopf`, #22500). W1 holds in characteristic zero, where the group has an integral.
- Finite version: the dicyclic group of order 12 with `t` a sixth root of unity (**check** 1).

So the universe of a degree-two strand can have a symmetry smaller than `SL_2`, also a finite one.

## 3. Degree three and more: examples that satisfy the axioms

All of these have `1, 3, 3, 1` mixed partials and a ring of the size of the polynomial ring (**check** 2, 3, 5: degree 6).

**A. Sklyanin's form** `a(xyz+yzx+zxy) + b(xzy+zyx+yxz) + c(x³+y³+z³)`.
The symmetry is the Heisenberg group of order 27 in `SL_3`. The crossing is the exchange times a primitive cube root of unity `w`,
which is a crossing of the whole category because `w` comes from the centre. `π` is the determinant.

- **Lean** (`MathlibExt/ClosingForms/SklyaninStrand.lean`): `η` is invariant; the crossing multiplies `π` by `−w`; the
  normalisation of W2 with `s = w`; the square of the crossing is `w² ≠ 1`; only scalars commute with the group.
- N0 and N2 for parameters outside twelve points: **cited**, `artin-tate-vandenbergh1990`. The pairing clause of N0 is
  empty, because the centre acts on `Y ⊗ Y` by `w²`.
- W0 and W1 hold for a finite group in characteristic zero.
- The crossing has two eigenvalues, `±w`, but it has finite order. So "Hecke" alone does not exclude this example.

Two gaps in the axioms allow it. For `k ≥ 3` nothing relates `η` to `π`. And W3 accepts a crossing whose square is a number
different from one.

*Prior statement.* `sm-axioms-account` already says that the conditions of Volume 0 do not exclude an elliptic strand and that S0
does. `fundamental-strand-degree-scope` says that the question of a crossing "is not settled here". The example settles
it. I found no construction in the corpus.

**B. Quantum orthogonal groups.** Take the vector strand of `SO_q(N)`, with `q²` not a root of unity. Its crossing has the eigenvalues
`q, −q⁻¹, q^{1−N}`. With `c = −q⁻¹` it has an antisymmetric form of degree `N`, which is unique, and `(−c)^{N−1}s = 1` holds with
`s = q^{N−1}` (**check** 3 for `N = 3`, **check** 4 for `N = 4`; eigenvalue of one turn from memory). Its ring is the quantum Euclidean space.

- *Without a charge* it has a pairing with itself. The pairing clause of N0 then gives `N ≤ 2`, so it is excluded for `N ≥ 3`. This
  clause is the only axiom that excludes it: the ring of its volume form satisfies N0 and N2 (**check** 4, degree 5).
- *With a charge of order `N ≥ 3`* (multiply the crossing and the time by an `N`-th root of unity `ζ`) `Y ⊗ Y` has charge two, so it has no pairing
  with the vacuum. Then all five axioms hold at the level of these checks. The crossing has three eigenvalues and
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
Let `O` be the Hopf algebra that the crossing defines on the fibre, with the determinant set to one. Its comodules
have the same pieces, and there `S_λ` is simple, because the crossings span the commutant of `O`.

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
| Product of simple factors | independent strands | Lean (#22519, #22551) |
| Centre shared by the factors | quotient by common charges | with the assembly session; not treated here |
| Unipotent radical | no faithful integral | expected to be excluded by W1 in characteristic zero (a group with an integral is reductive, from memory); not proved here |
| Non-split pieces at a root of unity | not complete reducibility | allowed by the axioms (W1 does not ask `∫1` to be a unit); excluded for `q²` not a root of unity by #22509 |
| "Semisimple" | every strand Hecke and elementary, with lines | the analogue holds under S0, not under N0 to W3 |

## 8. Proposals (text only, for the swarm manager)

1. In `fundamental-strand-degree-scope`, replace "Whether a strand with such a form has a crossing that satisfies W2 and W3 is not settled here" by a pointer to example A.
2. State the theorem of section 4 as a proposition after `def:hecke-strand`, once the three facts it uses have a proof or a citation.
3. If a fundamental strand is meant to be of type `SL_k`, "Hecke and elementary" has to be in its definition. Asking only that the crossings act on the
   coform as on the volume form is not enough: it excludes A (Lean, `sklyanin_antisymmetric`) but not B. This is a decision for the owner.

## 9. Literature and limits

Read here: abstracts of q-alg/9412009 (Ewen, Ogievetsky), q-alg/9711005 and math/0210244 (Ohn), 1210.5337 (Bichon, Dubois-Violette), 1605.06428
(Chirvasitu, Walton, Wang). Full texts were not reachable. Facts marked "from memory" were not checked against a source. No novelty is claimed.

Corpus search before writing: the 2026-12-13 audit on Hecke rank and dimension, the 2026-12-20 audit on the order-21 group (a symmetric category, so W3 fails there), the 2026-12-23 audit on the crossing, and
`sm-axioms-account`.

Checks: [`checks.py`](2027-01-01-closing-forms-of-a-strand/checks.py), exact arithmetic modulo 1000003, one choice of parameters each, low degrees. They were written to
confirm the statements above and were not preregistered. The examples as full models `(C, A, τ)`, with causal chirality descent, are not built.
