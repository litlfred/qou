import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-local-constancy",
  title: "Local constancy of confinement level off $\\mathcal{B}$",
  lean: { ref: "qou:QOU.Transcendental.Confinement.LevelLocallyConstant.level_locally_constant",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:def:local-shadow-ordering", "meqou-geometry-and-mass:prop:phase-boundary-variety", "def:confinement-level", "meqou-geometry-and-mass:prop:shadow-price-continuity"],
  proofs: ["prf:confinement-local-constancy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Transcendental.Confinement.LevelLocallyConstant.level_locally_constant. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    { kind: "status", date: "2026-12-24", body: "Restated for the level read from the block terms of the trace: Z_K is now the set of zeros of the trace terms (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb). Lean: `eventually_levelOf_eq` (the level is locally constant where the energy indices are and no term that is not locally zero vanishes); Step 1 of the proof supplies the first hypothesis." },
    { kind: "note", date: "2026-12-07", body: "The statement's Z_K is the set of isolated q at which a block component e_lambda(q) T_w that is not identically zero vanishes; there the level can drop although q is not in B. The converse (every categorical phase boundary lies in B) is not proved. Lean matches the statement: ConfinementLocalConstancy works on an open $Q \\subseteq \\mathbb{R}$ with finitely many blocks, shadow prices $u_\\lambda$ and block-component sizes $\\lVert e_\\lambda(q) T_w \\rVert$ continuous on $Q$ (no poles, semisimple), defines $\\ell(K, q)$ (levelAt) as the number of distinct nonzero energies up to the largest energy of a block carrying $T_w$, and proves that at every $q \\in Q \\setminus (\\mathcal{B} \\cup \\mathcal{Z}_K)$ there is an open $U \\ni q$ on which the level is constant; $\\mathcal{B}$ (phaseBoundaryCont) and $\\mathcal{Z}_K$ (blockZeroSet) use 'not identically tied / zero on $Q$', which for rational shadow prices is the statement's $\\not\\equiv$." },
  ],
  tags: [
    "confinement-level",
    "local-constancy",
    "phase-boundary",
  ],
});
