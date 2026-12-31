import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-algebra-of-complete-flags",
  title: "The Hecke algebra as the relative-position operator algebra on complete flags",
  lean: { ref: "qou:QOU.FlagHecke.hecke_algebra_of_flags" },
  proofs: ["prf:hecke-algebra-of-complete-flags"],
  uses: [],
  cites: ["iwahori1964"],
  tags: ["hecke-algebra", "bruhat-decomposition", "flags", "modular-lattice"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:hecke-algebra-of-flags. All seven items proved sorry-free in HeckeTemperleyLieb/FlagStatements.lean (hecke_algebra_of_flags).",
    },
  ],
});
