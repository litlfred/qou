# FCC on a covering of Bring's surface, with a quadratic extension (2026-12-27)

**Scope:** this note, probe scripts, an inventory and one Lean file, `QOU/Nuclear/SixLoopFccCover.lean`. No paper text, number or scorecard row changes. No nuclear measurement is used. The MeV figures use today's binding code, whose scale rests on its usual calibration inputs (particle masses). q is constant.

**Owner's words and choices.** 13:47 UTC: *"I didn't want to abandon the fCC. I wanted to combine it"*. Card taps: *"Work out both"* (13:52), *"Covering with quadratic extension"* (14:00), *"Open it, merge when green"* for the Lean file (14:15).

Status words: **Lean** = proved in `SixLoopFccCover.lean`, without `sorry`; **by hand** = short argument here; **computed** = script in `computations/probes/fcc_covering_bring/`; **reading** = a physical name, not derived.

## Verdict

1. The whole FCC contact graph lies without crossings on a covering of Bring's surface with one sheet per FCC site. Nuclei of every size fit.
2. A quadratic extension can be added so that every contact joins the two sheets q and 1/q. Each site then has two places.
3. The sheets are **not** proton and neutron. That reading was tried and is withdrawn (§3). The ruled bond e = q - σ already treats a proton-neutron pair and a neutron pair differently, and it keeps charge.
4. In that cover no three places are in mutual contact. Triangle and tetrahedron energies must then be counted on the FCC sites, or they vanish.
5. So the quadratic extension has no proven use inside the nucleus yet. The covering by FCC sites does not depend on it.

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

## 3. Why the sheets are not proton and neutron

**The reading fails on a triangle.** Three contacts round a triangle of FCC sites exchange the sheets an odd number of times. The exchange reverses T₃ and leaves the hypercharge Y alone, so Q = T₃ + Y does not return to its value for a nucleon carried round a triangle.

- *No choice of cover avoids this.* Only the parity matters, and three exchanging contacts are always odd. This includes the three covers with the S₃ × S₂ symmetry.
- *Keeping the sheet round triangles costs the separation.* Let every triangle keep the sheet. Then the signs come from a homomorphism of the FCC lattice to ℤ/2, and at most four of the six contact directions exchange the sheets (computed, 8 patterns). At least 4 of a site's 12 neighbours are then on the same sheet, so two neutrons can share a contact.
- *It breaks isospin.* An unlike pair of isospin 1 would be treated differently from two neutrons.

**The ruled bond needs no sheets.** The bond between two nucleons is e = q - σ (ruling of 2026-12-07). By [`2026-12-27-bond-moves-proton.md`](2026-12-27-bond-moves-proton.md), each nucleon a doublet, it is zero on two equal nucleons and exchanges a proton and a neutron. On that pair it has rank one: it is [2] on one combination and 0 on the other. At q = 1 the combinations are isospin 0 and 1. So no nucleon is carried alone, charge is kept, and isospin symmetry is kept at q = 1.

**What stays a coincidence of formulas.** [`np-split-galois-pairing`](../../folio/quantum-observable-universe/observations/np-split-galois-pairing.md) gives the two nucleon weight sectors the traces q⁻¹t and q t, and the involution q ↔ q⁻¹ swaps them. That is a statement about traces. It does not say that a nucleon sits on a sheet.

`unlike_only.py`, `quadratic_extension.py` and `triangle_and_split.py` hold the counts made while the reading was tried. They are kept as a record and support no claim about nuclei.

## 4. The way not taken: crossings on Bring's surface itself

A ball of FCC drawn on a fixed surface has at least a constant times A^(4/3) crossings. Replace crossings by vertices: a graph with A + c vertices on a surface of fixed genus can be halved by cutting order √(A + c) edges, and a ball of FCC needs order A^(2/3) (by hand, using the separator theorem). So an energy that is the same for every crossing outgrows the binding if it is a cost, and binds without limit if it is a gain. Only cancelling crossings fit FCC at every size. Counts: `both_ways.out.txt`.

## Open

1. What the quadratic extension is for inside a nucleus, if anything.
2. The energy scale, sign and range of the bond e, and a rule for spin.
3. Whether triangle and tetrahedron energies belong to the FCC sites.
4. How a whole nucleon moves. The bond moves charge only.
5. A choice of loops.

**Inventory.** Every block, Lean file and script that uses FCC: [`2026-12-27-fcc-use-inventory.md`](2026-12-27-fcc-use-inventory.md). Its verdicts were written for the case where FCC is *replaced* by graphs on Bring's surface. That is not the plan, so read it as a list of uses.
