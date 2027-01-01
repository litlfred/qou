import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-curve-triangulation",
  of: "prop:bring-curve-triangulation",
  title: "Proof: Bring's curve is triangulated by 24 vertices, 90 edges and 60 triangles",
  uses: ["prop:bring-curve-triangulation"],
  cites: ["weber2005"],
  lean: { ref: "qou:QOU.Brings.CurveChambers.IsModel.homeo" },
});
