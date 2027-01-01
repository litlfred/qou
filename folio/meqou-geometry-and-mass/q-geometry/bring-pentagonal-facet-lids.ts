import { example } from "../../schema/builders";

export default example({
  label: "ex:bring-pentagonal-facet-lids",
  interprets: "prop:facet-lid-cone-conductance",
  title: "Lids over the pentagonal faces of Bring's surface",
  uses: [
    "prop:facet-lid-cone-conductance",
    "meqou-foundations:def:brings-surface",
    "def:facet-lids"
  ],
  tags: [
    "electrical-network",
    "facet-lid",
    "brings-surface"
  ],
});
