# FCC on a covering of Bring's surface, with a quadratic extension (2026-12-27)

**Scope:** this note, probe scripts, an inventory and one Lean file, `QOU/Nuclear/SixLoopFccCover.lean`. No paper text, number or scorecard row changes. No nuclear measurement is used. The MeV figures use today's binding code, whose scale rests on its usual calibration inputs (particle masses). q is constant.

**Owner's words and choices.** 13:47 UTC: *"I didn't want to abandon the fCC. I wanted to combine it"*. Card taps: *"Work out both"* (13:52), *"Covering with quadratic extension"* (14:00), *"Open it, merge when green"* for the Lean file (14:15).

Status words: **Lean** = proved in `SixLoopFccCover.lean`, without `sorry`; **by hand** = short argument here; **computed** = script in `computations/probes/fcc_covering_bring/`; **reading** = a physical name, not derived.

## Verdict

1. The whole FCC contact graph lies without crossings on a covering of Bring's surface with one sheet per FCC site. Nuclei of every size fit.
2. A quadratic extension can be added so that every contact joins the two sheets q and 1/q. Each site then has two places.
3. If the sheets are read as proton and neutron, two neutrons share no contact and a proton and a neutron do. **This reading is in doubt** (§3): charge is then not well defined for a nucleon carried round a triangle of contacts.
4. In that cover no three places are in mutual contact. Triangle and tetrahedron energies must then be counted on the FCC sites, or they vanish.
5. Following a contact exchanges the sheets, so on this reading one nucleon cannot move to a neighbouring site and keep its charge.

## Literature

Periodic graphs as abelian covers of finite graphs are standard (Sunada, *Topological Crystallography*; Baez, *Topological Crystals*, arXiv:1607.07748). Separators for graphs of bounded genus: Gilbert, Hutchinson and Tarjan, J. Algorithms 5 (1984). These were found by search and not read in full here. The corpus has the FCC and the Bring blocks separately; a text search found no block that joins them this way.

## 1. The covering

Draw six loops through one point of a surface so that they bound one face. One vertex, six edges and one face give genus 3. Bring's surface has genus 4: the fourth handle sits inside the face, which is then a torus with one hole and not a disc. The Lean file is about the loops alone and not about Bring's surface. The construction uses only the genus, so it works on any surface of genus 3 or more. Send the loops to the six pairs of FCC contact vectors. The boundary of the face runs along each loop once each way, so the vectors cancel, and the map from the first homology to the FCC lattice is well defined. It defines a covering whose sheets are the FCC sites, and the loops lift to the contacts.

| Statement | Status |
|---|---|
| One vertex, one face, genus 3 | Lean, `one_vertex`, `one_face`, `euler_genus_three` |
| Every lifted face closes | Lean, `lifted_face_closes` |
| Lifted loops are exactly the pairs at squared distance 2 | Lean, `contact_iff`, `dir_injective` |
| The fourth handle, and the drawing and the covering as surfaces | by hand (standard) |
| Six explicit loops on the {5,4} tiling, each at most 6 edges | computed, `six_loops.json` |

The system of loops is not unique, and nothing here selects one.

**Cubic symmetry** (computed). The S₄ that fixes one Bring coordinate acts on the homology. Its equivariant maps to a rank 3 lattice form a two-parameter family. In the 25 cases tried the image is the body-centred lattice, which contains FCC at index 4. In the case with the shortest links, FCC contacts are only the third nearest sheets. So the symmetry does not select FCC.

## 2. The quadratic extension

The six loops are independent modulo 2 (one face, intersection form of full rank on them). So a class in H¹(·; ℤ/2) with value 1 on all six exists. It gives an unbranched double cover of Bring's surface, of genus 7. By Hilbert's theorem 90 it is the extension x² - δx + 1 for a suitable meromorphic δ (by hand).

| Statement | Status |
|---|---|
| Contacts join opposite sheets only | by definition; `no_contact_same_sheet` in Lean |
| No three places are in mutual contact | Lean, `no_triangle` |
| A triangle of FCC sites exchanges the sheets, so this is not two copies | Lean, `triangle_exchanges_sheets` |
| No such double cover is fixed by S₅ or A₅; exactly three are fixed by the S₄ of one Bring coordinate | computed |
| Exactly three other covers are fixed by the S₃ × S₂ that keeps the 3 + 2 split of the hypercharge vector; none is fixed by both groups | computed, `triangle_and_split.py` |
| Six loops that all exchange the sheets can be chosen for any nonzero cover, so for each of these six | by hand: diffeomorphisms of the surface act transitively on the nonzero classes mod 2 (transitivity of the symplectic group computed) |

This δ is not the paper's q(p), which is real and at least 1 and gives two separate copies.

## 3. Reading the sheets as proton and neutron

**In doubt: the triangle.** Three contacts round a triangle of FCC sites exchange the sheets an odd number of times. The exchange reverses T₃ and leaves the hypercharge Y alone, so Q = T₃ + Y does not return to its value for a nucleon carried round a triangle.

- *No choice of cover avoids this.* Only the parity matters, and three exchanging contacts are always odd. This includes the three covers with the S₃ × S₂ symmetry.
- *The two wishes exclude each other.* Let every triangle keep the sheet. Then the signs come from a homomorphism of the FCC lattice to ℤ/2, and at most four of the six contact directions exchange the sheets (computed, 8 patterns). At least 4 of a site's 12 neighbours are then on the same sheet, so two neutrons can share a contact again.
- *What survives.* A sheet can still be a fixed label of a place: each place has one label, so charge is well defined there, and no nucleon is carried along a contact. Then the contacts say only who may bind. If a contact carries a nucleon, the reading fails unless something else carries the charge.

**What the paper already has.** [`np-split-galois-pairing`](../../folio/quantum-observable-universe/observations/np-split-galois-pairing.md) computes the traces of the proton word on the two nucleon weight sectors as q⁻¹t and q t, with t unchanged by q ↔ q⁻¹. So the two sectors are t times the two roots of x² - [2]x + 1, and the involution of the quadratic extension swaps them. That is a reason to match sheets with nucleon sectors: following a contact exchanges the roots, and so exchanges the sectors. It is not a derivation. There the loop value [2] is constant; here δ must vary over the surface, and no rule says that a nucleon at a place on the sheet q is in the sector with trace q t.

- **Two neutrons** share no contact, in any arrangement, and neither does any group of neutrons.
- **Light nuclei** have at most 1, 2 and 4 contacts for (Z, N) = (1,1), (1,2) and (2,2), under each rule tried for how many nucleons a site holds (computed).
- **FCC with one nucleon per site** keeps at most 4 contacts per nucleon of 6. Every contact lies in the same number of tetrahedra, and a tetrahedron has at most 4 unlike pairs of 6 (by hand).
- **Triangles and tetrahedra.** Counted on the cover there are none, and the strong part of helium-4 falls from 20.9 to 4.6 MeV in today's code. Counted on the FCC sites, only the bonds between like nucleons go: 20.9 becomes 19.1 MeV at A = 4, and 2279 becomes 1991 at A = 208. Neutrons alone then give 0 (computed; strong part only, no motion).
- **Motion.** A step along a contact exchanges the sheets. A nucleon keeps its charge only over an even number of steps, or if its partner is exchanged too.
- **Isospin.** An unlike pair of isospin 1 is treated differently from two neutrons, so isospin symmetry is broken by the graph itself.
- **Spin.** The graph says nothing about spin.

## 4. The way not taken: crossings on Bring's surface itself

A ball of FCC drawn on a fixed surface has at least a constant times A^(4/3) crossings. Replace crossings by vertices: a graph with A + c vertices on a surface of fixed genus can be halved by cutting order √(A + c) edges, and a ball of FCC needs order A^(2/3) (by hand, using the separator theorem). So an energy that is the same for every crossing outgrows the binding if it is a cost, and binds without limit if it is a gain. Only cancelling crossings fit FCC at every size. Counts: `both_ways.out.txt`.

## Open

1. A rule that puts the nucleon on the sheet q in the weight sector with trace q t (§3 gives the match, not the rule).
2. A rule for spin, and what replaces isospin symmetry.
3. Whether triangle and tetrahedron energies belong to the FCC sites.
4. How nucleons move.
5. A choice of loops.

**Inventory.** Every block, Lean file and script that uses FCC: [`2026-12-27-fcc-use-inventory.md`](2026-12-27-fcc-use-inventory.md). Its verdicts were written for the case where FCC is *replaced* by graphs on Bring's surface. That is not the plan, so read it as a list of uses.
