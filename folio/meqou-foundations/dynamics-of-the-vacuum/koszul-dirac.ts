import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:koszul-dirac",
  title: "The Dirac operator of the Koszul pair counts strands",
  tags: ["koszul", "dirac", "laplacian", "exactness", "ring-level"],
  proofs: ["prf:koszul-dirac"],
  lean: { ref: "qou:MathlibExt.KoszulPair.koszul_dirac", validation: "leanok" },
  uses: ["def:koszul-pair", "def:odd-dirac-operator"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 19:27:34Z, option \"Yes, start with map and Koszul\". Lean: MathlibExt/KoszulPair/Dirac.lean, koszul_dirac, which puts all K p j in one direct sum and gathers Pair.lean and Trace.lean. Standard axioms, no sorry." },
  ],
});
