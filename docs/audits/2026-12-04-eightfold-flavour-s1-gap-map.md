# Eightfold flavour SU(3), octet/decuplet and GMO — S1 gap map (2026-12-04)

Stability epic `qou-5vkl`, sibling S1 (fronts `8f-flavour`, `8f-atomicity`, `8f-tseries`).
Brief: `/mnt/project-files/stability-sm-8fold-2026-12-04/briefs.md` §S1.
Measured against `main` at `673c10b84` (2026-12-04 15:00Z).

## 0. Bottom line

- **`N = 3` is postulated, not derived.** The owner answered `qou-j3w6` on 2026-11-27
  (option A): the flavour fundamental `W` with `Λ³W ≅ 𝟙` and `Hom(𝟙, W ⊗ W) = 0` is an
  axiom datum (`def:flavoured-quantum-observable-universe`,
  `QOU/Core/FlavouredQuantumObservableUniverse.lean`). Every single-fibre route to a
  3-dimensional flavour object is closed by a proved invariant (cheat sheet §4-A, seven
  exclusions plus the fibre-functor closure of #6458). The only framework-native route
  still open is the non-neutral Tannakian gerbe `qou-y7vg`.
- **Given `W`, the multiplets are now read off from `W` in Lean** (this PR,
  `QOU/EightfoldWay/FlavourFundamentalMultiplets.lean`): `Sym³W` has 10 monomials whose
  weights are exactly the decuplet's, `W^{⊗3}` = 10 + 8 + 8 + 1 at the level of weights,
  `W ⊗ W^∨` = 8 + 1, and with two flavours only the `Δ` quartet survives. Tier
  **standard**: true of any `SU(3)`, not evidence for the framework.
- **GMO at operator level, first order, is proved** for the general spurion operator on
  `End W` (`firstOrder_gmo_adjoint`). The `(I, Y)` ansatz of
  `GellMannOkuboIdentity.lean` is what the operator produces, not an assumption. The
  second-order spurion `ε T A T` moves `4m_K − 3m_η − m_π` by `−2ε(t − t_s)²`
  (`secondOrder_gmo_defect`): a shape whose sign is the sign of an unfixed `ε`. Tier
  standard. GMO stays withdrawn as a derivation target (zero discriminating power).
- **Atomicity T2 is wired** (this PR, `QOU/Confinement/AtomicitySelfDualChain.lean`):
  self-duality skeleton ⟹ the jet tower is a chain, conditional on the two named premises
  `hEmbed` (Tannakian `G ↪ Sp(V)`) and `hRankSp` (T3).

## 1. Literature first

| Source | What it gives | Use here |
|---|---|---|
| Gell-Mann, Phys. Rev. 125 (1962) 1067; Okubo, Prog. Theor. Phys. 27 (1962) 949 | first-order octet breaking ⇒ GMO | the operator form proved in §2 |
| Coleman–Glashow, PRL 6 (1961) 423 | EM octet sum rule | already Lean (`USpinColemanGlashowLambdaSigma`) |
| Gavrilik, hep-ph/0103325 (`library/arxiv-hep-ph-0103325v4`, eq. 17); Gavrilik–Kachurik–Tertychnyj, hep-ph/9807559 | q-deformed GMO `[3]M_Λ + M_Σ = [2](q⁻¹M_N + qM_Ξ)` from `U_q(su₄) ⊃ U_q(su₃)` | prior art for any q-GMO; audited 2026-08-04 as **fitting** (q scanned / fitted). Not wired |
| Fulton–Harris, *Representation Theory* §15 | `Sym³ℂ³`, `ℂ³ ⊗ ℂ³*` weights | the standard-tier statements of §2 |

## 2. Gap map

Tiers as in `docs/sm-eightfold-derivation-cheat-sheet.md` §2.

### Proved

| Item | Lean | Tier |
|---|---|---|
| `Λ³W ≅ 𝟙` at a fibre ⟹ `dim W = 3` | `FlavourVolumeForcesDimThree`, `VolumeFormDegree.degree_three_forces_rank_three` | standard (on the datum) |
| `dim Sym³W = 10`, `dim End₀W = 8`, from the datum | `FlavourFundamentalMultiplets.symCube_card_of_flavour_volume`, `adjoint_card_of_flavour_volume` (new) | standard |
| Weights of `Sym³W` = decuplet; `Ω⁻ = sss` unique | `symCube_weights_perm_decuplet`, `omega_minus_is_sss` (new) | standard |
| `W^{⊗3}` weights = 10 + 8 + 8 + 1; `W ⊗ W^∨` = 8 + 1, zero weight ×3 | `tensorCube_weights_perm`, `adjoint_weights_perm_octet`, `adjoint_zero_weight_count` (new) | standard |
| Two flavours give only the `Δ` quartet; `Σ*, Ξ*, Ω⁻` need `s` | `isospin_symCube_weights_perm_delta`, `strange_decuplet_members_carry_s` (new) | standard |
| First-order GMO for the general spurion operator on `End W` | `firstOrder_gmo_adjoint` (new) | standard |
| Second-order spurion defect `−2ε(t − t_s)²` | `secondOrder_gmo_defect` (new) | standard (shape only) |
| q-deformed GMO, `Σ⁰ − Λ`, `Ξ − N` of the weighted Murphy operator, both time orientations, closed forms | `MurphyOctetQDeformedGmo` (new): `gmo_isospin_symmetric`, `gmo_isospin_symmetric_rev`, `sigma0_minus_lambda(_rev)`, `xi_minus_n(_rev)`, `gmo_at_one` | derived (fixed operator; order deg-lex `u<d<s`) |
| One orientation bit `χ` decides both signs; `GMO > 0 ↔ Λ > Σ⁰` | `signs_of_orientation`, `gmo_sign_iff_lambda_above_sigma0` (new) | derived |
| GMO / decuplet equal spacing hold for any first-order ansatz | `GellMannOkuboIdentity`, `DecupletEqualSpacing` | proved-neg as targets |
| Second-order GMO under-determined (2 equations, 3 unknowns) | `GellMannOkuboSecondOrder` | proved-neg |
| `Λ`, `Σ⁰` share weight `(0,0)`; no weight function separates them | `OctetWeightDegeneracy` | standard |
| `Λ`–`Σ⁰` split by rank-1 Hecke sub-idempotents `e_Λ`, `e_{Σ⁰}` inside `e_{(2,1)}` | `USpinColemanGlashowLambdaSigma` | derived (operator) |
| `End_{H₂}(S^{(2,1)})` is 2-dim, spanned by `P_Λ, P_{Σ⁰}` | `LambdaSigmaTwoChannelBracketAndUSpinSynthesis` | standard |
| Nonet mixing unconstrained by the octet ansatz | `NonetMixingUnconstrained` | proved (content-bearing target) |
| Gluon (3,1) octet from rank 2 + R-TL | #10814 | derived |
| `dim V = 2` from `C(n,2) = 1` (T0) | `AtomicityFromSelfDuality.dim_two_of_choose_two_eq_one` | proved |
| `sp₂ = sl₂` (T6 closeable core) | `AtomicitySelfDualToSymplectic.sp_fin_one_eq_sl` | proved |
| Lie rank is a Lie-equivalence invariant (infinite field) | `AtomicityLieChain.rank_eq_of_lieEquiv` (new) | proved |
| Every additive grading of braid words (group hom `B_n → A`, `A` abelian) is a power of the writhe; so a third flavour grading orthogonal to `(n, T₃)` cannot be additive on `B_n` (`qou-n6ls`, proved-neg for that route) | `BraidAbelianGradings.hom_eq_zpow_writhe` (new) | proved |
| `C(n,2) = 3 ⟺ n = 3`: pure-braid linking numbers give a rank-3 additive grading exactly on 3 strands (lead for `qou-n6ls`; `H¹(P_n) = ℤ^{C(n,2)}`, Arnold 1969, not formalised) | `BraidAbelianGradings.choose_two_eq_three_iff` (new) | proved (arithmetic); lead |
| Bring/icosahedral 3 of `A₅` is real: `Σχ² = |G|`, so `Hom(𝟙, W⊗W) ≠ 0`; it cannot be the flavour `W` (`qou-wyy9`, proved-neg; all `S₅` irreps are real too) | `FiniteFlavourCandidates.a5_sum_chi_sq` (new; character table = standard input) | proved |
| Klein-quartic 3 of `PSL(2,7)` (`Σ(168) ⊂ SU(3)`, Blichfeldt) is complex: `Σχ² = 0`, FS indicator 0, and `Λ³ = 𝟙` (perfect group). It meets both conditions of the flavour datum (lead for `qou-8pl1`; W stays postulated) | `FiniteFlavourCandidates.psl27_sum_chi_sq`, `psl27_frobeniusSchur` (new) | proved (from the table); lead |
| `A₅` and `PSL(2,7)` are both level quotients of `B₃`: `σ₁ ↦ [[1,1],[0,1]]`, `σ₂ ↦ [[1,0],[-1,1]]` satisfies the braid relation mod 5 and mod 7, with `(σ₁σ₂)³ = -1`; the images are all of `SL(2,5)` and `SL(2,7)` (enumeration). Level 5 gives the real icosahedral 3, level 7 the complex Klein 3 (research lead, standing pick 2026-12-04) | `FiniteFlavourCandidates.braid_level5/7`, `central_level5/7` (new) | proved (relations); lead |
| Level selection (cross-ref, PR #11360 `QOU/BringsSurface/DegreeFiveForcing.lean`): 5 is the last spherical level (2,3,5), where the B₃ quotient is finite (Coxeter); 7 is the first hyperbolic level (2,3,7), Hurwitz-extremal Klein quartic. Neither inequality says which level flavour uses; that choice is the open part of the Klein lead | `spherical_two_three_iff`, `coxeter_braid_three_iff` (#11360) | proved there; open here |
| Within the `PSL(2,p)` family, a 3-dim irrep needs `(p+ε)/2 = 3`, and a complex one needs `p ≡ 3 mod 4`: this forces `p = 7` (Klein); the real case forces `p = 5` (icosahedral). So the flavour condition `Hom(𝟙,W⊗W) = 0` selects level 7, conditional on the PSL(2,p) family and the standard degree/character data | `FiniteFlavourCandidates.complex_three_iff`, `real_three_iff` (new) | proved (arithmetic); conditional |
| `A` annihilates the pairing `ε(x,y) = xᵀJy` as a derivation ⟺ `A ∈ 𝔰𝔭(l)`; so T6 reduces to "Lie(G) annihilates ε" | `AtomicityFormInvariance.annihilates_iff_mem_sp`, `selfDualToSymplectic_of_annihilates` (new) | proved |
| Every Lie subalgebra of `𝔰𝔭(2)` has rank ≤ 1 (T3 at the Lie level, no `rank Sp(2m) = m` hypothesis) | `AtomicityLieChain.rank_le_one_of_le_sl` (new) | proved |

### Conditional (named open premise)

| Item | Premise | Lean |
|---|---|---|
| Self-duality ⟹ jet-tower chain (T2) | `hEmbed`, `hRankSp` (hypotheses, no instance) | `AtomicitySelfDualChain.self_dual_gives_jetTowerChain` (new) |
| Rank-1 ⟹ jet-tower chain | `RankOneImpliesSingleGenerator` (open class) | `AtomicityRankOneToSingleObject` |
| Group rank = Lie rank | `RankGroupEqRankLie` (open class) | `AtomicityGroupRank` |
| Self-duality ⟹ jet-tower chain, T3 removed | `SelfDualToSymplectic` (T6) and `RankGroupEqRankLie` (T4) only | `AtomicityLieChain.jetTowerChain_of_selfDual` (new) |
| Every flavour-SU(3) result above | the axiom datum `W` | `FlavouredQuantumObservableUniverse` |

### Open

| Item | Bean | Cheapest next step |
|---|---|---|
| Framework-native `W` (gerbe route) | `qou-y7vg`, `qou-8pl3` | gerbe (fibre-functor) route closed by the fusion-rule invariant (2026-09-03); `Out(SU(3)) = ℤ/2` is the duality `W ↦ W*` and fixes the real form, compact twist class `[−1]` at `q₀` ([2026-12-19 note](2026-12-19-out-su3-and-the-compact-twist.md)). Open: a fundamental object outside `V^{⊗n}` |
| Flavour `SU(3)` = colour `SU(3)`? | `qou-cb3r` | none cheap; no object-level gate separates them (#5819) |
| Time orientation `χ` of the Murphy mass operator (one bit; decides both signs, §5) | `qou-s9zb` | owner 2026-12-04: record both, adopt neither; derive `χ`. Sign front (#11357): at real q₀, `χ` covers ε/GMO, Λ–Σ⁰, Gm orientation and crossing; hypercharge Y and chirality sit on a second bit C (complex structure); on the unit circle `χ` and C coincide |
| GMO deviation ≈ 6 % | `qou-8pl2` | needs a derived second-order coefficient `ε`; currently none |
| Strangeness / charm as knot charges | `qou-yw3v`, `qou-n6ls`, `qou-10zv`, `qou-wyy9` | blocked on a framework-native `W` |
| Group rank = Lie rank, connected reductive (T4); Tannakian `𝔤 ≤ 𝔰𝔭(V)` (T6) | `qou-atsd-t4`, `qou-atsd-t6` | Mathlib maximal-torus theory (multi-session). T3 is no longer needed on the Lie route (`AtomicityLieChain`). |
| Bring-surface flavour routes | `qou-8pl1`, `qou-9l0d`, `qou-ak28`, `qou-ys29`, `qou-vhv6`, `qou-uq5x` | research leads, no Lean target |
| T-series: freeze-out, mass-chain certificate | `qou-db6w`, `qou-qhrw`, `qou-s16e` | outside S1's flavour scope; untouched |

### False / negative

| Item | Evidence |
|---|---|
| "Reproducing GMO is evidence for QOU" | `gmo_cannot_discriminate` |
| Weighted Murphy operator orders `Λ` above `Σ` (data: `Σ − Λ ≈ 77` MeV) | probe only, audit 2026-11-21 §2 (scope (a): this operator) |
| A 3-dim fibre functor gives `8 ⊕ 1` | `FibreFunctorDimensionNotCategorical` |
| Any single-fibre `N = 3` route (seven routes) | cheat sheet §4-A table |

## 3. Bean actions

- `qou-atsd-t0` → completed: `dim_two_of_choose_two_eq_one` and
  `degree_two_forces_rank_two` are on `main`.
- `qou-atsd-t2`, `qou-3oi0` → in progress on this PR; complete when it merges.
  `qou-3oi0`'s blocker `qou-j3w6` was answered on 2026-11-27.
- `qou-8pl2`, `qou-atsd-t6`, `qou-8pl3` → notes added; stay open.
- New: the q-deformed operator-GMO Lean bean.

## 4. Not changed

No content block, axiom or definition is changed. `prop:borromean-decuplet` still points
its `lean.ref` at `RowCapObstruction`; repointing it to the new file is a content change
left for the owner's card.

## 5. The sign of ε: deg-lex and time orientation (owner question 2026-12-04)

Owner: *"but nothing fixes the sign of ε yet. --> dlex/time?"*. In the weighted Murphy
operator the second-order coefficient is not free: the flavour order and the time
orientation fix it. Exact closed forms (`MurphyOctetQDeformedGmo.lean`), ratios to `Ξ − N`
at the proton pin `q₀` (data for comparison only):

| order | orientation | GMO/(Ξ − N) | (Σ⁰ − Λ)/(Ξ − N) |
|---|---|---|---|
| `u<d<s` (deg-lex) | forward `σ` | +0.0185 | −0.098 |
| `u<d<s` (deg-lex) | reversed `σ⁻¹` | −0.0172 | +0.108 |
| `s<u<d` | forward | −0.0184 | −0.098 |
| `s<u<d` | reversed | +0.0174 | +0.109 |
| data (PDG) | | −0.068 | +0.203 |
| Level 7, explicit data (2026-12-18): over any field with a primitive 7th root `ζ`, `T = diag(ζ², ζ, ζ⁴)` and `S = δ⁻¹(ζ^{3ab} − ζ^{−3ab})`, `δ² = −7`, satisfy `S² = T⁷ = (ST)³ = (ST⁴)⁴ = 1` (the PSL(2,7) relations, Coxeter–Moser, cited), and `(tr T − tr T⁻¹)² = −7`, so the 3 is not self-dual. Still cited, not formalised: the congruence property (Ng–Schauenburg) and the identification with the rank-3 modular category `SO(3)₅` (Rowell–Stong–Wang). Open: why flavour uses the conductor-7 category | `ConductorSevenModular.psl27_relations`, `trace_T_ne_trace_T_inv` (new) | proved (data); cited (link); open (selection) |
| Level 7 as a braid representation and irreducible (2026-12-18): `σ₁ ↦ T`, `σ₂ ↦ STS` satisfies the braid relation with `σ₁⁷ ↦ 1` (a representation of `B₃/⟨⟨σ₁⁷⟩⟩` on the complex 3); the commutant of `⟨S, T⟩` is the scalars (Schur), so the 3 is absolutely irreducible | `ConductorSevenModular.braid_rep_level_seven`, `braid_of_modular`, `commutant_scalar` (new) | proved |
| T6 closed from the definitions (2026-12-18; restated over `Module.End` 2026-12-19 by owner ruling): for an `R`-module `V` with bilinear form `B`, the tangent point `1 + εA` on `V[ε]` preserves the `R[ε]`-extension of `B` iff `A` is `B`-skew, so any `𝔤 ⊆ End(V)` of tangent vectors of a form-preserving `G` lies in `skewAdjointLieSubalgebra B` (which is `𝔰𝔭` when `B = J`). Remaining outside Lean: only the identification of the categorical Tannaka group with a group of `R[ε]`-points and of `Lie(G)` with dual-number tangents (definitions, Demazure–Gabriel II §4) | `AtomicityTangentForm.tangent_preserves_iff`, `selfDualToSkewAdjoint_of_tangent` (new) | proved |
| T4 evidence at `SL₂` (diagonal torus tangent space `K·diag(1,−1)`): the matrix proof was retired to fsh-guts on 2026-12-19 (`retired-lean/confinement/`) with the restatement over `Module.End`; the general rank statement over `Module.End` merged with PR 15656 (types A and B) | `QOU.Confinement` rank files (PR 15656) | proved (restated) |

The order flips only the GMO sign; the orientation flips both. With deg-lex fixed, one bit
`χ` decides both signs and locks them (`GMO > 0 ↔ Λ > Σ⁰`). Owner card 2026-12-04:
*"Record both, adopt neither"*: both are theorems; the reversed one has both data signs, with
magnitudes ≈ 4× (GMO) and 2× (Σ⁰ − Λ) short.

**All four flavour orders (2026-12-19, PR 15895).** The orders with `s` between `u` and `d`
were run through the non-simple root `sl₂` of `U_q(sl₃)` (`MurphyOctetMiddleOrders.lean`,
`[CommRing R]`, sorry-free; note
[`2026-12-19-gmo-middle-orders.md`](2026-12-19-gmo-middle-orders.md)). Across all eight
order × orientation cells the Λ–Σ⁰ order is fixed by the orientation alone for every
`q > 1` (forward: Λ above Σ⁰; reversed: Σ⁰ above Λ), so `χ` is exactly the Λ–Σ⁰ bit and the
GMO sign is `χ` combined with the order. The lock `GMO > 0 ↔ Λ > Σ⁰` holds only for
deg-lex (and for `d<s<u` reversed, and forward below `q² = 2+√6`). Magnitudes stay short in
every cell: `|GMO|/(Ξ−N) ≤ 0.0185` against 0.068, `(Σ⁰−Λ)/(Ξ−N) ≤ 0.111` against 0.203.
No order or orientation is chosen. Scope (a).

## 6. N = 3: the next attack

The axiom datum `W` is the ruled position. The only framework-native 3-dimensional space
in sight is the multiplicity space of spin 1 in `V^{⊗4}` (the `(3,1)` block of TL₄, size 3),
whose commutant unit group contains `U(3)` (`conj:sm-gauge-truncation`, 2026-12-01 ruling).
It is already read as the gluon block (colour). **Proved** (`SpinMultiplicityThreeUnique.spinMult_eq_three_iff`): it is the only 3-dimensional multiplicity space of any `V^{⊗n}`, so no other Schur–Weyl commutant supplies a separate flavour 3. Owner card 2026-12-04: keep as a lead, `W` stays postulated. Reading flavour as a commutant (global)
symmetry on such multiplicity spaces is a lead, not a derivation: it is not an object of
the category, and identifying it with the flavour `W` would merge flavour and colour, which
needs the owner's tap.
