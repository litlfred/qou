import { proof } from "../../schema/builders";

export default proof({
  label: "prf:straight-volume-fundamental-cycle",
  of: "prop:straight-volume-fundamental-cycle",
  title: "Proof that the signed volumes of the straightened simplices of a fundamental cycle sum to the volume",
  uses: ["prop:straight-volume-fundamental-cycle"],
  cites: ["thurston1978", "gromov1982"],
  lean: {
    ref: "qou:MathlibExt.StraightDegree.Geom.Quot.exists_fundamental_volume",
  },
});
