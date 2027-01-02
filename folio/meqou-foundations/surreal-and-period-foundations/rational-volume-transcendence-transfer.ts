import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:rational-volume-transcendence-transfer",
  renamedFrom: ["thm:grothendieck-period-proton-pin-bridge"],
  title: "Unconditional transcendence transfer through a rational volume relation and conditional Kummer--Bloch period independence",
  lean: {
    ref: "qou:QOU.AppendixSurreals.grothendieck_period_proton_pin_bridge",
    validation: "leanok",
  },
  proofs: ["prf:rational-volume-transcendence-transfer"],
  uses: [],
  cites: ["zagier1986", "bloch2000", "thurston1978", "lindemann1882", "kontsevich-zagier2001"],
  tags: ["transcendental-accounting", "grothendieck-period-conjecture", "schanuel-conjecture", "motivic-periods", "tate-motives"],
});
