import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ohm-local-yang-baxter",
  lean: { ref: "qou:MathlibExt.Electrical.BraidFamily.ohm_every_item" },
  title: "Ohm's law as a local Yang–Baxter operator",
  uses: ["def:electrical-network"],
  cites: ["gorbounov-talalaev2019"],
  proofs: ["prf:ohm-local-yang-baxter"],
  tags: ["electrical-network", "local-yang-baxter", "tetrahedron-equation", "ohm-law"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.Electrical.BraidFamily.ohm_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner upload of arXiv:1905.03522v1 (2026-12-18), Theorem 3.6; owner tap \"Add to PR 15517 + library ingest\". Lean, sorry-free over any commutative ring: `MathlibExt/Electrical/ElectricalBraidFamily.lean` (`ohm_local_yang_baxter`, the operators as linear maps on triples, three coordinates closed by `grind`). Planned home: the q-tetrahedra section before non-abelian Stokes (local Yang–Baxter feeds the tetrahedron equation).",
    },
  ],
});
