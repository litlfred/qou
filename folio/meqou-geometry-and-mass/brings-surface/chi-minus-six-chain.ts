import { example } from "../../schema/builders";

export default example({
  label: "ex:chi-minus-six-derivation",
  title: "$\\chi_{\\mathrm{eu}}(M_0) = -6$: the derivation chain",
  interprets: "def:archimedean-condition",
  uses: [
    "def:archimedean-condition",
    "meqou-foundations:def:motivic-base-ring",
    "meqou-foundations:prop:euler-char-stability",
    "meqou-foundations:thm:qu-to-qou",
    "meqou-foundations:rem:kummer-tower",
    "meqou-foundations:conj:motivic-perpetual-obstruction-euler",
    "rem:three-euler-characteristics",
  ],
  tags: ["descartes", "chi", "derivation", "example", "motivic-galois"],
  cites: ["reyescarocca2022", "braden-disney-hogg-2022", "kattan2024"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body:
        "Steps 4 and 5 corrected (bean `qou-1tp7`). Step 4 claimed a nonzero obstruction needs $g \\geq 1$; that is false on the sphere. Step 5 inferred $|\\chi| = 6$ from six branch points read off Bring's curve, which assumes the curve. The genus now comes from the $S_5$ base symmetry, the named choice of the owner ruling of 2026-12-03, with the least-genus bound `QOU.BringsSurface.S5MapLeastGenus.s5_free_hypermap_least_genus_four` (Lean, sorry-free). The Galois-cohomology restatement of the old Step 4 in Step 8 went with it.",
    },
    {
      kind: "note",
      date: "2026-09-15",
      body:
        "**Step 5's parenthetical was factually wrong; ENACTED 2026-09-15 on the owner's instruction.** It read *\"from the S_3 subset S_5 orbits on the 6 Weierstrass points of Bring's surface\"*. Bring's curve has **60** Weierstrass points, not 6, and `Aut(B) = S_5` acts on them **transitively** -- Braden & Disney-Hogg, Prop. 3.3, held at `library/s40879-023-00706-0/sections/sec-008-31-weierstrass-points.md`, quoting Edge. So there is no set of six for an `S_3` to act on, and the stabiliser is not an `S_3`: the same proof says each point is *\"preserved by the transposition (ij) only\"*, giving orbits of size 120/2 = 60. A 6 **does** occur one line further on -- `60 = 6 x 10`, six points fixed by each of the ten transpositions -- and Riemann-Hurwitz on that degree-2 quotient gives genus 1, hence `chi = 2*0 - 6 = -6`. That is one substitution from coherent: the carrier is an **involution**, not an `S_3`, and 6 is a **per-involution** count, not a total. **It is still a read-off from Bring's surface**, so it does not change this block's own verdict that the chain locates the value rather than deriving it. The replacement was put to the owner as a decision and **selected**: the parenthetical now reads *\"from the six Weierstrass points fixed by each transposition in S_5 -- Bring's curve carries 60 in a single Aut-orbit and 60 = 6 x 10 -- whose degree-2 quotient has genus 1\"*, with `[braden-disney-hogg-2022]` added to `cites`. **The step is now true; it is not a derivation.** Six is still read off Bring, so this block's verdict is unchanged. Beans `qou-qhcr`, `qou-xz89` (which already flagged the 60-vs-6 mismatch, but for the wrong reason -- it cited the hyperelliptic bound `2g+2 = 10`, and Bring is not hyperelliptic).",
    },
  ],
});
