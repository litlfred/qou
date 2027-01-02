import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-value-of-a-link-at-i",
  title: "The Jones polynomial of a link at $t = i$ is zero or a power of $\\sqrt2$, up to sign",
  lean: { ref: "qou:QOU.LinkCarrier.jones_fourth_root_links" },
  proofs: ["prf:jones-value-of-a-link-at-i"],
  uses: ["prop:arf-invariant-from-the-jones-polynomial", "prop:jones-polynomial-of-a-knot-near-one"],
  cites: ["jones1985", "murakami1986"],
  tags: ["jones-polynomial", "linking-number", "quadratic-form"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 2). Murakami 1986 and Jones 1985, remarks after Corollary 20. Lean: jones_fourth_root_links (HeckeTemperleyLieb/JonesFourthRootLinks.lean) is the first sentence, over every commutative ring, with the same case for all rings; jones_sixth_root and jones_hopf_sixth_root (JonesSixthRoot.lean) are the second value and its example; jones_unlink_two_sq is the unlink. The criterion by linking numbers is the theorem of Murakami; it is not in Lean, and the proof is on this page. Lean argues with the cycles of the permutation, the page with the surface. A script compared 400 random closed braids." },
  ],
});
