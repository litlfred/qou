import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-prime-tests-are-frobenius-tests",
  title: "Braid prime tests are Frobenius tests, with explicit pseudoprimes",
  lean: {
    ref: "qou:QOU.Arithmetic.BraidPrimeTests.frob_8321",
    validation: "leanok",
  },
  uses: [
    "prop:stern-brocot-lawvere-cuts",
  ],
  tags: ["primality", "frobenius-test", "two-bridge-link", "stern-brocot", "negative-result"],
});
