import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kz-forces-convention-d",
  title:
    "Conditional: if the aether connection is Knizhnik--Zamolodchikov on $\\mathbb{C}^2$, the Markov parameter is $z = q^3/(q^2+1)$",
  interprets: "def:kz-connection-sl2",
  uses: ["def:kz-connection-sl2", "rem:kz-connection-sl2-remark"],
  cites: ["kohno1987", "drinfeld1991", "jimbo1986", "jones1985"],
  lean: {
    ref: "qou:QOU.Mass.KZGeom.ForcesD.markov_param_eq_D_or_q",
  },
  tags: ["kz-connection", "two-row-markov-trace", "markov-trace", "conditional", "monodromy"],
  authorNotes: [
    { kind: "note", date: "2026-12-05", body: "Added on the owner's card choice 'Add remark, labelled conditional' (Dec 4 2026, 8:24 PM ET; physics-gap front C, PRs #11624 and #11675). The hypothesis 'aether = KZ on C^2' is not adopted anywhere in the corpus and nothing is wired to it. Audit: docs/audits/2026-12-04-gg-gap-geometry-hecke.md sections 3-4c." },
    { kind: "caveat", date: "2026-12-05", body: "Conditional. The implication is a theorem; its premise (the aether's connection is the KZ connection on C^2 at generic coupling) is a model choice that has not been made. The identification of the monodromy shadow with the colour-cubic cover is a further model choice, also not made." },
  ],
});
