// The web paper's figure pictures and simulator side panel (scripts/site-extras.py --figures).
import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import { existsSync, mkdirSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import test from "node:test";

const root = new URL("..", import.meta.url).pathname;
const block = (label, words) => `<div>\n<p><a id="${label}"></a>${words}</p>\n</div>\n`;

test("figures get their picture and simulators their button, once", () => {
  const site = mkdtempSync(join(tmpdir(), "site-"));
  try {
    const dir = join(site, "en/quantum-observable-universe");
    mkdirSync(dir, { recursive: true });
    const page = join(dir, "index.html");
    writeFileSync(
      page,
      `<html><body>${block("fig:bring-closed-surface-braid", "FIG")}${block("sim:bring-braids-3d", "SIM")}${block("def:brings-surface", "DEF")}</body></html>`,
    );
    const lazy = join(site, "quantum-observable-universe/blocks");
    mkdirSync(lazy, { recursive: true });
    const chunk = join(lazy, "000.json");
    const blocks = {
      "fig:bring-closed-surface-braid": "<div>\n<p>FIG</p></div>",
      "sim:bring-braids-3d": "<p>SIM</p><p>more</p>",
      "def:brings-surface": "<p>DEF</p>",
    };
    writeFileSync(chunk, JSON.stringify(blocks));
    const run = () => execFileSync("python3", ["-I", join(root, "scripts/site-extras.py"), "--figures", site]);
    run();
    const html = readFileSync(page, "utf8");
    const [, fig, sim, def] = html.split("<a id=");
    assert.match(fig, /<img src="\.\.\/\.\.\/figures\/bring-closed-surface-braid\.png"/);
    assert.ok(existsSync(join(site, "figures/bring-closed-surface-braid.png")));
    for (const part of [fig, sim]) {
      const url = part.match(/data-sim-open="\.\.\/\.\.\/([^"?]+)\?([^"]+)"/);
      assert.equal(url[1], "simulators/bring_braids_3d.html");
      assert.equal(new URLSearchParams(url[2].replaceAll("&amp;", "&")).get("word"), "borromean");
    }
    assert.ok(!def.includes("data-sim-open"));
    assert.equal(html.split("sim-side-panel.js").length, 2);
    // the blocks index.html loads on demand
    const filled = readFileSync(chunk, "utf8");
    const got = JSON.parse(filled);
    assert.match(got["fig:bring-closed-surface-braid"], /^<div>\n<p class="qou-figure"><img .*data-sim-open=.*<p>FIG<\/p><\/div>$/s);
    assert.match(got["sim:bring-braids-3d"], /^<p>SIM<\/p>\n<p class="qou-sim">.*<p>more<\/p>$/s);
    assert.equal(got["def:brings-surface"], blocks["def:brings-surface"]);
    run();
    assert.equal(readFileSync(page, "utf8"), html);
    assert.equal(readFileSync(chunk, "utf8"), filled);
  } finally {
    rmSync(site, { recursive: true, force: true });
  }
});
