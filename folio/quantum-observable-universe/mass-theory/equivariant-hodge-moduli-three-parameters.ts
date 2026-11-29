import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:equivariant-hodge-moduli-three-parameters",
  title: "Equivariant polarised Hodge data on 2W and on 2(W ⊗ sgn) form a three-parameter family",
  tags: ["hodge-theory", "representation-theory", "s5", "bring-curve", "calibration", "lean-proved"],
  lean: { ref: "qou:MathlibExt.HodgeTheory.EquivariantPolarisedPlane.equiv" },
  uses: ["def:equivariant-polarised-hodge-datum"],
  defines: [],
});
