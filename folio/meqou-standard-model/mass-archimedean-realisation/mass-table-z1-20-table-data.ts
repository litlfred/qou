import { table } from "../../schema/builders";
export default table({
  label: "tbl:mass-table-z1-20-table-data",
  title: "Predicted versus observed atomic masses for $Z = 1$ to $20$ at the proton-pinned $q_0$",
  uses: ["rem:mass-table-z1-20"],
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/wedderburn_mass_table_convention_d.py",
    witness: [
      "computations/wedderburn-mass-table-convention-d.witness.json",
    ],
  },
  tags: ["extracted-table"],
});
