# `conj:q-redei-triple-symbol`: no diagram keeps every Λ algebraically split

Thread "Drain the open-conjectures milestones", 2027-01-02.

## The statement

Let D be a diagram of a three-component link with three distinguished crossings,
one between each pair of components. For admissible primes p₁, p₂, p₃, let
Λ(p₁, p₂, p₃) be D with those crossings replaced by the rational tangles of
p₂/p₁, p₃/p₂ and p₁/p₃. The conjecture asks for a D such that:

- every Λ is algebraically split;
- V_Λ(i) = 2[p₁, p₂, p₃];
- the dependence on q refines the Rédei symbol.

Here admissible means distinct, each ≡ 1 mod 4, with every pairwise Legendre
symbol equal to 1.

## Verdict: false as stated, for every D

**The invariant L(F).**

- The page already notes a fact about a rational tangle T(F) whose fraction F
  has odd numerator and odd denominator: it connects its ends like one crossing,
  NW to SE and SW to NE.
- Orient the strands NW → SE and SW → NE. Let L(F) be half the signed count of
  crossings between the two strands.
- Reidemeister moves II and III inside the tangle keep this count, and move I
  changes only self-crossings. By Conway's theorem, tangles with the same
  fraction are isotopic rel boundary. So L(F) depends only on F.

**The effect on linking numbers.** Replace the distinguished crossing between
components 1 and 2 of D by T(p₂/p₁). The two strands of the tangle lie on
components 1 and 2, and no other slot touches that pair. So

  lk₁₂(Λ) = c₁₂ ± L(p₂/p₁),

where c₁₂ and the sign depend on D alone.

**Two triples that force different values.**

- (5, 29, 109) and (5, 41, 61) are both admissible.
- L(29/5) = −1/2, from the word H⁴VH⁵.
- L(41/5) = −13/2, from the word HV⁴H⁸.
- So lk₁₂ differs by 6 between the two links Λ, and they cannot both be zero.
- The same holds under every reading of "the tangle of p₂/p₁": L(−F) = −L(F)
  (mirror), and L(1/F) = L(F) on every odd a/b with a, b < 80.
- Below 400 there are 4812 admissible triples. On them, L(p₂/p₁) takes 36
  different values.

So no diagram D makes every Λ algebraically split, and the first clause of the
conjecture fails before any Rédei symbol enters.

**Checks.**

- Script: `computations/rational_tangle_strand_linking.py`, exact (Fractions).
- The same counter gives |lk| = 1, 2, 0, 3, 2 for the 2-bridge links b(2,1),
  b(4,1), b(8,3), b(10,3), b(12,5). This agrees with the classical sum
  Σ(−1)^⌊(2k−1)q/p⌋.
- On 50 000 random twist words, L depends only on the fraction.

## A repair from tangle data alone

Two horizontal half twists added to T(F) keep the ends' connections and change L
by −1: L(F + 2) = L(F) − 1, checked on every odd a/b with a, b < 80. So the
tangle T(F′) with

  F′ = F + 2L(F) + 1

has L(F′) = L(1) = −1/2 (2L(F) + 1 is even), and it still has odd numerator and
odd denominator. The
corrected links Λ′ use T(F′) in each slot. They are algebraically split exactly
when D with its three crossings is, and the rule uses only the continued-fraction
data, as the page's second obstruction requires. For such links the page's
identity V(i) = 2(−1)^μ̄(123) applies. What remains open is whether some D has
μ̄(123)(Λ′) ≡ the Rédei exponent mod 2, and the q-refinement.

## Status

- Refuted as stated.
- The restatement above is ready to draft.
- Branch only: no page changes and no PR until the owner's card.
- No Lean. The computation is exact.
