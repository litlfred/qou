# Categorical, module-free replacements for Verma modules

Scope (a). No empirical input. No Lean written here; this is a literature-and-corpus
judgement, and every row says whether it is proved in the corpus, Conditional, or a citation.
Prompted by PR #13863 (twist = exp(Casimir)), whose `T3Sl2Casimir` uses a Verma module, a
rank-`r` bilinear form and a tensor product, which the pre-transcription ratchet classes `T3`
(`scripts/pre-transcription-audit.py`) in a zone that wants `T0`–`T2`.

## 0. Preregistration (written before the tests below)

Question: can the statement "`C` acts on a highest-weight object of weight `a` by `a(a+2)/2`,
hence `θ_a = u^{a(a+2)}`" be restated with **no `Module`/`LinearMap`/`TensorProduct`**, so that the
`T3` crossing disappears?

A replacement **passes** only if all of these hold:

1. It is a statement about a category, an object of `[CommRing R]`-algebra type, or a ring
   (`T0`–`T2` in the ratchet's sense), not about a vector space with a basis.
2. It recovers the value `a(a+2)` (or its Young-diagram form `Cas_gl(λ) = 2c(λ) + N n`) for `a ∈ ℕ`.
3. It is not the same module statement rewritten with `Module.End` of the same module
   (the *classifier-dodge* test: the proof content must move, not just the type names).
4. It states what claim changes (domain of `a`, what is given vs derived).

The user's four extra readings are tested as separate rows: endomorphism rings (R-E), invariance
under morphisms (R-I), and Schur–Weyl / Wedderburn / Young diagrams (R-S, R-W, R-Y). Morphisms
taken for R-I: the Weyl group action on weights (Harish-Chandra), the double braiding (monodromy),
the twist, and the adjoint action. Not tested: anything that needs an empirical value of `q`.

## 1. Literature first

Held as bibliography entries in `folio/references/` (`kassel1995`, `egno2015`, `chari1994guide`,
`drinfeld1990`, `reshetikhin-turaev1990`, `turaev1994`, `kirillov-ostrik2002`, `muger2003`).
Ingested text in `library/`: `drinfeld1991-quasitriangular`, `reshetikhin-turaev`, `turaev1988`,
`turaev2010`, `ostrik2005-slq2-nonsemisimple`, `arxiv-0804.0917v1` (Verma modules over Kac–Moody
algebras), `arxiv-math-9807106v2`, `arxiv-1309.0865v1` (Kazhdan–Lusztig basis). The `arxiv.org`
host is blocked in this container, so no new paper was fetched; the standard references below are
cited from memory and are **not** re-read here:

- Humphreys, *Representations of semisimple Lie algebras in the BGG category O* (2008): `M(λ)`
  is the representing object of `V ↦ Hom_b(ℂ_λ, V)`; Harish-Chandra: `Z(U(g)) → S(h)^W`,
  `χ_λ = χ_μ ⇔ μ ∈ W·λ`; Casimir value `(λ, λ+2ρ) = |λ+ρ|² − |ρ|²`.
- Bernstein–Gelfand–Gelfand 1976 (category `O`), Soergel 1990 (`End` of the projective cover
  as the coinvariant algebra; the functor `V` from `O_0` to `C`-modules over `S(h)/(S(h)^W_+)`).
  This is the genuine "endomorphism ring" replacement and it is **ring-level**.
- Jimbo 1986, Drinfeld 1986 (quantum Schur–Weyl): `End_{U_q(gl_N)}(V^{⊗n})` is the image of
  `H_n(q)`; `V^{⊗n} = ⊕_{ℓ(λ)≤N} L_λ ⊗ S^λ`. Wedderburn labelling of the simples of `H_n(q)`
  (generic `q`) by partitions of `n`: Hoefsmit 1974, Wenzl 1988, Dipper–James.
- Kassel 1995 Ch. VIII, XIV; EGNO §8.10 (twists), §8.18 (modular), §7.13 (Drinfeld centre);
  Müger 2003; Kirillov–Ostrik 2002: the twist is a natural automorphism of the identity,
  `θ_{X⊗Y} = M_{X,Y}(θ_X ⊗ θ_Y)`; fusion graph of `V_1 ⊗ −` is Dynkin.
- Rouquier, Brundan–Kleshchev: categorical `sl_2` actions and `O`; **not** a replacement for
  the sl₂ twist value, only for categorification.

## 2. What the corpus and Lean already hold

| Topic | Where | Status |
|---|---|---|
| Artin–Wedderburn both directions, as an `iff` | `HeckeTemperleyLieb/WedderburnArtinCharacterisation.lean` (`isSemisimpleRing_iff_pi_matrix_divisionRing`) | proved; Mathlib had it as `proof_wanted` |
| Hecke algebra `H_n(q)` by generators/relations | `HeckeTemperleyLieb/SchurWeyl/HeckeAlgebra.lean` (`RingQuot`, generic `CommRing K`) | defined; ring-level |
| Quantum Schur–Weyl / Wedderburn form of the Markov trace | `HeckeTemperleyLieb/QSchurWeyl.lean` (`HeckeWedderburnData`) | content-bearing structure, **Conditional**: file states Mathlib has no Schur–Weyl |
| Wedderburn blocks `H_3, H_4` semisimple | `HeckeH3Semisimple`, `HeckeH4Semisimple`, `HeckeGenericSemisimple`, `HeckeWedderburn3` | proved (small `n`) |
| Young diagram combinatorics | `YoungDiagram*`, `YoungTableaux`, `YoungLattice*`, `MathasYoungEigen` | proved pieces |
| `Casimir(λ) = 2 c(λ) + N n` (content sum) | `QOU/Core/SchurWeylCasimirContent.lean` (`casimir_eq_two_content_add`) | proved, integers only |
| Hecke full twist = framing relation `Δ² = q^{2C}` | `QOU/Core/FramingGrading.lean` (`contentSum_four`, `twist_eq_framing`) | proved, exponent bookkeeping |
| Fusion `p₁ ⊗ pₙ ≅ pₙ₊₁ ⊕ pₙ₋₁` in the Karoubi envelope of Temperley–Lieb | `HeckeTemperleyLieb/KaroubiTLFusion.lean`, `KaroubiTLJW.lean` | proved, module-free |
| Twist as a natural automorphism of id; Schur scalar; balancing; `Aut^⊗` gradings torsor | `QOU/PreTranscription/T0*`, `T2TwistScalars`, `T0CentreWeights` (PR #13863 audit §1, rows 5–7, §2) | proved, `T0`/`T2` |
| Verma module Casimir scalar | `T3Sl2Casimir.verma_casimir` (PR #13863 branch) | proved, `T3` |

Mathlib: this container holds no Mathlib source tree (only a stub `Mathlib/` directory and
oleans), so file-level claims about Mathlib were **not** re-checked here. What the corpus files
themselves record: Mathlib has no Schur–Weyl duality, no Hecke algebra, no Verma modules or
category `O`, and states Artin–Wedderburn's converse only as `proof_wanted`. As I recall
(unverified here) Mathlib does have `LieAlgebra` with Killing form and Cartan subalgebras,
`UniversalEnvelopingAlgebra`, `YoungDiagram`, braided/rigid monoidal categories and the Drinfeld
centre (`CategoryTheory.Monoidal.Center`), and Schur's lemma
(`endomorphism_simple_eq_smul_id`). It has no ribbon structure or twist.

## 3. The replacements, tested against the preregistration

Notation as in PR #13863: `a = 2j`, `θ_a = u^{a(a+2)}`, `K(a) = a(a+2)`.

| # | Replacement | Pass 1 (module-free) | Pass 2 (value) | Pass 3 (not a dodge) | What claim changes |
|---|---|---|---|---|---|
| R-U | **Universal property.** `M(λ)` represents `V ↦ Hom_b(ℂ_λ, V)` (highest-weight vectors); Hom-representable functor on the category of `g`-objects | no: needs `U(g)`, `b`, modules | yes | real, but it is the module definition in Yoneda form | none; stays `T3` |
| R-E | **Endomorphism ring.** `End_O(P)` of a projective generator is the coinvariant algebra `S(h)/(S(h)^W_+)` (Soergel); centre of `U(g)` as `End(id)` of `g`-mod; `Z(U)=End(𝟭)` | yes, ring-level (`[Ring E] [Algebra R E]`) | yes, via Harish-Chandra: `C ↦ |λ+ρ|²−|ρ|²` | **real for Soergel / Harish-Chandra** (the commutative ring carries the content: `W`-invariants); **dodge** if it is `End` of the same `U(g)`-module | domain: only weights that occur as characters of `Z`; Weyl orbit, not the weight |
| R-I | **Fixed under morphisms.** (i) `Z(C)=End(𝟭)` = elements fixed by all natural morphisms; weights are ring characters of `Z`, seen up to `W` (PR #13863 §2.2); (ii) twist as element of `End(𝟭)` fixed by braiding: `θ_{X⊗Y}=M(θ_X⊗θ_Y)`; (iii) invariants under the adjoint action = centre | yes (`T0`/`T2` proved in PR #13863) | does **not** compute `a(a+2)`: it only says `θ` is a scalar on simples and gives the product rule | real, but incomplete: the value needs input | claim becomes "θ is a scalar fixed by monodromy"; the value `u^{a(a+2)}` is extra data (twist is a torsor under gradings) |
| R-F | **Fusion/recursion.** Karoubi/TL fusion `V_1 ⊗ V_a = V_{a+1} ⊕ V_{a-1}` plus the eigenvalues `q, −q⁻¹` of the braid generator on `V_1⊗V_1`; the balancing relation then fixes `θ_{a+1}` from `θ_a, θ_{a−1}` | yes (`T0`–`T2`; fusion rule proved in `KaroubiTLFusion`) | yes for `a ∈ ℕ`, up to one sign choice per step; closed form `u^{a(a+2)}` by induction | real | domain restricts to `a ∈ ℕ` (no generic-weight Verma); sign/root choices become a visible hypothesis |
| R-S | **Schur–Weyl.** `End_{U_q}(V^{⊗n}) = image of H_n(q)`; the twist on the `λ`-isotypic part is the Hecke full twist `q^{2c(λ)}` (Jucys–Murphy sum), `Casimir(λ) = 2c(λ) + Nn` | **yes**: only the ring `H_n(q)` and partitions (`T2`-compatible: `[Ring E] [Algebra R E]`) | yes: `K(a) = 2·Cas_gl − a² = 4c((a)) + 4a − a²` for the one-row diagram `(a)` in `gl_2` (`N = 2`, `n = a`, `c((a)) = a(a−1)/2`), using `casimir_eq_two_content_add` and `casimir_su_four`'s pattern `N·Cas_su = N·Cas_gl − n²` (hand-checked: equals `a(a+2)`) | real: the Casimir becomes a combinatorial sum of contents, proved in the corpus without a module | **the statement is about the Schur–Weyl dual `H_n(q)` and tensor powers `V^{⊗n}`**, not about arbitrary weights: `a ∈ ℕ`, fixed `n = a`, partitions with `≤ 2` rows; the identification of the `U_q` twist with `q^{Cas}` stays Conditional (same as row 8 of PR #13863) |
| R-W | **Wedderburn.** `H_n(q) ≅ ⊕_λ M_{d_λ}(K)` for generic `q`; simples labelled by partitions; `Z(H_n) = K^{#partitions}` | yes (ring-level) | gives the **labels** and block sizes, not the Casimir value by itself | real, `n ≤ 4` proved, general `n` Conditional (`HeckeWedderburnData`) | gives *which* objects, not *which scalar*; value comes from R-S |
| R-Y | **Young diagrams in a semisimple ribbon category.** Simples of the Hecke-type category (rep category of `H_n`, or the Karoubi envelope of the Hecke/BMW tower) are indexed by diagrams; the Grothendieck ring is Pieri/Littlewood–Richardson; twist on `S^λ` is `q^{c(λ)}`-type | yes | yes (content) | real at the combinatorial level; the semisimple-category statement for generic `q` is a citation (Wenzl 1988, Brundan–Kleshchev) | needs generic `q` (not a root of unity); at roots of unity the category is not semisimple (Ostrik 2005 entry held) |
| R-H | **Harish-Chandra / `W`-invariance.** Central characters are `W`-orbits; `K` is a `W`-invariant polynomial `|λ+ρ|²−|ρ|²` | yes in the commutative-algebra form (`S(h)^W` over a `CommRing`) | yes (algebraic identity) | real if stated for `S(h)^W`; the proof that `Z(U)` maps onto it is `T3`+ | claim becomes "the Casimir scalar is `W`-invariant"; it gives invariance, not the value `a(a+2)` unless one also supplies `ρ` |

## 4. Verdicts

1. **Verma modules have no direct categorical replacement that keeps the value for free.**
   The Yoneda form R-U is exact but is the module definition again, so it does not move
   the ratchet class.
2. **The endomorphism-ring version is a real restatement only in the Soergel / Harish-Chandra
   form (R-E, R-H):** there the commutative ring (`S(h)^W`, coinvariants) carries the content.
   Writing `M(λ)` as `End` of a module, or a module as a module over its own endomorphism
   ring, changes the type names and not the proof, so it does **not** remove the crossing;
   that is the dodge flagged earlier. It also fails to compute `a(a+2)` without `ρ`.
3. **Fixed-under-morphisms (R-I)** gives the scalar *structure* (θ is central, scalar on simples,
   multiplicative on tensor products) but not the **value**. This is the same finding as PR
   #13863 §3: the twist is a torsor under gradings and nothing in the braiding selects the point.
4. **The route that does remove the `T3` crossing for the sl₂ theorem is R-F plus R-S:**
   use the Temperley–Lieb/Hecke ring `H_n(q)` (ring-level, `T2`), the fusion rule already proved
   module-free in `KaroubiTLFusion`, and the content-sum identity already proved in
   `SchurWeylCasimirContent`. The value `K(a) = 4c(λ) + 4a − a²` for `λ = (a)` is then a combinatorial
   statement. What it costs: (i) the domain is `a ∈ ℕ` (not every real weight, which only the
   Verma module gave); (ii) it is a statement about `V^{⊗a}` and the Hecke algebra, not about
   `U_q(sl₂)`; (iii) the equality "ribbon twist of `U_q`-modules = `q^{Cas}`" remains the one
   **Conditional** input, exactly as in PR #13863 row 8; nothing here proves it.
5. **Schur–Weyl, Wedderburn and Young diagrams do exist categorically**, as citations plus
   partial corpus Lean (§2): the Wedderburn decomposition and Young labelling in the ring form,
   the semisimple-category statement as a citation for generic `q`. General-`n` Wedderburn for
   `H_n(q)` is Conditional (`HeckeWedderburnData`), and quantum Schur–Weyl for `U_q(gl_N)` is not
   in Mathlib (as recorded by the corpus).

## 5. Negatives and limits

- No candidate proves the value from the braiding alone (negative, scope (a): one cannot avoid an
  extra input; the choice is a torsor under gradings).
- R-F's sign choices: each recursion step fixes `θ_{a+1}` only up to a square root; the
  eigenvalues `q, −q⁻¹` select it only once the sign convention is fixed. Not formalised here.
- Not tested: general `g` (needs a root datum), roots of unity (non-semisimple), and any `T3+`
  proof that `Z(U_q(g))` is `S(h)^W`-valued.
- The corpus "proved" entries in §2–§3 refer to named declarations I did not re-run. The four new
  files in §7 were written and checked in this PR.

## 6. Recommended next step (judgement, not a finding)

Add, for PR #13863's thread, one `T2` file that states the sl₂ twist value as: for `a ∈ ℕ` and the
one-row partition `(a)`, `K(a) = 4c((a)) + 4a − a² = a(a+2)` via `casimir_eq_two_content_add` and the `su_N` shift, with the
twist-on-`λ` identification as an explicit Conditional class (no instance). That removes the
Verma module, the rank-`r` bilinear form and the tensor product from the theorem, and states
honestly what is dropped (generic real weights).

## 7. Lean added in this PR (lean-direct clean, `-DautoImplicit=false -s 65536`)

All under `folio/quantum-observable-universe/lean/QOU/PreTranscription/`, none wired into `QOU.lean`.
Pre-transcription audit: 0 zone violations, 0 new, 0 grown.

| File | Stage | Proved | Axioms |
|---|---|---|---|
| `T2DiagonalizableGrading` | T2 | gradings `L →* Rˣ` as `R`-points (commutative group, functorial in `R`); `twist_torsor`: twists for fixed monodromy form a torsor under them; `mono_eq`; `mono_mulGrading`: gradings fix the monodromy | `propext` |
| `T2TwistForcedByGenerator` | T2 | `theta_isTwist`: `u^(a(a+2))` balances with monodromy `u^(2ab)`; `theta_forced`: any twist on `ℕ` with `θ 1 = u^3` equals it; `K_eq_content`: `a(a+2) = 2(2c + 2a) − a²` with `2c = a(a−1)` | `propext`, `Quot.sound` |
| `T0HighestWeightFiltration` | T0 | lowering depth, strict causal-prefix order, weight shift `−α i`, depth 0 = generator, `reachable`: every PBW exponent vector is `depth`-many lowering steps from the generator | `propext`, `Classical.choice`, `Quot.sound` |
| `T0BraidFixedByGrading` | T0 | in any Mathlib `BraidedCategory`: gradings commute; `braid_fixed`; `mono_fixed` | `propext`, `Quot.sound` |

What these do **not** prove: that the ribbon twist of `U_q`-modules is `u^(a(a+2))` (still the one
Conditional input), the Hecke ring / Karoubi fusion wiring (R-F, R-S), or any relation between the
filtration and the Casimir value. `theta_forced` makes the dependence explicit: the whole value is
fixed by the single input `θ 1 = u^3`.

## 8. Second Lean round (all lean-direct clean, no `sorry`)

| File | Proves | Does not prove |
|---|---|---|
| `T0HighestWeightCausalCover` | the PBW exponent lattice `Fin r → ℕ` is the prefix lattice of `T0PrefixCausalSite`; every vector is the join of its pure-direction pieces (`sup_single`), so the pure-direction sieve covers (`pureDirection_covers`); a lowering step is a strict prefix step raising depth by 1 | any scalar; that a Verma module's PBW filtration is this lattice is cited (Dixmier), not proved |
| `T2HeckeEigenvalues` | convention stated in the header: corpus Hecke relation `(σ−q)(σ+q⁻¹)=0`; `σ² = hσ+1`, `σ⁻¹ = σ−h` two-sided, skein `σ−σ⁻¹=h`; every algebra map to a commutative domain sends `σ` to `q` or `−q⁻¹` | the map to the ribbon `R`-matrix (`q^{1/2}`), which is a cited convention note |
| bridge `T0GradingBridge` (not committed here) | `T0CentreWeights.Grading` forgets to my `Grading`, so the braid and monodromy fixed-point lemmas apply to it | depends on PR 13863's `T0CentreWeights`; compiled against that branch, kept in `/mnt/project-files/verma-categorical/` for that thread to fold in |

PR 13863's `T0CentreWeights` already proves that gradings commute with the braiding, so `T0BraidFixedByGrading.braid_fixed` is redundant with it once that PR lands; the bridge shows the two agree.

## 9. Fusion labelling step

`T2FusionEigenvalueSplit` (lean-direct clean, no `sorry`): with twist exponent `K c = c(c+2)`, the monodromy exponent of a summand `V_c` of `V_1 ⊗ V_a` is `K c − K a − K 1`. It is `2a` for `c = a+1` and `−2a−4` for `c = a−1`, these differ for every natural `a`, and a natural label with exponent `2a` (resp. `−2a−4`) is forced to be `a+1` (resp. `a−1`). Not proved: that `V_1 ⊗ V_a` is semisimple with exactly these two summands. That is the Karoubi/Hecke wiring owned by the twist-Casimir thread.
