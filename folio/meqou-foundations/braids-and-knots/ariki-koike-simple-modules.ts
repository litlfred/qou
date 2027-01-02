import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ariki-koike-simple-modules",
  title: "The simple modules of the Ariki–Koike algebra",
  lean: { ref: "qou:ArikiKoike.halverson_ram_theorem_2_4" },
  proofs: ["prf:ariki-koike-simple-modules"],
  uses: ["prop:ariki-koike-algebra-basis", "prop:hecke-separable-quantum-integers"],
  cites: ["hoefsmit1974", "ariki-koike1994", "halverson_ram_1998", "ariki1994-semisimplicity"],
  tags: ["ariki-koike-algebra", "seminormal-form", "young-tableaux", "simple-module"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/ArikiKoike/SimpleModules.lean. halverson_ram_theorem_2_4 is the last clause of part 2, isSimpleModule_V and V_not_iso are the others. The isomorphism of part 1 is the definition blockEquiv, with blockEquiv_apply; the action of the x_k is seminormalGens_x in Seminormal.lean. There is also a description of the simple modules over every ring with these units: V_lambda tensored with a simple R-module (isSimpleModule_tensor, exists_iso_tensor, tensor_iso). In Lean a field is a commutative ring that is simple as a module over itself. The criterion of Ariki is cited and not in Lean. Lean proves the braid relation by a case distinction on three boxes." },
  ],
});
