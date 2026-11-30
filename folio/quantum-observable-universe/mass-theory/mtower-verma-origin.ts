import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mtower-verma-origin",
  title: "Why the mass identity picks $M(-\\rho)$ and the symmetric $q$-integer",
  uses: ["prop:mtower-radial-trace-log","def:mass-identity"],
  tags: ["mass-tower","verma-module","open-problem"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "OPEN part of the former conj:mtower-radial-trace-log (owner, 2026-11-30). Front F10c is working on it. Evidence for the exponent match: R1, `computations/probes/mtower/f3f_radial_tensor_probe.out.txt`. Refutation of the strand-tower route: `QOU/MassTheory/MTower/SlotTransport.lean` (`functional_affine`; front F3d). Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound." },
  ],
});
