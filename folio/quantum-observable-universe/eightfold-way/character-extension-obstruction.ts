import { remark } from "../../schema/builders";

export default remark({
  label: "rem:character-extension-obstruction",
  title: "The obstruction to extending a character is a well-defined class",
  lean: { ref: "qou:QOU.Eightfold.not_extends_of_not_isPow" },
  uses: ["prop:obstruction-class-forces-complex-type"],
  tags: ["eightfold-way", "obstruction", "scope"],
});
