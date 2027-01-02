import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-identity-unique",
  title: "Uniqueness of the inertial mass identity",
  lean: { ref: "qou:QOU.MassIdentity.scaling_of_induced_comultiplication",
    validation: "not_checked",
  },
  uses: [
    "def:mass-identity",
    "meqou-foundations:prop:frobenius-pairing-unique",
  ],
  proofs: ["prf:mass-identity-unique"],
  tags: ["uniqueness", "mass-identity"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `MassIdentity.unique` proves that rescaling a linear form by $c$ rescales each of its values by $c$ (and `unique_of_agree` that two forms agreeing everywhere are equal); that the mass is this form evaluated on the cycle, and the appeal to uniqueness of the Frobenius pairing, are not formalised." },
    {
      kind: "status",
      date: "2026-11-27",
      body:
        "**Scaling law restated in the ring (owner ruling 2026-11-27, bean qou-5o1v).** Rescaling the Frobenius form by a " +
        "unit $c$ multiplies the mass by $c$ in $R$. The absolute-value form $|\\varphi(c)|$ is the comparison corollary " +
        "`QOU.Transcendental.MassTheory.MassComparison.comparedMass_scale`.",
    },
  ],
});
