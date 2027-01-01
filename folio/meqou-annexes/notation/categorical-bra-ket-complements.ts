import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-bra-ket-complements",
  title:
    "Historical pedigree and Frobenius--dagger costate duality of categorical bra--ket notation",
  interprets: "def:categorical-bra-ket",
  uses: [
    "meqou-standard-model:prose:intro-physics-notation-translation",
    "rem:glossary-exact-pairing",
    "rem:glossary-pivotal-category",
    "def:categorical-bra-ket",
  ],
  cites: [
    "dirac1939",
    "lawvere1964",
    "penrose1971",
    "kelly-laplaza1980",
    "joyal-street1991",
    "turaev1994",
    "abramsky-coecke2004",
    "baez2006",
    "selinger2007",
    "coecke2017",
  ],
  tags: [
    "glossary",
    "category-theory",
    "bra-ket",
    "prior-art",
    "complements",
  ],
});
