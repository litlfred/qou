import { definition } from "../../schema/builders";

export default definition({
  label: "def:equivariant-polarised-hodge-datum",
  title: "Equivariant polarised weight-one Hodge datum on two copies of the standard representation",
  tags: ["hodge-theory", "representation-theory", "s5", "bring-curve", "lean-proved"],
  lean: { ref: "qou:MathlibExt.HodgeTheory.EquivariantPolarisedPlane.PolarisedHodgeDatum" },
  uses: ["prop:prolonged-periods-fixed-depth"],
  defines: ["equivariant-polarised-hodge-datum", "standard-representation-of-s5"],
});
