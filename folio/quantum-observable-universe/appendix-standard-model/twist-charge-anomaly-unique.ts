import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twist-charge-anomaly-unique",
  title: "Under the twist reading, anomaly freedom is an untwisted neutrino plus neutral hydrogen",
  lean: { ref: "qou:QOU.StandardModel.TwistChargeAnomalyReduction.twist_anomaly_unique" },
  uses: ["prop:anomaly-free-neutral-forces-hypercharge", "def:neutrino-knot"],
  cites: ["geng-marshak1989", "bilson-thompson2005"],
  tags: ["appendix", "standard-model", "hypercharge", "anomaly", "twist", "hydrogen"],
  proofs: ["prf:twist-charge-anomaly-unique"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers TwistChargeAnomalyReduction. Over Q. Premises: the twist reading Q = T/3 with the colour-orbit rule, doublet members differing by 1, right-handed singlets carrying their partners' charges. The untwisted neutrino and hydrogen neutrality are named premises, not derived; no instance of the Check A class is written. Sorry-free." },
  ],
});
