import { remark } from "../../schema/builders";

export default remark({
  label: "rem:helicity-asymptotic-linking-scope",
  title: "What the asymptotic linking theorem does not say",
  interprets: "thm:helicity-asymptotic-linking",
  uses: ["thm:helicity-asymptotic-linking", "thm:gauss-linking-integral", "thm:arnold-sphere-asymptotic-linking", "prop:helicity-conservation"],
  cites: ["khesin2003", "perelman2003", "perelman2002", "perelman2003-surgery"],
  tags: ["helicity", "linking-number", "scope"],
});
