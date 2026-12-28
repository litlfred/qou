import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pair-partner-is-positron-word",
  title: "The partner of the electron word is the positron word",
  interprets: "prop:pair-partner-inverse",
  uses: ["prop:pair-partner-inverse", "def:electron-knot", "def:positron-knot", "def:antiparticle"],
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
});
