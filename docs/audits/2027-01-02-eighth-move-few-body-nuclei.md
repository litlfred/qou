# The eighth move: nuclei of two, three and four nucleons

Draft, 2027-01-02. Nothing is merged before the owner has seen it.

## What moves

The section "Kirchhoff–Tellegen Port Reduction and Few-Body Primordial Binding" of *Nuclear Interactions and Binding* has eleven pages. I read all of them in full, with their two comparison pages in the Empirics volume.

| Page | Where it goes | Why |
|---|---|---|
| `prop:light-nuclei-v3-bond-deficit` with proof | speculations | one proposition and its proof named it in a parenthesis, as a parallel; no result uses it |
| `prop:kirchhoff-tellegen-ckm-light-binding` with proof, `rem:kirchhoff-tellegen-port-reduction-reading`, `rem:kirchhoff-tellegen-light-binding-signs` | speculations | determinants of small matrices; that the matrices describe nuclei is a reading, because the operator on the quark strands is not defined |
| `prop:deuteron-and-hall-post-three-body` with proof | speculations | identities for a standard pion-exchange model; used only by the next page |
| `prop:fujita-miyazawa-3n-bbn-qvalues` with proof | speculations | arithmetic identities; one theorem cited it without using it |
| `rem:few-body-tensor-hall-post-comparison`, `rem:fujita-miyazawa-3n-bbn-qvalues-comparison` (Empirics) | speculations | each interprets one of the two propositions above |
| section opening | Recycle Bin | replaced by a shorter opening in the speculations |

The speculations get a section "Nuclei of two, three and four nucleons" in *Open Questions on Nuclei*. The moved pages keep their wording; only their links change. The old texts are in the Recycle Bin, `retired-blocks/2027-01-02-few-body-port-networks`.

All of this follows the accepted plans of the two chapters.

## What changes in the main volumes

- The ribbon spin–orbit proposition and its proof lose one parenthesis each, which named the bond deficit as a parallel.
- The theorem on the triton's axial current loses one citation.
- Three pages on the operators of the Standard Model (Annexes) cited the port determinants. One link now goes to the two-port calculus in the same chapter, whose item 3 proves the step from star to triangle; the cell named the opposite direction and is corrected. One now goes to the proposition that proves the identities of row 32. The other two are dropped, because the sentence defines its terms itself.
- The chapter thread and the openings of two sections are adapted.
- The accuracy table keeps its three rows on these pages. Only the links change.

## What was checked

- The identities of the first three propositions that carry the argument hold by exact computation: both braid traces, the three port determinants, and the two cancellations at the origin (`docs/audits/2027-01-02-eighth-move-few-body-check.py`, needs `sympy`).
- The bond deficit at the input $q_0$ is $0.0015$, which gives $6.3$ keV at the scale of the model. The new opening says "far below the binding of the deuteron" for this ($2.2$ MeV).

- Found by the independent reader, older than this move and left for a separate repair: in the port-determinant proposition, item 3 compares $1 + 4g^2$ with the deuteron, where the determinant printed above it gives $1 + 6g^2$ at the same value. The sign is the same in both cases. The remark on light nuclei uses the right one.

## Conjectures

None leaves. The open point of the section, an operator on the quark strands whose reduction is the port matrix, stays open in the remark and under bean `qou-bpn1`.

## Lean

The block files move with their pages. The library files under `QOU/Nuclear/` stay where they are. No Lean build was run.

No file outside these pages imports the five library files, apart from the index file `QOU.lean`. Two results in them have a use outside physics and are candidates for the mathlib contribution. I have not yet compared them with Mathlib:

- the discrete Green identity with weights, `sturm_liouville_summation_by_parts`, with symmetry and positivity as consequences, over any commutative ring;
- the identity of Hall and Post for three momenta, `hall_post_k3_kinetic_decomposition`, in a form for $n$ of them, which would still have to be written.

The determinants for two, three and four ports are special cases, too small for a contribution.

## Literature

Determinants of small networks, the pairwise bound for three particles (Hall and Post) and the force of Fujita and Miyazawa are classical and cited on the pages. The move makes no new claim.

## Before it can merge

- The owner's yes to this cut.
- A fresh reading of the new opening and of the changed sentences.
