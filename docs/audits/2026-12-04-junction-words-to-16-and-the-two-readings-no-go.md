# Gap A: junction words to 16 vertices, and why no word can be right under both readings

**Date:** 2026-12-04 · issue #11198 (follow-up to PR #11199,
[`2026-12-04-identity-word-exchange-sign-and-g5.md`](2026-12-04-identity-word-exchange-sign-and-g5.md)) ·
request (coordinator relay 07:19Z): extend the identity-word search past 10 vertices and test for a word with
the physical exchange sign under both the spin and the flavour reading; if the space is too large, prove a
structural no-go.

**Status: Derived no-go (Lean, sorry-free) for the "both readings" question. Search to 16 vertices run as a
Reading-level measurement. Nothing wired; no scored value moves.**

## 1. Literature (checked first)

- Kohno 1987 (`library/kohno1987-aif`), Drinfeld–Kohno review (`library/arxiv-math-0205185v1`): a pure braid is
  1 + O(ħ) in the R-matrix representation.
- Wigner 1937 (SU(4) supermultiplets) and Kaplan–Savage 1996 (large-N_c spin–flavour symmetry): in an s-wave
  NN pair the channels are (S, T) = (1, 0) and (0, 1), and the physical sign is that (1, 0) is deeper. Not held
  in `library/`; standard background only, no value taken from them.
- Corpus: the spin reading is defined as w(S) = w_flav(T = S) (`2026-12-03-spin-reading-14c.md` §1);
  `QOU/Nuclear/SpinReadingSWaveIsospin.lean` proves that on an s-wave pair the T = 0 channel carries the
  S = 1 weight.

## 2. The no-go (Derived)

A word gives two label weights w₀, w₁. On the physical (S, T) = (1, 0) channel:
- the flavour reading puts w₀, so its physical sign is **w₁ < w₀**;
- the spin reading puts w₁ (because S = 1 is the s-wave partner of T = 0), so its physical sign is **w₀ < w₁**.

These are opposite strict inequalities on the same two numbers. So no word, of any length, in any alphabet,
identity at q = 1 or not, is right under both readings. A word with w₀ = w₁ is right under neither; any other
word is right under exactly one.

[`QOU/Nuclear/ReadingsExchangeSignNoGo.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ReadingsExchangeSignNoGo.lean),
generic ordered field, sorry-free:
- `spinOperator_eq`: the spin reading, written on the isospin projectors, is the flavour reading with the
  weights exchanged (from `spinReading_eq_flavourReading`).
- `flavour_physical_iff`, `spin_physical_iff`: the two sign conditions above.
- `not_physical_under_both`, `physical_under_neither_of_eq`, `physical_under_exactly_one`.

Checked with `scripts/lean-direct-cone.sh` then `lean -DautoImplicit=false -s 65536`, exit 0. `#print axioms`:
propext, Classical.choice, Quot.sound only.

**What this means for gap A.** "A word right under both readings" is not a search target. Gap A needs one of:
a ruling on the reading (an owner decision, still open), or a different way the word reaches the pair, so that
the two readings stop being a swap of the same two numbers. A longer word cannot supply it.

## 3. The search (Reading-level measurement)

Preregistration: [`computations/probes/junction_word_long_search/preregistration.md`](../../computations/probes/junction_word_long_search/preregistration.md)
(commit `886974554`, before the run). Probe:
[`junction_word_long_search.py`](../../computations/probes/junction_word_long_search/junction_word_long_search.py),
checks: [`analyse.py`](../../computations/probes/junction_word_long_search/analyse.py), output
[`junction-word-long-search.out.txt`](../../computations/probes/junction_word_long_search/junction-word-long-search.out.txt).

**Method.**
- Same operators as #11199, evaluated by depth-first search with prefix sharing. Each node is one right
  multiplication by V(s). This is checked against the reference `word_matrix` to 10⁻⁹⁰.
- Words in {V(1), V(2)}^L, identity at q = 1 (the A₄ product is trivial).
- L = 1..16: the preregistration said 14; 15 and 16 cost little and use the same rules, and are reported apart.
- Evaluated at h = 10⁻⁶ and 10⁻⁸ (90 dps) and at the proton q₀ from the registry.
- Reading 3 is **not** imposed, so every maximum below is an upper bound over the reading-3 words.

**Space covered.** 10,976 identity words: 184 with L ≤ 10, 2,556 with L = 11–14, 8,236 with L = 15–16.
The ≤ 10 set reproduces #11199 (184 words, same V(2)³ and V(1)V(2)³V(1)² values at q₀).

| L | words | leading sign: flavour-phys / zero / spin-phys | sign at q₀: flavour-phys / equal / spin-phys |
|---|---|---|---|
| 1–10 | 184 | 24 / 45 / 115 | 38 / 2 / 144 |
| 11–14 | 2,556 | 89 / 455 / 2,012 | 379 / 1 / 2,176 |
| 15–16 | 8,236 | 540 / 1,467 / 6,229 | 1,471 / 1 / 6,764 |

Leading order: k = 2 for 9,640 words, k = 3 for 1,276, k = 4 for 60. None leads at k = 0 or 1.

**Size at q₀**, as a multiple of the V(2)³ gap |w₀ − w₁| = 0.0044653. These are both-channel-binding words.

| L | best flavour-physical | best spin-physical |
|---|---|---|
| ≤ 10 | V(2)²V(1)V(2)³V(1)²V(2): 1.52× | 3.12× |
| 11–14 | V(2)²V(1)V(2)⁶V(1)²V(2): 3.14× | 4.32× |
| 15–16 | V(2)²V(1)V(2)⁹V(1)²V(2): 4.94× | 8.21× |

- The largest gap of any sign, with no binding filter, is (V(2)V(1))⁸ at 51.6×. One of its channels is
  repulsive.

**Checks.**
- **S1 PASS:** every identity word up to 16 vertices leads at an integral order k ≥ 2.
- **S2 PASS:** no word is physical under both readings. This is the no-go of §2, seen in the data.
- **S3 PASS:** no word reaches 122 × the V(2)³ gap. 122 is the spin-reading shortfall quoted in the p-shell
  audit, a comparison value only.
- **S4 FAIL:** the reverse-swap map w ↦ reverse(swap 1↔2) is **not** a symmetry at q₀.
  - It preserves the leading order k for all 10,976 words.
  - It preserves the leading coefficients only at even k. They differ for the 1,276 words with k = 3.
  - It changes the sign at q₀ for 2,124 words.
  - The two words of #11199 agree at leading order (k = 4) only. Their q₀ values already differed there
    (0.003983 against 0.003829).
  - The preregistration's assumption was wrong, and no reduction was built on it.

## 4. What the search says

1. The size grows with length, slowly for binding words. In the V(2)²V(1)V(2)^{3m}V(1)²V(2) family, each
   three extra V(2) letters add about 1.7× the V(2)³ gap.
2. So S3 holding to 16 vertices is **not** a size no-go. A long enough word will pass 122×.
3. Choosing the length, or the word, *because* the size comes out right would be selection against the
   target. Nothing is proposed or wired from it.
4. Within a fixed reading, physical-sign words exist at q₀ at most lengths. Spin-physical ones appear at every
   length from 3 on. Flavour-physical ones appear at L = 6, 7 and every L from 9 on, but not at L = 8.
5. The size gap is not closed by any word to 16 vertices. The sign question across readings is closed by §2.

## 5. Not done

- Reading 3 was not checked for the 11–16 vertex words.
- No Lean proof of the k ≥ 2 bound for identity words. Drinfeld–Kohno is cited, not formalised.
- No ruling on the reading. Spin against flavour stays an owner decision.
- The raw per-q files (`h6.json`, `h8.json`, `q0.json`, about 1.5 MB each) are not committed. They come from
  `python3 junction_word_long_search.py {h6|h8|q0} 16`, about 13 minutes each.
  `junction-word-long-search.result.json` carries every word's values.
