import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:mass-comparison-table",
  label: "rem:mass-formula-validation",
  title: "Mass formula validation: source classification and isotope coverage",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body:
        "Table 5 (BW mass table) and the sentence \"All beta-stable nuclei " +
        "satisfy |Delta/M| < 0.04 %; Z = N odd-odd nuclei 0.05 %\" moved to " +
        "fsh-guts (retired-blocks/observations/2026-12-22-mass-table5) on the " +
        "owner's card of 2026-12-22 (option A, \"Bin producers and table\"): " +
        "no producer in the tree can make the table. The binding-denominator " +
        "table stays.",
      see: "bean qou-lvx7",
    },
    {
      kind: "status",
      date: "2026-09-03",
      body:
        "**No producer regenerates this block's tables.** The `computation` " +
        "block was removed here: it declared `script: " +
        "computations/q_pinning_50_digit.py` at `status: \"verified\"`, and " +
        "that script solves for `q_0` to 50 digits — it cannot emit a mass " +
        "table, and no other producer for this block resolves. The " +
        "attribution was the defect; the numbers are carried from a prior " +
        "computation that is not recoverable from the corpus.",
      see: "bean qou-lvx7",
    },
    {
      kind: "caveat",
      date: "2026-09-03",
      body:
        "**Undetermined, and not to be written down as if it were:** whether " +
        "the 0.04 % figure is wrong, whether it is convention-C, or where it " +
        "came from. Absence of a producer is not evidence about a " +
        "convention. What *is* established is only that `status: " +
        "\"verified\"` was unsupported. Do **not** write a producer fitted to " +
        "reproduce 0.04 % — that manufactures provenance for a number of " +
        "unknown origin, which is worse than the missing producer.",
      see: "bean qou-lvx7",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #22000 (QOU.Nuclear.StrutinskyRenormalizedCollectiveZPEAndSub15MeVBridge, " +
        "22 theorems; witness target5-strutinsky-renorm-zpe-sub15mev.witness.json): " +
        "Strutinsky-renormalized collective ZPE reaching arm_6 1.4782 MeV (8.81 ppm) and arm_9 " +
        "1.4746 MeV (0.0972% median binding, 8.47 ppm) with bit-exact 0.0 MeV mirror symmetry " +
        "and explicit actinide A = 201-270 residual (1.87-1.96 MeV) kept open.",
    },
    {
      kind: "caveat",
      date: "2027-01-01",
      body:
        "The #22000 Strutinsky comparison (and the canted isovector probe it builds on) is not " +
        "derived from QOU and is not zero fit: its shell table uses a Strutinsky smoothing of " +
        "order 4 and width 6/5 hbar*omega_0 that QOU does not derive, and its zero-point " +
        "baseline is a mean over A = 50-270, which overlaps the A >= 50 nuclei it is scored on. " +
        "Comparison only; no derivation may cite it (owner ruling 2026-12-15).",
      see: "owner card 2027-01-01, Keep, label as not derived",
    },
  ],
  tags: [
    "mass",
    "validation",
    "isotope",
    "CODATA",
    "AME2020",
    "certificate",
    "hecke-engine",
  ],
  uses: [
    "rem:mass-comparison-table",
  ],
  cites: [
    "kerov1996",
    "ame2020",
    "codata2022",
  ],
});
