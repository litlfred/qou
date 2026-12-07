import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Quatrisson and tetraplectic structures",
  label: "chap:quatrisson-structures",
  sections: [
    section({
      title: "Rank",
      label: "sec:rank",
      blocks: ["rank-of-quatrisson", "rank-divisible-by-four"],
    }),
  ],
});
