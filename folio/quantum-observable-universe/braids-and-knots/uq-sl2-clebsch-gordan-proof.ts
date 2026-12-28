import { proof } from "../../schema/builders";

export default proof({
  label: "prf:uq-sl2-clebsch-gordan",
  title: "Proof: Clebsch--Gordan for $\\mathcal{U}_q(\\mathfrak{sl}_2)$ over a commutative ring",
  uses: ["prop:uq-sl2-clebsch-gordan"],
  lean: { ref: "qou:UqSl2Mod.clebsch_gordan" },
});
