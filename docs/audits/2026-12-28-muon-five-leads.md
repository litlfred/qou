# Five untested leads on the muon gap, and what rests only on the proton (2026-12-28)

Bean `qou-6gf9`. Owner, 2026-12-28, decision cards: *"Search for new leads"* (20:56Z), *"Test all five, one at a time"* (21:06Z),
*"Open it, with a Lean proof"* (21:14Z). Follows [the table of failed routes](2026-12-26-mu-p-failed-routes.md).
[Rules](../../computations/probes/muon_five_leads/PREREGISTRATION.md), [probe](../../computations/probes/muon_five_leads/probe.py),
[output](../../computations/probes/muon_five_leads/probe.out.txt).
Lean: [`GroupRingIntertwiner`](../../folio/quantum-observable-universe/lean/MathlibExt/GroupRingIntertwiner.lean),
[`LeptonWordIntertwiner`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/LeptonWordIntertwiner.lean), no `sorry`.
No premise is adopted, no pin moves and no page of the paper changes.

## Result

**None of the five leads explains the 211 ppb gap.** The size of the gap was not used to choose any of them.

| lead | result | reason |
|---|---|---|
| 1. an electron–muon force inside the model's own muonium | fails | the spin-dependent pairings of two words have no energy |
| 2. mixing between the muon and tau states | fails | no non-zero map joins the two words |
| 3. the cross-check with α | half open | it rests on terms that are not derived, but nothing ties the new objects to q |
| 4. the muon's connector is arithmetic, the tau's is not | fails | arithmeticity fixes ratios only, and contradicts the proton law |
| 5. the muon's strip closes after five rounds | fails | the five-fold turn does not select one block |

## 1. Electron–muon force

The paper has two spin-dependent pairings that apply to any two words: [the interaction over n meetings](../../folio/quantum-observable-universe/quantum-universes/categorical-interaction.md)
and [the pair twist](../../folio/quantum-observable-universe/quantum-observable-universes/twist-casimir-origin-remark.md), `θ_a = u^{a(a+2)}` with `u² = q`.
The number of meetings is free, and no rule gives either pairing a unit of energy. Bond energies are defined for nucleons and atoms, not for two leptons. The muonium
files in Lean restate ordinary quantum electrodynamics. So step A fails.

As a check of scale only: with the mass unit `m_e` or `E₀`, the difference `q^{1/2} − q^{−3/2}` between spin one and spin zero is 1e5 to 8e5 eV. The hyperfine splitting of positronium is 8.4e-4 eV.

## 2. Muon–tau mixing

If the law gave a diagonal entry of a mass matrix and the mass were an eigenvalue, mixing would move the muon and leave the proton alone. That needs a map `X` with `X μ = τ X`.

- **Group ring (Lean).** Let `deg : G → ℤ` be a homomorphism and `deg u ≠ deg v`. If `X u = v X` in `R[G]`, then `X = 0`, for every semiring `R` (`eq_zero_of_deg_ne`).
  *Why:* the equation says that `X` has the same coefficient at `g` and at `v g u⁻¹`, and this step always changes the degree by the same non-zero amount. A non-zero coefficient would
  repeat in infinitely many degrees, but `X` has finitely many. The exponent sums of the muon and tau words are 3 and 5 (`muon_tau_intertwiner_eq_zero`), and any two lepton words of different generation differ too.
- **Hecke algebra (probe).** It is not graded by the exponent sum, so each block of the three-strand algebra is checked. On the one-dimensional blocks the values of μ and τ differ by the
  factor `q²` or `q⁻²`. On the two-dimensional block a map exists only if the two share an eigenvalue. The resultant is `−(q²−1)²((q¹⁴+1)/(q²+1))²/q¹⁴`, and all its zeros are roots of unity.
  So there is no map for real `q > 1`.
- **Connectors.** Their images in SL₂(ℤ) have traces 3 and 5 and determinant 1, so they share no eigenvalue.

A mixing term can still be added by hand, with a free size. The rotation between electron and muon that the neutrino comparison uses moves the diagonal entry by about one
electron mass, 23,000 times the gap, so with that rotation the law has to be about the eigenvalue.

## 3. The cross-check with α

**Step A.** The limit "the proton may feel at most 0.67 % of the correction" assumes Form C for α. Three terms of Form C do not follow from the paper's premises
([audit](2026-12-26-what-can-shift-alpha.md)). One of them, `2/(3π)`, is 1.5 million ppb of `1/α`. So the limit is evidence and not a proof.

**Step B.** Two objects were candidates for a volume shared by both laws that depends on q: the L²-Alexander torsion of 4₁ and a quantum volume operator. No definition on main ties the parameter of either one to the real q. Neither is scored.

**What a shared change would do,** from the two masses alone and with no candidate in mind (comparison only): the volume must move by −1,647 ppb and q by −79 ppb. The tree term of `1/α` then moves by −540 ppb. Today's agreement is 0.02 ppb.

## 4. Arithmetic connector

- The figure-eight complement is arithmetic, and it is the only knot complement that is (Reid 1991). The tau's bundle m023 is not. With the shapes `(x, y, y, x)` its gluing equations include `1 − y = y²(1 − x)` and `(1 − x)² = −x²(1 − y)`.
  They give `4x⁴ − 9x³ + 9x² − 4x + 1 = 0`, irreducible over ℚ. The shape field has degree 4, and an arithmetic manifold with a cusp needs an imaginary quadratic field.
- A mass that multiplies under covers is fixed inside one commensurability class up to one free scale. This is true for non-arithmetic classes too, so arithmeticity is not what fixes it, and the scale stays assumed.
- The bundle of the proton word `V³` is the triple cover of the muon's. The same rule gives the proton three muon masses, and the proton law has `2 F_Bor`.

## 5. Strips on Bring's surface

PR #21338 (open) proves that the muon's strip closes after five rounds and the tau's after two. Its five-fold turn acts on every block of S₅.
Its trace is 0 on `(3,2)` and on `(2,2,1)`. A five-cycle is even, so no rule built from its trace separates a block from its product with the sign, and these two are such a pair.
"It fixes no vector" selects `(4,1)` and `(2,1,1,1)`, again a pair. So the turn does not single out the muon's block `(3,2)`.

## Routes rejected only through the proton

Six earlier routes were rejected only because they would also move the proton. They all use the limit of section 3, so they are not excluded by proof. The order is not a ranking.

| route | source | what would exclude it | what would reopen it |
|---|---|---|---|
| one scale shared by both laws, such as the electron unit | PR #19754 | a proof that the unit is exactly `m_e` in both laws | a derived scale other than 1 |
| a change of the volume shared by both laws, form left open | PR #19813 | a proof that the volume in both laws is constant in q | a definition that makes the volume depend on q |
| a relation among states that acts on both particles, near degree 155 | PR #19812 | a derivation of the premise that a letter can always be added | a relation of that degree, found for another reason |
| a term that depends only on the charge, including running masses | PR #19829, row 10 | a proof that the laws give the full physical mass, or that such a term is zero | a charge term with a derived coefficient |
| weak dressing of the masses | PR #19829, row 12 | the same, for the weak force | a weak term with a derived coefficient for both particles |
| the error lies in the proton law, so q itself is off | PR #19742 | a derivation of the 12 and of the slope | a derived change to either one |

**One step would settle all six:** derive the open terms of Form C, or fix q without either mass law. If q stays, all six are excluded. If it moves, they reopen.

Not on this list, because they also fail on size: the specific volume deformations, the ten cutoffs, the corrections from the Borromean word and the other word differences.
Electromagnetic binding fails because the tabulated mass is that of a free muon.

## Literature

- Reid, *Arithmeticity of knot complements*, J. London Math. Soc. (2) 43 (1991) 171–184: not fetched; the theorem is quoted in [arXiv:2307.09409](https://arxiv.org/abs/2307.09409).
- Bowditch, Maclachlan and Reid, *Arithmetic hyperbolic surface bundles*, Math. Ann. 302 (1995) 31–60: not fetched, and not used in an argument.
- L²-Alexander torsion: Garoufalidis and Yoon, [arXiv:2401.01536](https://arxiv.org/abs/2401.01536). Quantum volume: Hahn, Murk, Singh and Brennen, [arXiv:2406.02111](https://arxiv.org/abs/2406.02111).
- Limits on new spin-dependent forces from muonium: Frugiuele, Pérez-Ríos and Peset, [arXiv:1902.08585](https://arxiv.org/abs/1902.08585); Delaunay, Karr and Soreq, [arXiv:2602.20750](https://arxiv.org/abs/2602.20750).
- No new measurement of the muon mass was found up to December 2026.

## Limits

- Lead 2 is about the words, their Hecke blocks and their connectors. A state defined in another way is not covered.
- Leads 1, 3 and 4 say what main does not contain. A new definition could change the answer.
- The list of leads is not proved complete.
