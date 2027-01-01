import { remark } from "../../schema/builders";

export default remark({
  label: "rem:heavy-quark-q-clebsch-quantum-trace",
  title: "The $q$-Clebsch as the $q$-traceless $B-L$ weight",
  interprets: "conj:heavy-quark-yukawa-boundary-locks",
  lean: {
    ref: "qou:QOU.StandardModel.QTracelessBLClebsch.qClebsch_of_colour_commutant",
  },
  uses: [
    "conj:heavy-quark-yukawa-boundary-locks",
    "meqou-annexes:prop:heavy-quark-pendleton-ross-georgi-jarlskog",
  ],
  tags: ["standard-model", "quarks", "georgi-jarlskog", "quantum-trace"],
});
