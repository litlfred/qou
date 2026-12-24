# Reformulating axioms 3 to 5 of the quantum observable universe, and what depends on them (2026-12-06)

Scope (a). A proposal for the owner. **No axiom text is changed here** (ask-owner rule); only the three rank-count sentences already corrected in PR 12550. Builds on `2026-12-06-weak-doublet-rank-derivation.md`.
Owner answer, 2026-12-06 17:20Z: axiom 3 is read as the **Lie-algebra-type adjoint**. That matches the corpus's own use (`fluid-dynamics/observability-in-fluid-context.md`: `H^0(M, Ad(P)) = 0` with `Ad(P) = P x_G g`).

## Axiom 3 (observability), Lie reading
`Ad V := End(V) minus 1`, so `Hom(1, Ad V) = 0` says `Hom(1, End V)` is one-dimensional, i.e. **V is simple** (Schur). It holds for V (End V = 1 + V_1, TL) and for W (End W = 1 + 8) alike. It is categorical, so it is blind to fibre dimension (the n = 2, 3, 4 fibres of PR 12550 share it) and it does **not** separate self-dual from non-self-dual. Conclusion: axiom 3 is not a rank or self-duality selector. Safe reformulation: "V is simple (`Hom(1, End V)` is one-dimensional)", which is what the fluid chapter already argues; the group-theoretic reading is "g has trivial centre".
Not checked: whether the Haar-state sentences elsewhere (`quantum-observable-universe-exists-proof`, "axiom 2: observability") use the Hopf-algebra reading; they use positivity of the Haar functional, a different statement.

## Axiom 4 (measurability)
`c_1(Ad) = 0` holds for any self-dual adjoint. For `c_2(Ad)` the standard bundle formula is `2n c_2(V) - (n-1) c_1(V)^2`; with `c_1(V) = 0` the vanishing says `c_2(V) = 0` for every n. I did not verify that the corpus's *categorical* Chern classes obey that formula (not checked); if they do, axiom 4 does not select n either.

## Axiom 5 (volume constraint), proposed split
| Part | Statement | What it gives | Status |
|---|---|---|---|
| 5a categorical | V simple, `phi: V ~ V^v` antisymmetric, `End(V x V)` spanned by 1 and the braiding, Hecke quadratic, braid relation | TL category, `|dim V| = q + 1/q`, `Lambda^2 V = 1` (PR 12550, T10) | needs self-duality and two channels as hypotheses; equals convention D |
| 5b fibre flatness | the fibre braiding `tau(sigma)` is a flat deformation of the flip: `tau(sigma)` at q = 1 is the flip and the antisymmetric rank is constant in q | fibre dimension `n = 2` (T13) | new, explicit; corpus has `classical-limit-functor` |
| 5 (as now) | `Lambda^2 V = 1` read with the classical count | n = 2 | now qualified in three blocks |

## Downstream: what moves if axiom 5 becomes 5a + 5b
Counts are direct `uses[]` references, measured on `main` plus this branch.
| Consumer | Needs | Affected by the split? |
|---|---|---|
| `thm:su2-emergence` (13 direct users: 9 in `quantum-observable-universes`, 2 `quantum-networks-and-entanglement`, 1 `gravity-spacetime`, 1 `appendix-standard-model`) | `dim V = 2` as fibre fact, `G` in SU(N) | Rank 2 now rests on 5b. The coend Hopf algebra statement is categorical and unchanged. |
| `lem:volume-from-rigidity` (4 users), `su2-emergence-volume-determinant` (2) | the C(n,2) count | Already restated with the flatness hypothesis. |
| `def:quantum-observable-universe` (56 users; 24 in `quantum-observable-universes`, 8 `nuclear-interactions`, 4 `quantum-networks-and-entanglement`) | only the definition text | No change unless the owner edits axiom 5. |
| Spin labels, Clebsch–Gordan, `Rep SU_q(2)`, TL, Markov trace `z_D`, `y_(1^3) = 0` | categorical data | **Unaffected** (categorical dimension `[2]` is fixed by 5a). |
| `brings-surface/genus-filtration-derivation-chain` step 1 ("volume axiom forces `dim V = 2`") | fibre dimension 2 | Needs 5b; the sentence is otherwise correct as written. Not edited here. |
| Cohomological counts: `chi(M_0, V) = deg V + rk V (1 - g)` and the rank-2 state bundle (`three-euler-characteristics`) | `rk V = n` as a fibre rank | Needs 5b to give `rk = 2`. Genus, `h^0`, `h^1` of the Bring base are unchanged; only the `rk` factor depends on n. |
| `H^0(M, Ad P) = 0` in the fluid chapter | `dim g = n^2 - 1` for the Lie algebra | Needs 5b for `dim g = 3`. |
| Gibbs vertex weights and `(1+o)^-2` | pivotal spectrum on the fibre | Needs 5b (T15 fibres have other spectra). |

## Recommended wording change (for the owner to approve, not applied)
Keep axiom 5 as written, add one sentence after it: "The fibre braiding deforms the flip flatly: at q = 1 it is the symmetry, and the rank of the antisymmetric channel does not depend on q." Then `dim V = 2` is a consequence of the axioms and the downstream rows above stay as they are. Option without edits: leave axiom 5 and treat 5b as a stated hypothesis of the five blocks already corrected.

## Not done
No axiom text edited; no `.jsonld` regenerated; Lean for 5b and 5a pending (toolchain now restored in this container).

## Lean (added after push 64b504574)

Both files are `lean`-direct clean (`-DautoImplicit=false -s 65536`), no `sorry`, no empirical inputs.

- `QOU/BraidsAndKnots/WeakDoubletTLBraid.lean`: `tl_braid_difference`, the T10 identity over a generic commutative ring acting on an algebra. Axioms: `propext`, `Quot.sound`. This is the algebraic step behind 5a (TL forced).
- `QOU/BraidsAndKnots/WeakDoubletFlatRank.lean`: `flip_antisymmetric_rank` (flip: `2r = n(n-1)`) and `flat_antisymmetric_rank_one_forces_dim_two` (flat rank 1 gives `n = 2`). Flatness is a hypothesis (5b), not derived. Axioms: `propext`, `Classical.choice`, `Quot.sound`.

Status: scope (a). Neither file derives 5b; they show what 5b buys and that 5a's algebra closes.

## Round 3: q-free condition (N), process explanation, Lean

- Condition (N), rank-naturality: the spectral channel ranks of the fibre braiding match those of a symmetry (`s + r = n^2`, `s - r = n`). No q. Conjecture block `conj:fibre-rank-naturality`, Lean class `RankNaturality` (`quantum-observable-universes/fibre-rank-naturality.lean`): antisymmetric rank `C(n,2)`, rank 1 forces `n = 2`, symmetric rank 3, the n = 3 model violates it. Conditional; no instance asserted for the framework. Issue #12554.
- Process explanation (`QOU/BraidsAndKnots/WeakDoubletChannelRankConstant.lean`, lean-direct clean, axioms propext/Classical.choice/Quot.sound): the trace of an idempotent real matrix is a natural number (`trace_idempotent_nat`), so a continuous family of idempotent channel projectors on a preconnected parameter space has constant rank (`channel_rank_constant`), and (N) at one point of the family, the classical limit, holds along the whole family (`rank_naturality_along_family`). Hypotheses: continuity in the parameter, preconnected parameter space, the classical-limit point. These replace "flat" by a topological invariance statement; they are still assumptions about the fibre family.
- Compute audit: the only compute reading the n = 2 premise is `computations/ocneanu_param_from_fibre_dimension.py` (N = 2 gives `y_(1^3) = 0`, convention D); it takes N as an input and is unchanged. No compute row or witness value depends on (N), so nothing was wired or refreshed. A Conditional row linking convention D to (N) is not wired: it needs the fibre Lambda^3 = 0 test first.

## Round 4: convention-D test and wiring

**Test (convention D from fibre Lambda^3 = 0).** Result: negative for dependence, which removes a candidate link. Convention D (`y_(1^3) = 0`, `z(q+1/q) = q^2`) already follows from the categorical Temperley-Lieb structure of 5a (self-dual V with two braiding channels, T10): `FibreDimensionForcesTL.lean` gives `z * [N]_q = q^N` with `dim_q V = [N]_q`, and 5a fixes `dim_q V = q + 1/q = [2]`. So D does not need rank-naturality (N); the n = 3 fibre model, which violates (N), still has TL on its categorical part. D rests on 5a (self-duality and two channels), not on 5b. Open question therefore is why V is self-dual with two channels, not flatness.

**Wired as Conditional on `conj:fibre-rank-naturality` (uses[], status note, banner on theorem/lemma kinds):** `lem:volume-from-rigidity` (Lean `volume_from_rigidity_of_rankNaturality`), `thm:su2-emergence` (Lean `su2_emergence_of_rankNaturality`, lean-direct clean), `lem:su2-emergence-volume-determinant`, `rem:genus-filtration-derivation-chain` step 1, `rem:three-euler-characteristics` rank-two bundle, `ex:torus-ns-regular` (`dim su(2) = 3`). Not wired here: the Gibbs pivotal spectrum, owned by the Gibbs thread (told). Nothing Derived; no instance asserted.

**Strangler note.** The intermediate-value version of the process explanation (a continuous family of idempotent channel projectors on a preconnected parameter space has constant rank) is verified (`docs/audits/attachments/2026-12-06-channel-rank-constant-analytic.lean.txt`, axioms propext/Classical.choice/Quot.sound) but is NOT in the Lean tree: it adds 3 `transcendental-per-theorem` crossings and the repo rule is never to grow a baseline. The tree holds the generic propagation theorem (`rank_naturality_along_family`, rigidity of the channel traces as hypothesis). Promoting the analytic file is an owner call about the per-theorem baseline.
