import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kl-bar-hecke-anti-involution",
  of: "prop:kl-bar-hecke-anti-involution",
  title: "Proof of the bar anti-involution and its Markov trace",
  uses: ["prop:kl-bar-hecke-anti-involution", "meqou-geometry-and-mass:prop:markov-trace-hecke-functional"],
  lean: { ref: "qou:QOU.Hecke.BarAntiLaurent.kl_bar_hecke_anti_involution" },
  cites: ["kazhdan-lusztig1979"],
});
