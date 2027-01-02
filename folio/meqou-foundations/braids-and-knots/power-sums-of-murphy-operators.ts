import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:power-sums-of-murphy-operators",
  title: "Power sums of the Murphy operators in the Homfly skein",
  lean: { ref: "qou:QOU.OrientedSkein.OS.morton_powerSum_skein_exists" },
  proofs: ["prf:power-sums-of-murphy-operators"],
  uses: ["prop:homfly-skein-of-the-annulus", "prop:hadji-morton-basis"],
  cites: ["morton-2001-skein-murphy"],
  tags: ["homfly", "murphy-operators", "hecke-algebra", "power-sums"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/OS/MortonPowerSums.lean, morton_powerSum_skein_exists; the theorem in any ribbon category with the skein relation is morton_powerSum in MortonMurphyPowerSums.lean. There P_m is an element on m parallel strands, and the closure of it goes around the strands. psiE_central there says that the left side is central. The identity for l(P_m) - r(P_m) in the annulus, and the passage from it to the strands, are the proof of this page and not of Lean. In Lean oriented tangles are the morphisms of a category given by the generators and relations of Brundan, not diagrams up to Reidemeister moves. OS/Diagram/Iso.lean has his Theorem 1.1, that the two agree, when s - 1/s is a unit; for other s, for example s = 1, Lean proves the theorem for the presented category." },
  ],
});
