import { definition } from "../../schema/builders";

export default definition({
  label: "def:koszul-pair",
  title: "Koszul pair of a strand",
  tags: ["koszul", "exterior-power", "symmetric-power", "hecke", "ring-level"],
  lean: { ref: "qou:MathlibExt.KoszulPair.K", validation: "leanok" },
  uses: ["prop:two-eigenvalue-strand", "def:exterior-states", "def:hecke-strand"],
  defines: ["koszul-pair"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 19:27:34Z, option \"Yes, start with map and Koszul\". Lean: MathlibExt/KoszulPair/Pair.lean, K (the spaces), d and del (the maps), with strands counted from 0 where the page counts from 1." },
  ],
});
