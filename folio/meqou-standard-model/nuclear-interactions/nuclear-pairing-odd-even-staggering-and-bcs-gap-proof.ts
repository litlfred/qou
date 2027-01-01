import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nuclear-pairing-odd-even-staggering-and-bcs-gap",
  proves: "thm:nuclear-pairing-odd-even-staggering-and-bcs-gap",
  title:
    "Nuclear BCS pairing gap, odd--even mass staggering, Kramers law, and binding hierarchy",
  uses: [
    "thm:nuclear-pairing-odd-even-staggering-and-bcs-gap",
  ],
  tags: [
    "nuclear-pairing",
    "bcs-gap",
    "odd-even-staggering",
    "kramers-law",
  ],
});
