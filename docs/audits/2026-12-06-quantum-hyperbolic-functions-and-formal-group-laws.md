# Quantum tanh, sinh, cosh and formal group laws: inventory, coordinate tracking, higher-dimensional candidates

Date 2026-12-06. Scope: audit and preregistered tests only. No compute wired, no scorecard row changed, no claim of derivation. No measured value enters any statement below; identities are exact and checked by [`computations/probes/fgl/fgl_coordinate_audit_probe.py`](../../computations/probes/fgl/fgl_coordinate_audit_probe.py) (sympy, exact, 12/12 pass).

Owner question (2026-12-06): where else can the quantum tanh, sinh and cosh be used; are the coordinate changes and formal group laws tracked; is a U(1) where they come from; do not assume every group law is one-dimensional.

## 0. Literature first (partly verified; see section 7 and the ingest ledger)

Library check: `library/` holds Leitner's thesis on non-commutative formal groups (`leitner2005`) and the corpus has the group-scheme inventory plan (`docs/audits/2026-12-05-group-scheme-infrastructure-inventory-and-plan.md`, which lists Demazure–Gabriel, Waterhouse, Hazewinkel as still to fetch). Lazard, Quillen, Honda and Fröhlich are **not** in `library/`. The following is from memory and must be checked against the source before it enters any block.

* Lazard: the universal one-dimensional commutative formal group law lives over the Lazard ring `L = Z[x_1, x_2, ...]`. Quillen: `L` is the coefficient ring of complex cobordism `MU_*`, and the universal FGL is the one of `MU`.
* Over a `Q`-algebra every one-dimensional FGL is isomorphic to the additive law `x + y` through its logarithm. So over the reals the three laws below are all isomorphic, and a coordinate choice is a statement about integrality, not about the real-number content. The distinction only has teeth over `Z`, `Z[1/2]` or at a prime.
* The multiplicative law `x + y - xy` is the K-theory (Todd) law. The law `(x + y)/(1 + xy)` has logarithm `artanh` and is, as far as I recall, the one of the Hirzebruch signature genus (characteristic series `x / tanh x`); the `A-hat` genus has characteristic series `(x/2)/sinh(x/2)`. Recalled, to verify.
* Over `Z[1/2]` the hyperbolic law is isomorphic to `G_m-hat`; over `Z` it is not claimed here.
* Higher dimension: a formal group of dimension `n` over a ring is an `n`-tuple of power series in `2n` variables. Honda theory classifies the one-dimensional case at a prime by height. Non-commutative formal groups (Leitner 2005, already in the corpus) are the distribution algebras `Dist(G)` of non-commutative group schemes; `U_q(sl_2)` at generic `q` is the main case.
* Quantum-group coordinate changes: the Drinfeld twist changes the coproduct, not the algebra; a Drinfeld twist is the quantum analogue of a coordinate change on the group. This is the correct place to look for non-obvious coordinate changes, and the corpus has no block on it.

## 1. Inventory: what each appearance is

All identities below hold over a generic field and are probe items P1 to P7.

| Quantity | Value | What it is | Where the corpus uses it |
|---|---|---|---|
| `lambda = ln q` | | the logarithm (rapidity) of `G_m-hat` | `meridian-holonomy-boost`, `q-logarithm-properties` |
| `hbar_q = 1 - 1/q` | | the coordinate of `G_m-hat`, law `s + t - st` (P3) | `aether-parameter-formal-group`, Lean `Core.MultiplicativeFormalGroupDomain`, `InvarianceCoefficients` |
| `o = tanh lambda = (q^2-1)/(q^2+1)` | | the coordinate of the **hyperbolic** FGL, law `(o+o')/(1+o o')` (P1). It is the Cayley transform of `Q = q^2`: `(1+o)/(1-o) = q^2` (P2) | `crossing-energy-decomposition` (EM over strong), `hydrogen-knot-structure`, `coulomb-strong-ratio-q-rational`; neutron weak-vertex factor `(1+o)^-2`, PR 12419 |
| `h = q - 1/q = 2 sinh lambda` | | bar-odd; one component of the hyperbola `[2]^2 - h^2 = 4` | `meridian-holonomy-boost` (barOdd), `interaction-sector-taxonomy` |
| `[2] = q + 1/q = 2 cosh lambda`, `[n]_q = sinh(n lambda)/sinh(lambda)` | | bar-even; **no single-valued addition law** (P5) | the whole mass and tower sector |
| `z_D = q^3/(q^2+1)` | `= q (1+o)/2` (P2) | a group-like `q` times a Möbius weight `(1+o)/2`. **Not** an FGL coordinate: the first factor is group-like for `G_m-hat`, the second is a one-sided Cayley weight | Markov parameter, convention D |

Findings from the inventory.

1. **There is one one-dimensional group underneath: the split torus `G_m`.** `q`, `hbar_q`, `o` and the pair `(cosh, sinh)` are four coordinates on it (or on its formal completion at `q = 1`). The pair `([2], h)` is the point of the hyperbola `x^2 - y^2 = 4`, which is `SO(1,1) ≅ G_m`. The boost reading in `meridian-holonomy-boost` and the formal-group reading in `aether-parameter-formal-group` are the same group in two coordinates. The corpus states both but never states that they are one group, and never names `o` as the hyperbolic coordinate. This is a documentation gap, not an error.
2. **The U(1) is the compact form of the same torus.** `|q| = 1` is the compact form (a rotation); real `q_0 > 1` is the split form (a boost). The corpus says this once, in `meridian-holonomy-boost` ("only at a root of unity is it a compact spin"). At the real aether point nothing in the corpus is a compact `U(1)`. A hidden `U(1)` can only be a different circle, not this one.
3. **`o` is bar-odd, `[n]_q` is bar-even, `h` is bar-odd** (P6a: `o(1/q) = -o(q)`). Group-like coordinates are bar-odd after taking a logarithm (`lambda -> -lambda`). Bar-even quantities are functions of `cosh`, i.e. functions on the quotient `G_m / (q ~ 1/q)`, which is not a group; its "addition" is the two-valued Chebyshev product `[2](qq') + [2](q/q') = [2][2']` (P5). So the bar-even sector is a **hypergroup** (Chebyshev/Dickson), and a bar-even quantity can never be an FGL coordinate. This is a precise form of the owner's remark that not every law is a group law.
4. **`z_D` mixes the two.** `z_D(q) = q (1+o)/2`. Rules built from `z_D` therefore need two coordinates at once; tracking only one of `q`, `o` loses information. That is the reason the weak-vertex factor `(1+o)^-2` and `z_D` look unrelated in `q`-form and are one thing in `o`-form.

## 2. Does the corpus track the coordinate changes consistently?

Partially. Gaps found.

* **G1.** `o` has no definition block and no notation-register row. It appears as `tanh(ln q)` in at least 12 observation blocks and as the rational `(q^2-1)/(q^2+1)` in `coulomb-strong-ratio-q-rational`; no block says it is the Cayley coordinate of `Q = q^2` on `G_m`, so the identity `(1+o)/(1-o) = q^2` is not available as a citation.
* **G2.** The addition law of `o` (velocity addition) is not stated anywhere I could find. The Lean side has the boost identities for `barEven`/`barOdd` but not the `o`-form. It is a one-line `field_simp`.
* **G3.** The `Q = q^2` versus `q` convention is silent: the rapidity of `o` is `lambda` while `o` is a rational function of `Q`; `hbar_q` uses `q`. A rule written in `(1+o)` tracks `Q`, a rule in `hbar_q` tracks `q`, and a factor of 2 in an exponent is exactly the kind of loose end that the n–p unit ×2 blocker lives in. This is a suspicion, not a finding: no result is claimed.
* **G4.** `InvarianceCoefficients.lean` (owner 2026-12-05) already treats `Gamma_q` as the replacement for `n!` and notes "not all one-dimensional" but proves only the division-free coefficient algebra; no block records which FGL each quantum special function belongs to.
* **G5.** FGL invariance is not tracked. A quantity is an FGL invariant if it does not change under a coordinate change `o -> f(o)` over the base ring (for example the logarithm's leading coefficient, or the height at a prime). Nothing in the scorecard is checked for this. Traces over the braid group are invariant under conjugation (PR 12483); that is gauge invariance in the group, not FGL-coordinate invariance, and the two should not be conflated.

## 3. Higher-dimensional laws: where they could enter, and what the corpus assumes

The corpus assumes one `G_m` per strand type. Candidates for dimension above one, in decreasing order of how much the corpus already contains.

1. **Two independent Hecke parameters (colour `q = t^3`, weak `t'`).** The torus `G_m^2` has the componentwise law; `o` is then a pair. The open item N30 (if the weak parameter is also `t^3` the two mixed pair channels coincide) is the statement that the two coordinates collapse onto the diagonal. Test T5.
2. **Rank 2, `SL_3` / `A_2`.** The torus is `G_m^2` but the pairing is the Cartan matrix, which is not diagonal. The "rapidity" of the two simple roots add through `[[2,-1],[-1,2]]`, so a componentwise hyperbolic law is **not** the right analogue: the analogue of `tanh` is a Weyl-denominator ratio, not a product of two `tanh`s. The W12 star with three arms and the `SL_3` R-matrix both live here. Corpus status: the `SL_3` R-matrix is not wired to any `o`-type coordinate. Test T6.
3. **Non-commutative: `U_q(sl_2)` itself.** Leitner's `Dist(G)` for a non-commutative `G` is the corpus's own higher-dimensional object. `[n]_q` in `InvarianceCoefficients` is the commutative shadow. The twist/coordinate-change question is then the Drinfeld twist, which changes the coproduct and hence the tensor structure, not the numbers `[n]_q`. Test T7.
4. **An elliptic curve.** The colour cubic is recorded as isogenous to the curve 50a1 (nine-gap external review memory). The formal group of an elliptic curve is one-dimensional but is not `G_m-hat`; its height at `p` (1 ordinary, 2 supersingular) separates them. This is a possible source of a quasi-periodic, non-`tanh` rule. Corpus status: no block links the cubic's formal group to any weak-sector quantity. Test T8.
5. **A hidden `U(1)` on the Bring surface** (PR 12401): the `(3,3)` curve on `P1 x P1` with `A5` in `SO(4)`. The compact `SO(2) ⊂ SO(4)` is a different circle from the boost torus. A U(1) found there would be a second torus, hence dimension two, not a better coordinate on the first.

## 4. Preregistered cheap tests (each with a stop rule)

Rule applied to all: pass means the claim as written holds exactly; fail is reported as a scope-(a) negative; no fit, no tolerance, exact arithmetic, no empirical input. Coordination: T1 to T3 are the "all-vertices rule `Q -> Q (avg/W_R)^k`" companions and are to be run by or with the neutron thread (PR 12419, branch `claude/project-thread-ef6fbn`); I do not change that PR.

| ID | Where | Prediction (stated before running) | Pass / fail |
|---|---|---|---|
| T1 | each vertex factor of the all-vertices rule, written in `o` | the factor is `(1+o)^a (1-o)^b` times a power of `q`, with integer `a, b` (i.e. a character of `G_m` after the Cayley change), for every vertex | any vertex needing a non-monomial in `(1+o)`, `(1-o)`, `q` fails: the rule is then not a character and the "all vertices" form is not natural |
| T2 | bar-parity screening of each factor | the product over a closed chain is bar-even (`o -> -o` pairs `(1+o)` with `(1-o)`) | an odd leftover means a single-handed weight survives a closed chain: report which vertex |
| T3 | two-vertex chain in the neutron (decay then recoil) | combined weight equals the `o`-sum law applied to the two vertex coordinates, not their product | product-only means the vertices are independent characters, not a group composition; it is a pure exact identity, no data |
| T4 | brane-tower `mtower` coefficients (`[n]_q`) | products of towers obey the Chebyshev linearisation `[m][n] = sum_k [m+n-1-2k]` exactly | any miss falsifies "bar-even sector is the Chebyshev hypergroup" in this code path |
| T5 | two-parameter Hecke `(t, t')`: Markov numerator and the `Q_beta` shared trace | depends on both coordinates only through one combination iff the two mixed pair channels coincide (N30) | dependence on both is evidence for a genuine two-dimensional torus |
| T6 | `A_2` with Cartan matrix | the exact analogue of `o` is a ratio of Weyl denominators and its addition law is not componentwise; exact symbolic check on `sl_3` | componentwise success would mean the Cartan coupling is invisible, which is wrong at generic `q` and would be a bug in the test |
| T7 | Drinfeld twist of `U_q(sl_2)` | a twist changes the coproduct but leaves every `[n]_q` and every trace unchanged | any trace that moves under a twist is not twist-invariant and cannot be called gauge invariant |
| T8 | colour cubic 50a1: count points mod small `p`, classify ordinary or supersingular | read off the height, which fixes whether its formal group can be isomorphic to `G_m-hat` over `Z_p` | supersingular at the primes the corpus uses is a negative for "the colour cubic is a `G_m` in disguise" |

Cost: T1 to T3 and T6, T7 are `sympy` identities on already-stored words; T4 is a stored-coefficient check; T5 reuses the existing H3 trace probes; T8 is a point count. None needs a compiled class: nothing here is wired as a Conditional row, and none is claimed Derived.

## 5. Negatives and what is not claimed

* No new place where `tanh`, `sinh`, `cosh` give a prediction is claimed; section 4 lists where they could be tested.
* The `U(1)` guess has no support at the real aether point. The boost torus is one-dimensional; a compact circle is the root-of-unity specialisation, not a hidden extra.
* The claim "this is the Hirzebruch signature genus FGL" and the Lazard/Quillen statements are recalled; they are not in `library/` and are not to be used in a block until fetched (ties to the open `qou-` group-scheme inventory item).
* The suspicion in G3 (a factor of 2 from `Q = q^2`) is flagged only; I did not test it.
* Higher-dimensional laws appear as candidates with a test each; none is shown to occur.

## 6. Suggested follow-ups (owner choice, none started)

1. Add a notation-register row and a short definition block for `o` as the hyperbolic (Cayley) coordinate of `G_m`, and a remark stating that `hbar_q`, `o`, rapidity and `(cosh, sinh)` are four coordinates of one torus. Mechanical, no new claim. Needs owner consent (content change).
2. Fetch Lazard, Quillen, Honda, Hirzebruch (signature genus) and ingest, then upgrade section 0 from recalled to cited.
3. Run T1 to T3 with the neutron thread when the all-vertices rule is drafted.

## 7. Follow-up runs (2026-12-06, same PR)

Ledger: [`2026-12-06-fgl-literature-ingest-ledger.md`](2026-12-06-fgl-literature-ingest-ledger.md). Invariants: [`2026-12-06-hyperbolic-braid-invariants-for-gaps.md`](2026-12-06-hyperbolic-braid-invariants-for-gaps.md). Higher-dimensional: `computations/probes/fgl_higherdim/findings.md`. T1 to T3: `computations/probes/fgl/T123_*`.

**Literature, verified in fetched text.** Lazard 1955 Theorem II (universal law over a polynomial ring); Quillen 1969 Theorem 2 (cobordism law is universal); signature genus characteristic series `x/tanh x` with logarithm `arctanh` and `A-hat` with `(x/2)/sinh(x/2)`, logarithm `2 arcsinh(u/2)` (Panov, math/9909081). Correction to section 0: the `A-hat` law is the **arcsinh** law, not a tanh law. The explicit law `(u+v)/(1+uv)` is on Wikipedia as the tanh addition formula; no paper source printed it for the signature genus, it follows from `arctanh` plus the tanh addition identity. Still unverified: Q-algebra isomorphism to the additive law (no quotation), the Dickson/Lattes link, and "a Drinfeld twist is a coordinate change" (this audit's heuristic, no source says it).

**T1 to T3 pass, with decoys.** Every framework factor `(1 +- o)^a` is a monomial `c q^m [2]^n` (`1+o = 2q/[2]`, `1-o = 2/(q[2])`); the four decoys (`1/(1+2o)`, `1+o^2`, `1+h`, `(1+o)/(2+o)`) are not. No single-handed factor is bar-even; the left-right product is. The product reading `(1+o)^2` and composed rapidity `1+o(q^2)` differ by exactly `2q^4(q^2-1)^2 / ((q^2+1)^2 (q^4+1))` (the preregistered closed form in the draft prereg was a rough sketch; the exact run supersedes it). So `(1+o)^-2` is `q^-2 [2]^2/4`: the `q^-2` part is forced by the Hecke relation, the even weight `[2]^2/4` is a normalisation convention.

**T5 to T8, all as preregistered.**
- T5: the N30 statement "depends on both parameters only through one combination iff the two mixed channels coincide" is **false as written** (scope-(a) negative): at `a = b` the first transverse derivative vanishes but the second does not for 3 of 5 words. In one algebra `(sigma - t1)(sigma - t2) = 0`, at the Jones-type tie `z = t1^2/(t1 - t2)` the Markov numerator depends only on `r = t1/t2`, and at `(t1, t2) = (q, -1/q)` that `z` is exactly `z_D`. Not tested: whether the corpus weak parameter equals `t^3`.
- T6: the rank-2 analogue of `o` (Weyl denominator over fundamental character) is **not** componentwise (Jacobian rank 3 against the componentwise decoy's rank 2), and its addition law is a correspondence, not a rational map. Caveat: partly from the antisymmetric choice of denominator; a Weyl-invariant analogue is untested.
- T7: a Drinfeld twist changes the coproduct and leaves `[n]_q` unchanged. Traces of braid words are unchanged for the Cartan and E-only twists with the plain pivotal element; for the E-and-F twist they are unchanged only with the twisted pivotal element. So the section-4 statement holds **only with the twisted pivotal element**.
- T8: the cubic 50a1 is supersingular at p = 29 and 59 (formal group of height 2, not `G_m-hat`) and ordinary elsewhere up to 60 but with `a_p != p+1`, so no good prime up to 60 gives `G_m-hat` over `Z_p`. Negative for "the colour cubic is a G_m in disguise". The additive prime 5 and the multiplicative prime 2 are not covered; isogeny to 50a1 is taken from the corpus.

**Invariants algebra.** Bar is the formal inverse in every coordinate; `o` and `h` are odd, `[n]`, `o^2`, `h^2` even; `hbar` and `z_D` have no definite parity (`z_D = h/2 + even`). Bar covariance of the Markov parameter holds iff `z(q) - z(1/q) = h`: covariant `z = q, z_D, h/2`; not covariant `z = 1` (the retired base), `z_C`. Bar covariance does **not** choose `z_D` over `z = q`. Gap verdicts: n-p unit x2 silent; y3 constrains (`y_(1^3)` vanishes exactly at `z in {q, z_D}`); edge-share exponent constrains weakly; d versus c(A) silent; Pauli cap constrains (the number 3 is not derived). Nothing is closed.
