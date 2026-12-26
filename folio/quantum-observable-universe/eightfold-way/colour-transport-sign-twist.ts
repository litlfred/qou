import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-transport-sign-twist",
  title: "A colour singlet carried with the strand sign-twists the flavour braiding",
  lean: { ref: "qou:QOU.EightfoldWay.ColourTransportSignTwist.not_conj_flavour_twist" },
  cites: ["jimbo1986", "greenberg1964", "han-nambu1965", "tits1969", "geckpfeiffer2000"],
  tags: ["eightfold-way", "colour", "hecke", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers ColourTransportSignTwist. Inputs flagged: the colour factor is assumed alternating; the rigidity step `singlet_trace_is_twist` assumes a specialisation ev : A → ℤ with ev q = 1 and integer multiplicities of the three H_3(q) irreducibles (Wedderburn, cited, not proved). Constructs no colour action. Sorry-free; generic commutative ring with q·q⁻¹ = 1." },
  ],
});
