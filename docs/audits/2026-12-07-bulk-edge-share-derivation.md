# The bulk edge share: port conservation gives 1/4, and the premise 1/2 would need (2026-12-07)

**Owner card** 2026-12-07 20:57Z, "Derive the share, then PR". **Lean:** `folio/quantum-observable-universe/lean/QOU/Nuclear/BulkEdgeShare.lean`. **Probe:** `computations/probes/bulk_edge_share/` (preregistration committed first, 0116fc7bf7; `bulk_edge_share_probe.py`, `probe.out.txt`, `bulk-edge-share.witness.json`). Exact arithmetic only. No measured value, no q₀ and no score enter anything here. Nothing is wired and no production number changes.

## Verdict

**The outcome is B for the share and C for 1/2. Case A fails.**

* **s = 1/4 is derived** from premises the corpus already uses. Those premises are K₄ saturation (the premise from which P1 `bond_uses_one_pair` was derived), one per-bond port count p for every bond, and port conservation in the bulk. The proof does not use the value of p, so it does not depend on P1's p = 2.
* **Route A (derive 1/2 without contradicting P1) fails for every uniform multiplicity.** Two strands per bond, both orientations, and a spin or isospin doubling each scale p for every bond alike, and p cancels from the bound. So s = 1/2 cannot come back through any of them.
* **The exact premise 1/2 needs** is a degree-dependent port count: a bulk bond uses half the ports per end that a K₄ bond uses (2·p_bulk = p_K₄). With saturation at both ends, this is *equivalent* to s = 1/2. It is named as the class `BulkBondPortHalving`, with no instance. Nothing in the corpus supplies it. Its contrapositive form is the W6 reading, under which K₄ uses at most half its ports.
* **The missing bulk term is not identified.** The rank-4 antisymmetriser's 1/4 is real and exact, but it is not the edge share. It is a cross-quartet exchange coefficient (see below), and as an edge rule it gives neither 1/4 nor 1/2. So the half of B that asks "identify the missing bulk term structurally" stays open.

## Literature checked

* **Wigner 1937** (`folio/references/wigner1937.json`): SU(4) supermultiplet, saturation. A filled spin–isospin quartet [1⁴] is a singlet. In the corpus this is used in `2026-12-06-bridge-contact-singlet-reduction.md`, which finds that a filled quartet's one-body density is I/4 and a cross-quartet contact has weight 3/8 = (1 − 1/4)/2 on the antisymmetric channels. The 1/4 below is the same number.
* **Hartree–Fock exchange for a closed SU(4) shell** (textbook; Ring–Schuck, *The Nuclear Many-Body Problem*, ch. 5, from general knowledge and not re-read): the exchange term carries 1/N = 1/4 of the direct term for a spin–isospin-independent force. This is the physical reading of A₄ s A₄ = ¼ A₄.
* **Classical antisymmetriser recursion** (Young symmetrisers; standard, e.g. Fulton–Harris §4): (n+1)A_{n+1} = A_n − n A_n s_n A_n, and Λ^{N+1}(ℂ^N) = 0.
* **The q-antisymmetriser in the Hecke algebra:** Jimbo's R-matrix representation; Wenzl 1988 (`library/wenzl1988`, Hecke algebras of type A_n and subfactors), on the q-recursion and its Markov-trace coefficients; Gyoja / Aiston–Morton (`library/arxiv-q-alg-9702017v2`, idempotents of Hecke algebras of type A). Not re-derived. The coefficient is checked numerically below.
* **Jones–Wenzl:** the N = 2 coefficient q²/[2]_q is the Markov weight z_D, consistent with `2026-12-07-edge-share-integrality-nogo.md`.
* **α-cluster / FCC models:** Cook, *Models of the Atomic Nucleus* (`library/cook2011`, reference entry only), the FCC lattice with 2p2n tetrahedra; Brink 1966 α-cluster. No held source gives a bulk bond-share rule.
* **Corpus:**
  * `2026-12-05-port-cap-is-the-valence-budget.md`: the cap fills the three-strand budget, and the deficit sits in inter-quartet contacts that need a carrier other than a bond strand. This agrees with the result here.
  * `2026-12-05-binding-scale-u1-kinetic-term.md` §7: R-b at s = 1/2 "uses W6's port count".
  * The conjecture audit N1 and N5 (`/mnt/project-files/conjecture-audit-2026-12-07/`, `bulk_share_of_three_pairs`).
  * `BondPortNeutrality.lean`, `ThreeStrandPortCapDerivation.lean`, `ContactDependentBudgetConjecture.lean`.

## 1. Port conservation (Lean, proved)

Write p for the ports a bond uses at each end, P for the ports of a nucleon, and s for a bulk bond's occupancy. With K₄ saturated (3p = P) and the bulk within its budget (12·s·p ≤ P), it follows that **4s ≤ 1**. Equality holds when the bulk is saturated.

| theorem | statement | axioms |
|---|---|---|
| `bulk_share_le_quarter` | 0 < p, 3p = P, 12sp ≤ P ⇒ 4s ≤ 1 | propext, Classical.choice, Quot.sound |
| `bulk_share_eq_quarter` | … and 12sp = P ⇒ 4s = 1 | same |
| `bulk_share_le_quarter_of_multiplicity` | p ↦ m·p (m > 0) leaves the bound unchanged (doubling of strands, orientations, spin or isospin) | same |
| `not_half_share` | under the same hypotheses, 2s ≠ 1 | same |
| `half_share_alpha_half_used` | 2s = 1 and 12sp ≤ P ⇒ 2·(3p) ≤ P: K₄ at most half used (W6) | same |
| `half_share_iff_port_halving` | 3p_K₄ = P and 12·s·p_bulk = P with p_bulk > 0 ⇒ (2s = 1 ↔ 2p_bulk = p_K₄) | same |
| `half_share_of_port_halving` | under the class `BulkBondPortHalving` (no instance) ⇒ 2s = 1 | same |
| `bulk_share_P1` | P1's numbers p = 2, P = 6, saturated ⇒ 4s = 1 | same |
| `exchange_coeff_of_top_vanishing` | in any ring, (n+1)A' = A − n·AsA and A' = 0 ⇒ n·AsA = A | propext |
| `cap_eq_fibre_inverse_iff` | 3N = d ↔ d = 3N (the coincidence 3/12 = 1/4 is d = 3·4) | propext, Classical.choice, Quot.sound |

There is no `sorry`. The file is generic over an ordered commutative ring, uses no `[Field]`, and is division-free. It imports only `Mathlib.Tactic`. It was verified with `scripts/verify-lean-direct.sh` against the restored cache, exit 0.

**Why this settles case A.** The tempting reading is that P1 counts one fundamental pair per bond, while a bond also carries two strands, both orientations, or spin and isospin, which would double s. But every such multiplicity applies to the K₄ bonds too, so it multiplies p on both sides and cancels. Only a multiplicity that a bulk bond has and a K₄ bond lacks can move s. In port terms, that means p_bulk = p_K₄/2, or equivalently twice the per-port energy in the bulk. Including the cells' own port use only lowers the bound further, so the no-go is conservative.

**Scope (b) invariant.** The invariant is a port count (degree × occupancy × ports ≤ ports). The exclusion holds for every rule in which the edge weight is an occupancy times a bond energy that does not depend on degree. It does not exclude a rule whose bond energy depends on degree. That loophole is exactly the named premise.

## 2. The rank-4 antisymmetriser (probe, preregistered; all predictions held)

| check | result |
|---|---|
| A1, classical: A_N s A_N = c·A_N on (ℂ^N)^{⊗(N+1)} | c = 1/2, 1/3, 1/4 for N = 2, 3, 4 exactly; A_N idempotent |
| A2, Hecke (T − q)(T + q⁻¹) = 0, at the test point q = 11/10 | A T_N A = (q^N/[N]_q)·A; A(q − T_N)A = ([N−1]_q/[N]_q)·A; A T_N⁻¹ A = (q^{−N}/[N]_q)·A, for N = 2, 3, 4 |
| the strategies doc's "−1/[4]_q" | **holds for none of the three operators.** The correct q-form at N = 4 is A(T − q)A = −([3]_q/[4]_q)·A, or A T A = (q⁴/[4]_q)·A |
| N = 2 | q²/[2]_q = z_D, the Markov weight |
| F, FCC split into the disjoint nearest-neighbour tetrahedra of the cubic cell | each site has 3 of its 12 nearest neighbours inside its quartet, 9 outside, and 0 of its 6 second neighbours inside |

**Reading.**

* The 1/4 is 1/N, with N = dim(spin ⊗ isospin) = 4. It is the coefficient with which a nucleon exchanges with one member of a filled quartet it does not belong to. Equivalently, it is the one-body density I/4 of a [1⁴] singlet: the Fock-to-Hartree ratio for a closed SU(4) shell.
* It does not depend on any degree, so it is not the degree-12 bulk share. It coincides with the port cap's 3/12 only because 12 = 3·4 (`cap_eq_fibre_inverse_iff`).
* Its natural support is cross-quartet contacts: 9 of 12 nearest neighbours under a disjoint-quartet split, and all second neighbours (the K2 octahedron diagonals). It does not act on every edge.
* As an edge rule ("weight 1 inside a filled quartet, 1/4 across"), the bulk average is 7/16. That is neither 1/4 nor 1/2.
* So the antisymmetriser neither derives 1/2 nor supplies the missing term on its own. It does give a parameter-free weight for the cross-quartet and second-neighbour contacts that K2 adds. The SU(4) fibre ℂ⁴ = spin ⊗ isospin is a **named premise** here (Wigner), not derived from the strand model.

## 3. What is open

1. **The missing bulk term (second half of B).** On P1-consistent edges (s = 1/4), the strong-fixes audit leaves about 2.5 MeV per nucleon of heavy shortfall. No term derived here closes it. The port-cap audit already placed the deficit in inter-quartet contacts with a non-strand carrier.
   * A candidate structure, not tested and not preregistered for a score: cross-quartet and second-neighbour contacts at the exchange weight 1/4 (or the corpus's 3/8 channel weight).
   * Before any score, this needs a rule that identifies the disjoint quartets from the corpus (the open item of the 2026-12-06 bridge audit).
2. **`BulkBondPortHalving`.** It would need a structural reason for a bulk bond to use one port per end while a K₄ bond uses two. `BondPortNeutrality` (`bond_one_strand_not_neutral`) already excludes a single strand as a neutral bond. So the premise looks hard to instance. That is an observation, not a proof.
3. **The q-form at q₀.** Using A T A = (q^N/[N]_q)·A instead of 1/N in any rule is a choice still to be made. It is not made here.

Verification: `python3 -I computations/probes/bulk_edge_share/bulk_edge_share_probe.py` (exit 0, "all predictions held: True").
