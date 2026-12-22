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

## 6c. Third round (after the 18:36Z tap "Name both, keep attacking")

Owner card 2026-12-18 18:36Z (`cmsg_01CLiYvjTLE97k3bqmy2GDQMXcU61QyDe8vsAcKaoXoAKu`), verbatim
option *"Name both, keep attacking"*. Both premises are now named conjectures with beans:
`conj:ckm-hodge-dual-coupling` (class `HodgeDualSpurionBridge`, bean `qou-jyhx`) and
`conj:ckm-three-plus-one-lines` (new class `ThreePlusOneLinesPremise`, bean `qou-juqp`), placed
after `conj:common-scale-skew-cayley-ckm-texture`, which now `uses` both. No probe was run against
data, so nothing is preregistered or scored. Lean: same file, §8–§9; axioms
`propext, Classical.choice, Quot.sound`; no proof holes.

**Literature (this round).** CP in modular flavour models: generalised CP acts on the modulus as
`τ ↦ −τ̄`, and the modulus is the only source of CP violation (Novichkov, Penedo, Petcov, Titov,
JHEP 07 (2019) 165, arXiv:1905.11970; arXiv:1910.11553, authors not checked). The Siegel (higher-genus,
period-matrix) version, CP as `Ω ↦ −Ω̄` on the Siegel upper half space: Ding, Feruglio, Liu,
*CP symmetry and symplectic modular invariance*, SciPost Phys. 10, 133 (2021), arXiv:2102.06716
(title, authors and journal verified on the arXiv abstract page; the explicit form `Ω ↦ −Ω̄` is the standard extension of `τ ↦ −τ̄` and was not checked in the full text);
Baur, Kade, Nilles, Ramos-Sánchez, Vaudrevange, *Siegel modular flavor group and CP from string
theory*, arXiv:2012.09586. Four generations under `A₅` / binary icosahedral with the quartet split
`4 → 1 ⊕ 3` by an `A₄`-breaking scalar: Chen, Kephart, Yuan, arXiv:1110.6233 (the closest prior art
to "three-plus-one"; there the split comes from a vev, not from a `C₅` grading). No paper found that
puts flavour on Bring's curve, or derives a CP phase from the Hodge star of a fixed curve.
Consequence for us: Bring's curve is defined over `ℚ`, so its period matrix is a CP-conserving point
in the Ding–Feruglio–Liu sense. Spontaneous CP violation from the modulus is not available; CP
violation has to come from how the two sectors use the cohomology, which is what the Hodge-dual
premise says.

- **R9 proved, standard: CP-parity dichotomy (Hodge-dual premise reduced).**
  `holomorphic_definite_cp_parity`: on the `S₅`-multiplicity plane of `H¹(Bring; ℝ)` (`J` the
  rotation, the real structure `σ` a reflection `(a, b; b, −a)`, `a² + b² = 1`; `σ` exists because
  Bring's equations are real and `S₅`-symmetric, and it anticommutes with `J`), a map commuting with
  `J` and of definite `σ`-parity is a scalar (even) or a multiple of `J` (odd).
  `cp_even_map_gives_no_cp`: the even case gives real couplings and plaquette `0`. So the premise is
  **equivalent** to: the down→up map is `S₅`-equivariant, holomorphic, CP-odd, non-zero. The open
  content shrinks to "why CP-odd". Not a derivation: a CP-odd relating map is still assumed.
- **R10 proved (arithmetic) + standard argument: the coupling line is a marked fixed point.**
  The face rotation `C₅` has exactly four fixed points (Riemann–Hurwitz `6 = 5(2·0 − 2) + 4r`,
  `r = 4`; they are the centres of the `24/6 = 4` pentagons it stabilises). `N_{S₅}(C₅)` acts by
  holomorphic maps, maps these points to one another and multiplies the tangent character by every
  unit, and `zmod5_doubling_orbit_full` gives one orbit of size 4. So the tangent characters are
  `1, 2, 3, 4` once each, in bijection with the four `C₅` lines of `H^{1,0}`. Marking the coupling
  line = marking one of the four `C₅`-fixed face centres. `zmod5_units_simply_transitive`: the mark
  has stabiliser `C₅` in `N_{S₅}(C₅)`; `zmod5_negation_does_not_mark`: an orientation-type bit
  (`x ↦ −x`) leaves two choices, and the doubling class (odd permutations of `S₅`) must also be
  broken. Sharpens R6: two bits, not one, must come from outside `Aut(Bring)`. The geometric part
  (fixed-point count, tangent equivariance) is argued, not formalised.
- **R11 proved, conditional: the two premises together.** `three_plus_one_gives_common_texture`
  (no hop non-vanishing assumed, unlike `CyclicSpurionTextureBridge`),
  `three_plus_one_coupling_iff_connects` (given the lines, "coupling-line charge" = "charged and
  connecting"), `three_plus_one_and_hodge_dual_give_ckm_shape`: texture, phase `w₁₂ = i a_u` and
  positivity of `ComplexSkewCayleyJarlskogClass`; the `J ≠ 0` field and the magnitudes are not
  derived. Witness `threePlusOneLinesPremise_consistent` (charges `(2,3,4)`, `d = s = 1`).
- **Observability axiom / fibre rank `n = 2` (owner ruling 18:47Z, relayed; another thread adds
  the axiom).** Checked: no bearing found on either premise. The Hodge premise lives on the
  2-dimensional multiplicity plane of `H¹(Bring; ℝ)`, whose rank 2 is `H^{1,0} ⊕ H^{0,1}` (Hodge
  theory on any curve), not the fibre `τ(V) ≅ R²`. Identifying the two would be a new
  identification, not made here. (For an antisymmetric pairing `E` on `R²`, `U_* = E^{−T}E = −1`, not
  `J`, so the fibre's modular tick does not supply the Hodge `i` either.) The three-plus-one premise
  is about the four `C₅` characters of the genus-4 `H^{1,0}`; `n = 2` does not touch it.
  Not cited in any block until the axiom is on main.

## 6d. Fourth round (after the 19:31Z tap "Restate as CP-odd map"): why CP-odd?

Owner card 2026-12-18 19:31Z (`cmsg_01CLiYvjTLE97k3bqmy2GDQMLqTFhQ8GaBC1Yv5ig1Pujk`), verbatim
option *"Restate as CP-odd map"*. `conj:ckm-hodge-dual-coupling` now says the down→up coupling
map is `S₅`-equivariant, holomorphic, CP-odd and non-zero. `lean.ref` points to the new
zero-instance class `CpOddHolomorphicCouplingMap`. `cpOddCouplingMap_iff_hodgeDualSpurionBridge`
proves the new form equivalent to the old Hodge-dual bridge (R9 as an equivalence);
`cp_odd_coupling_map_gives_phase_shape`; witness `cpOddHolomorphicCouplingMap_consistent_int`.
The old wording went to fsh-guts at `retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-2026-12-18`
(fsh-guts commit `faa8407dee`). No probe ran against data.

**Literature.**
- Chen, Fallbacher, Mahanthappa, Ratz, Trautner, *CP Violation from Finite Groups*, arXiv:1402.0507
  (title and authors verified; journal not verified). They classify finite groups by the twisted
  Frobenius–Schur indicator. Type I groups (e.g. `Δ(27)`) force CP violation from group theory
  alone. `A₅` is type II A: a CP with real Clebsch–Gordan coefficients exists. So the flavour
  group of Bring's curve gives no group-theoretic origin of CP violation. Added as bib entry
  `chen-fallbacher-mahanthappa-ratz-trautner2014` and cited in the block. The review by Chen and
  Ratz, arXiv:1903.00792, says the same thing.
- Generalised CP with modular symmetry: Novichkov et al. arXiv:1905.11970; Ding, Feruglio, Liu
  arXiv:2102.06716; Baur et al. arXiv:2012.09586 (§6c). There the CP violation comes from a
  modulus away from the CP-conserving locus. Bring's curve is defined over `ℚ`, so its modulus is
  CP-conserving.
- Branco, Gerard, Grimus, *Geometrical T-violation* (PLB 1984; not fetched this round) and
  de Medeiros Varzielas et al., *Fermion mixing with geometrical CP violation*, arXiv:1302.3991
  (title from the search listing only). In these papers the phases are fixed by the symmetry
  ("calculable phases") through a vev. This is the nearest prior art for a phase of exactly `π/2`
  set by structure rather than fitted.

**R12 proved, standard: invariance under `Aut^±(Bring)` forces CP-even.**
- `reflection_sq`: `σ² = 1`.
- `cp_parity_iff_conj`: CP-odd ⇔ `σXσ = −X`, and CP-even ⇔ `σXσ = X`.
- `sigma_invariant_holomorphic_is_scalar`: a holomorphic map invariant under conjugation by `σ`
  is a scalar, and it is zero if it is also CP-odd.

`Aut^±(Bring) = S₅ × ⟨σ⟩`, with `σ` central because the equations are real and `S₅`-symmetric.
So a coupling map invariant under every holomorphic and antiholomorphic automorphism is CP-even
and gives no CP violation. A non-zero CP-odd map carries the **orientation character**
`Aut^± → {±1}`, the way a pseudo-scalar does. The same parity holds for every generalised CP
`σg` with `g ∈ S₅`, because an `S₅`-equivariant map has the same parity under each of them (an
argument, not in Lean).

**Verdict.** This is a sharp no-go for a symmetry-only derivation: no `Aut^±(Bring)`-invariant
datum, and no choice of generalised CP, makes the map CP-odd. A derivation needs an
orientation-odd datum of the framework that the up/down distinction carries. The corpus already
ties the hypercharge sign to Bring's orientation (`prop:hypercharge-sign-is-bring-orientation`).
Up and down quarks differ in weak isospin and hypercharge, so the open step is now precise:

> Show that the map from the down coupling to the up coupling is built from an
> orientation-odd quantity, for example the hypercharge sign or the `I₃` flip read through
> `prop:hypercharge-sign-is-bring-orientation`.

I did not attempt that step this round. It needs a statement of how the up/down flip acts on
`H¹`, which the corpus does not have.

**Candidate card for Carl, later.**
- (A, recommended) Try the orientation route: state "the up/down flip is orientation-odd on `H¹`"
  as the remaining premise, tied to the hypercharge-sign proposition.
- (B) Keep the CP-odd map as the premise and stop here.
- (C) Look for a type-I group inside the framework's flavour data (`A₅` and `S₅` are not type I).

## 6e. Fifth round (after the 19:52Z tap "Orientation-odd flip premise")

Owner card 2026-12-18 19:52Z (`cmsg_01CLiYvjTLE97k3bqmy2GDQMMAMXWU7SnAM2tjPhAnBeb6`), verbatim option
*"Orientation-odd flip premise"*. `conj:ckm-hodge-dual-coupling` now has one remaining premise:
the up/down flip `X` on the `S₅`-multiplicity plane of `H¹(Bring)` carries the orientation character
of `S₅ × ⟨c⟩` (`σXσ = −X`). The block cites `prop:hypercharge-sign-is-bring-orientation`. Its
`lean.ref` points to the new zero-instance class `OrientationOddFlipPremise` (Lean §12). Holomorphy
and non-vanishing stay explicit fields, because `orientation_odd_not_holomorphic_example` shows that
`σJ` is orientation-odd, non-zero and antiholomorphic. No probe ran against data.

Proved in Lean:
- `orientationOddFlip_iff_cpOddCouplingMap`: the new class is equivalent to the 19:31Z CP-odd class
  with the same data, and therefore to the Hodge-dual bridge (`cpOddCouplingMap_iff_hodgeDualSpurionBridge`).
- `orientation_odd_flip_gives_phase_shape`: `X = rJ`, `w₁₂ = i a_u`, `w₂₃ = i c_u`, and positive
  down hops.
- `orientation_odd_exchanges_copies`: an orientation-odd map swaps the `σ = ±1` lines, which are
  the copies `[2,1,1,1]^±` of the corpus.
- `plaquette_odd_under_orientation_flip`: `i ↦ −i` on the up steps negates the Jarlskog plaquette.
- Sibling `weak_swap_is_orientation_paired`: the corpus fact, see below.
- Axioms: `propext, Classical.choice, Quot.sound` or a subset. No proof holes.

**Does the corpus fix how the up/down flip acts on `H¹`? Partly. There is a derivation of one half
and a no-go for the other.**

1. **Derived (the flip element is orientation-reversing).** Read the up/down flip as the swap
   `(34)` of the two weak strands; in the corpus charge vector `Y = (−2,−2,−2,3,3)` these are
   strands 3 and 4.
   - `(34)` is odd: `Perm.sign (swap 3 4) = −1`.
   - In the reflection-odd copy, which the corpus selects so that hypercharge keeps its colour and
     isospin symmetry, `((34), c)` fixes `Y` and `((34), 1)` sends it to `−Y`
     (`minus_copy_restores_colour_isospin`, `minus_copy_odd_flips`).
   - So as an isometry of the surface the up/down flip is `((34), c)`. It reverses orientation, and
     its orientation character is `−1`.
   - Lean: sibling `weak_swap_is_orientation_paired`.
   - The reading "up/down flip = weak-strand swap" is the corpus's own isospin swap, not a new
     identification.
2. **No-go (the element does not produce the coupling map).**
   - On the multiplicity plane `((34), c)` acts as `σ` itself. The `S₅` part acts on `W`, not on
     the plane.
   - The holomorphic map it induces is `σ·σ = 1` (`reflection_sq`), which is CP-even and gives no CP
     violation (`cp_even_map_gives_no_cp`).
   - More generally, `sigma_invariant_holomorphic_is_scalar` (§11): a coupling map invariant under
     the isometries is CP-even.
   - So the corpus result fixes the flip's orientation character, but not that the coupling map
     **transforms** by that character, `Φ X Φ⁻¹ = χ(Φ) X` (pseudo-scalar covariance). With
     `χ(Φ) = −1` from point 1, that covariance gives `σXσ = −X`, i.e. the premise. The covariance
     is the remaining step. It is not derived, and the corpus has no statement of how couplings
     transform under isometries.
3. **Sibling S7's claim (relayed by the hub; docs-only PR #15589, not on main): checked and holds
   for the part my Lean covers.**
   - Conditional on the conjecture, the CP-odd coupling is `rJ`, and `J` anticommutes with `σ`.
   - Flipping the orientation bit (`rJ ↦ −rJ`) negates the plaquette:
     `plaquette_odd_under_orientation_flip`, new.
   - `c` negates `Y` in the reflection-odd copy (`minus_copy_c_flips`, corpus).
   - So `κ = sign(J_CKM)·sign(Y)` is invariant under the orientation bit: `C`-invariant; value
     open. Its value depends on the coupling magnitudes, so it is not a derived relative sign
     (correction 2026-12-18 from siblings S4/S7, PR #15493; ledger fix PR #15627).
   - S7's further statement that "χ does not act" (no `q` on `H¹(Bring)`) uses their `χ`, which my
     files do not formalise. I did not check it.
   - The block's narrative states the relative-sign consequence in words and does not cite #15589
     until it is on main.

**Verdict.** The orientation-odd premise is now one precise step from the corpus: that the
down→up coupling map transforms as a pseudo-scalar under the orientation-reversing up/down isometry
`((34), c)`, whose orientation character is already fixed (−1). A derivation needs a statement of
how couplings transform under isometries of Bring's surface. That would be new framework content,
not a consequence of the axioms or definitions in the corpus, so I stopped there as instructed.
Core definitions, axioms and master parameters are unchanged.

**Candidate card for Carl, later.**
- (A, recommended) State "couplings between sectors transform by the character of the isometry
  that relates the sectors" as the framework's coupling-covariance rule, a new named premise, and
  derive `σXσ = −X` from it and point 1.
- (B) Keep the orientation-odd flip as the premise.
- (C) Look for the covariance in the vacuum-ring formalism, i.e. how `τ` acts on maps between
  sectors.

## 6f. Sixth round (after the 20:19Z tap "Seek covariance in vacuum ring")

Owner card 2026-12-18 20:19Z (`cmsg_01CLiYvjTLE97k3bqmy2GDQM6rugsXXLeo7mjNCHhu3p8r`), verbatim
option *"Seek covariance in vacuum ring"*. The task was to derive the covariance rule
`ΦXΦ⁻¹ = χ(Φ)X` (§6e) inside the vacuum-ring formalism before naming any new premise. No premise
was named, and the conjecture statement is unchanged. The Noetherian observability axiom
(condition 3(b) of `def:quantum-observable-universe`, PR #15560) is on main. I checked this with
`git log origin/main` before using rank 2 here. No probe ran against data.

**Literature.**
- Alev–Chamarie, *Dérivations et automorphismes de quelques algèbres quantiques*, Comm. Algebra 20
  (1992) 1787–1802, Prop. 1.4.4. For `q ≠ ±1` the automorphisms of the quantum plane are the
  diagonal torus `(k*)²`. Metadata comes from the citation in de Santana et al.,
  arXiv:2505.19295 (*On isotropy groups of quantum plane*); I did not fetch the original.
- Alvarez–Vivas, J. Algebra 424 (2015) 540–552, Thm A: `k_q[x,y] ≅ k_{q₁}[x,y]` iff
  `q₁ ∈ {q, q⁻¹}`. Swapping the generators gives the `q ↔ q⁻¹` isomorphism. Also cited via
  arXiv:2505.19295.
- Ng–Schauenburg, *Higher Frobenius–Schur indicators for pivotal categories*, arXiv:math/0503167
  (Contemp. Math. 441). Background for the sign that orientation reversal (the pivotal dual)
  puts on `Hom(1, V ⊗ V)`. Only the abstract was read.

**Set-up (standard).** At rank two the vacuum ring is the quantum plane with duality matrix
`E_s = (0, 1; −s, 0)`, where `s = q⁻¹` as in `prop:transcription-fibre-rank-two`.
- A linear map `X` of `τ(V) ≅ R²` pulls `τ(coev)` back to `XᵀEX`.
- Reversing the orientation of the cup replaces `τ(coev)` by its transpose: `A_{Eᵀ} = A_E^op`,
  the mirror `q ↦ q⁻¹`.
- So the orientation character of a map is intrinsic to the vacuum ring:
  - `χ = +1` when `XᵀEX ∝ E`, an automorphism;
  - `χ = −1` when `XᵀEX ∝ Eᵀ`, an isomorphism onto the mirror.
- This is the vacuum-ring meaning of `ΦXΦ⁻¹ = χ(Φ)X`. No representation of `Aut^±(Bring)` is
  needed to define it.

**R13 proved, standard (Lean §13).**
- `hodgeJ_mirrors_coev`: `Jᵀ E_s J = −E_sᵀ` for every `s`. The rotation `J` (`J² = −1`) maps
  the quantum vacuum ring onto its mirror, so it has character `−1`.
- `holomorphic_vacuum_morphism_dichotomy`: for `0 < s ≠ 1`, a map `p + rJ` is an automorphism
  only if `r = 0` (scalar), and a mirror map only if `p = 0` (`X = rJ`).
- `classical_point_mixes`: at `s = 1`, `1 + J` is an automorphism up to `2`. So the dichotomy
  needs `q ≠ ±1`.
- Axioms: `hodgeJ_mirrors_coev` uses `propext` only; the other two use
  `propext, Classical.choice, Quot.sound`. No proof holes.
- These are the holomorphic part of Alev–Chamarie plus the swap isomorphism, proved directly over
  a `CommRing` (the dichotomy over a strictly ordered one).

**What is derived.**
- At `q ≠ ±1` the parity is no longer a choice. Any holomorphic map that respects the rank-two
  vacuum ring, sending it to itself or to its mirror, has a definite orientation character.
- The even case is a scalar, which gives no CP violation (`cp_even_map_gives_no_cp`).
- The odd case is `rJ`, the Hodge-dual coupling (`orientationOddFlip_iff_cpOddCouplingMap`,
  `cpOddCouplingMap_iff_hodgeDualSpurionBridge`).
- The odd character is exactly "maps the vacuum ring to its mirror", which is how an
  orientation-reversing isometry acts on `τ(coev)`.
- §6e point 1 already derived that the up/down flip is orientation-reversing (the pair `((34), c)`).
- So the covariance rule of §6e is no longer an independent rule. In the vacuum ring it follows
  from asking that the down→up coupling map be the `τ`-image of the up/down flip, a morphism from
  the vacuum ring onto its orientation reversal.
- At the classical point `q = 1` this fails (`classical_point_mixes`). The quantum deformation
  `q ≠ ±1`, together with the observability axiom (rank 2), is what makes the CKM phase exactly
  `π/2` in this route.

**What is not derived (no-go of the formalism as it stands).**
1. The vacuum ring does not say that the down→up coupling is the `τ`-image of the flip isometry
   `((34), c)` acting on `τ(V)`. The corpus has no functor from isometries of Bring's curve to
   maps of `τ(V)`.
2. It does not say that the rotation `J` on `τ(V)`, the canonical mirror map, is the Hodge star
   on the multiplicity plane of `H¹(Bring)`. That identification of the rank-two fibre with the
   multiplicity plane is still not made; §6c flagged it.

Both are statements about how Bring's cohomology maps to the vacuum ring. Neither is a
consequence of the current axioms or definitions, so I stopped there.

**Statement change to put on a card (not made).** `conj:ckm-hodge-dual-coupling` could be
restated over the vacuum ring:

> The down→up coupling is a holomorphic map of the rank-two fibre `τ(V)` that carries the vacuum
> ring onto its orientation reversal (`XᵀE_sX ∝ E_sᵀ`).

With `q ≠ ±1` this implies `X = rJ` by R13. The current premise names `σ` and `H¹(Bring)`. This
form names only the vacuum ring, so it obeys the owner's 2026-12-18 rule that statements not
needing observability are stated in the vacuum-ring formalism. It uses rank 2, hence the
observability axiom. The open bridges are (1) and (2) above.

**Note on the relative sign.** Sibling S7's PR #15589 (at bfacc61) confirms the `C`-invariant tie of
§6e point 3. Their `χ` is the bar involution, which sends `q ↦ q⁻¹` and `K ↦ K⁻¹` together and so
preserves every weight space (Lusztig, *Introduction to Quantum Groups*, §1.2.12). The `T₃` order is
therefore `χ`-even, hypercharge stays on `C`, and `κ = sign(J_CKM)·sign(Y)` is `C`-invariant; value
open (it depends on the coupling magnitudes; correction from S4/S7, PR #15493, ledger fix #15627). I have not
checked whether the vacuum-ring mirror of §6f (transposing `τ(coev)`) coincides with that bar
involution.

## 6g. Seventh round: sibling S5's ladder, the `S₄` singlet, and the NNI basis caveat

Source: sibling S5, branch `claude/ckm-linking-charge-ladder-2026-12-18` (stacked on #15461, head
`81055748ee`), Lean `QOU/StandardModel/CkmLinkingChargeLadder.lean`, audit
`docs/audits/2026-12-18-s5-ckm-linking-charge-ladder.md`. Recorded here as their result; I have
read the theorem statements on their branch but not rebuilt their file.

1. **Ladder (bears on `conj:ckm-three-plus-one-lines`, bean qou-juqp).** Assume that the `C₅`
   charge of the torus link `T(2,2k)` is additive in the linking number (zero-instance class
   `LinkingChargeBridge`), and assume S5's `EquivariantGenerationBridge`. Then
   `ThreePlusOneLinesPremise` follows (`linking_charge_gives_three_plus_one`,
   `linking_charge_gives_texture`). The coupling line is rung `k = 4` (`T(2,8)`,
   `coupling_rung_unique`), and `q₂ = 3d` is generation 2
   (`linking_charge_middle_is_generation_two`). The converse also holds
   (`three_plus_one_middle_is_ladder`): every three-plus-one configuration with `q₂ = 3d` is a
   ladder `(u, 2u, 3u)` with `u = −d` (or its reverse). So, among configurations with
   `q₂ = 3d`, the premise is equivalent to a linking-number charge assignment. The new open
   input is `LinkingChargeBridge` itself.
2. **`S₄` singlet (answers decision 1).** The `S₄`-invariant vector is the sum of the four
   non-trivial `C₅` lines with coefficient 1 each (`s4_singlet_is_sum_of_c5_lines`, over a
   commutative ring with `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`). So the `S₄` grading marks no `C₅` line
   (`s4_c5_joint_stabiliser_marks_no_line`): the two gradings are mutually unbiased, not
   alternative choices of the same marking. The selection rule R5 needs the `C₅` grading;
   the `S₄` stabiliser grading of the PMNS drain cannot supply the marked line. Decision 1 is
   therefore answered: the CKM texture uses the `C₅` grading.
3. **Basis caveat (Branco–Lavoura–Mota 1989).** With fewer than five generations, arbitrary
   Yukawa couplings always admit a weak basis of nearest-neighbour form (Branco, Lavoura, Mota,
   Phys. Rev. D 39 (1989) 3443, doi:10.1103/PhysRevD.39.3443; verified by web search and the
   Scilit record, 2026-12-18). So `z₁₃ = 0` alone is a basis choice with no physical content.
   The content of the `ℤ/5` rule is that it fixes this basis, together with the phase
   `w₁₂ = i a_u` and the positivity of `a_d, c_d`. One caveat sentence and the citation were
   added to `conj:common-scale-skew-cayley-ckm-texture`; the statement is unchanged.

## 6h. Eighth round (after the 20:56:57Z tap "Restate over the vacuum ring")

Card `cmsg_01CLiYvjTLE97k3bqmy2GDQMPNPUr9rhiJxgipmn4ugEPF`. Branch
`claude/sm-cond-ckm-vacuum-ring-2026-12-18` (from origin/main after #15461 merged). Prose calls
`R⟨τ(V)⟩/(τ(coev))` the vacuum algebra `Vac(V)` (owner naming ruling 2026-12-18 19:15Z, relayed;
`QOU/Core/VacuumAlgebra.lean` is not on main yet, so nothing imports it).

1. **Restatement.** `conj:ckm-hodge-dual-coupling` now states: for `q ≠ ±1` (`0 < s ≠ 1`), the
   down→up coupling `X` is a holomorphic map of `τ(V)` (`XJ = JX`) carrying `Vac(V)` onto its
   orientation reversal (`Xᵀ E_s X = μ E_sᵀ`). Lean: zero-instance class
   `VacuumMirrorCouplingPremise` (§14 of `CkmCyclicSelectionRuleTexture.lean`); `lean.ref` points
   at it. Old wording retired to fsh-guts
   `retired-blocks/appendix-standard-model/ckm-hodge-dual-coupling-orientation-odd-2026-12-18`
   (commit 2c0010fa45).
2. **Implication proved.** `vacuumMirrorCoupling_gives_orientationOddFlip`: the premise implies
   `OrientationOddFlipPremise`. Holomorphy gives `X = p + rJ` (`holomorphic_eq_mk`); the mirror
   condition and R13 (`holomorphic_vacuum_morphism_dichotomy`) give `p = 0`; and `rJ` is
   orientation-odd for every reflection `σ = (a, b; b, −a)` with `a² + b² = 1`
   (`multJ_orientation_odd`). The converse `orientationOddFlip_gives_vacuumMirrorCoupling` holds
   with `μ = −r²`. So the two premises are equivalent at every deformed point.
   `vacuum_mirror_coupling_gives_phase_shape` gives the phase and positivity;
   `vacuumMirrorCouplingPremise_consistent_int` is a witness at `s = 2`, `X = J`.
3. **Data the implication still needs (explicit fields).** The real structure `σ` (`a² + b² = 1`)
   does not live in `Vac(V)`. It is the interpretation step "τ(V) is the `S₅`-multiplicity plane of
   `H¹(Bring)`, `J` the Hodge star, `c` acting as `σ`", stated in the block (bridge 2, bean
   qou-89sw). The orientation, positivity and hop fields are as before. Bridge 1 (a map from Bring
   isometries to maps of `τ(V)`) is bean qou-cfkj.
4. **Correction (κ).** `κ = sign(J_CKM)·sign(Y)` is `C`-invariant; value open. Its value depends on
   the coupling magnitudes, so it is not a derived relative sign (siblings S4/S7, PR #15493; ledger
   fix PR #15627). Fixed in the block sentence, §6e point 3 and the §6f note.

## 7. Decisions only Carl can make

1. (Answered, §6g, sibling S5: the `S₄` singlet is the sum of the four `C₅` lines, so `S₄`
   marks no line; the CKM texture uses the `C₅` grading.) Was: whether the generation basis is
   graded by `C₅` or by the `S₄` stabiliser.
2. Whether to restate `conj:common-scale-skew-cayley-ckm-texture` so its premise is the
   `C₅` spurion bridge (R5) plus the phase, with the texture as a theorem (math PR, needs
   a tap).
3. (Bib entries: done after the 14:32Z "Open both PRs" tap.) Whether to correct any corpus
   wording that calls Bring "X(5)" (it is `X(Γ₀(2)∩Γ(5))`, a cubic cover of `X(5)`).
4. (Decided 18:36Z, "Name both, keep attacking": both stated as named conjectures, §6c.)
5. (Decided 19:31Z, "Restate as CP-odd map", §6d.) Still open: whether any corpus datum marks one
   of the four `C₅`-fixed face centres (R10).
6. (Decided 19:52Z, "Orientation-odd flip premise", §6e.)
7. (20:19Z "Seek covariance in vacuum ring", §6f: covariance reduced to the vacuum-ring mirror
   character; no premise named.)
8. (Decided 20:56:57Z, "Restate over the vacuum ring", §6h.) The identification of the rank-two
   fibre with the `H¹` multiplicity plane is a stated interpretation step (bean qou-89sw).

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
- https://arxiv.org/abs/1905.11970
- https://arxiv.org/pdf/1910.11553
- https://arxiv.org/abs/2102.06716
- https://arxiv.org/pdf/2012.09586
- https://ar5iv.arxiv.org/html/1110.6233
- https://arxiv.org/pdf/1402.0507
- https://ar5iv.labs.arxiv.org/html/1903.00792
- https://arxiv.org/pdf/1302.3991
- https://arxiv.org/html/2505.19295v3
- https://arxiv.org/abs/math/0503167
- https://scilit.com/publications/bc778ff7c9555b1d49326a30b4303af0 (Branco–Lavoura–Mota 1989)
