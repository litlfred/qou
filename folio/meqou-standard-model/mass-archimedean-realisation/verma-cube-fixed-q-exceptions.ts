import { remark } from "../../schema/builders";

export default remark({
  label: "rem:verma-cube-fixed-q-exceptions",
  title: "Fixed values of q where the cube survives",
  interprets: "prop:verma-cube-lambda-minus-one",
  uses: ["prop:verma-cube-lambda-minus-one"],
});
