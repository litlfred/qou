# Bond-letter comparison: what each corpus principle forces (owner card "Reopen, compare letters")

Date: 2026-12-03. Issue #11077, PR #11078. Preregistration:
`computations/probes/bond_letter_comparison/preregistration.md` (committed before the runs).
**No letter is adopted and no row is wired.** Measured binding numbers appear only as labelled
comparisons; none enters an argument.

Probes (all in `computations/probes/bond_letter_comparison/`):

- `bond_letter_comparison_probe.py`: reading 3 (exact over ℚ(q), `bond_word_options/hecke_exact.py`)
  at q₀ and q = 1; the V(2)ᵏ family; the q = 1 isospin channel ratios r_T over the
  `gg_enum` alphabet (exact, `Fraction`). 7/8 checks; the one FAIL is the strict P3 (below).
- `t3_graph_isospin_probe.py`: ¹⁴C on the T3 graph (Möbius ladder C₁₄(1,7), 21 = 3⌊A/2⌋ bonds)
  against the 13-bond chain of #11063. 5/5.
- `phaseA-passers-q1-sign.json`: q = 1 sign of all 408 Phase-A reading-3 passers.

## 1. The table

r_T is the pair-channel ratio on the interface; "physical sign" means r₀ < r₁ (T = 0 binds more).

| letter | γγ word? | reading 3 at q₀ | reading 3 at q = 1 | q = 1 image | h⁰ exchange | sign | what forces it | what it still needs |
|---|---|---|---|---|---|---|---|---|
| V(2)³ (ruled 2026-11-25) | yes | pass, min 0.9915 | pass | identity | none | wrong, at order h³ (#11078, C3b) | γγ unit + reading 3 + fewest vertices: in V(2)ᵏ, k = 1..6, only k = 3, 6 pass (the #7876 method) | nothing; it is what the method gives, and it binds T = 1 more |
| B10 = V(1)V(2)²V(1)V(2)² | yes | pass, min 0.0332 (level 6) | **fail**, −1 | 3-cycle | yes | physical (r₀ = −1/6, r₁ = 1/18) | the physical sign, **only if** bond words are restricted to the junction alphabet {V(1), V(2)} | (i) a ruling that bond words use only the junction vertices; (ii) a reason to accept a letter that passes reading 3 only in a q-window near the pin (≈ q > 1.1071); (iii) a tie-break against B10 reverse (see §7: the other A₄ classes have no reading-3 passer up to 6 vertices); option A of 2026-11-29 is a choice (Lean `optionA_excludes_V3`), not a derivation |
| B10 reverse | yes | pass, min 0.0685 (level 5) | **fail**, −1 | 3-cycle | yes | physical | same as B10 | same as B10 |
| σ₂ (plain swap) | **no** | pass, min 0.1798 (level 4) | pass, min 0 | transposition | yes, r₀ = 1/3, r₁ = 5/9 | physical | locality: the only letter acting on the interface alone | reversing the 2026-11-21 ruling that bond letters are γγ words (single-crossing letters superseded) |

## 2. Is the sign forced by γγ?

- **On the junction alphabet, yes.** {V(1), V(2)} generates A₄ on strands 1–4 at q = 1 (12 elements).
  Every element has r₀ ≤ r₁: the 8 three-cycles give (−1/6, 1/18), two double transpositions give
  (1/6, 7/18), one double transposition ('12') gives (0, 0), and the identity gives (1, 1).
  No element has the wrong sign. (Exact, `Fraction`.)
- **Strict P3 failed as preregistered:** 11 non-trivial words of the 126 map to '12' and have a
  zero split, not the physical sign. None has the wrong sign.
- **On the full γγ alphabet V(0)..V(3), no.** Of the 408 Phase-A reading-3 passers (V³ nucleons):
  198 wrong sign, 91 zero split, 73 physical, 46 identity at q = 1. The cheapest non-trivial passer,
  V2V3 (length 2), has the **wrong** sign (r₀ = 1/3, r₁ = −1/9). In all of S₆, 354 of 720
  permutations have r₀ > r₁.
- **So** the physical sign is forced by γγ + reading 3 only together with a restriction of bond
  words to the junction vertices. That restriction is not on record; it is a choice the owner would
  have to make. Scope (a).

## 3. Is the h⁰ exchange weight forced?

No principle tested forces it. γγ + reading 3 + fewest vertices gives V(2)³, which is the identity
at q = 1 (P2 held). Asking for a non-trivial q = 1 image is an extra condition; neither γγ, reading 3
nor #7876's count rule supplies it. Scope (a): these four principles, as stated, do not force it;
a principle not on record could.

## 4. ¹⁴C: 13-bond chain vs the T3 graph

The T3 ruling (2026-11-27) gives 3⌊A/2⌋ = 21 bonds; the constructed graph at A = 14 is the Möbius
ladder C₁₄(1,7). PR #11063 used the 13-bond chain.

- The ladder is bipartite; the lowest state of every T_z sector has T = |T_z| (Lieb–Mattis), as on
  the chain (P4 held).
- Gap λ_min(T=1) − λ_min(T=0) of Σ t_a·t_b: **0.58379** on the ladder vs **0.24623** on the chain,
  ratio 2.371 (P5 held, 0.4 < gap < 0.7).
- So the #11063 ¹⁴C numbers understate the T = 1/T = 0 split by a factor 2.37 for any letter with
  an exchange part. For V(2)³ nothing changes: it has no h⁰ exchange, and the isobar sits at T = A/2
  on both graphs.

Comparison only (κ_eff = E₀(w₀ − w₁)·gap/2, E₀ = 4.22748 MeV tower, κ* = 1.2084 MeV):

| letter | κ_eff/κ*, chain | κ_eff/κ*, T3 ladder |
|---|---|---|
| V(2)³ | 0 (T = A/2) | 0 (T = A/2) |
| σ₂ | 0.178 | 0.422 |
| T = (σ₂ + σ₂⁻¹)/2 | 0.221 | 0.524 |
| B10 | 0.550 | 1.303 |
| B10 reverse | 0.398 | 0.943 |

These are not evidence for any letter: choosing a letter by them is selection against the target.

## 5. What is Conditional, what is a ruling

- Ruling on record: γγ for bond letters (2026-11-21); V(2)³ as cheapest-passing (2026-11-25);
  explore options A–D (2026-11-29); T3 valence 3⌊A/2⌋ (2026-11-27).
- Proved here (exact arithmetic, finite checks): the reading-3 table; the A₄ sign table; the S₆ and
  Phase-A counts; the ladder spectrum (mpmath, residuals < 1e-30).
- Not proved, and not claimed: that a junction-only restriction is natural; that any principle forces
  an h⁰ exchange. Any row built on B10 or σ₂ would be **Conditional** on the matching extra ruling and
  needs a compiled Lean conjecture class first. None is written.

## 6. Decisions this hands back (for the owner, not taken here)

1. Keep V(2)³ (default; nothing changes, the isospin sign stays wrong at h³).
2. Rule that bond words use only the junction vertices {V(1), V(2)}: the sign is then forced for
   every word non-trivial at q = 1; see §7 for what reading 3 then selects. (An earlier version of
   this line and the thread reply said "11 classes"; that counted the A₄ group, not the passers. Corrected in §7.)
3. Reverse the γγ-for-bonds ruling and use σ₂: local and passes reading 3 at both q₀ and q = 1.
4. Separately, whichever letter: move ¹⁴C from the chain to the T3 ladder (gap × 2.37), since that
   is what the 2026-11-27 ruling says.

## 7. After the owner's card: option 2 (junction-only) and option 4 (¹⁴C on T3)

Ruling recorded in `docs/coordination/owner-rulings.md` (2026-12-03, relayed card answer).
Data: `computations/probes/bond_word_options/gg_enum.json` (all 126 junction words of 1–6 vertices,
reading 3 exact over ℚ(q), evaluated at q₀), grouped by q = 1 image.

| q = 1 class | words | reading-3 passers at q₀ | shortest passer |
|---|---|---|---|
| identity | 12 | 12 | V(1)³ and V(2)³ (3 vertices) |
| 3-cycle containing B10 | 10 | 1 | B10 = V(1)V(2)²V(1)V(2)² (6) |
| 3-cycle containing B10 reverse | 10 | 1 | B10 reverse (6) |
| the other 9 classes | 104 | 0 | none |

**Consequences (exact, scope (a), up to 6 vertices):**

1. **The restriction alone does not change the letter.** Reading 3 + fewest vertices (the #7876
   rule) still returns V(1)³ / V(2)³. Both are the identity at q = 1; the isospin sign stays wrong at
   order h³. V(1)³ vs V(2)³ is a further tie of the same kind.
2. **To get the physical sign one more condition is needed:** the bond word must be non-trivial at
   q = 1 (carry an h⁰ exchange). No principle on record supplies it (§3). With it, the candidates are
   exactly **B10 and B10 reverse**. The "11 classes" in §6 was wrong; it is a two-way tie.
3. **The tie is not broken by any trace symmetry** (2026-11-29 audit §4: the reverse is a cyclic
   rotation, `tr(F·B·A) = tr(A·F·B)`; Lean `b10_tie`). Candidates for a tie-break, none ruled: the
   splice position of the cut word relative to the nucleon blocks; the mirror partner. Not picked
   here; picking by the binding number would be selection against the target.
4. **Labelled consequence, reading-3 failure at q = 1.** B10's level-6 (3,3) character is −1 at
   q = 1 (B10 reverse: level-5 (3,2), −1). Both pass reading 3 only for q above ≈ 1.1071 (2026-11-29
   audit, `window.py`; Lean `b10Block33_window` gives the sign at 1, 11/10, 111/100). So under
   junction-only + non-trivial, the bond letter is admissible at the proton pin q₀ = 1.10998 only,
   by a margin of 0.0029 in q, and not on the classical limit. Any row built on it is Conditional on
   (i) the junction-only ruling, (ii) a non-triviality condition not on record, (iii) a splice
   tie-break, and (iv) accepting a letter that fails reading 3 at q = 1.
5. **Open:** whether some junction word of 7 or more vertices passes reading 3 on the whole interval
   (1, q₀] and is non-trivial at q = 1 (2026-11-29 audit, open item 4). If one exists, the fewest-vertex
   rule with non-triviality would not pick B10.

**¹⁴C on the T3 graph (option 4).** Gap 0.58379 (ladder, 21 bonds) vs 0.24623 (chain, 13 bonds).
For V(2)³ nothing moves. For B10 / reverse, κ_eff/κ* goes 0.550 → 1.303 and 0.398 → 0.943
(comparison only, §4). No row is wired; a Conditional row would first need a compiled Lean
conjecture class for (i)–(iv), which is not written here.

## 8. Owner card "Search 7-8 vertices first", and the Lean class ("add lean")

Preregistration `computations/probes/bond_letter_long_junction/preregistration.md` (committed first).
All 384 junction words of 7 and 8 vertices, reading 3 exact over ℚ(q), evaluated at q₀, at q = 1,
and on a 40-point grid of (1, q₀] (grid is numeric evidence, not a proof).

| vertices | words | pass at q₀ | non-trivial and pass at q₀ | non-trivial and pass at q₀, q = 1 and the grid |
|---|---|---|---|---|
| 7 | 128 | 20 | 6 | 0 |
| 8 | 256 | 22 | 8 | 0 |

- P1 and P2 held. Every non-trivial passer at q₀ is window type: either it fails at q = 1
  (minimum −1), or it passes at q = 1 with minimum 0 and dips negative just above 1 (grid minimum
  −0.0013 to −0.0054). This is the same pattern as ≤ 6 vertices (2026-11-29 audit, open item 4).
- So under "junction-only + non-trivial + passes reading 3 at q₀ + fewest vertices", B10 and its
  reverse (6 vertices) are still selected; nothing shorter or cleaner exists up to 8.
- Under "passes reading 3 on the whole interval (1, q₀]" the selection is **empty** up to 8 vertices.
  Scope (a): longer words are not searched.

**Lean.** `QOU/Nuclear/JunctionBondSelection.lean` (namespace `QOU.Nuclear.JunctionBond`):
Conditional class `JunctionBondSelection P` (a junction word, non-trivial at q = 1, satisfying the
reading-3 predicate `P`, fewest vertices among such words), **no instance**. Proved by `decide`:
`wordPerm_V1cube`, `wordPerm_V2cube` (identity at q = 1), `wordPerm_b10`, `wordPerm_b10rev`,
`wordPerm_b10_ne_one`, `sign_wordPerm` (every junction word is even). Proved from the class:
`selected_ne_cubes`, `selected_length_eq_six` (given B10 passes and no shorter non-trivial word does).
`lean -DautoImplicit=false -s 65536` exit 0, 0 sorry, axioms propext / Classical.choice / Quot.sound.
Reading 3 itself is a predicate parameter, not formalised. No row is wired.

## 9. Owner card "Keep V(2)³, search 9-10 first"

Same method, 1,536 words (4 shards, `long-junction-9-10-shard*.result.json`).

| vertices | words | pass at q₀ | non-trivial, pass at q₀ | of those: fail at q = 1 | pass at q = 1, dip on grid (min) | pass everywhere |
|---|---|---|---|---|---|---|
| 9 | 512 | 64 | 20 | 7 | 13 (−0.0017 to −0.0066) | 0 |
| 10 | 1024 | 173 | 73 | 37 | 36 (−0.0005 to −0.0066) | 0 |

P3 held. Up to 10 vertices, no non-trivial junction word passes reading 3 on the whole interval
(1, q₀] (numeric grid; scope (a), longer words not searched). Every pin-only passer is window type.
V(2)³ stays the bond letter, per the card. The isospin sign stays wrong at order h³.
