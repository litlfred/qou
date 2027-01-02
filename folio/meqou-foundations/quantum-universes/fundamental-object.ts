import { definition } from "../../schema/builders";

export default definition({
  label: "def:fundamental-object",
  defines: ["fundamental-object", "fundamental-strand", "volume-form-of-degree", "vacuum-ring-of-a-strand", "mixed-partials", "volume-form-chain", "vacuum-algebra"],
  title: "Volume form and fundamental strand",
  lean: { ref: "qou:MathlibExt.Noether.FundamentalStrand", validation: "not_checked" },
  uses: ["def:rigid-monoidal-category", "def:snake-identity", "def:quantum-universe-model"],
  examples: ["ex:fundamental-object-su2", "ex:vacuum-algebra-quantum-plane"],
  cites: ["deligne1990", "zhang1998"],
  tags: [
    "category-theory",
    "fundamental-object",
    "self-dual",
    "tannaka-krein",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "N2 now says that the volume form is not zero over any residue field. Owner card 2027-01-02, \"A Add it to N2 (Recommended)\", relayed by the swarm manager. Without the clause a strand with zero fibre satisfied N0 and N2, and cor:letters-of-degree-three failed for it. Lean already has the clause (`Chain.Exact.one_P`)." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap 2026-12-26 10:11:41Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBJkDwNkWhdA2yowudjXoyA), verbatim option \"Hypercharge is a fibre derivation\". Preservation of ε : Y ⊗ Y ->> Λ²Y ≅ 1 by monoidal gauge automorphisms is stated as an automatic consequence of naturality rather than an extra axiom requirement (salvaged from PR #19753)." },
    { kind: "status", date: "2026-12-29", body: "N1 is now a condition on each fundamental strand and is stated here. Owner card taps 18:17:00Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMNgb7sbJDyQbGuMwLrh2Q4G), \"Each fundamental strand\", and 18:18:45Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMN3suK9awZUJSE8y9xpKCSz), \"Keep it\". Former N1, verbatim: \"The reduced adjoint Ad(A_R) in ker(eps) is not zero and has no non-zero invariant state.\" Lean: MathlibExt/HiddenCharge.lean has the condition (NoHiddenCharge), its form on endomorphisms (noHiddenCharge_iff) and the scalar case (noHiddenCharge_of_scalars). The structure QOUModel still has the former fields adjointObj, adjointIncl and adjoint_vanishing, but N0, N1 and N2 are fields of MathlibExt.Noether.FundamentalStrand (MathlibExt/NoetherAxioms.lean), which the structure NoetherUniverse uses." },
    { kind: "status", date: "2026-12-29", body: "N0 is restated on the ring of all mixed partials of length two instead of the first derivatives, and every degree is allowed. Owner card tap 17:37:59Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM7zGZrFDchRCVSpSeqbBLa6), option \"Noetherian\", on the length-two ring; tap 17:36:31Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMJ1zXzKwSJc44UhefBA3nqq), option \"Say it in S0\", so no condition on the degree stands here; owner message 17:34:33Z, \"go ahead and make the changes assume all lean works\". N0 (Continuum, growth) and N2 (One volume, exact chain) are the regular form of the axiom, split in two after the owner message 17:53:56Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM2xZavWMeB3QS5AftYaCG2y), \"keep separate axioms\": owner message 17:51:53Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMGwrbU8rRZVaAhxGwEwjnie), \"Artin–Schelter regular is OK as one of the Noether axioms..... otherwise we cant compute/observe\". Adopted by owner card tap 17:57:18Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMJTn1duSLvacc8ce4CmnmhL), \"Yes, use these three\". Lean: MixedPartialRing is the ring; NoetherianVacuum still has the Noetherian condition in place of growth, and the exact chain is not yet a Lean field." },
    { kind: "status", date: "2026-12-29", body: "The axioms on one strand are collected here (owner card tap 2026-12-29 15:30:57Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMXY1z4DBFQtonhyYXoFe3fW, option \"Split, 'fundamental strand'\"; owner message 15:39:02Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd, \"go ahead and implement those changes and merge\"). The block used to define only the fundamental object (degree two) and its vacuum algebra; N0, W2 and W3 stood in def:quantum-observable-universe for V alone. Lean: MathlibExt/FundamentalStrand.lean. The normalisation (-c)^(k-1) s = 1 is -c = 1/s in degree two and c^2 s = 1 in degree three; balancing alone gives only (c^(k-1) s)^k = 1." },
  ],
});
