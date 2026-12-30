import { table } from "../../schema/builders";
export default table({
  label: "tbl:four-term-pair-nucleon-table2-data",
  title: "Character channels of the proton normal form at $q_0$",
  uses: ["conj:four-term-pair-nucleon", "prop:nucleon-word-characters"],
  tags: ["extracted-table"],
  computation: {
    engine: "python",
    script: "computations/probes/n26_character_channels_probe.py",
    witness: "computations/probes/n26_character_channels_probe.out.json",
    status: "verified",
  },
});
