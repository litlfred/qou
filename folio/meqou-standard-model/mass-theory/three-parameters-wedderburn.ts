import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-parameters-wedderburn",
  lean: { ref: "qou:QOU.SchurWeyl.HeckeWedderburn3Ring.three_parameters_wedderburn_ring", validation: "leanok" },
  title: "Wedderburn-Artin decomposition of $H_3(q)$",
  uses: ["meqou-foundations:prop:hecke-three-strand-wedderburn", "rem:calibration-inputs"],
  cites: ["geckpfeiffer2000"],
  proofs: ["prf:three-parameters-wedderburn"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Proved instead of cited (`qou-cw7h`): the narrative proof is self-contained and `three_parameters_wedderburn_ring` has the full decomposition with the action of the generators, over any commutative ring where $q$ and $(q^2+1)(q^4+q^2+1)$ are units. Geck–Pfeiffer stays in the references.",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body: "The cited decomposition is now formalised ring-first (bean qou-t2t6): over any commutative ring $K$ with $q\\,q^{-1} = 1$ and $(q^2+1)(q^4+q^2+1)$ a unit, the product of the representations $(3)$, $(2,1)$, $(1,1,1)$ is an algebra isomorphism $H_3(q) \\cong K \\times M_2(K) \\times K$, sending $\\sigma_i$ to $(q, S_i, -q^{-1})$ with $S_i$ of eigenvalues $q, -q^{-1}$ (`HeckeTemperleyLieb/HeckeWedderburn3Ring.lean`, axioms propext, Classical.choice, Quot.sound only). The block stays cited.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The split-semisimple Wedderburn–Artin decomposition $H_3(q) \\cong K \\oplus M_2(K) \\oplus K$ and $\\dim Z(H_3(q)) = 3$ at generic $q$ are cited (`provedIn`) to Geck–Pfeiffer Ch. 7–8.",
    },
  ],
  tags: [
    "wedderburn",
    "irrep",
    "hecke-algebra",
    "young-symmetrizer",
    "on-shell",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/three_parameters_wedderburn_probe.py",
    witness: "computations/probes/three-parameters-wedderburn-probe.witness.json",
    status: "verified",
  },
});
