# Strong charge symmetry from equivariant readouts; the port cap's equal-bond premise

Date: 2026-12-13. Thread "Derive weak-mixing running period (Opus)". The owner chose to work the
conditionals `conj:strong-charge-symmetric` and the port cap / linear spectral measure
(beans `qou-6ldx`, `qou-e2gh`). No measured value enters. No production number changes. Nothing
is wired.

## Literature and corpus first

- `QOU/Nuclear/EdgeIsospinChannelSymmetry.lean` and
  [`2026-12-03-edge-isospin-channels.md`](2026-12-03-edge-isospin-channels.md): a weight-space
  trace of a `U_q(sl₂)`-equivariant operator depends on `m₂ = 2T_z` only through `|m₂|`
  (`weightSpaceTrace_mirror`). Per-bond channel weights `w₀ ≠ w₁` for every bond letter (E3).
- `QOU/Nuclear/MirrorPlacementSymmetry.lean`: the class `StrongChargeSymmetric`, the mirror rule
  `mirrorSym`, and its uniqueness (`eq_mirrorSym_of_symm_of_agree`).
- `QOU/Nuclear/ThreeStrandPortCapDerivation.lean` and
  [`2026-12-07-port-cap-spectral-measure.md`](2026-12-07-port-cap-spectral-measure.md): the port
  cap `min(1, 3/d)` from premises P1 (one pair per bond), P2 (energy minimisation) and P3
  (bond-independent pair energy).
- Classical background: charge symmetry and charge independence of the nuclear force follow from
  isospin invariance (Wigner 1937). The point here is that in this model the isospin invariance is
  a theorem (Jimbo–Schur duality), not an input.

## 1. Strong charge symmetry holds for every equivariant readout (positive)

New Lean file `QOU/Nuclear/EquivariantReadoutChargeSymmetric.lean` (generic `CommRing`,
no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only; checked by `lean`-direct with
`-DautoImplicit=false -s 65536`).

A nucleus with `z` protons and `n` neutrons sits at weight `m₂ = n − z`. Define
`equivariantReadout g tN tD s z n = g (z+n) (weightSpaceTrace tN s (n−z)) (weightSpaceTrace tD s (n−z))`
for any combining function `g`.

- `equivariantReadout_strongChargeSymmetric`: every such readout is an instance of
  `StrongChargeSymmetric`.
- `equivariantReadout_eq_mirrorSym`: if it agrees with a placement evaluator `S` on the
  neutron-rich side, it equals `mirrorSym S` everywhere.

**What stays named.** (i) The block form `1 ⊗ M` on each isotypic part (Schur's lemma for the
Jimbo representation) is numerical in the Dec 3 probe (commutators below 10⁻⁴⁵), not formalised.
(ii) The production strong part fills a preferred sublattice with protons first; it is a classical
placement, not a readout of this form, so it is not covered (`mirrorSym_ne_of_not_symm`).

So `conj:strong-charge-symmetric` is no longer a bare premise: it holds for every strong part the
categorical model computes, and the one thing that breaks it is the classical placement step.
Status of the block is unchanged pending an owner call on how to record this.

## 2. The port cap's equal-bond premise fails on mixed-isospin graphs (scope (a) negative)

P2 and P3 assume every placed pair binds with the same energy `−c` on every bond. The Dec 3 edge
computation gives per-bond log binding by pair isospin, with `w₀ ≠ w₁` for every letter. For the
ruled bond word, the Temperley–Lieb cup–cap `e = q − σ` (owner ruling 2026-12-07, which replaced
`V(2)³`), `w₀ = 0.40383`, `w₁ = 0.81807` (ratio about 2.0). The superseded `V(2)³` gives
`0.003468` / `0.007958` (ratio about 2.3); the conclusion is the same for both. Within `T = 1` the bond is
charge independent (`pp = nn = np`), so bonds are equivalent only when all bonds share one pair
isospin.

Consequences:

- **P2 survives.** Saturation (a ground state uses `min(3, d)` bonds) needs only positive bond
  energies.
- **P3 fails as stated.** With inequivalent bond energies the ground state prefers the stronger
  bonds, so the occupancy is not permutation invariant and the share per bond is not `3/d`.
- So `min(1, 3/d)` is the bond-average of a non-uniform occupancy, not a derived per-bond share,
  on any nucleus with both `T = 0` and `T = 1` pairs.

This is a statement about computed model quantities, not about data. Scope (a): it says the
uniform share is not derived as is; it does not exclude a cap of this form in a closure that
weights channels.

## 2b. Vacuum-ring rework of the port cap (scope (a))

Owner asked to redo the occupancy question in the braided monoidal picture: bonds as Temperley–Lieb cup–caps
`e = q − σ` in the vacuum ring, binding as `L = −ln tr` of the closed diagram. Preregistered in
`computations/probes/port_cap_channel_weighted/PREREGISTRATION.md` (Addenda A and B), exact in `ℤ[q, q⁻¹]`.

- Star with one centre nucleon and `k` neighbours: `L(k) = k ln[2]_q` for `k = 1..4`. No saturation at the
  fourth bond, so the vacuum-ring trace does not produce a cap of 3 per nucleon.
- Three nucleons, three bonds: a strand **tree** gives `3 ln d` exactly; a repeated bond gives 0 exactly
  (`e² = d e`); a strand **cycle** gives `tr = −q^{∓3} d^{-2}`. So the closing bond adds no `1/d`, and brings
  a sign and a factor `q^{∓3}` that looks like a framing curl.
- Reading, not proved: the trace counts a spanning forest of the strand graph. Any saturation comes from strand
  cycles. Nothing is wired and no binding number changes.

## 2c. Later port-cap results (all scope (a), nothing wired)

Probes and witnesses are in `computations/probes/port_cap_channel_weighted/`. Each was preregistered in its `PREREGISTRATION.md` addendum before it ran.

- **All bonds in the vacuum ring (Addendum D).** Deuteron: tr = d^-5(2q^12+q^8+q^4). ⁴He with all 54 bonds: tr(⁴He) = q^54 · tr(²H)^2. The binding ratio is 2.0, against 12.7 in AME.
- **Isospin weights (Addendum E).** Whenever the unlike-pair weight is at least the like-pair weight, the max-weight strand forest in ⁴He uses only unlike bonds (11, against 5 in the deuteron). The ratio stays at 2.2, so isospin weights alone cannot fix it.
- **Classical LP occupancy (3-port b-matching).** Compared with live contact-budget production, which is the right baseline (the first comparison wrongly used the retired capped rule):
  - better for A ≤ 16 (⁴He −28.7 → −6.3 %);
  - worse by about 20 points for A ≥ 40.
- **Hybrid low-coordination cap (Addendum F, owner card 2026-12-13).** Mean |error| % with shell, light / heavy:
  - production: 17.8 / 5.8;
  - F1 (full occupancy only where both ends have degree ≤ 3): 13.3 / 5.8. It reaches only ⁴He.
  - F2 (max(1/2, LP)): 6.5 / 13.9. It overbinds every A ≥ 16.
  - Both fail the preregistered criterion.
- **What these negatives show.** The occupancy correction the data need falls from about +20 points at A = 12 to about 0 at A ≥ 40. None of the degree-local rules tried produces that fall.

## 3. Linear spectral measure: unchanged

The argument `q⁻¹` is derived; the prefactor needs the unit `I₀² = q⁴·E₀`
(`linearSpectralMeasure_dirac_unit_iff`). That is the E₀ / U-1 energy-unit gap, recorded as a
Reading by the owner. Not closable here.

## Open

- Formalise Schur's lemma for the Jimbo representation (removes the numerical step in §1).
- A channel-weighted port cap: occupancy from ground states with `w₀`, `w₁` bond energies.
