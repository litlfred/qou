A molecule is named in outside databases by its InChI string and its InChIKey. The InChI string is invertible to the structure; the InChIKey is a fixed-length hash of the string and is used only as a lookup label. Neither is a braid word. The reading below assigns a weighted bond graph to a molecule from its InChI layers, and is an ansatz to be tested, not a derived result.

| InChI layer | Object read from it |
|---|---|
| formula | multiset of atoms |
| isotopic layer | mass number $A$ of each atom, hence $3A$ nucleon strands |
| connectivity | bond graph, fixed up to graph isomorphism |
| hydrogen layer | terminal hydrogen atoms |
| bond order | not in InChI; taken from the structure; a bond of order $b$ is read as $b$ crossings |
| aromatic bond | convention: weight 3 in a doubled scale (single 2, double 4); this makes the benzene word independent of the Kekulé structure but doubles every other crossing count |

Charge and stereo layers have no reading here. A sign rule for the stereo layer can be written, but it takes the sign from the label it would explain, so it adds no content.

For the one-bond graphs, the Kauffman bracket of the alternating link whose Tait graph is the bond multigraph is $-A^{3}$ for order 1, $-A^{4}-A^{-4}$ for order 2 (the Hopf link) and $A^{-7}-A^{-3}-A^{5}$ for order 3 (the trefoil), checked by exact state sum. This checks only the graph-to-link dictionary.

A molecule is therefore labelled by the pair (strand weights, bond multigraph up to isomorphism). Distinct molecules can share a link class: ethanol and dimethyl ether have the same weights and Tait-graph polynomial, so the labelled graph, not the link class, is the key. The InChIKey is tabulated beside it, and several keys can share a first block: isotopologues such as H2, HD and D2 do.

| Molecule | InChIKey | Nucleon strands | Bond orders |
|---|---|---|---|
| H2 | UFHFLCQGNIYNRP-UHFFFAOYSA-N | 6 | 1 |
| HD | UFHFLCQGNIYNRP-OUBTZVSYSA-N | 9 | 1 |
| D2 | UFHFLCQGNIYNRP-VVKOMZTBSA-N | 12 | 1 |
| H2O | XLYOFNOQVPJJNP-UHFFFAOYSA-N | 54 | 1, 1 |
| N2 | IJGRMHOSHXDMSA-UHFFFAOYSA-N | 84 | 3 |
| CO | UGFAIRIUMAVXCW-UHFFFAOYSA-N | 84 | 3 |
| HCl | VEXZGXHMUGYJMC-UHFFFAOYSA-N | 108 | 1 |

Database lookups by InChIKey: PubChem (`https://pubchem.ncbi.nlm.nih.gov/#query=<InChIKey>`), Wikidata (property P235, InChIKey), ChEBI (`https://www.ebi.ac.uk/chebi/` search by InChIKey), NIST Chemistry WebBook (`https://webbook.nist.gov/` search by InChI). The molecule table `computations/probes/inchi_braid_map/molecule_table.json` holds the full strings.
