import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quintic-gauss-sum-sqrt5",
  of: "lem:quintic-gauss-sum-sqrt5",
  title: "Squares modulo five and $\\cos(2\\pi/5)$",
  uses: [
    "lem:quintic-gauss-sum-sqrt5"
  ],
  lean: {
    "ref": "qou:QOU.BringChiralCinquefoil.quintic_gauss_sum_statement"
  },
});
