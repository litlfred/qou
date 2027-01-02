import { remark } from "../../schema/builders";

export default remark({
  label: "rem:stable-nucleus-valley",
  title: "The stability condition restricts the hadron to the valley of stability",
  interprets: "meqou-standard-model:def:stable-nucleus",
  tags: ["nucleus", "stability", "hadron", "beta-stability", "valley"],
  uses: ["meqou-standard-model:def:stable-nucleus", "meqou-standard-model:def:hadron", "meqou-standard-model:prop:beta-stability"],
});
