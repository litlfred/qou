import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mtower-radial-trace-log",
  title: "The slot functional comes from the framed one-strand levels of the mass identity",
  uses: ["prop:mtower-q-base", "def:mass-identity"],
  tags: ["mass-tower", "verma-module", "q-dilogarithm", "asep"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489). Owner 2026-11-30: \"Record + conjecture (Recommended)\"; the F10 closures are now proved and sit in prop:mtower-q-base, so this conjecture is narrowed to the origin of the functional in def:mass-identity. Evidence: R1 (exact identity of exponents), `computations/probes/mtower/f3f_radial_tensor_probe.out.txt`. Lean: `QOU/MassTheory/MTower/SlotTransport.lean` (`functional_affine`), `QOU/MassTheory/MTower/SuqHaar.lean` (`gas_site_shift`, `kron_rung_forces_point_mass`; F10/F10b). Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Bibliography for the blocking measure: `docs/external/2026-11-30-mtower-bibliography.md` §G." },
  ],
});
