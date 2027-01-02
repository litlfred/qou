import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-algebra-of-complete-flags",
  renamedFrom: ["prop:hecke-algebra-of-flags"],
  title: "The Hecke algebra as the relative-position operator algebra on complete flags",
  lean: { ref: "qou:QOU.FlagHecke.hecke_algebra_of_flags" },
  proofs: ["prf:hecke-algebra-of-complete-flags"],
  uses: [],
  cites: ["iwahori1964"],
  tags: ["hecke-algebra", "bruhat-decomposition", "flags", "modular-lattice"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "All seven items proved sorry-free in `HeckeTemperleyLieb/FlagStatements.lean` (`hecke_algebra_of_flags`), `FlagOperators.lean`, `FlagHeckeIso.lean`, `FlagsOfSpace.lean`, and `FlagGroupFunctions.lean`, with no axioms beyond Lean's standard three.",
    },
  ],
});
