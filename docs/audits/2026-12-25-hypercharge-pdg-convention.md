# Hypercharge convention: Q = T₃ + Y everywhere (2026-12-25)

Owner card tap 2026-12-25 21:45:00Z (card
`cmsg_01CLiYvjTLE97k3bqmy2GDQMDcd77H8mbidZR9M9kgHw3H`), option verbatim
*"Q = T₃ + Y everywhere"*; consequence on the card: *"Fix the 3 wrong
sentences; ~10 blocks and ~9 Lean files switch from Y/2; flavour hypercharge
renamed Y_s so the letter Y no longer collides."* Recorded in
[`docs/coordination/owner-rulings.md`](../coordination/owner-rulings.md) and
[`skills/local/qou-notation.md`](../../skills/local/qou-notation.md) §7aa.

## Convention

Weak hypercharge `Y` with `Q = T₃ + Y`: `Y_H = 1/2`, `Y(Q_L) = 1/6`,
`Y(u_R) = 2/3`, `Y(d_R) = −1/3`, `Y(L) = −1/2`, `Y(e_R) = −1`. The cleared
integer is `6Y`. The GUT coupling `g₁ = √(5/3) g′` is unchanged where it is
labelled as such; the plain hypercharge coupling is `g′`. The flavour (strong)
hypercharge `Y_s = B + S` keeps Gell-Mann–Nishijima `Q = I₃ + Y_s/2`.

## Literature

- Particle Data Group, Review of Particle Physics, review "Electroweak model and
  constraints on new physics" (J. Erler and A. Freitas): `Q = T₃ + Y`, Higgs
  doublet `Y = 1/2`.
- M. Gell-Mann (1956), K. Nishijima (1955): `Q = I₃ + Y/2` with the strong
  hypercharge `Y = B + S` (here `Y_s`).
- J. C. Baez and J. Huerta, "The algebra of grand unified theories" (2010):
  uses the doubled normalisation; the paper's citations of it now quote values
  in `Q = T₃ + Y`.

## Changes

### Three wrong sentences

| Block | Was | Now |
|---|---|---|
| `appendix-standard-model/weinberg-rg-and-strange-meson-channel.md` | `y_H² = 9 y_Q² = 9` with no units | same identity, with the cleared units `y_f = 6Y_f` stated (`Y_H = 1/2`, `Y_{Q_L} = 1/6`), matching the Lean |
| `appendix-standard-model/lepton-word-gauge-ledger.md` | `Q = T₃ + Y/6` (typo) | `Q = T₃ + Y` |
| `introduction/intro-named-choices.md` N42 (and N37) | photon stabilizer `T₃ + Y/2 = 0`, `Y = 1/3`, against Lean `T₃ + Y` | `T₃ + Y = 0`, `y_Q = Y_{Q_L} = 1/6`; N37 `Y_{Q_L} = 1/6 (Q = T₃ + Y)` |

### Blocks switched from the doubled convention

- `knots-particles-confinement/qem-cartan-line-projection.{md,ts}` and `-proof.md`:
  eigenvalues `(−1,−1,−2,1/3,1/3,4/3,−2/3)` → `(−1/2,−1/2,−1,1/6,1/6,2/3,−1/3)`,
  `Q_EM = T₃ + Y`. Rechecked: `Q_EM` values, `Tr Q² = 16/3`, `Tr T₃² = 2`,
  `3/8`, and the vanishing traces `Tr(T₃Y)`, `Tr(T₃²Y)`, `Tr_L Y³ − Tr_R Y³`
  (now `−2/9 − (−2/9)`, was `−16/9 − (−16/9)`) are unchanged in truth value.
- `knots-particles-confinement/coulomb-charge.md`, `nuclear-interactions/weinberg-angle-categorical.md`,
  `eightfold-way/flavor-charge-assignments.md`: neutral exchange
  `g′²(Y/2)(Y′/2)` → `g′² YY′`; three-quark block `Y = 1` → `1/2`.
- `eightfold-way/flavor-charge-assignments.md`: battery B2 targets halved;
  split bundle `y₂ = 1/2, y₃ = −1/3`, doublet `+1/6`, `tr(Y_F²) = 5/6`;
  `2Y = B − L` on left doublets; flavour parts use `Y_s`.
- `eightfold-way/eightfold-open-problems.md`: strong `Y_s` for the nucleon test,
  weak `Y` for the determinant derivation; split-bundle doublet `+1/6` at `y₂ = 1/2`.
- `appendix-standard-model/sm-open-problems.md`: `τ/3 + w/2 + Y/2 ∈ ℤ` → `τ/3 + w/2 + Y ∈ ℤ`.
- `appendix-standard-model/sm-gauge-truncation.md`, `coulomb-charge.md`: the nucleon
  value `Y = +1` and `Y = 2(Q − I₃)` are the strong hypercharge, now `Y_s`.
- `introduction/intro-sm-26-parameters.md`: `g₁` (used for `e/cos θ_W`) → `g′`.

### Strong hypercharge renamed `Y_s`

`eightfold-way/`: baryon-octet-decomposition (+proof), borromean-decuplet-derivation
(+proof), decuplet-equal-spacing, dictionary-flavor-layer, eightfold-intro,
eightfold-open-problems, flavor-charge-assignments, meson-mass-splitting,
meson-octet-decomposition (+proof), q-deformed-flavor-charges-intro.
Lean `QOU/EightfoldWay/DecupletEqualSpacing.lean`: docstrings `Y_s`, binders `Ys`.

Every changed block's `.ts` carries a `status` authorNote dated 2026-12-25 with
the old wording.

### Lean (all compile, lean-direct against a refreshed import cone; no sorry, no new axiom)

| File | Change | Statement change |
|---|---|---|
| `MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean` | `hyperchargeChannel` halved, `qemChannel = T₃ + Y`; proof adds `6 ≠ 0` | none (all stated values unchanged) |
| `knots-particles-confinement/qem-cartan-line-projection.lean` | docstrings | none |
| `QOU/Nuclear/NeutralExchangeSplit.lean` | `charge T Y = T + Y`; `neutralExchange_split` now `gp2 * Y * Y'`, unused `h2` dropped; nucleon blocks `Y = 1/2` | **yes**: rescaled hypercharge |
| `QOU/Nuclear/CoulombNeedsZRemoval.lean` | docstrings (`Y = 1/2`) | none |
| `QOU/EightfoldWay/HyperbolicMesonClaspAndDiquarkSplit.lean` | `splitBundle_killing_traces` literal `1 + (−2/3) = 1/3` → `1/2 + (−1/3) = 1/6` | **yes**: rescaled literal |
| `QOU/EightfoldWay/DecupletEqualSpacing.lean` | `Y` → `Y_s` / `Ys` | none (binder rename) |
| `QOU/StandardModel/QuarkHyperchargeFromDeterminant.lean` | docstrings: `Y_Q = yQ = 1/6` | none |
| `QOU/Confinement/WeakIsospinT3Grading.lean` | `hyperchargeLeft = 1/6`; `gellMannNishijima : Q = T₃ + Y`; `T3_eq_charge_minus_halfY` → `T3_eq_charge_minus_Y`; GMN rows `(…, 1/6)` | **yes**: rescaled; one rename (no importers) |
| `QOU/Confinement/LeptonStrandPremise.lean` | `charge = (w + 2Y)/2`; `lepton_hypercharge : Y = −1/2` | **yes**: rescaled |
| `QOU/StandardModel/Particles/Words.lean` | `charge = T₃ + Y`; up/down `Y = 1/6`, electron `Y = −1/2` | charges unchanged; data rescaled |
| `QOU/StandardModel/NucleonChargeFromStabiliser.lean`, `QOU/BraidsAndKnots/FibreCoamenabilityDischarge.lean` | variables read as doubled `y = 2Y` (renamed `yV`, `yW`) | none (reinterpretation; ring-first, division-free) |
| `QOU/StandardModel/HyperchargeBatteryReduction.lean` | GMN `Q = I₃ + Y`; `sixHypercharge` = PDG `6Y`; `2·6Y = 6B − 6L`; `rh_hypercharge_eq_two_mul_charge` → `rh_hypercharge_eq_charge`; `nucleon_hypercharge_eq_one` → `nucleon_hypercharge_eq_half` | **yes**: rescaled; two renames (no importers) |
| `QOU/Confinement/RightHandedSingletChannel.lean` | `channel_hypercharges` states `6Y = 6Q` (−6, −2, 4, 0) | **yes**: rescaled |
| `QOU/StandardModel/ElectroweakSweedlerScaleAndRGThresholds.lean` | Higgs `Y = 1/2`; field `yHalf` → `hypercharge` | none (rename) |
| `QOU/EightfoldWay/LightQuarkSplitWeakIsospinAndBruhatPsl27.lean` | `slotThreeY` → `slotSixY` (it is the PDG `6Y`) | none (rename, no importers) |
| `QOU/StandardModel/FramedBraidRibbonTwistHypercharge.lean`, `NeutrinoCPSelfConjugacy.lean`, `Confinement/PairwiseChargeEnergyBeta.lean`, `BraidsAndKnots/NucleonWeightSpaceTwoTerm.lean`, `StandardModel/SixStrandClusterChargeGellMannNishijima.lean` (`Y_s = B`) | docstrings | none |

Importers rebuilt and checked: `qem-cartan-line-projection.lean`,
`reeb-hodge-continuum-maxwell-limit.lean`, `AnsatzContentDichotomy`,
`ColemanGlashowIdentity`, `NonetMixingUnconstrained`, both
`CrossNucleonPairWedderburnZRemoval` copies, the six `Particles.Words` importers
and their importers, `BringPrymRiemannRochGenerations`, `LeptonNumberBraidLevel`,
`ElectroweakBosonThresholdsAndWeinberg`.

## Follow-ups (not changed here)

1. **Lean files still in the doubled weak normalisation** (docstrings and some
   data): `QOU/Core/CrossNucleonPairWedderburnZRemoval.lean` and its
   `Transcendental/Nuclear` copy (the GMN slope theorem `α_Y = 1/2` is stated in
   the doubled normalisation; in `Q = T₃ + Y` the slope is `1`; this is a
   statement change and wants its own card), `Confinement/HyperchargeGradingNoGo.lean`
   (`Y_quark = 1/3`, `Y_lepton = −1`), `Nuclear/LeptonTwoTermStokesCovariance.lean`
   (`y_q = 1/3`, `y_ℓ = −1`, paired with the probe below),
   `StandardModel/NeutrinoUnknotSweedlerMassLift.lean` (`cY = ![-1, -1]`),
   `StandardModel/BringA4SeesawPMNS.lean` (`2Y = −2`), 
   `StandardModel/HadronBondMassTowerAndDiracSquareBridges.lean` (`Y_Q = 1/3`),
   `StandardModel/WeinbergTable37cRgAndGoldstoneOrbit.lean` (`Y_W = +1`),
   `StandardModel/WeinbergRotationAndTreeLevelGIM.lean` (states both, `Y_W = +1 (Y = +1/2)`).
2. **Isospin Gell-Mann–Nishijima Lean files** that use bare `Y` for the strong
   hypercharge (`Q = I₃ + Y/2`): `SecondCrossingInvariant`,
   `WritheChargeLeavesNoHypercharge`, `NeutronInnerCharges`,
   `MassTheory/QuarkChargeReduction`, `BraidsAndKnots/IsospinMurphyOctet`,
   `EightfoldWay/GellMannOkuboIdentity`, `EightfoldWay/GellMannOkuboSecondOrder`,
   and the appendix siblings `sm-hypercharge-invariant.lean`,
   `strand-twist-datum.lean`: rename to `Y_s` in docstrings (math unchanged).
3. **Probes in the doubled convention** (no Lean/witness pairing changed by this
   PR, so not rerun): `computations/hypercharge_battery_reduction_probe.py`,
   `computations/probes/coulomb_in_decay_epsilon_probe.py`,
   `computations/probes/lepton_two_term_stokes/lepton_two_term_stokes_probe.py`,
   `computations/probes/colour_hypercharge_y1_probe.py`,
   `computations/probes/named-choices/route_a_dual_weight_charges.py`,
   `computations/probes/neutron_inner_box_decomposition_probe.py`. A changed
   probe needs its witness regenerated.
4. **`notation/definition-index.md`** row `thm:qem-cartan-line-projection` still
   shows the old title `T₃ + Y/2`: the title column comes from
   `folio-assistant-sci/pipeline/generate-index.ts`, which now writes to
   `index-of-definitions/` and would rewrite ~100 unrelated rows; regenerate it
   when that generator is repointed.
5. **Notation register content block** (`notation/notation-collisions.md`) has no
   hypercharge entry; adding one is a content change to offer on a card.
6. `sm-one-generation/sm-og-hypercharge.md` keeps its remark that some texts
   write `Q = T₃ + Y/2`: it describes other literature.
7. Dated `authorNotes` that quote `T₃ + Y/2` (for example
   `introduction/intro-named-choices.ts` 2026-12-08) are history and are left as written.
