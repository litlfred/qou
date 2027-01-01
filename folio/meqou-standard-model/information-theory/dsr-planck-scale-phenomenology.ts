import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:information-speed-of-light",
  label: "rem:dsr-planck-scale-phenomenology",
  title:
    "Doubly special relativity and Planck-scale phenomenology: kinship and constraints for $c_q$",
  tags: [
    "dispersion",
    "lorentz-invariance",
    "planck-scale",
    "phenomenology",
    "information-theory",
  ],
  uses: [
    "meqou-foundations:def:information-speed-of-light",
    "rem:photon-propagation-1d",
    "meqou-geometry-and-mass:def:one-dim-qou-channel",
  ],
  cites: [
    "amelinocamelia2001",
    "amelinocamelia1998",
    "abdo2009",
    "amelinocamelia2013",
  ],
});
