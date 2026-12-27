import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chiral-yukawa-sandwich-on-the-hook",
  title: "On the two-dimensional block of the three-strand Hecke algebra the chirality sandwich of an even power of a crossing is a single bar-odd q-integer entry",
  lean: { ref: "qou:QOU.StandardModel.YukawaGenerationSplittingBridge.yukawaSandwich_specht21_exact" },
  uses: ["thm:higgs-plancherel-and-spectral-quartic"],
  tags: ["yukawa", "chirality", "hecke-algebra", "specht-module"],
  proofs: ["prf:chiral-yukawa-sandwich-on-the-hook"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster L part 1). Covers YukawaGenerationSplittingBridge. Any commutative ring with q q^{-1} = 1; strictly ordered for the hierarchy. Sorry-free, no measured value." },
  ],
});
