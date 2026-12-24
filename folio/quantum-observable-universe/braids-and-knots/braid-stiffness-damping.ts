import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-stiffness-damping",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidMechanics.braid_stiffness_damping" },
  title: "Stiffness, damping and dissipation in the braid operations",
  uses: ["prop:colour-ladder-massive-kenyon-chain", "tbl:braid-operation-dispersion-table-data"],
  cites: ["koekoek-lesky-swarttouw2010", "jucys1974", "murphy1981"],
  proofs: ["prf:braid-stiffness-damping"],
  tags: ["spring", "stiffness", "damping", "resonance", "dissipation", "hecke", "temperley-lieb", "classical-formula"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Owner 2026-12-03 (card tap \"Stiffness family Lean + remark\", then \"B and C to. We need q-resonnance, and q-dempeinng, have q-bessel/q-jaboi. need to tie story together. also need heat/friction-egenrgy\"). Lean, sorry-free, standard axioms only: `QOU/BraidsAndKnots/BraidMechanics.lean` (`stiffness`, `fusion_stiffness`, `fusion_stiffness_sqrt`, `sigmaSq_stiffness`, `jm_second_difference`, `hecke_char_damped`, `hecke_char_bar`, `critical_damping_sq`, `tlOneFlip_zero_mode`, `tlOneFlip_plane_wave`; §7c layer `gap_pos`, `no_resonance`, `response_le`, `resolvent_dissipation`, `qHermite_spring_neg`, `qHermite_spring_pos_bar`). Preregistered probes: project files `spring-restoring-forces/spring_probe.py`, `round2_probe.py` (exact sympy, all predictions held).",
    },
  ],
});
