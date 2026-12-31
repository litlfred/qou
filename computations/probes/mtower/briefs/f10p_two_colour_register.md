# F10p pre-registration: two-colour coloured Jones of the nucleon lift links (bean qou-mtrc)

Written 2026-12-31 before any run on new data. Session https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo.

## Why

F10n found no scalar recursion of order ≤ 8 for the one-colour sequence J_k of the lift words a–f (K = 450).
Each lift word closes to a link of two components: A (strand 0, one strand, hence an unknot) and B (strands 1, 2).
The q-holonomic object is the two-colour function J_{a,b} (Garoufalidis–Lê 2005); J_k is its diagonal, whose
recursion can be far larger than those of J_{a,b}.

## Literature (cited, not proved here)

- Garoufalidis, Lê, "The colored Jones function is q-holonomic", Geom. Topol. 9 (2005): J_{a,b} is q-holonomic
  in both colours.
- Kauffman, Lins, "Temperley–Lieb recoupling theory and invariants of 3-manifolds" (1994), Ch. 6–9: twist
  factors, theta, tetrahedron, 6j; the skein module of the solid torus has basis the coloured cores S_c.
- Consequence used as hypothesis H1 below: because A is an unknot, B lies in the solid torus S³ ∖ A and
  J_{a,b} = Σ_c β_c(b) · H(a, c), with H the Hopf pairing (a q-number in (a+1)(c+1)) and c ≤ 2b, c even.

## Engine

`f10p_two_colour_engine.py`: Kauffman–Lins recoupling on three strands with colours (a, b, b), exact in GF(P),
no floating point. Variable A with engine q = A⁻². Framing: each component's self-writhe is removed with the
curl factor ((−1)^k A^{k(k+2)}); mixed crossings carry no correction.

Validation, all required before any guess (a failure voids the run):
- V1 the two recoupling matrices are mutually inverse for every colour triple used;
- V2 the braid relation σ₀σ₁σ₀ = σ₁σ₀σ₁ holds on every space used;
- V3 on the diagonal a = b = k the value equals the F12f engine (`f12f_jones_modp.py`) at q = A⁻² up to the
  monomial ±A^e predicted from the two framing conventions, for all six lift words and k ≤ 8;
- V4 Hopf link (σ₀²σ₁) with colours (a, b): the known value (−1)^{a+b}[(a+1)(b+1)];
- V5 b = 0 gives the unknot value (−1)^a [a+1] for every lift word.

## What is computed and the acceptance rule

1. H1 test. For fixed b, the sequence a ↦ J_{a,b} (A's framing removed as above) is tested against the fixed
   constant-coefficient annihilator Π_{c} (E − A^{2(c+1)})(E − A^{−2(c+1)}), c = 0, 2, …, 2b. Nothing is fitted:
   the annihilator is fixed in advance. Verdict "H1 holds for b" only if it kills the sequence at every a tested
   (at least 20 values of a beyond the order).
2. β_c(b) mod P is then read off by an exact linear solve over-determined by ≥ 5 values of a.
3. Recursions for β_c(b) in b (z = A^{2b}... powers of A in b) at fixed c-offset, and in c at fixed b, are
   guessed with the F12f/F10n acceptance rule, unchanged: nullity 1, ≥ 10 held-out rows, and the same (r, D)
   at a second value of A. A guessed recursion is reported as a guess. If none is found the result is a lower
   bound in the F10n form.

No physical comparison is made. No measured value enters. Nothing is fitted or selected.
