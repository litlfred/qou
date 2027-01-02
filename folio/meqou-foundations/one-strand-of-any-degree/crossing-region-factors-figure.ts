import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:crossing-region-factors",
  title: "The factors of one crossing",
  caption: "A crossing of sign $+1$, read upwards. Each of its four regions receives one factor, with $x = lr - tb$. The letters stand for the values $w$ of the regions. For a crossing of sign $-1$ the factors are inverted.",
  tags: ["figure", "link-diagram", "nahm-equation"],
  uses: ["thm:region-equations-of-a-link-diagram"],
  meta: {
    file: "figures/link-regions/fig-crossing-factors.pdf",
    altFile: "figures/link-regions/fig-crossing-factors.svg",
    generator: "computations/figures/link_regions/draw_regions.py",
  },
});
