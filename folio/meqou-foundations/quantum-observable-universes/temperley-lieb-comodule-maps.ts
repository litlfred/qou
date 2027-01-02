import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:temperley-lieb-comodule-maps",
  title: "The Temperley--Lieb diagrams are a basis of the maps that commute with quantum $\\mathrm{SL}_2$, over any commutative ring",
  proofs: ["prf:temperley-lieb-comodule-maps"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLRectFibre.temperley_lieb_comodule_maps_every_item",
    validation: "leanok",
  },
  cites: ["du-parshall-scott1998", "pak2014-catalan"],
  uses: [],
  tags: ["temperley-lieb", "schur-weyl", "quantum-group", "invariant-theory", "root-of-unity"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.HeckeTemperleyLieb.TLRectFibre.temperley_lieb_comodule_maps_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21214." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean: item 1 is TLRectFibre.comodMaps_basis (HeckeTemperleyLieb/TLRectFibreBasis.lean) with the count RTL.card_general (RTL/Diagrams.lean); item 2 is TLRectFibre.tlEquivComod and karoubiTLEquivComod (KaroubiTLEquivalence.lean). The invariants are in TLRectFibreInvariants.lean. Earlier Lean needed the quantum integers [1], ..., [n+m] to be units (Jones–Wenzl projectors, inv_full, kept). Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'.",
    },
  ],
});
