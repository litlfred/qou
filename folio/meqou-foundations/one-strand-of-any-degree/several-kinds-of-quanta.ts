import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:several-kinds-of-quanta",
  title: "Several kinds of quanta split into one factor for each kind",
  lean: { ref: "qou:MathlibExt.TileIntegral.Kinds.Hexagon.several_kinds", validation: "leanok" },
  proofs: ["prf:several-kinds-of-quanta"],
  uses: ["prop:one-quantum-gives-five-tiles"],
  cites: ["angiono-yamane2014", "kirillov-reshetikhin1990", "levendorskii-soibelman1990"],
  tags: ["nahm-equation", "link-diagram", "braiding", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `Kinds.Hexagon.several_kinds` in `MathlibExt/TileIntegral/Kinds.lean`. `Kinds` is the data of the statement with the three conditions, and `Hexagon` is the hexagon in coefficients; `hexagon_of_tensor` reads it off the equation of tensors. The remark on composite quanta is `Hexagon.reorder_of_primitive`. For U_q(sl_3) with the kinds E_1, the composite and E_2 the hexagon in coefficients was tested exactly at q = 3, for up to three quanta of each simple kind (140 equations). That quantum groups satisfy the conditions is cited, not in Lean." },
  ],
});
