# The fewest-pairs rule gives `BulkBondPortHalving` in the saturated bulk, but not the one-cell classes (2026-12-14)

**Owner card** 2026-12-14 17:14Z, thread "Work the open-problem attack strategies", verbatim option: *"α and β decay bulk term"*. Scope (b) for the bulk, scope (a) for the finite complexes. Nothing is wired, no scored row moves and no content block changes.
**Preregistration** (committed before the probe and the Lean existed): `computations/probes/bulk_port_halving/PREREGISTRATION.md`, commit `cad7d9252`.
**Lean:** `folio/quantum-observable-universe/lean/QOU/Nuclear/BulkPortHalvingFewestPairs.lean`. It is ring-first and division-free, with no `sorry`. Axioms are within {propext, Classical.choice, Quot.sound}. `scripts/verify-lean-direct.sh` exits 0.
**Probe:** `computations/probes/bulk_port_halving/{probe.py,probe.out.txt,bulk-port-halving.witness.json}`. It uses exact integer counts only, with no AME, CODATA or q-dependent value.

## Literature and corpus first

* `2026-12-07-bulk-edge-share-derivation.md`: s = 1/2 holds exactly when 2·p_bulk = p_K₄ (`half_share_iff_port_halving`), the class `BulkBondPortHalving` has no instance, and open item 2 asks for a structural reason.
* `2026-12-07-edge-share-integrality-nogo.md`: no trace value gives 1/2, so a derivation must divide by a classical count.
* `BondPortNeutrality.lean`: a single strand is not neutral as a two-node web (`bond_one_strand_not_neutral`), and `K₄` has no neutral single-strand orientation (`k4_no_single_strand_orientation`). Its scope note says this "does not exclude single strands inside oriented cycles". That loophole is the one used here.
* `prop:ckm-web-port-cap-and-mode-sum` item 1 (the (3,3)-web node with 6 ports), P1 `bond_uses_one_pair`, and P2 saturation (`ThreeStrandPortCapDerivation.lean`).
* The FCC nearest-neighbour graph and its 6 bond lines are standard (Conway–Sloane, *Sphere Packings*, ch. 4, the A₃/D₃ lattice; from general knowledge, not re-read). Cook, *Models of the Atomic Nucleus* (`library/cook2011`, reference only) uses the FCC nucleon lattice. No held source states a port or strand rule for bonds.

## Results

| id | prediction | result |
|---|---|---|
| L1 | a saturated (3,3) node of degree d needs at least max(0, 6 − d) pairs, and the minimum is reached; singles alone suffice iff d ≥ 6 | **Holds.** `pairs_lower_bound`, `fewest_pairs_count`, `fewest_is_fewest`, `singles_only_iff` |
| L2 | `K₄` (d = 3) is all pairs, so p_K₄ = 2, which is P1 | **Holds.** `k4_all_pairs` |
| L3 | the FCC bulk saturates with single strands, 3 out and 3 in along three bond lines; so p_bulk = 1, giving an instance of `BulkBondPortHalving 2 1` and s = 1/2 = 6/12 | **Holds.** `fcc_dir_nn`, `fcc_dir_injective`, `fcc_out_ne_in`, `fcc_dir_preserves`, `fcc_bulk_singles`, instance `fewestPairs_portHalving`, `fewestPairs_half_share` |
| L4 | the choice of lines does not move the share | **Holds, with a corrected count.** The preregistration said "8 choices, one per sign pattern". The correct count is C(6,3) = 20 choices of three lines (times 2³ orientations, which do not change which bonds are used). Each line lies in 10 of the 20 choices (`line_choice_half`), so every bond is used with probability 1/2. |
| P4(a) | on the production complexes, fewest pairs does not reproduce the t_e classes | **Holds.** Over A = 2 … 430 there are 437,700 edges. 293,441 are classified alike. **122,705** edges with t_e ≤ 1 can carry single strands at both ends, so fewest pairs gives them 1/2 where the one-cell rule gives z_D. **1,796** edges with t_e ≥ 2 have an endpoint that cannot saturate with singles. Every forced-pair edge (507) has t_e ≤ 1, as predicted. The preregistration's phrase "single-capable edges include more than the t_e ≥ 2 edges" is true as a count but not as a superset, because of the 1,796. |
| P4(b) | nodes with 3 < d < 6 leave the pair placement open | **Holds.** 21,554 edges touch a node of degree 4 or 5, or a node of degree at most 2, which cannot saturate. |

## Reading

* **The bulk value 1/2 is derived from one stated rule.** Under the corpus premises (a (3,3) node, neutrality, P2 saturation) plus the **fewest-pairs rule** (use single strands wherever neutrality allows), a `K₄` bond is a conjugate pair and a saturated FCC bulk bond is a single strand. That is exactly `BulkBondPortHalving`, and the share is the classical count 6/12, as the integrality no-go requires. The neutrality obstruction that rules out single strands in `K₄` is what forces pairs there, so the degree-dependent port count that the 2026-12-07 audit asked for comes from neutrality, not from a new constant.
* **Fewest pairs is a named premise, not derived here.** It is a minimality choice. The alternative, "always pairs", is consistent and gives s = 1/4.
* **It does not derive `conj:one-cell-edge-share-rule` as stated.** The rule's classes depend on node degree, not on t_e. A third of the edges are classified differently, and the boundary (degree 4 and 5) needs a further placement choice. So the conjecture's bulk value has a derivation, but its t_e split does not.
* **Nothing was scored.** Per the preregistration, a completed boundary rule (fewest pairs plus a placement rule at degrees 4 and 5) would need its own preregistration and an owner card before any AME comparison. The heavy-overbinding thread's vertex-class split of a_vol (PR 14257, `t10-bulk-vertex.json`) is the place to read its effect.

## Not done here

* Option B: the rank-4 cross-quartet exchange (1/4) as a bulk term in the α step. It still needs a corpus rule for the disjoint quartets.
* The q-form at q₀ of any bulk share. The 1/2 here is a classical count, constant in q.
