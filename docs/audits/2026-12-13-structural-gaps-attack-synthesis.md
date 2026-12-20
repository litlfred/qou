# Structural gaps: attack synthesis (2026-12-13)

**What this is.** A synthesis of six structural gaps that stay open after the
2026-12-13 round of threads, with the established results and negatives for
each, a survey of attack options (literature first), the links between gaps,
and a ranking. It records no new theorem and changes no number, block, Lean
file or witness. Every attack below is a proposal; sections and rows marked
**SPECULATION** are conjectural readings, not claims. No measured value enters
any formal statement here; where a comparison to measurement is mentioned it is
marked as a comparison.

Requested by the owner in thread "explore attack options for structural gaps…
write up full synthesis paper" (2026-12-13 21:20Z).

## 0. Summary table

| Gap | State | Best next attack (recommended) | Cost | Closes, narrows or restates |
|---|---|---|---|---|
| A. N46 fibre rank 2 | not derived; W1, Kesten and co-amenability each ⇔ n = 2 | A1: replace N46 by the named premise "the fibre functor is co-amenable" | low (Lean exists) | restates, but as a standard named property |
| B. Colour: rank 3 and a braid-compatible sl₃ action | dim W = 3 given Hecke rank 3; Furey match unique; Hecke rank 3 not selected | B1: quantum Schur–Weyl (Jimbo) for the sl₃ action; B5: Morrison–Peters–Snyder for rank selection | high (Lean); literature closes the action | closes the action (by citation); narrows the rank |
| C. N43 vector-well carrier | no vector-type term in the corpus | C3: γ⁰-graded potential in the corpus Dirac operator | medium | would close if the grading exists |
| D. Vev loop sign | only the β-coefficient rule fits, and it needs matter content | D2 (in flight, q-order thread); then D1: matter content from the corpus | medium | narrows |
| E. Causal presheaf axiom; Bring H¹ → vertex-word map | copresheaf free, presheaf not; Bring class not intrinsic | E1: trace-monoid freeness in Lean; E3: one-bit torsor comparison | medium | narrows E; E3 could merge named choices |
| F. Strong deficit (strand sharing, α–α term) | clique term, route and layout averages all fail | F2: transparency of the α word; F1: strand sharing as trace-monoid dependence | medium / low | would explain the small α–α term structurally |

## 1. Literature section

Held in the library (via the 2026-12-13 uploads, PR 14197,
`docs/audits/2026-12-13-uploads-25-papers-gap-literature.md`):

- **Morrison–Peters–Snyder**, arXiv:1501.06869 — braided trivalent categories
  with invariant dimensions bounded by 1, 0, 1, 1, 4 are only OSp(1|2),
  SO(3)_q and (G₂)_q. Bears on A and B (§2, §3).
- **Serot–Walecka**, nucl-th/9701058 — scalar and vector potentials cancel in
  the central term and add in the spin-orbit term. Bears on C and F. Its
  couplings are fitted, so it serves only as a sign template, never inside a
  proof.
- **Snyder–Tingley**, arXiv:0810.0084 Thm 5.11 — U_q(sl₃) has a unique ribbon
  element. **Lusztig**, arXiv:2508.01795 — T_i braid symmetries. Bear on B.
- **Beliakova–Blanchet–Contreras**, arXiv:1411.4232 (H¹(M;G) refinements from
  invertible objects, Thm 3 splitting) and **Le**, math/0004099 — a labelling
  mechanism by H¹, root of unity only. Bear on E.
- **Goertz** arXiv:2511.19352 and **FNWW** arXiv:0806.1926 — confirm the
  cosheaf (copresheaf) direction. Bear on E.
- **Alqady** arXiv:2603.28970 — generic TL is not modular; its Drinfeld centre
  is semisimple. Bears on E.
- **Etingof–Kazhdan** q-alg/9506005 Thm 1.1 and **Kim** math/0409456 — cited
  only (associator over ℚ; finiteness of S-integral points).
- Already used by the threads: **Bichon** math/0111114, **Kyed**
  arXiv:0704.1582 Thm 3.3, **Banica–Vergnioux** math/0611232 Prop 2.1,
  **Phùng Hồ Hải** math/0305115, **Ginocchio** nucl-th/9710019,
  **Maria** arXiv:1910.00477, **GMS** math/0006074.

Not held; needed (§8 gives the priority):

- Banica, *Théorie des représentations du groupe quantique compact libre O(n)*
  (C. R. Acad. Sci. 1996) and *Le groupe quantique compact libre U(n)*
  (Comm. Math. Phys. 1997): co-amenability of O_n^+ holds iff n = 2.
- Wenzl, *Hecke algebras of type A_n and subfactors* (Invent. Math. 1988):
  positivity of the Markov trace on H_∞(q) at real q.
- Jimbo, *A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter
  equation* (Lett. Math. Phys. 1986); Dipper–James and Du–Parshall–Scott on
  q-Schur algebras.
- Müger, *Galois theory for braided tensor categories and the modular closure*
  (Adv. Math. 2000); Doplicher–Roberts (Invent. Math. 1989); Haag, *Local
  Quantum Physics*; Longo–Rehren (Rev. Math. Phys. 1995).
- Cartier–Foata (LNM 85, 1969); Diekert–Rozenberg, *The Book of Traces* (1995);
  Viennot, *Heaps of pieces* (1986).
- Alvarez-Gaumé–Moore–Vafa (Comm. Math. Phys. 1986); Verlinde–Verlinde
  (Nucl. Phys. B 1987).
- Ring, *Relativistic mean field theory in finite nuclei* (Prog. Part. Nucl.
  Phys. 1996); Ginocchio, *Relativistic symmetries in nuclei and hadrons*
  (Phys. Rep. 2005).
- Morton (1986) and Franks–Williams (1987) §2, for the z-degree bound
  max deg_z P ≤ c − n + 1 (bean qou-7lyl, N26). Jones 1987 Thm 15.1 covers only
  the braid-index half and is a proof template, not the citation.
- Gross–Wilczek and Politzer (1973), for the one-loop β coefficient as an
  integer combination of Casimirs and Dynkin indices.

The vev loop sign (D) had nothing in the uploaded batch.

## 2. Gap A — N46: why the fibre rank is 2

**Established.**
- Bichon: TL has fibre functors of every rank n ≥ 2. Only n = 2 grows
  polynomially (PR 14188).
- W1 (one level is small, `∃k, d_k < 2^k`) ⇔ n = 2. The Kesten bound
  `n^{2k} ≤ C(k+1)^m Cat_k` ⇔ n = 2, which is co-amenability (Kyed Thm 3.3).
  Banica–Vergnioux Prop 2.1 is formalised over ℕ for general fusion data
  (`FibreGrowthWeakPremises.lean`).
- N46 ⇔ least admissible rank (PR 14108, `FibreRankMinimality.lean`).
- Rank 2 ⇔ convention D (`y_(1³) = 0`) (PR 12550).

**Negatives.**
- Axiom 5 does not force fibre dim 2: n = 3 and n = 4 fibres exist (PR 12550).
- No premise weaker than W1 that is not a restatement was found (PR 14188, P5).
- Flatness is downstream, not an axiom (owner, issue 12554).

**New from the literature.** Morrison–Peters–Snyder says the braided trivalent
categories under the 1, 0, 1, 1, 4 bound are rank-3 SO(3)_q, rank-7 (G₂)_q and
OSp(1|2). TL at rank 2 has no trivalent vertex, so it sits outside that list.
That accounts for the "3 and 7 survivors" seen when a trivalent vertex is
demanded. It narrows the question and does not close it.

**Attacks.**

- **A1. Replace N46 by co-amenability.** State the axiom as "the fibre functor
  on TL is co-amenable", and derive n = 2 from the existing Lean
  (`kesten_of_ballPoly`, `le_two_of_ballPoly`) plus Banica's theorem for O_n^+.
  *Means:* N46 becomes a standard property with a literature name instead of a
  bare number. *Cost:* low; the Lean exists and only the bridge to the
  co-amenability wording is new. *Risk:* it is a restatement, so the N-count
  does not fall. *Commits to:* citing Banica 1996 (not held).
- **A2. Derive polynomial growth from the causal axioms (SPECULATION).** If the
  causal filtration (gap E) is required to have polynomially growing cone
  algebras, polynomial growth of End(V^{⊗k}) follows and so does n = 2.
  *Means:* N46 is absorbed into a causal axiom. *Cost:* medium. *Risk:* the
  growth condition may be no less arbitrary than N46. *Commits to:* a growth
  clause in `CausalVacuum`.
- **A3. Positivity (Wenzl).** A positive Markov trace on H_∞(q) at real q
  forces the trace to come from SU(N) for an integer N. This fixes the family
  but leaves N free, so the selection of 2 is the same question; it is a
  citation that explains why convention D is a family of points, not a range.
  *Cost:* low. *Narrows only.*
- **A4. Minimality principle.** Keep PR 14108's "least admissible rank" as the
  stated principle. *Cost:* none. *Restatement.*

**Ranking.** A1, then A2 (for its link to E), then A3 as a citation.

## 3. Gap B — colour: rank 3 and a braid-compatible sl₃ action

**Established.**
- dim Λ³ = 1 forces Hecke rank 3; dim W ≥ Hecke rank; polynomial growth of
  Sym^k W gives dim W = 3 (PR 14174, `ColourRankThreeHecke.lean`).
- The span is sl₃ and the K-extension is faithful (PR 14169).
- Matching Furey's triplet with the tower triplet is unique up to scalar; 3 and
  3̄ are inequivalent and one bit (the sign of i) is a naming choice (PR 14194).
  The tower triplet is Furey's up-quark triplet (main `6b1e14922`).
- A U_q(sl₃) colour-twist trace instance exists (PR 13988, open).

**Negatives.**
- Nothing selects Hecke rank 3 over 2 or 4; N34 stays an axiom datum (PR 14174).
- A braid-compatible sl₃ action on the whole Hecke state space is missing
  (bean qou-z4wf).

**Attacks.**

- **B1. Quantum Schur–Weyl (Jimbo).** U_q(gl₃) acting on V^{⊗n} with dim V = 3
  commutes with the H_n(q) action, and the two generate each other's
  commutants. Presenting the Hecke state space as V^{⊗n} (or as its Wedderburn
  pieces with their multiplicity spaces) gives the braid-compatible sl₃ action
  directly. Snyder–Tingley fixes the ribbon element uniquely; Lusztig's T_i
  give the braid symmetries. *Means:* qou-z4wf is answered by citation.
  *Cost:* high if formalised (no quantum groups in Mathlib); low as a cited
  bridge with a Conditional class. *Risk:* low mathematically. *Commits to:*
  the Hecke states being read as a tensor-power module, which the colour
  thread should confirm.
- **B2. Classical limit first.** Prove the q = 1 statement (sl₃ on (ℂ³)^{⊗n}
  commuting with S_n) in Lean, then deform through Lusztig's integral form.
  *Cost:* medium. *Gives* a Lean foothold for B1.
- **B3. Rank from the shared growth machinery.** The Banica–Vergnioux Lean is
  stated for general fusion data, so dim W = 3 needs only the unit
  multiplicities in W^{⊗3k}. This closes the dim-W half once Hecke rank is
  given; it does not select the rank. *Cost:* low.
- **B4. Rank from the electron word (SPECULATION).** The electron σ₀σ₁σ₀ lives
  in B₃, and rank 3 is the smallest Hecke rank where the 3-strand
  antisymmetriser survives. Reading the colour rank as the strand count of the
  electron word is a numerological coincidence until a functor links the two;
  stated only as something to test.
- **B5. Rank from trivalence (Morrison–Peters–Snyder).** If colour requires a
  trivalent braided vertex under the 1, 0, 1, 1, 4 bound, the candidates are
  SO(3)_q (rank 3) and (G₂)_q (rank 7). This narrows rank selection to two
  survivors plus the super case. *Cost:* low to state; medium to show that the
  colour vertex obeys the bound. *Risk:* the bound is an input to justify.

**Ranking.** B1 (cited bridge now, Lean later through B2), then B5 for the rank.

## 4. Gap C — N43: no vector-well carrier

**Established.**
- Ginocchio: the well enters spin-orbit only through V_V − V_S; the factor 2
  holds iff the well is balanced (s = −k) (PR 14181).
- `reebLift_sq`: a constant Reeb lift supplies no spin-orbit source.
- Kinetic and raw cross weights differ by q⁻², never by 2.
- Framing phase and braid monodromy are ruled out. The corpus has no
  vector-type term, so N43 stays counted.
- The Thomas ratio μ = 1/2 lies outside the 7/7 magic chamber (PR 14093, open).

**Literature.** Serot–Walecka: scalar and vector cancel in the central term and
add in spin-orbit. As a sign template this is what the corpus lacks: a second
potential of the opposite Lorentz type.

**Attacks.**

- **C3. A γ⁰-graded potential in the corpus Dirac operator.** In a Dirac
  equation a vector potential couples as γ⁰V γ⁰ = V and a scalar one as
  m + S; the difference is the γ⁰ grading. The corpus already has a Dirac
  operator (its spin-orbit to l² ratio was earlier found right in shape and
  1.4× too strong). *Test:* does that operator carry a Clifford grading that
  separates a γ⁰-even term from a γ⁰-odd one? If yes, the vector well is the
  γ⁰-even part and the balance s = −k becomes a statement about it. *Cost:*
  medium. *Risk:* the operator may have no such grading, which is itself a
  scope-(a) negative.
- **C1. The photon's chiral vertex as the vector exchange (SPECULATION).** The
  photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` is the corpus's only vector-type
  element. *Test:* whether a two-nucleon exchange of σ₀σ₁⁻¹ gives a term with
  vector sign (repulsive between like charges of baryon number, odd under
  charge conjugation). *Cost:* medium, as a preregistered probe.
- **C2. Bar parity as the scalar/vector split (SPECULATION).** Test whether the
  well has a natural q ↦ q⁻¹ decomposition with s = −k. The corpus rule that a
  defined residual is not a derived decomposition applies: the split must come
  from a structure, not be defined.
- **C4. Status quo.** Keep N43 counted.

**Ranking.** C3, then C1.

## 5. Gap D — vev loop sign

**Established** (PR 14193, open; q-order thread).
- D adds one power of h; integration by parts holds only classically.
- The Casimir alone does not fix the sign (preregistered probe
  `computations/probes/vev_loop_sign_casimir`). The channel rule fails for EM;
  the adjoint-Casimir rule gives no sign for U(1); the one-loop β-coefficient
  rule fits both, but takes the matter content as input.
- q is a chiral root of t² + dt + 1; mirror inverts the full twist and fixes no
  carrier (PR 14160, open).

**Attacks.**

- **D2. Full-twist scalar on mixed channels (in flight).** The q-order thread
  is proving the general-n statement (Murphy product acts by q^{2c(λ)}; Ram 4.1
  already proved). Do not duplicate.
- **D1. Matter content as a corpus output.** The one-loop coefficient is an
  integer combination of C_A, T_F n_f and T_S n_s. If the corpus fixes the
  fermion and scalar words combinatorially (generation count, free factors
  F1–F14 in PR 14071), the β-rule stops taking an outside input. *Cost:*
  medium; mostly bookkeeping across the N-table. *Risk:* a matter count that
  is itself a named choice moves the gap rather than closing it. *Links:* C_A
  comes from gap B and gap A.
- **D3. Sign from the Jucys–Murphy Laplacian (SPECULATION).** PR 14183 derives
  N64 from the JM Laplacian; whether the sign of its spectrum on the loop
  channel equals the β sign is untested.

**Ranking.** D2 (owner thread), then D1.

## 6. Gap E — causal presheaf axiom; Bring H¹ → vertex-word map

**Established** (PRs 14117, 14184).
- The causal filtration gives the copresheaf (forward maps End(1_a) → End(1_b))
  for free. Goertz and FNWW confirm the cosheaf direction.
- The presheaf (restriction) is not free in a braided category; the Haar
  conditional expectation is only a bimodule map.
- It is free in the trace-monoid case (Cartier–Foata, Diekert).
- The axioms are attached as `RingFreeQuantumUniverse.CausalVacuum` and
  `QUModel.CausalChirality`.
- Torsors are classified by Čech H¹ (`torsorClassEquiv`); the idempotent group
  acts simply transitively on the roots of q² + δq + 1 when δ² − 4 is a unit
  (`QuadraticRootTorsor.lean`).
- Bring: H¹(X, ℤ/2)^{S₅} = H¹(X, ℤ/2)^{A₅} = 0, so a nontrivial chirality class
  must break A₅. No even theta characteristic vanishes (`BringQuadric.lean`).

**Negatives.**
- The dart-walk class is not intrinsic: the empty word is nonzero, the class
  depends only on the Hurwitz image triple, and 25 of 120 darts give
  walk-table dependence (scope (a)).
- A closed word's canonical home is HH₀(H_n); Bring's H¹ enters only through S₅
  monodromy. Indexing vertex operators by H¹ needs a homomorphism
  π₁(Bring) → word group, which nothing supplies.
- Generic TL is not modular (Alqady), so the root-of-unity labelling results
  (Beliakova–Blanchet–Contreras, Le) do not transfer directly.

**Attacks.**

- **E1. Trace-monoid freeness in Lean.** Prove that the presheaf is free when
  only causally separated vertices commute (Cartier–Foata normal form). The
  aether thread offered this. Then the presheaf axiom reduces to "spacelike
  pairs commute", which in a braided category is membership in the Müger
  centre. *Cost:* medium. *Means:* the presheaf axiom is replaced by a
  transparency condition on spacelike pairs.
- **E2. Haag duality as the axiom.** In algebraic QFT, restriction maps come
  from conditional expectations that are multiplicative on the local algebra
  when Haag duality holds. Stating Haag duality instead of the presheaf is
  standard and citable (Haag; Doplicher–Roberts; Longo–Rehren). *Cost:* low to
  state, medium to connect. *Restates,* but in standard form.
- **E3. One-bit torsor comparison.** Three named choices are each one ℤ/2 bit:
  the chiral root (q versus q⁻¹ of t² + dt + 1), 3 versus 3̄ (sign of i), and
  the A₅-breaking chirality class on Bring. *Proposal:* show the three are the
  same torsor under one group action, using `torsorClassEquiv` and
  `QuadraticRootTorsor`. If so, the Bring map is defined up to that single bit,
  and two or three named choices merge into one. *Cost:* medium. *Risk:* the
  three bits may be independent, which would be a clean negative. **This is
  SPECULATION until the common action is written down.**
- **E4. Theta functions (AGMV) (SPECULATION).** Index vertex operators by
  H¹(X, ℤ) through theta functions with characteristics. Needs AGMV in the
  library; the no-vanishing result for even characteristics is a first input.

**Ranking.** E1, then E3, then E2 as the fallback wording.

## 7. Gap F — strong deficit: strand sharing and the α–α term

**Established** (PRs 14137, 14195, merged).
- Bond cap 2|E| ≤ 3A (`PortRuleBondCountBound.lean`).
- An exact spin-network evaluator exists (treewidth method, Maria).

**Negatives.**
- The clique cluster term fails: it predicts R − 1 ≤ +0.016 against observed
  +0.093 … +0.026 (comparison), and it rises with A.
- The route average (a Reading) has the right sign but is too large.
- The layout average makes the ⁸Be inter-alpha term larger (comparison:
  +4.61 MeV against −0.092 observed). K₅ has no readout.

**Attacks.**

- **F2. The α word is transparent (SPECULATION, crisp test).** If the closed α
  word lies in the Müger centre of the relevant braided category, exchanging
  two α clusters is trivial and the inter-alpha bond term vanishes at leading
  order. The observed ⁸Be inter-alpha term is small, so this is a structural
  prediction that the comparison could confirm or refute. *Test:* compute the
  double braiding of the α word with itself and with a single nucleon.
  *Cost:* medium. *Links:* E1 uses the same Müger centre.
- **F1. Strand sharing as trace-monoid dependence.** Bonds that share a strand
  do not commute; bonds that share none do. The Möbius function of the trace
  monoid is the independence polynomial of the bond-conflict graph, so the
  multi-bond correction would be a hard-core lattice-gas term with no free
  parameter. *Cost:* low (independence polynomials of small graphs). *Risk:*
  the corpus already proves the connected three-body Mayer term of a hard-core
  lattice gas is negative for every bond triple; F1 will likely meet the same
  sign wall unless a bond factor above 1 enters. State this before running.
- **F3.** The accuracy-gap audit (PR 14125, open) ranks seven attacks; F1 and
  F2 should be added there rather than run separately.

**Ranking.** F2, then F1.

## 8. Links between gaps

| Shared structure | Gaps | What one result would give the other |
|---|---|---|
| Polynomial growth, co-amenability, Banica–Vergnioux | A, B | One Lean bridge serves N46 and dim W = 3 |
| Trivalent braided categories (MPS) | A, B | Explains the 3 and 7 survivors; candidate colour-rank selector |
| Trace monoids, Müger centre, transparency | E, F | E1 and F2 are the same computation in two settings |
| One-bit ℤ/2 torsors | B, D, E | E3 could merge the 3/3̄ bit, the chiral-root bit and the A₅ bit |
| Matter content | D, B, A | D1 turns the β-rule into a corpus output, using C_A from B |
| Dirac grading, vector type | C, photon | C3 and C1 test the same missing γ⁰-even term |

## 8b. Cross-cutting axis: state it in a general braided monoidal category

The owner asked (2026-12-13 21:27Z): *"try to work on braided monoidal for
many... it is clearer/cleaner"*. For each gap, whether a statement in a general
braided monoidal (or ribbon) category C helps, and what it would be.

| Gap | Braided-monoidal statement | Helps? |
|---|---|---|
| A. N46 | For a self-dual object V in a ribbon category with dim V = q + q⁻¹ and End(V⊗V) 2-dimensional (the TL condition), a fibre functor to vector spaces has rank n ≥ 2, and the growth of Hom(1, V^{⊗2k}) is polynomial iff n = 2. The Banica–Vergnioux Lean is already over general fusion data, so this is mostly a restatement of the existing file over C. | **Yes.** Separates the categorical part (TL universality) from the one extra datum (amenability of the fibre functor), which is then the only thing N46 says. |
| B. Colour | Rank: an object W with Λ³W invertible and Λ⁴W = 0 in a symmetric-Hecke braided category has Hecke rank 3 (Phùng Hồ Hải works in this generality). Action: Schur–Weyl as a double-centraliser statement End_C(W^{⊗n}) ≅ image of H_n(q), with the sl₃ side recovered by Tannaka reconstruction from the fibre functor. MPS is itself a classification of braided trivalent categories. | **Yes.** The rank question becomes "which Hecke rank does W have", a categorical datum; the sl₃ action becomes reconstruction, not a construction in the model. |
| C. N43 | A scalar/vector split needs a ℤ/2 grading (γ⁰) on the spinor object, i.e. a braided monoidal category with a grading or a super structure, and two potentials as even and odd endomorphisms. Spin-orbit as the double braiding of the spinor with the orbit object. | **Partly.** It says what extra structure a vector well requires (a grading), which is a clean test of C3; the potentials' sizes stay model-specific. |
| D. Vev sign | The full twist on V⊗W acts on each summand X by θ_X/(θ_V θ_W) (ribbon identity), so the loop scalar is a ratio of twists, valid in any ribbon category. The sign question becomes the sign of a combination of θ's over the channels, with matter content entering as which objects appear. | **Yes.** Ram 4.1 and the Murphy-product statement are special cases of the ribbon identity; stating D2 this way makes it general n at once. |
| E. Presheaf; Bring | Causal presheaf: restriction exists on the full subcategory of objects that are transparent to each other (the Müger centre of the relevant pair); trace-monoid freeness is the case where transparency is a fixed independence relation. Bring map: labelling by H¹(X; Inv(C)), the group of invertible objects of C (as in Beliakova–Blanchet–Contreras), with the one-bit torsors as Inv-torsors. | **Yes, strongly.** E1 and F2 become one theorem about the Müger centre; E3 becomes a statement about torsors under Inv(C), which is general and avoids the root-of-unity restriction of BBC only if Inv(C) is computed for generic q. |
| F. Strong deficit | α–α term vanishes at leading order iff the α object is transparent to itself and to the nucleon object (double braiding = identity). Strand sharing: bonds as morphisms whose tensor factors commute exactly when they share no object. | **Yes for F2** (a clean yes/no categorical test). F1's lattice-gas count is combinatorial either way. |

Consequence for the programme: items 1–3 of §9 should be written over a
general braided (ribbon) category from the start, with the model as an
instance, so that one Lean statement serves several gaps. Lean note: Mathlib
has `BraidedCategory`, `SymmetricCategory` and rigid monoidal categories; a
ribbon structure and the Müger centre are not in Mathlib and would be new
`MathlibExt` files, written over a generic base ring per the corpus Lean rules.

## 9. Recommended programme (judgement, not finding)

1. **E1 + F2 together** (one thread), stated in a general braided monoidal
   category: restriction on the Müger centre (trace-monoid freeness as the
   special case), then the α-word double braiding as an instance. Highest cross-gap value, medium cost.
2. **E3** (one thread): compare the three one-bit torsors. Could reduce the
   count of named choices.
3. **A1 + B3** (one thread): co-amenability wording of N46 and the general
   dim-W bridge, both on the existing Banica–Vergnioux Lean.
4. **C3** (one thread): look for a γ⁰ grading in the corpus Dirac operator.
5. **B1** as a cited Conditional bridge in the colour thread; **D1** after the
   q-order thread lands D2.

Literature to fetch first: Banica 1996 (A1), Jimbo 1986 (B1), Müger 2000 and
Cartier–Foata / Diekert (E1, F2), AGMV (E4).

## 10. What this document does not do

It proves nothing new, wires nothing, and changes no N-table row. The rankings
are judgements. Each attack that runs gets its own issue, preregistered probe
where it computes, and PR.

## 11. Results from the attack threads (updated as they land)

### E1 + F2 — Müger centre (PR 14208, issue 14206)

- **E1 fails as targeted (scope (b)).** `comm_of_restriction`: a
  multiplicative restriction End(X⊗X) → End X that retracts whiskering forces
  End X commutative, with no transparency hypothesis. So the Müger centre
  cannot supply restriction (every object of a symmetric category is
  transparent). End(1_a) is commutative, so the no-go does not hit the QU
  presheaf itself; the route for the presheaf is Haag-type (E2), not E1.
- **What holds** (sorry-free, general braided monoidal category,
  `MathlibExt/MugerCentre.lean`): transparency means the over and under
  isomorphisms agree; operator transport is path independent for all objects;
  with a split vacuum the expectation is multiplicative on the vacuum
  stabiliser, and the double braiding restricts to the identity there.
- **F2 is split.** The bonded closed alpha word has δ(α,α) 0.001–0.009 and
  δ(α,N) 0.022–0.056. The preregistered |δ| < 0.05 fails only in the
  negative-lift arm (0.052, 0.056). Spin 0 is not the mechanism (p₀ = 0.816
  with no lift). The free alpha word is far from transparent.
- **F1** not run; the Mayer sign wall is preregistered.
- Consequence for §9: item 1 is answered. E2 (Haag duality wording) moves up
  for the presheaf gap. F2's near-transparency of the bonded alpha word is a
  partial positive to carry into the accuracy-gap audit (PR 14125).

### E3 — one-bit torsors (PR 14207, issue 14203): negative

Preregistered; all three predictions held.

- **Kummer classes over ℚ(d) are independent.** Chiral root [d² − 4], colour
  3/3̄ [−1], Bring rulings [5]; no product of two is a square
  (`MathlibExt/QuadraticClassIndependence.lean`). The bits merge only at
  special d: d = 0 (q = i) identifies root with colour, d = ±3 root with the
  Bring rulings.
- **Braided form.** On U_q(sl₃), duality keeps the Hecke spectrum and swaps
  W/W*; the mirror inverts the spectrum and keeps W. Neither bit is an
  equivariant image of the other, even at d = 0.
- **Bring.** Exact orbits on H¹(X; F₂) under A₅, S₅ and S₅ × reflection have no
  size ≤ 2, so H¹^{A₅} = 0 is now computed, and a single A₅-breaking class is
  not a ℤ/2 torsor at all.
- **New.** Complex conjugation swaps two of three size-5 orbits (an
  orientation bit on Bring). Lifts of the B₃ mirror to SL(2,ℝ) are exactly
  λJ with λ² = −1 (`mirror_lift_iff`), so the mirror's lifts form the √−1
  torsor while its action on the root is the d² − 4 torsor.
- **Open.** Whether the braid mirror acts on the Hurwitz dart walk as Bring's
  reflection.
- Consequence: the three named choices stay three. §8's "one-bit torsor"
  row is a negative; the surviving link is the mirror's two torsors (√−1 and
  d² − 4), which ties colour to the chiral root through the mirror's lifts,
  not through an isomorphism.

### Literature added from the knot-trace uploads (PR 14210)

- **Earnshaw–Sobociński 2023**: Mazurkiewicz traces are exactly symmetric
  monoidal languages over monoidal distributed alphabets, so a trace monoid
  has a string-diagram reading in a free *symmetric* monoidal category. This
  adds a row to §8b for gap E. The trace-monoid case of the presheaf sits in
  the symmetric world, and the open part is the gap between symmetric and
  braided. That fits PR 14208's no-go: restriction cannot come from
  transparency alone.
- **Diekert–Métivier 1997**, Projection Lemma: a gluing tool for the presheaf
  (Haag-type route, E2). Sent to the aether thread.
- **González-Meneses–Manchón 2013**: the MFW equality case for positive braids
  (N26).
- **Alvarez-Gaumé–Moore–Vafa 1986** is held (cited by the α-EM probes), so E4
  is no longer blocked on literature.

### C3 — γ⁰ grading for N43 (PR 14212, issue 14211)

- **The grading exists and is unique up to sign.** It is the corpus chirality
  Γ: it commutes with U_q(su₂) on S_l = V_l ⊗ (1 ⊕ 1), lies outside the span
  of the spin action, and the commutant is M₂ (exact, l = 1/2…3/2;
  Dąbrowski–Sitarz math/0209048 confirms the two-copy spinor space).
- **Braided form.** An even potential is uniquely V·1 + S·Γ, with
  V = ½·trace (vector) and S = ½·supertrace (scalar, the categorical trace of
  the super category). Lean: `SpinOrbitGammaZeroGrading.lean`, generic ring,
  sorry-free.
- **Why N43 stays counted.** The corpus Reeb lift mΓ and every radial profile
  M ⊗ Γ have zero trace, so the corpus potential lives only in the scalar
  channel. The vector half is missing because no identity-coupled radial
  potential is built. The grading is not what is missing.
- **Balance.** s = −k means the well sits on one chirality summand
  (W = 2V·P₋). The factor 2 is an exact rank ratio, not [2]_q.
- **What would move N43:** C1 (the chiral vertex as a vector exchange) or a
  radial writhe density, either of which supplies a trace part. C1 moves from
  backup to the next attack.

### C1 — chiral vertex as vector exchange (PR 14212, commit 5a141f6bc): negative

Preregistered at 76927e8a5. On the spin-½ multiplicity space of V⊗V⊗V (the
(2,1) Hecke block, the same shape as the spinor object):

- The trace (vector) part of σ₀σ₁⁻¹ is −(1 + h²)/2, which is nonzero but
  mirror-even and bar-even, so C-even.
- The C-odd piece, ∓h[3]/(2[2]), lies entirely in the Γ (scalar) channel and
  vanishes at q = 1.
- So the chiral vertex pairs channel and parity the opposite way from a C-odd
  ω-type vector exchange. A radial profile would be needed in any case,
  because the braid algebra has no position variable.
- Remaining route for N43: a radial writhe density (F3 of PR 14181), now
  being attempted.

### F3 of PR 14181 — radial writhe density (PR 14212, commit f963cba0b): excluded, scope (b)

Preregistered at 1facbefd0. Two invariants:

- **Naturality.** Any function of the ribbon twist is constant on each spin
  block and commutes with the equivariant D and with Γ, so it supplies no
  spin-orbit source (`natural_commutes_operator`, `natural_shift_sq`). Its
  value q^{2l(l+1)} is an l(l+1)-type term, not l·s.
- **Exactness.** A writhe phase χ(t, x), including t·w(r), gives V⁰ = ∂ₜχ
  only together with A = −∇χ, with E = 0, so it is pure gauge.

**N43 status after C3, C1, F3.** No corpus carrier for the vector half
remains. A vector well would need an independent field whose time component
is not the derivative of any phase. N43 stays counted; the gap is now sharply
stated as the absence of such a field.

### A1 + B3 + B5 — N46 as co-amenability (issue 14216, branch claude/project-thread-ldwtdp)

- **One theorem, any rigid braided category** (`FibreCoamenabilityBraided.lean`,
  sorry-free, lean-direct). For a generator X with integer data
  m_k = dim Hom(1, X^{⊗pk}) and FPdim X = d (stated limit-free), a faithful
  fibre functor is co-amenable iff its rank equals FPdim X
  (`coamenable_iff_eq_FPdim`); in general d ≤ n. The TL instance (p = 2,
  Cat_k proved, d = 2) is N46.
- **MPS.** Co-amenability forces rank = FPdim inside each category (3 for
  SO(3)_q, 7 for G₂) but never picks the category. The rank-3 survivor is the
  adjoint shadow of rank 2: a rank-n TL fibre has rank n² − 1 on V₂, and is
  co-amenable there iff n = 2 (`adjoint_coamenable_iff`). (G₂)_q has FPdim 7 and is co-amenable iff n = 7: a separate category with its own forced rank, not a shadow of TL. PR 14217, head be3c4329862, standard axioms only.
- **Where "why rank 2" now lives.** It moves from the functor to the category:
  why the generator is the TL object.
- **B3.** The same theorem covers colour W with p = 3 once FPdim W = 3 is
  supplied (PR 14174 data, not proved here).
- **B5: negative, scope (a), cited.** Classical colour W is not self-dual, and
  the self-dual adjoint 8 has two trivalent invariants (f, d), more than one,
  so MPS does not narrow colour rank to {3, 7}.
- N-count unchanged.

### Building the vector field: central gl(1) (PR 14212, commit e7e28299b): scope (a)

Preregistered. Candidate: the central gl(1) of U_q(gl₂), i.e. strand number N
with baryon number B = N/3, which `coulomb-charge.md` already names as the
input a pair term needs.

- It has the shape of an ω carrier: C-odd, in the trace channel (scalar part
  0), and isoscalar (the same q^{9/2} in every nucleon sector).
- The braid data realise it only as the Hecke vs sl₂ normalisation, one scalar
  q^{1/2} per crossing. That is the writhe phase F3 already excludes.
- Conclusion: a vector half needs a new field with its own coupling and radial
  profile, an added input of the same kind as g′. N43 stays counted.

### E3 follow-up — braid mirror vs Bring's reflection (issue 14218; PR 14207, commit f093fb9bc): no, scope (a)

Preregistered at b987006c1; exact over every word via a pair search on the
720-triple orbit of τ_B.

- The mirror induces a permutation M of the orbit. κ∘M = r_*∘κ holds on only
  52 of 720 triples, and it fails already at the empty word, because κ(τ_B)
  is not fixed by the reflection. None of the 120 relabellings τ′ works.
- What holds: the reflection acts on walks as the change of triple
  α = conjugation by c₀, on all 720 triples. α(τ_B) and Φ(τ_B) both lie in the
  braid orbit of τ_B. In any group, Φ(a,b,c) = (c⁻¹,b⁻¹,a⁻¹) intertwines s₀
  with s₁⁻¹ and s₁ with s₀⁻¹ (Lean).
- So the identification lives on triples, but the atlas-dependent walk class
  does not carry it. This route does not link the √−1 lift torsor to Bring's
  orientation bit.

### Müger follow-ups (PR 14208, commit 6b9e5ce9c; all preregistered)

- **F2 per labelling fails, as forecast.** Max |δ| = 0.129 (α to nucleon);
  α to α stays ≤ 0.032 in all 18 labellings. α is nearly transparent to itself,
  not to a nucleon.
- **q scan.** δ(α,α) grows like ln²q up to q₀ (0.00028 at q₀^{1/2}, 0.00141 at
  q₀) and breaks at q₀² (0.99). The near-transparency is a small-ln q effect,
  not a structural identity.
- **F1, computed exactly.** b₃ = 0 for disjoint strands, −1 for a path, −2 for
  a triangle. There is no positive three-bond term, so the Mayer sign wall
  stands for strand sharing too.
- **Lean, sorry-free.** Tensor closure of the centralizer; trace-monoid erasure
  as a homomorphism (E1-d).
- E1 unchanged; the vacuum (Haag-type) route is the live one for the presheaf.

### N43: every corpus U(1) checked (PR 14212, aaf890091, preregistered)

The brane's own U(1)s feed the scalar channel or nothing: the Hopf/Reeb torus
is Γ, and the total torus is trivial. The left Casimir is in the trace channel
but is C-even and a function of l. With the strand gl(1) (only the writhe
phase), this covers every U(1) the corpus provides on the spinor module. None
is an identity-coupled, C-odd field with a non-exact time component. **N43 is
now a modelling choice for the owner:** a vector half needs a new field, for
example a gauged strand gl(1) with a dynamical time component, with its own
coupling.

Addendum (PR 14207, commit 5b487ab3c; post hoc, not preregistered). On
triples the mirror's permutation is M = conj(flipA·c₀)∘Δ∘Φ exactly (Φ
inversion-reversal, Δ the half twist, flipA·c₀ = (1,0,4,3,2)); it is the only
match among 600 structured maps. In any group, Δ∘Φ intertwines each Hurwitz
generator with its inverse (Lean). M is an involution with 32 fixed triples
and commutes with α, so on triples the mirror is the complex-conjugate
(anticonformal) dessin up to inner conjugation. The H¹ walk class is still not
equivariant; linking the orientation bit needs a new equivariant class map.

Second addendum (PR 14207, commit 7a2b562f5; post hoc). The dart-walk H¹
class is not a braid invariant: one Hurwitz move changes the class set on
628 of 720 triples; Δ, Φ and conjugation also break it, since the walk is
based at the identity dart. Only α acts exactly (720/720). The mirror question
is therefore ill-posed for this class. Carrying Bring's orientation bit would
need a braid-invariant class, for example one on the Hurwitz cover itself, a
new construction that waits on the owner (asked in the torsor thread).

Third addendum (PR 14207, commit 544f8cbb2; preregistered at 0314d289c).
Braid monodromy of the stabiliser on H¹(Bring) is trivial over F₂ and F₇, so
"mirror = conjugation by the reflection" holds only vacuously, and the
identity control holds as well. This is forced. With three branch points the
Hurwitz space is rigid, and the pure mapping class group of the thrice-
punctured sphere is trivial (Farb–Margalit Prop 2.3), so each stabiliser braid
acts by an inner automorphism, which is trivial on H¹. Braids fixing τ_B are
automatically even and pure. On even words the walk class still fails (26 of
360 pairs). **Conclusion for E3:** the orientation link can come only from the
finite orbit, where the mirror is conj(flipA·c₀)∘Δ∘Φ, or from a four-point
Hurwitz space, which would change the object.

Final addendum (PR 14207, commit 7ab2e7d6f; preregistered at 6fbc83aa6). The
image of B₃ on the 720 triples, G_O, has order 2¹⁵·3⁷·5⁶, is transitive, and
has trivial centre; the full twist acts trivially. The mirror is outer on G_O:
none of the 120 permutations M·c (c in the deck group, which contains Bring's
reflection α) lies in G_O. So the orbit carries no λJ-shaped √−1 torsor and
no link to the orientation bit (scope (a)). **Reading:** the √−1 torsor needs a
central −1, which the full twist supplies in SL(2) but which acts trivially on
triples. Bring's triangle-cover data therefore do not see it, whether through
walk classes, homology (forced by rigidity) or the finite orbit. **E3 is
closed as a negative on every route tried.**

### Second wave

- **E2, Haag duality (PR 14220).** Restriction follows from Haag duality.
  Haag duality holds in sets and in vector spaces but fails for non-factor
  complements (graded spaces). **Correction (commit 731a47c36):** the QU
  models fail Haag duality on open objects (the aether complement is not a
  factor and the braiding does not split), so "Haag duality for factor
  complements" is not satisfied by the QU models. Restriction on End(𝟙_a)
  holds through evaluation; on open objects it would need a chosen centre,
  which would be a new named choice.
- **E4, Bring theta functions (PR 14219): negative.** A mod-5 signed dart label
  survives; the orbifold route is closed.
- **E3 (PR 14207, summary).** The √−1 torsor lives only in the linear / Hecke
  picture. Bring's surface does not see it through loops, homology or the 720
  triples.

### Status of the gaps after both waves

| Gap | Outcome |
|---|---|
| A. N46 | Restated as co-amenability, rank = FPdim in any rigid braided category (PR 14217). "Why rank 2" now asks why the generator is the TL object. N-count unchanged. |
| B. Colour | dim W = 3 follows from the same theorem given FPdim W = 3; MPS does not narrow the rank (negative). sl₃ action: Jimbo Schur–Weyl route passed to the colour thread. |
| C. N43 | No corpus field carries a vector half (C3, C1, F3, central gl(1), every U(1)). Owner ruling: leave N43 counted. |
| D. Vev sign | Unchanged; waits on the q-order thread (D2), then D1. |
| E. Presheaf; Bring | Presheaf: restriction holds on End(𝟙_a) by evaluation; on open objects the QU models fail Haag duality, so restriction there needs a chosen centre, a new named choice (PR 14220). The Müger-centre route is a no-go (PR 14208). Bring: the three one-bit choices are independent, and Bring's surface does not carry the √−1 torsor (PRs 14207, 14219). |
| F. Strong deficit | α–α near-transparency is a small-ln q effect; strand sharing gives no positive three-bond term; the Mayer wall stands (PR 14208). |
