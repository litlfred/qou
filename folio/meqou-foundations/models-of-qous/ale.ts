import { example } from "../../schema/builders";

export default example({
  interprets: "def:aether-parameter",
  label: "ex:ale",
  title: "ALE links",
  tags: ["ale", "orbifold", "mckay-correspondence"],
  uses: [
    "ex:c-quantum-observable-universe",
    "ex:reeb-decomposition",
  ],
  cites: ["boyer-galicki1999", "dragomir-tomassini2006", "mckay1980graphs"],
});
