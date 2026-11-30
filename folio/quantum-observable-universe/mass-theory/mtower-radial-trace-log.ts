import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mtower-radial-trace-log",
  title: "The slot functional as a trace-log over framed one-strand levels",
  uses: ["prop:mtower-q-base", "def:mass-identity"],
  tags: ["mass-tower", "verma-module", "q-dilogarithm", "asep"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Supporting results: R1 (exact identity of exponents) and R3 (refuted) from `computations/probes/mtower/f3f_radial_tensor_probe.out.txt`. Lean: `QOU/MassTheory/MTower/SlotTransport.lean` (`functional_affine`: a linear functional of $\\prod(1 + t_i e)$, $e$ idempotent, is affine in $\\prod(1+t_i) - 1$, so no single Frobenius pairing produces the product; `h_normalisation`). Owner, 2026-11-30: \"Record + conjecture (Recommended)\". PENDING front F10: whether $h = 1/\\mathrm{qdim}\\,M(-1)$ and whether the offset $q^{-1}$ is the lowest weight $-\\rho$; until F10 reports, these are not claimed. Bibliography for the ASEP blocking measure: `docs/external/2026-11-30-mtower-bibliography.md` §G." },
  ],
});
