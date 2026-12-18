import { describe, expect, it } from "bun:test";
import { isIndexBlock, scanBlock } from "./qa-content-audit";

const cls = (hs: { cls: string }[]) => hs.map((h) => h.cls);

describe("owner 2026-12-01: content-QA criteria", () => {
  it("Q1 flags agent-voiced titles and leaves plain ones", () => {
    expect(cls(scanBlock("x", { title: "Why this universe" }))).toEqual(["Q1"]);
    expect(cls(scanBlock("x", { title: "Why $\\mathrm{Vol}(4_1)$ appears in $m_\\mu/m_e$" }))).toEqual(["Q1"]);
    expect(cls(scanBlock("x", { title: "Is Bring's surface rigid?" }))).toEqual(["Q1"]);
    expect(cls(scanBlock("x", { title: "What the fibre functor gives us" }))).toEqual(["Q1"]);
    expect(cls(scanBlock("x", { title: "The colour ladder is a massive Kenyon chain" }))).toEqual([]);
  });
  it("Q2 flags gaps stated in prose", () => {
    expect(cls(scanBlock("The bound is not proved here.", {}))).toEqual(["Q2"]);
    expect(cls(scanBlock("The proof is omitted; it is left for future work.", {}))).toEqual(["Q2", "Q2"]);
    expect(cls(scanBlock("The bound is proved in the next proposition.", {}))).toEqual([]);
  });
  it("Q3 flags tier words outside the SKOS vocabularies", () => {
    expect(cls(scanBlock("This identification is speculative.", {}))).toEqual(["Q3"]);
    expect(cls(scanBlock("The value is essentially derived.", {}))).toEqual(["Q3"]);
    expect(cls(scanBlock("See [the Kummer filtration](speculative-open-problems:conj:q-gl-kummer-filtration).", {}))).toEqual([]);
    expect(cls(scanBlock("The [reformulations](#sec:surreal-speculative) give two.", {}))).toEqual([]);
    expect(cls(scanBlock("The value is derived; the row is conditional.", {}))).toEqual([]);
  });
  it("Q4 flags process notes in narrative prose", () => {
    expect(cls(scanBlock("Per the owner ruling of 2026-11-21, see PR #10641.", {}))).toEqual(["Q4", "Q4", "Q4"]);
    expect(cls(scanBlock("The ruled Molien measure is used.", {}))).toEqual([]);
  });
  it("Q4 tells a bean id from a block label that starts like one", () => {
    expect(cls(scanBlock("Tracked as bean qou-xjkq.", {}))).toEqual(["Q4"]);
    expect(cls(scanBlock("Open in qou-xjkq.", {}))).toEqual(["Q4"]);
    expect(cls(scanBlock("By [flat exhaustion](#prop:qou-flat-d4-operator-exhaustion).", {}))).toEqual([]);
    expect(cls(scanBlock("See prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27.", {}))).toEqual([]);
  });
  it("Q5 flags an undefined specialist term in an introduction, once", () => {
    expect(cls(scanBlock("The Hecke algebra and the Hecke trace.", { intro: true }))).toEqual(["Q5"]);
    expect(cls(scanBlock("The :refterm[Hecke algebra]{#hecke} and the Hecke trace.", { intro: true }))).toEqual([]);
    expect(cls(scanBlock("The Hecke algebra.", { intro: false }))).toEqual([]);
  });
  it("Q5 leaves index blocks alone: a reference list is not an introduction (bean qou-wwb2)", () => {
    expect(isIndexBlock('introduction({ label: "prose:definition-index", meta: { position: "opening", indexType: "definitions" } })')).toBe(true);
    expect(isIndexBlock('introduction({ label: "prose:braids-intro", meta: { position: "opening" } })')).toBe(false);
  });
  it("Q5: Kron is not Kronheimer, and a plain-words gloss where the term stands explains it (owner default 3, 2026-12-14)", () => {
    expect(cls(scanBlock("By the theorem of Kronheimer and Mrowka, every knot is detected.", { intro: true }))).toEqual([]);
    expect(cls(scanBlock("Kron reduction and its towers.", { intro: true }))).toEqual(["Q5"]);
    expect(cls(scanBlock("Kron reduction (the Schur complement that eliminates interior vertices) and towers.", { intro: true }))).toEqual([]);
    expect(cls(scanBlock("its cohomological scope ($H^2(\\Sigma, \\cdot) = 0$ on a one-dimensional curve)", { intro: true }))).toEqual([]);
    expect(cls(scanBlock("the Geer–Patureau-Mirand–Turaev (GPMT) dimensions", { intro: true }))).toEqual(["Q5"]);
    expect(cls(scanBlock("the Ocneanu–Jones ribbon trace (cited premise, former N13)", { intro: true }))).toEqual(["Q5"]);
    expect(cls(scanBlock("the Hecke algebra ($H_n(q)$)", { intro: true }))).toEqual(["Q5"]);
  });
  it("inline and fenced code are not prose", () => {
    expect(cls(scanBlock("`not proved here`\n```\nspeculative\n```", {}))).toEqual([]);
  });
});
