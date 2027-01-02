import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-link-jones-polynomial",
  title: "The Jones polynomial of every torus link",
  lean: { ref: "qou:QOU.Archimedean.RossoJonesClosed.markov_torusLink_closed" },
  proofs: ["prf:torus-link-jones-polynomial"],
  uses: ["prop:rosso-jones-hecke-canonical-bilinear-form", "meqou-foundations:thm:jones-markov-trace"],
  cites: ["rosso-jones1993", "jones1987", "isidro-labastida-ramallo1993", "lin-zheng2006"],
  tags: ["torus-link", "jones-polynomial", "markov-trace", "hecke-algebra", "rosso-jones", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 17). Lean: BraidKnotOctonion/RossoJonesTorusLinkClosed.lean, new with this page. The theorem is markov_torusLink_closed. Lean has n + 1 = d e strands, the power p = d a (a is the f of the page), and the formula multiplied by q^(n+1): (q^2+1)^(n+1) t(cox^p) = q^(n+1) * sum. The Hecke family may have more generators than the braid uses. Steps: rhoTr_mul and rho'Tr_mul (the traces of the rotations, equation (3)), geo_sub (equation (4)), double_sum. The double sum before the last step is RossoJonesTorusLink.markov_rossoJones_torusLink, and the count of the periodic words is card_fixSet. Not in Lean: the Jones polynomial of the link, the special cases and the remarks on partitions. A script (not in the repository) compares the formula with the trace of the R-matrix model modulo a prime for 2 to 6 strands, and with formula (3.32) of Isidro, Labastida and Ramallo." },
  ],
});
