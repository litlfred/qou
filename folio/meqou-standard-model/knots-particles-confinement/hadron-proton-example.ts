import { example } from "../../schema/builders";

export default example({
  label: "ex:hadron-proton",
  title: "The proton as a Borromean hadron",
  interprets: "def:hadron",
  cites: ["dgkmsv2013"],
  uses: [
    "ex:crossing-energy-trefoil",
    "def:borromean-baryon",
    "def:crossing-energy",
    "rem:borromean-topological-confinement",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-foundations:def:f-bor-borromean-observable",
  ],
  tags: ["hadron", "proton", "borromean", "example"],
  computation: {
    engine: "python",
    script: "computations/codata_masses.py",
    witness: "computations/codata-masses.witness.json",
    status: "verified",
  },
});
