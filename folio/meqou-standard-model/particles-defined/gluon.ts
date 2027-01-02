import { definition } from "../../schema/builders";

/** Owner card tap 2026-12-27 14:00Z, "Yes, definition and new names". The operators on the (3,1)
 *  block that this label named before are `def:four-strand-octet-operators`. */
export default definition({
  label: "def:gluon",
  title: "Gluon",
  tags: ["gluon", "octet", "quantum-group", "inactive-pair"],
  defines: ["gluon", "gluon-octet"],
  lean: { ref: "qou:QuantumWeight.QWt.isCompl_ker_cup", validation: "not_checked" },
  uses: ["def:quark", "def:labelled-mass-trace", "meqou-foundations:def:fixed-strand-q-ilp"],
  proofNotes: "At n = 2 the referenced theorem is the sum of the octet (the kernel of the quantum trace qtr) and the singlet. The rank 8 is finrank_ker_qtr, and over a field the octet is irreducible: octet_irreducible, both in the same file. The map Ad ⊗ W → W is unique up to scale by QuantumWeight.QWt.absorb_unique (MathlibExt.QuantumOctetVertex), over every commutative ring at n = 2. They cover the colour factor only; the isospin factor is not in Lean here.",
});
