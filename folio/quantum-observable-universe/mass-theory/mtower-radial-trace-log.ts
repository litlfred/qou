import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-radial-trace-log",
  title: "The tower term as a symmetric Jackson integral and a Verma-module trace-log",
  lean: { ref: "qou:QOU.MTowerF10.towerSum_symm_qdiff", validation: "validated" },
  uses: ["prop:mtower-q-base", "def:mass-identity"],
  tags: ["mass-tower","verma-module","q-dilogarithm","jackson-integral"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "PROVED, conditional on P: bar covariance of the tower functional. Owner, 2026-11-30, card \"How should premise P be handled?\": \"Conditional on P (Recommended)\"; P is not added to the definition. Earlier wording \"conditional only on the symmetric [n]_q\" is superseded. Derivation chain (front F10c): def:mass-identity is bar covariant at z_D (corpus `HeckeTemperleyLieb/MarkovZFullBarCondition.lean`, `zD_full_bar_covariant`; exact on all basis elements of H₃, H₄, `computations/probes/mtower/f10c_rho_selection_probe.out.txt`); bar invariance selects λ = −1 (`bar_selects_rho`, `verma_coeff`); stabilisation forces a = −1, b = −2 (`stabilisation_forces_framing`, `stabilisation_data`, `bar_prefactor_iff`). STILL ASSUMED: the Verma/log-det form of the radial factor (F3f R2); it is part of conj:mtower-verma-origin. Lean: `QOU/MassTheory/MTower/SuqHaar.lean` (`towerSum_symm_qdiff`, `symm_coeff_forced`, `midpoint_weight`, `verma_qdim_hasSum`, `dot_action_fixed_iff`, `no_qWeyl_of_character`, and the F10c theorems above); uniqueness and refuted readings: `computations/probes/mtower/f11_consistency_audit.lean` (`symJackson_unique`, `haar_coeff`, `plainJackson_term`). Literature: Fock–Goncharov, Cluster ensembles, quantization and the dilogarithm (Ann. Sci. ÉNS 42, 2009), eq. (52); library node arxiv-math-0311245v7#equation:51. Known identity, independently proved in Lean. FG p. 34 erratum: their log Ψ should read −L₂(−x; q). The CSL entry `fock-goncharov2009` is on the F12 branch, so no \cite is used until it lands. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound." },
  ],
});
