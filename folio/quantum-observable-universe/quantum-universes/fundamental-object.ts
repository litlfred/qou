import { definition } from "../../schema/builders";

export default definition({
  label: "def:fundamental-object",
  defines: ["fundamental-object", "fundamental-strand", "volume-form-of-degree", "vacuum-ring-of-a-strand", "mixed-partials", "volume-form-chain", "vacuum-algebra"],
  title: "Volume form and fundamental strand",
  lean: { ref: "qou:MathlibExt.FundamentalStrand", validation: "not_checked" },
  uses: ["def:rigid-monoidal-category", "def:snake-identity", "def:quantum-universe-model"],
  examples: ["ex:fundamental-object-su2", "ex:vacuum-algebra-quantum-plane"],
  cites: ["deligne1990", "zhang1998", "dubois-violette2007-multilinear"],
  tags: [
    "category-theory",
    "fundamental-object",
    "self-dual",
    "tannaka-krein",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "N0 is restated on the ring of all mixed partials of length two instead of the first derivatives, and every degree is allowed. Owner card tap 17:37:59Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM7zGZrFDchRCVSpSeqbBLa6), option \"Noetherian\", on the length-two ring; tap 17:36:31Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMJ1zXzKwSJc44UhefBA3nqq), option \"Say it in S0\", so no condition on the degree stands here; owner message 17:34:33Z, \"go ahead and make the changes assume all lean works\". N0 (Continuum, growth) and N2 (One volume, exact chain) are the regular form of the axiom, split in two after the owner message 17:53:56Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM2xZavWMeB3QS5AftYaCG2y), \"keep separate axioms\": owner message 17:51:53Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMGwrbU8rRZVaAhxGwEwjnie), \"Artin–Schelter regular is OK as one of the Noether axioms..... otherwise we cant compute/observe\". Adopted by owner card tap 17:57:18Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMJTn1duSLvacc8ce4CmnmhL), \"Yes, use these three\". Lean: MixedPartialRing is the ring; NoetherianVacuum still has the Noetherian condition in place of growth, and the exact chain is not yet a Lean field." },
    { kind: "status", date: "2026-12-29", body: "The axioms on one strand are collected here (owner card tap 2026-12-29 15:30:57Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMXY1z4DBFQtonhyYXoFe3fW, option \"Split, 'fundamental strand'\"; owner message 15:39:02Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd, \"go ahead and implement those changes and merge\"). The block used to define only the fundamental object (degree two) and its vacuum algebra; N0, W2 and W3 stood in def:quantum-observable-universe for V alone. Lean: MathlibExt/FundamentalStrand.lean. The normalisation (-c)^(k-1) s = 1 is -c = 1/s in degree two and c^2 s = 1 in degree three; balancing alone gives only (c^(k-1) s)^k = 1." },
  ],
});
