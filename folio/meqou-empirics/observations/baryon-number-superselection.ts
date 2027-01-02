import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:baryon-number-superselection",
  title: "Baryon number modulo three and the proton ground state",
  lean: { ref: "qou:QOU.StandardModel.BaryonSector.BaryonNumberModSuperselection" },
  tags: ["proton-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "The proved part is split off as prop:baryon-residue-ground-state. This block stays a conjecture: it is the hypothesis of the conditional row gamma_p_kms on the accuracy page (owner ruling 2026-12-04). Bean qou-ga9g." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Restated in this weaker form by the owner, 2026-12-04.\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`no_open_channel_mod`, `proton_width_zero_mod`) | Lean: class `BaryonNumberModSuperselection` in [`BaryonNumberSuperselection.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/BaryonNumberSuperselection.lean), with modulus $n = 3$." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-gn6z: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
