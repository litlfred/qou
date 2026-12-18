# SM conditional B: `conj:common-scale-skew-cayley-ckm-texture` (S2 sibling, 2026-12-18)

- Branch `claude/sm-cond-ckm-2026-12-18` (no PR; a math PR needs Carl's tap).
- Block: `folio/quantum-observable-universe/appendix-standard-model/common-scale-skew-cayley-ckm-texture.{md,ts}`;
  theorem `thm:complex-skew-cayley-full-ckm-jarlskog`; Lean class
  `ComplexSkewCayleyJarlskogClass` in `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean`.
- New Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/CkmCyclicSelectionRuleTexture.lean`.
- Status words: **proved** (Lean, no sorry, axioms ⊆ {propext, Classical.choice, Quot.sound}),
  **conditional** (from a named zero-instance class), **open**, **refuted**.
  Tier: **standard** = true of any such structure, not evidence for the framework;
  **framework** = uses a QOU identification.
- No measured value enters any statement or proof below. No parameter was chosen
  against data.

## 0. Preregistration (committed in `942113c3a` before any Lean ran)

P1–P6 as listed in that commit: triangle lemma in any abelian group; no triangle in
`ZMod 5`; unique connecting step in `ZMod 5` with `ZMod 3, 4, 6, 7` comparisons;
selection-supported generator is nearest-neighbour; `Im det(I+K)` is the triangle flux;
a zero-instance bridge implying the texture part of the class. All six outcomes came out
as preregistered (§6).

## 1. Physics statement

Quarks come in three generations. The weak interaction couples the up-type and down-type
left-handed quarks through the CKM matrix `V = U_u† U_d`, where `U_u`, `U_d` rotate the
weak (gauge) basis into the mass basis. The conditional says: at one common scale both
rotations are Cayley transforms `U = (I+K)(I−K)⁻¹` of skew-Hermitian generators `K` that
connect only neighbouring generations (1↔2, 2↔3; no direct 1↔3 step, zero diagonal), the
up 1–2 step is purely imaginary (`w₁₂ = i a_u`), and the down steps are positive reals.
From that it gets a unitary `V` with real positive determinant (tree-level `θ̄ = 0`) and
non-zero CP violation (Jarlskog `J ≠ 0`). What is open: why the generators are
nearest-neighbour and why the phase is `i`, from Bring's curve rather than by assumption
(the Fritzsch–Xing texture).

## 2. Mathematical framings

**(a) Graph / gauge-connection framing.** A zero-diagonal skew-Hermitian `K` is a `U(1)`
connection on a weighted graph Γ on the three generations: edge `ij` present iff
`K_ij ≠ 0`. Nearest-neighbour ⇔ Γ is the path `P₃`. Two facts follow (both **standard**):
- `Im det(I+K) = 2 Im(z₁₃ · conj(z₁₂ z₂₃))` — the flux of the triangle (proved, §6 R4).
  `θ̄_tree = 0` is therefore "zero flux", automatic on a tree. On a tree every single-sector
  phase is a gauge (diagonal rephasing); CP violation lives only in the *relative*
  two-sector phases `arg(w₁₂ z̄₁₂)`, `arg(w₂₃ z̄₂₃)`.
- So the problem "derive `z₁₃ = 0`" is "derive that the generation graph is a tree".

**(b) Selection rule / representation theory (abelian grading).** Give generations
charges `q_i` in an abelian group `G` (a subgroup of the flavour symmetry, e.g. the face
rotation `C₅ ⊂ A₅ ⊂ S₅ = Aut(Bring)`). If `K` is a spurion of charge `±s`, then `K_ij ≠ 0`
only if `q_i − q_j = ±s`: Γ is a subgraph of the Cayley graph `Cay(G, {±s})` induced on the
charges. For `G = ℤ/5`, `Cay(ℤ/5, {±s})` is a 5-cycle (girth 5), so no triangle: the
texture zero `z₁₃ = 0` and the zero diagonal are *forced*. Lie-algebra form: `K` lies in
the `±s` weight spaces of `ad(diag(ζ^{q_i}))` on `𝔲(3)`.

**(c) Algebraic geometry / ILP.** The texture is the coordinate subvariety `{z₁₃ = 0, d_i = 0}`
of `𝔲(3)`; the selection rule is the integer programme "find `q ∈ (ℤ/n)³` injective, `s`,
with `q₁−q₂, q₂−q₃ ∈ ±s`, `q₁−q₃ ∉ ±s`" — a finite search, done here by Lean `decide`
for `n = 3…7`. The Jarlskog quartet is a polynomial on the texture variety
(the existing file gives it in closed form); `J ≠ 0` is a Zariski-open condition, so the
`J ≠ 0` field of the class is generic, not a constraint.

**(d) Modular curves.** Bring's curve is the modular curve `X(Γ₀(2) ∩ Γ(5))`
(Braden–Disney-Hogg 2022, §2, verified this session), a degree-3, non-Galois cover of
`X(5)`, whose four holomorphic differentials are weight-2 cusp forms for `Γ₀(2)∩Γ(5)`.
This places the problem squarely next to the modular-flavour programme (Feruglio 2017;
`A₅ = Γ₅` models), where Yukawas are modular forms and texture zeros come from weight and
representation counting.

**(e) Hodge / complex-structure framing (for the phase).** `H¹(Bring; ℝ) ≅ 2(W⊗sgn)` as an
`S₅`-module (proved in `QOU/BringsSurface/BringH1Standard.lean`); since `S₅` acts
holomorphically, the Hodge star `J` (`J² = −1`) commutes with `S₅` and acts on the
multiplicity space `ℝ² ≅ ℂ` as `i`. Candidate source of the `w₁₂ = i a_u` phase:
"the up 1–2 step is the down step rotated by the Hodge `J`". Not proved here.

## 3. Catalogue

### 3a. What the corpus already has

| Item | Where | Status / tier |
|---|---|---|
| Cleared unitarity, `det V = (D_u³D_d³, 0)`, `J₁₂ = J₂₃`, `sin φ₁` linearity, max at `φ₁ = π/2` | `ComplexSkewCayleyJarlskog.lean` | proved, **standard** (true of any nearest-neighbour Cayley pair; `J₁₂ = J₂₃` is unitarity; real det is the tree/no-flux fact) |
| `ComplexSkewCayleyJarlskogClass` (texture + phase + positivity + `J ≠ 0`) | same, line 725 | conditional, zero instances; `ℤ` witness `(1,2,(1,0),3)` |
| Scored CKM row 746 | `computations/standard_model/ckm_full_3gen_jarlskog_probe.py` | relabelled **Selected** in `docs/audits/2026-12-17-accuracy-conditional-rows-audit.md` |
| `θ̄ = 0` row 631 | `strong_cp_su3_audit.py` | Identification; `z₁₃ ≠ 0` leaks (same audit) — consistent with the flux formula R4 |
| `H¹(Bring) = 2(W⊗sgn)` | `QOU/BringsSurface/BringH1Standard.lean` | proved, standard |
| Even-ladder `k = 1,2,3` generation count | `EvenLeptonLadderS5Equivariance.lean`, `EvenLadderEssentialCurves.lean` | proved test; generation bridge conditional |
| Generic CKM texture algebra, `S₅↓S₄↓S₃` branching | `BringGenerationSplitAndCKMTexture.lean` (#9225; probe numbers scored before a derived basis — treat as unscored) | standard algebra |
| `S₃⊂S₄⊂S₅` Löwdin fibre overlap, `4 = 3⊕1` | `EightfoldWay/BringThreeGenAndPmnsOverlapBridge.lean` (`docs/audits/2026-12-16-bring-ngen3-pmns-overlap-drain.md`) | standard algebra |
| `ζ₅` Jarlskog dichotomy, slot windings `(3,5,7) mod 5 = (3,0,2)` | `EightfoldWay/ChiralQuarkB3SlotNoncommutativityAndJarlskogCp.lean` (#15336) | flagged unchecked by main review #15413; **not built on** here |
| Lead (Dec 4): overlaps = intersection pairing on `H₁(Σ₄) = ℤ⁸` | gap maps 2026-12-04 | open, not attempted before |

### 3b. Attack options (before literature)

A1 abelian `C₅` selection rule on generation charges (graph girth). A2 `S₅`/`A₅`
non-abelian selection (Clebsch zeros of `W⊗W→ρ`). A3 intersection pairing of a chain of
curves on `Σ₄` (a Humphries-type chain has intersection graph a path). A4 Bring
regular-map adjacency (faces/vertices as generation sites). A5 Hodge `J` for the phase.
A6 Gröbner/ILP classification of all textures compatible with a given symmetry.
A7 period-matrix overlaps (`τ_B = τ₀ M`, Riera–Rodríguez) as Yukawa magnitudes.

## 4. Literature search and prior art

Searched (WebSearch, this session): texture zeros from abelian symmetries; NNI from
discrete symmetry; modular `A₅`/`A₅'` flavour incl. quarks; modular texture zeros;
Bring as a modular curve; Cayley/exponential CKM parametrisations; Yukawas from
wavefunction overlaps / theta functions / F-theory; complete texture-zero surveys;
rephasing invariants.

### Prior-art table

| Ref | Covers | In bib? | Where it belongs |
|---|---|---|---|
| Grimus, Joshipura, Lavoura, Tanimoto, *Symmetry realization of texture zeros*, EPJC 36 (2004) 227–232, hep-ph/0405016 | Every texture zero can be enforced by an abelian symmetry; the general method behind §2(b)/R1–R3 | added: `grimus-joshipura-lavoura-tanimoto2004` | conj block + new Lean header; **must cite**: R1–R3 are instances |
| Branco, Emmanuel-Costa, Simões, *Nearest-neighbour interaction from an abelian symmetry and deviations from Hermiticity*, PLB (2010) 62–67, doi 10.1016/j.physletb.2010.05.009, arXiv:1001.5065 | NNI quark texture from `ℤ₄` (minimal; `ℤ₂`, `ℤ₃` fail), 2HDM | added: `branco-emmanuel-costa-simoes2010` (volume not verified) | **must cite**: closest prior art; our `ℤ/3` fails / `ℤ/4` works matches theirs |
| Emmanuel-Costa, Simões, *NNI from a minimal discrete flavour symmetry within SU(5)*, arXiv:1102.3729 | `ℤ₄` NNI in SU(5) GUT | **no** — propose `emmanuel-costa-simoes2011` | remark |
| Braden, Disney-Hogg, *Bring's curve: old and new*, arXiv:2208.13692 | Bring `= X(Γ₀(2)∩Γ(5))`; `Jac ~ E⁴`, `(50a)⁴` over ℚ; genus-2 quotient `= X₀(50)`; period matrix | yes (`braden-disney-hogg-2022`) | cite where Bring's modularity is used; corrects "Bring is X(5)": it is a cubic cover of `X(5)` |
| Novichkov, Penedo, Petcov, Titov, *Modular A₅ symmetry for flavour model building*, JHEP 04 (2019) 174 | level-5 (`Γ₅ ≅ A₅`) modular forms, lepton models | yes | prior art for any "level-5 Yukawa" claim |
| Ding, King, Liu, *Neutrino mass and mixing with A₅ modular symmetry*, PRD 100 (2019) 115005, arXiv:1903.12588 | level-5 lepton models | added: `ding-king-liu2019-a5-modular` | remark |
| Yao, Liu, Ding, *Fermion masses and mixing from the double cover and metaplectic cover of the A₅ modular group*, arXiv:2011.03501 | `A₅'` modular, **includes quark sector / CKM** | added: `yao-liu-ding2021-a5-double-cover` (PRD 103, 095013) | **must cite**: level-5 modular CKM exists; it is a fitted model, not a texture derivation |
| Lu, Liu, Ding, *Modular symmetry origin of texture zeros and quark lepton unification*, PRD 101 (2020) 115020, arXiv:1912.07573 | texture zeros from modular weights (level 3, `T'`); six quark zero patterns; **no** NNI/Fritzsch | added: `lu-liu-ding2020-modular-texture-zeros` | **must cite** next to any modular-texture claim |
| Feruglio, *Are neutrino masses modular forms?* (2017) | modular flavour | yes (`feruglio2017-modular-neutrinos`) | already present |
| Ludl, Grimus, *A complete survey of texture zeros in general and symmetric quark mass matrices*, PLB (2015), arXiv:1501.04942 | exhaustive texture-zero classification (framing c) | added: `ludl-grimus2015-quark-texture-zeros` (volume/pages/DOI not verified) | remark on texture landscape |
| Fritzsch 1977/1979; Fritzsch–Xing 1995, 2000 | nearest-neighbour textures | yes | already cited |
| Jarlskog 1985 | invariant | yes | already |
| Cremades, Ibáñez, Marchesano, hep-th/0302105, hep-th/0404229 | Yukawas as theta-function overlaps (intersecting/magnetised branes) | **no** | prior art for "overlap on a Riemann surface" (A7) |
| Heckman, Vafa, *Flavor hierarchy from F-theory*, arXiv:0811.2417 | Yukawas as local wavefunction overlaps; rank-one + hierarchy | **no** | prior art for A7 |
| Froggatt–Nielsen 1979; Ramond–Roberts–Ross 1993 | abelian charges ⇒ textures/hierarchies | not checked this session (from memory) | remark |
| Zhukovsky–Dattoli, exponential CKM parametrisation, arXiv:1301.5111 | generator (log) parametrisation of CKM | no | remark beside the Cayley parametrisation; no Cayley-specific CKM paper found |

**Verdict on "does modular A₅ already give a CKM texture from a level-5 curve?"** Not
the nearest-neighbour texture. Level-5 modular work (Novichkov et al.; Ding–King–Liu;
Yao–Liu–Ding) fits quark/lepton data with modular-form Yukawas at a fitted modulus `τ`;
modular texture zeros are derived at level 3 (Lu–Liu–Ding) and are block patterns, not
NNI. NNI from an abelian `ℤ₄` is prior art (Branco et al. 2010). The specific combination
here — `C₅ ⊂ Aut(Bring)` with Bring `= X(Γ₀(2)∩Γ(5))` — was not found in the literature.

## 5. Re-ranked attacks (after literature)

1. **A1 abelian `C₅` selection rule** — tractable; run (R1–R5). Now known to be an
   instance of Grimus et al.; the framework content is only the identification of the
   charges and spurion with Bring data.
2. **A1′ which `C₅` charges?** `H^{1,0}(Bring)` restricted to `C₅` has charges
   `{1,2,3,4}` (the four non-trivial characters of the standard rep). With step `±1` the
   charge graph on `{1,2,3,4}` is the `A₄` Dynkin path; any three of the four eigenlines
   form an arithmetic progression in `ℤ/5` (R2) and so give `P₃` for exactly one `±s`.
   Open: a Bring reason to drop one eigenline and to put the spurion in one `C₅` rotation
   plane of `W_ℝ` (the real 2-planes `P₁, P₂` carry charges `±1`, `±2`). Note: the corpus's
   `S₄`-stabiliser `4 = 3⊕1` generation split is **incompatible** with a `C₅` grading
   (`C₅ ∩ S₄ = 1`); a choice is needed (decision for Carl).
3. **A5 Hodge `J` phase** — plausible, needs the period matrix (`τ_B = τ₀ M_S`) on the
   multiplicity space; medium effort, next.
4. **A3 intersection-pairing chain** — a chain of three curves with intersection graph
   `P₃` gives `z₁₃ = 0` from `i(c₁, c₃) = 0`; needs a Bring-equivariant choice of chain.
5. **A2 non-abelian `S₅` Clebsch zeros** — `W` is irreducible, so a generic `S₅`-covariant
   `K` has no zeros; zeros only after breaking to an abelian residual group, which
   reduces to A1.
6. **A7 period/theta overlaps** (Cremades–Ibáñez–Marchesano style) for magnitudes
   `a_u, a_d, c_d` — far; magnitudes are not attacked.
7. **A4 regular-map adjacency** — blocked: no statement in the corpus of which map cells
   are generations.
8. **A6 Gröbner/ILP** — done in the finite form needed (R2 comparisons by `decide`).

## 6. Results (pushed on `claude/sm-cond-ckm-2026-12-18`)

All in `folio/quantum-observable-universe/lean/QOU/StandardModel/CkmCyclicSelectionRuleTexture.lean`
(imports Mathlib `ZMod`, `abel`, and `ComplexSkewCayleyJarlskog`; no `ℝ`/`ℂ`/`Field`; no
sorry; `#print axioms` checked: `propext, Classical.choice, Quot.sound`, the triangle lemma
`propext` only).

- **R1 proved, standard.** `triangle_forces_three_torsion`: in any `AddCommGroup`, three
  pairwise `±s`-adjacent charges force `s = 0 ∨ 3s = 0`. `zmod5_no_triangle` (`decide`).
- **R2 proved, standard.** `zmod5_unique_connecting_step`: every three distinct charges in
  `ℤ/5` have a non-zero step, unique up to sign, making the selection graph connected;
  `zmod5_connected_is_path`; `zmod5_common_adjacency` (two connecting steps have identical
  adjacency). Comparisons: `zmod3_has_triangle`; `zmod4_unique_connecting_step`,
  `zmod4_no_triangle`; `zmod6_no_connecting_step`, `zmod7_no_connecting_step` (charges
  `(0,1,3)`). Among `n = 3…7`, exactly `n = 4, 5` make every injective three-charge set
  connectable and triangle-free — `n = 4` is Branco et al.'s minimal NNI group, `n = 5` is
  the Bring face rotation.
- **R3 proved, standard.** `selection_supported_is_nearest_neighbour`: a selection-supported
  generator with `s ≠ 0` and `1 ≁ 3` equals `skewNearest3 z₁₂ z₂₃` (zero diagonal, `z₁₃ = 0`).
- **R4 proved, standard.** `det_one_add_skew_im_is_triangle_flux`:
  `det(I+K) = (1 + |z₁₂|² + |z₁₃|² + |z₂₃|², 2 Im(z₁₃ · conj(z₁₂ z₂₃)))`;
  `det_one_add_nearest_is_real`. Explains the corpus's `θ̄_tree = 0` and the row-631 leak.
- **R5 conditional, framework.** `CyclicSpurionTextureBridge` (zero instances; integer
  consistency witness `cyclicSpurionTextureBridge_consistent_int` at the class's own `ℤ`
  point) ⇒ `cyclic_spurion_bridge_gives_common_texture`: both sectors nearest-neighbour in
  a common ordering. The premise is now: *distinct `ℤ/5` generation charges and one common
  spurion step with all hops non-zero* — strictly weaker-looking than "assume Fritzsch–Xing",
  but not yet derived from Bring. **Not derived:** the phase `w₁₂ = i a_u`, positivity of
  `a_d, c_d`, the magnitudes.
- **Side observation (not built on).** #15336's slot charges `(3,0,2) mod 5` form an AP with
  step `±2` and middle = generation 2, so with a `±2` spurion they also give the
  nearest-neighbour path — but charge 0 is the trivial `C₅` character, which is not in
  `H^{1,0}(Bring)`; and #15336 is flagged unchecked by #15413.

Not changed: the conjecture block, the class, any `.ts`/`.md` content, ACCURACY rows.
The new Lean module is imported from `QOU.lean`; no content block references it yet.

## 6b. Second round (after the 14:32Z tap): three lines, spurion plane, Hodge phase

Preregistered in the coordinator's request (top re-ranked item); no probe against data, so
nothing to score. Same Lean file, §6–§7.

- **R6 proved, standard: no-go for an `A₅`-natural triple.** `zmod5_no_negation_stable_triple`:
  no three distinct non-zero charges of `ℤ/5` are closed under `x ↦ −x`. The map `x ↦ −x` on
  `C₅`-characters is induced by the reflection of `D₅ = N_{A₅}(C₅)` and by complex conjugation.
  So any choice of three `C₅` lines of `W = H^{1,0}(Bring)` breaks `D₅` and is not real. A
  symmetry-only reason to keep three of the four lines does not exist; it must come from
  something that breaks `D₅` (e.g. the orientation / hypercharge sign the corpus already ties to
  Bring, `prop:hypercharge-sign-is-bring-orientation`), or the generations are not `C₅` lines.
- **R7 proved, standard: the two choices are one.** `zmod5_dropped_charge_is_step`: dropping the
  line of charge `d` keeps `2d, 3d, 4d`; the selection graph is connected for step `t` iff
  `t = ±d`, and it is the path `2d — 3d — 4d`. So "which three lines" and "which spurion plane"
  are the same choice: the spurion lives in the real plane `P_{±d}` of the dropped line.
  Reading (framework, not proved): `W = 3 generations ⊕ 1 spurion line`.
  `zmod5_unit_scaling_adj`: multiplication by units (`N_{S₅}(C₅) = F₂₀`) preserves adjacency,
  so the four choices of `d` give one texture up to `S₅`. No free parameter is left in the
  texture once the `C₅`-line premise is granted.
- **R8 conditional, framework: the `i` from the Hodge star.**
  `hodge_projection_intertwines_J` (standard): the projection `H¹(Σ;ℝ) → H^{1,0}` turns the Hodge
  `J` into multiplication by `i`. `HodgeDualSpurionBridge` (zero instances): hops are real
  Clebsches times one spurion per sector (what a single-charge `C₅` spurion gives), the down
  spurion is real positive (gauge), and the up spurion is the Hodge dual of the down spurion.
  `hodge_dual_spurion_gives_phase_shape`: then `w₁₂ = i a_u` (`a_u > 0`), `a_d, c_d > 0`, and
  also `w₂₃ = i c_u`. This is sharper than the conjecture, which leaves `w₂₃` free; the
  conjecture's own integer witness (`w₂₃ = 1`) is outside the Hodge sub-case.
  `complexSkewCayley_hodge_subcase_consistent_int`: the sub-case point `(1, 2, (0,1), 3)`
  satisfies the class, plaquette `−96768 ≠ 0`. `real_spurions_no_cp`: with both spurions real
  the plaquette vanishes, so in this route all CP violation comes from the Hodge `i`.
  Exact sympy check (not a probe against data): with a uniform relative phase `φ` on both links
  the plaquette is `sin φ` times a polynomial that is not linear in `sin φ`; the
  `φ = π/2` maximum proved in the existing file for the `w₂₃ = 0` gauge is **not** claimed for
  the Hodge sub-case.
- **Structural remark (standard).** `K_u ∈ i·Sym(3)`, `K_d ∈ 𝔰𝔬(3)` is the Cartan decomposition
  of `𝔲(3)` for `U(3)/O(3)`: `U_u` is a symmetric unitary and `U_d` real orthogonal, and every
  unitary factors that way. So the Hodge-dual premise constrains the texture and phases, not `V`
  in general.
- **Still open.** Why the generations are three `C₅` lines of `H^{1,0}` and why the up spurion
  is `⋆` of the down one. Both are named hypotheses with zero instances; neither is derived.
  The magnitudes `a_u, a_d, c_u, c_d` are not attacked.

Decision for Carl added by this round: whether "up spurion = Hodge dual of down spurion" is an
acceptable identification to state, tied to the corpus's orientation-reversal reading of
hypercharge.

## 7. Decisions only Carl can make

1. Whether the generation basis is graded by the Bring face rotation `C₅` (needed for R5)
   or by the `S₄` stabiliser (`4 = 3⊕1`, used in the PMNS drain) — they are incompatible.
2. Whether to restate `conj:common-scale-skew-cayley-ckm-texture` so its premise is the
   `C₅` spurion bridge (R5) plus the phase, with the texture as a theorem (math PR, needs
   a tap).
3. (Bib entries: done after the 14:32Z "Open both PRs" tap.) Whether to correct any corpus
   wording that calls Bring "X(5)" (it is `X(Γ₀(2)∩Γ(5))`, a cubic cover of `X(5)`).
4. Whether to state `HodgeDualSpurionBridge` (up spurion = Hodge dual of down) as an
   identification, and whether to accept `W = 3 generations ⊕ 1 spurion line` (R7) as the
   generation premise, given R6 shows no `A₅` symmetry picks the three lines.

## Sources

- https://arxiv.org/abs/hep-ph/0405016
- https://ar5iv.arxiv.org/html/1001.5065
- https://arxiv.org/pdf/1102.3729
- https://arxiv.org/pdf/2208.13692
- https://arxiv.org/abs/1812.02158
- https://arxiv.org/pdf/1903.12588
- https://arxiv.org/pdf/2011.03501
- https://arxiv.org/pdf/1912.07573
- https://arxiv.org/pdf/1501.04942
- https://arxiv.org/abs/hep-th/0302105
- https://arxiv.org/abs/hep-th/0404229
- https://arxiv.org/abs/0811.2417
- https://arxiv.org/pdf/1301.5111
