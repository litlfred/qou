import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-joukowski-aw3-q-heun-accessory-remark",
  interprets: "thm:spacetime-aw3-unimodular-td-pachner",
  title:
    "Bring's $2 + 4 \\to 4$ Joukowski bar-folding and the Heun--Askey--Wilson $\\mathrm{AW}(3)$ accessory map",
  uses: [
    "thm:spacetime-aw3-unimodular-td-pachner",
    "lem:bring-map-euler-characteristic",
  ],
  cites: [
    "bring1786",
    "zhedanov1991",
    "takemura2018",
    "baseilhac-tsujimoto-vinet-zhedanov2019",
  ],
  tags: [
    "brings-surface",
    "askey-wilson-algebra",
    "q-heun-equation",
    "accessory-parameter",
    "bar-involution",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-09",
      body:
        "Compléments commentary closing `open:q-heun-accessory-holonomy-map` on the `(2, 1)` three-strand kite-head sector (`RT-06`, `qou-w4s4`). Connects Bring's six-branch-point `2 + 4` bar-involution split (`lem:bring-map-euler-characteristic`) to Takemura's four-singularity 3-term `q`-Heun difference operator and Baseilhac-Tsujimoto-Vinet-Zhedanov's Heun-Askey-Wilson realization, backed at 85 dps by `computations/spacetime/pachner-2-3-regge-cocycle.witness.json`.",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/spacetime/pachner_2_3_regge_cocycle_probe.py",
    witness: "computations/spacetime/pachner-2-3-regge-cocycle.witness.json",
    status: "experimental",
  },
});
