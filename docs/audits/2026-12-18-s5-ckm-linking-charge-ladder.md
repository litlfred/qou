# S5: the CKM coupling line is the ladder rung that fails the S₅ test (2026-12-18)

Thread "Derive CKM and PMNS mixing" (stability epic sibling S5, epic bean `qou-m9km`, parent
`qou-5vkl`). Attack on `qou-juqp` (`conj:ckm-three-plus-one-lines`). Stacked on PR #15461
(S2's CKM branch) and the even-ladder S₅ test of PR #11313 (on main). Lean:
`folio/quantum-observable-universe/lean/QOU/StandardModel/CkmLinkingChargeLadder.lean`
(no proof holes; axioms `propext, Classical.choice, Quot.sound`; ring-first, `ZMod 5` and any
`CommRing`). No probe ran against data; nothing is scored; no measured value appears.

## 1. Question

PR #15461 names `ThreePlusOneLinesPremise`: three of the four non-trivial `C₅` lines of
`H^{1,0}(Bring)` are generations, the fourth is the coupling line. Its dossier (R6, R10) proves
no symmetry of Bring's curve marks the fourth line, and it labels "generation 2" as the middle
of the selection path by convention. Dossier decision 5: "whether any corpus datum marks one of
the four `C₅`-fixed face centres". Decision 1: `C₅` grading vs the `S₄` grading used by PMNS.

## 2. Literature first

- Branco, Lavoura, Mota, *Nearest-neighbor interactions and the physical content of Fritzsch
  mass matrices*, Phys. Rev. D 39 (1989) 3443–3446, doi:10.1103/PhysRevD.39.3443. For fewer
  than five generations a weak basis always exists in which both quark mass matrices are NNI.
  **Consequence:** an NNI texture by itself is a basis choice. The physical content of the CKM
  conjecture is in what fixes the basis (the `C₅` lines) together with the phase and positivity
  premises, not in the zero alone. Not yet cited by #15461; recommended there.
- Branco, Emmanuel-Costa, Simões, PLB (2010), doi:10.1016/j.physletb.2010.05.009,
  arXiv:1001.5065: NNI from an abelian `ℤ₄` in a 2HDM (already in #15461).
- Emmanuel-Costa, Simões, *Nearest-Neighbour-Interactions from a minimal discrete flavour
  symmetry within SU(5) Grand Unification*, Phys. Rev. D 85, 016003 (2012) (from DOI),
  arXiv:1102.3729: `ℤ₄` in SU(5) with two Higgs quintets.
- Froggatt, Nielsen, Nucl. Phys. B147 (1979) 277: generation charges under an abelian
  flavour group (the generic pattern behind an additive charge; not fetched this round).
- No paper found that ties a flavour charge to the linking number of a torus-link carrier.

## 3. Results

**Standard (true of any `C₅`).**
- `ladder_rung_five_trivial`, `ladder_rungs_distinct_nonzero`, `ladder_rungs_hit_every_line`,
  `ladder_rung_has_line_iff`: for `u ≠ 0`, `k ↦ u·k` sends the five genus-admitted rungs
  `T(2,2k)`, `k = 1..5`, bijectively onto `Ĉ₅`; rungs 1–4 onto the four lines of `H^{1,0}`,
  rung 5 onto the trivial character, which has no line (`Bring/C₅ ≅ ℙ¹`).
- `three_plus_one_middle_is_ladder`: every 3+1 configuration with the middle labelled
  generation 2 is `(u, 2u, 3u)` with `u = −d`, up to reversing the ends.
- `s4_singlet_is_sum_of_c5_lines`: the `S₄`-singlet `5e₀ − (1,…,1)` is the sum of the four
  `C₅` eigenvectors, each with coefficient 1 (DFT on `ℤ/5`): the two gradings are mutually
  unbiased. `s4_c5_joint_stabiliser_marks_no_line`: `C₄ = S₄ ∩ N(C₅)` permutes the lines
  simply transitively. So the `S₄` grading cannot mark the coupling line (answers decision 1
  in the strongest form).

**Conditional on `LinkingChargeBridge` (new, zero instances) and `EquivariantGenerationBridge`
(existing, zero instances).** `LinkingChargeBridge`: the `C₅` charge of `T(2,2k)` is additive
in the linking number `k`, and the electron's charge is non-trivial.
- `coupling_rung_unique`: among `1 ≤ k ≤ 5`, the rung that has a line and no generation is
  exactly `k = 4` (`T(2,8)`: no element of order 8 in `S₅`).
- `linking_charge_gives_three_plus_one`: `ThreePlusOneLinesPremise` holds with coupling line
  `charge 4` (an instance of S2's premise from the ladder).
- `linking_charge_middle_is_generation_two`, `linking_charge_one_three_not_adjacent`,
  `linking_charge_gives_texture`: the middle of the path is generation 2 and the zero is the
  1–3 entry, derived rather than labelled.

## 4. Gap map (CKM/PMNS, S5 scope)

| Item | Status |
|---|---|
| `qou-gen3`, `qou-y0mq`, `qou-x4qm` | completed on main (#15205, Dec 16) |
| Coupling line = rung `T(2,8)` | conditional: `LinkingChargeBridge` + `EquivariantGenerationBridge` |
| Generation 2 in the middle; 1–3 zero | conditional (same) |
| `ThreePlusOneLinesPremise` | reduced to the two bridges above (not retired) |
| `S₄` grading marks a `C₅` line | false (proved no-go) |
| NNI zero has physical content alone | false (Branco–Lavoura–Mota 1989: weak-basis choice) |
| Why charge is additive in linking number | open: needs a map from `T(2,2k)` to `C₅` characters of `H^{1,0}(Bring)` |
| Phase `i·a_u`, magnitudes, `J ≠ 0` | S2's (#15461), not touched |
| PMNS (TM₂, Majorana scale) | S2's (#15465), not touched |

## 5. Decisions only Carl can make

1. Whether to open this as a math PR (stacked on #15461).
2. Whether `LinkingChargeBridge` should be named as a conjecture block that replaces
   `conj:ckm-three-plus-one-lines` as the premise (content change; needs a card).

## 6. Update 2026-12-26: the coupling rung is the Higgs doublet carrier

Ported to main at 2026-12-26 (thread "Derive generations, chirality and mixing"). The Lean is unchanged and
compiles against main's `EvenLeptonLadderS5Equivariance`. In the meantime the owner ruled (taps of
2026-12-26, 13:12:03Z "The doublet; h is its A+ part" and 14:17:20Z "Restate both definitions"; PR #19931,
merged) that `T(2,8) = σ₀⁸` carries the **Higgs doublet**. Under `LinkingChargeBridge` the coupling line,
which is the charge carried by both quark spurions, is exactly the rung `k = 4`, `T(2,8)` (`coupling_rung_unique`).
So the two readings agree: the spurion of the CKM selection rule carries the charge of the Higgs doublet's
carrier, which is what a Yukawa spurion should be. This is a consistency check, not a derivation of
`LinkingChargeBridge`, and nothing is scored. The open item of §4, why the charge is additive in linking
number, is unchanged.

## 7. Update 2026-12-27: additivity from a braid character

Owner tap 2026-12-27 03:11:29Z, "Lean + audit PR, ready". Lean: `QOU/StandardModel/LinkingChargeFromCharacter.lean`
(no sorry; Mathlib only). A homomorphism from B_n to an abelian group factors through the exponent sum (Artin 1925;
Kassel–Turaev, *Braid Groups*, §1.1).
- `rungCharge_additive`: if the C₅ charge of `T(2,2k)` is a character φ of B₂ ≅ ℤ evaluated on σ₀^{2k}, then
  charge(k) = k·charge(1). So the `additive` clause of `LinkingChargeBridge` holds for every character.
- `rungCharge_one_ne_zero_iff`: the `nontrivial` clause is exactly φ(σ₀) ≠ 0.
- `stabilised_not_additive`: on the three-strand lepton words σ₁^{2k}σ₂^{-1} (writhe 2k−1) a character is additive
  only when it is zero.

So the bridge is equivalent to one qualitative statement: the charge is a non-trivial B₂ character read on the
two-strand rung word. Why the reading is on the two-strand representative and not a link invariant stays open.
Nothing is adopted, and no block changes.

## 8. Update 2026-12-27: framing repairs the three-strand failure

Owner tap 2026-12-27 10:42:53Z, "Lean + audit PR, ready". Lean: `QOU/StandardModel/FramedLinkingCharge.lean` (no
sorry; Mathlib only). The writhe is 2·lk plus the self-writhe (the blackboard framing), and only lk is an isotopy
invariant (Rolfsen, *Knots and Links*, §5.D).
- `character_eq`: character = u·(sum of inter-component signs) + u·framing.
- `corrected_stabilise` and `character_stabilise`: a Markov stabilisation adds one self-crossing, so the
  framing-corrected charge 2u·lk does not change, while the bare character moves by ±u.
- `corrected_lepton_additive`: on σ₁^{2k}σ₂^{-1} the corrected charge is 2ku, the same as on the rung σ₀^{2k}, so the
  bridge holds on the three-strand lepton words too.

So the "two-strand word" premise of §7 is dropped. The charge is u′·lk(L) mod 5, a link invariant. Still open: why
the charge is linear in the linking number. Modelling caveat: the Lean takes the inter/self labels of the crossings
as data.

## 9. Update 2026-12-28: why the charge is linear in the linking number

Owner tap 2026-12-28 21:02:00Z, "Add to PR 20390, ready". Lean: `QOU/StandardModel/SymmetricPureBraidCharge.lean` (no
sorry; Mathlib only). The pure braid group has abelianisation ℤ^{C(n,2)}, with the pairwise linking numbers as
coordinates (Artin 1947; Kassel–Turaev, *Braid Groups*, §1.4; cited).
- A charge that adds up under stacking of pure braids is a homomorphism P_n → ℤ/5. So it is Σ u_ij·lk_ij.
- `symmetric_charge_eq`: if the charge is also blind to strand labels, all the u_ij are equal, and the charge is
  u·(total linking number). That is the `additive` clause of `LinkingChargeBridge`.

So the bridge is restated as "the C₅ charge is a strand-symmetric character of the pure braid group, read after the
framing is removed (§8)". Still open: why the charge is a character, i.e. why it adds up under stacking. Consistent
with #21329 (`prop:categorical-linking-operation`): a general linking rule on H_n(q), n ≥ 2, does not survive the
trace, so linearity must come from a character. Cross-check still to run: #21216's positivity bit against the T(2,8)
rung of §3.

## 10. Update 2026-12-28: rung against positivity bit, and what forces stacking

Owner tap 2026-12-28 21:13:50Z, "Add to PR 20390, ready". Lean: `QOU/StandardModel/RungPositivityCompat.lean` (no
sorry; Mathlib only).
- **Cross-check with #21216** (`prop:ckm-coupling-line-positivity-bit`). The rung rule marks the line −u; the
  positivity bit with orientation o = ±1 marks e with t·e = o, where t is the weak offset. `rung_eq_positivity_iff`:
  they agree for some orientation exactly when u·t = ±1. For each t, two of the four u pass (`two_compatible`). So the
  rules are compatible, neither implies the other, and together they fix the electron's C₅ charge up to the
  orientation. They give the same texture.
- **Stacking.** #21329 (`prop:categorical-linking-operation`, item 3): linking adds up after the trace exactly when the
  braiding is a scalar. Axiom 5 makes it a scalar on Λ²V (π ∘ β_{V,V} = −s⁻¹π). So a charge read through the Λ²V
  channel adds up under stacking, which is derived. On the full fibre it does not. The last premise is restated as
  "the C₅ charge is read through the Λ²V channel". The map ⟨−s⁻¹⟩ → ℤ/5 (the u of the bridge) stays free unless the
  positivity bit is adopted.

## 11. Update 2026-12-28: the charge-reading premise is named

Owner tap 2026-12-28 21:19:07Z, "Keep it as a named premise". Lean: `QOU/StandardModel/ChannelCharacter.lean` (no
sorry; Mathlib only).
- `character_forces_one_channel`: the closed rung reads f(k) = A·x^k + B·y^k over the two Hecke channels. If
  f(0)·f(2) = f(1)², then A·B·(x − y)² = 0. For generic q both weights are nonzero, so the full trace does not add up
  under stacking.
- `one_channel_character`: each channel alone does add up.
- The premise, now named in `conj:ckm-three-plus-one-lines`: *the C₅ charge of a closed link is read on the summand of
  the strand pair that is isomorphic to the unit object (the antisymmetric channel of axiom 5), not on its full trace.*
- What would settle it: a definitional clause to that effect, or, as a no-go, a proof that every admissible charge is a
  function of the full Markov trace. Nothing on main does either. No definition changes.
