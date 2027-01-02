import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:root-of-unity-mtc-truncation",
  renamedFrom: ["conj:root-of-unity-mtc-truncation"],
  title:
    "At a root of unity, the Hecke simples are labelled by restricted partitions and the truncated $U_q(\\mathfrak{sl}_2)$ category is a ribbon fusion category",
  uses: [
    "rem:hecke-anyonic-aether",
    "meqou-geometry-and-mass:def:observable-mtc",
    "meqou-geometry-and-mass:prop:observable-mtc-modular",
    "meqou-geometry-and-mass:prop:observable-mtc-verlinde",
    "meqou-foundations:prop:hecke-simple-modules-restricted",
    "meqou-foundations:prop:restricted-partitions-crystal",
    "meqou-foundations:prop:basic-module-crystal-base",
    "meqou-geometry-and-mass:prop:truncated-category-every-root",
    "meqou-geometry-and-mass:prop:tilting-modules-tensor-powers",
  ],
  provedIn: {
    cite: "bakalovkirillov2001",
    locator: "Bakalov and Kirillov 2001, Def. 3.3.19 (tilting modules modulo negligible morphisms), Thm. 3.3.20 (a modular tensor category with the simple objects of the fundamental chamber), Example 3.3.22 (sl_2: V_0, ..., V_{l-2}); for q of odd order, Andersen 1992, Thm. 3.4, Prop. 3.5, Cor. 4.1 (reduced tensor product). Every item is also proved in this paper by the linked propositions",
  },
  cites: [
    "bakalovkirillov2001",
    "andersen1992",
  ],
  tags: [
    "modular-tensor-category",
    "root-of-unity",
    "klr",
    "tilting-modules",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled conj:root-of-unity-mtc-truncation -> prop:root-of-unity-mtc-truncation under the owner's one rule of 2027-01-01 (ruling PR #22398); card tap \"Open all of them\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXC8VFafAiNhrPZDD6DCnPF); issue #14952. Items 1 and 2, already proved in this paper by the linked propositions, are the proposition, with Andersen 1992 and Bakalov-Kirillov 2001 cited by theorem number. The identification of the simple objects with the aether's anyons, and the algorithmic paragraph, are rem:root-of-unity-anyon-reading, marked as a reading. Earlier text and notes: fsh-guts retired-text/b9cj-t2-braid-relabels-2027-01-01." },
  ],
});
