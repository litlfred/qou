import MathlibExt.PBWCrystal.Saito
import MathlibExt.PBWCrystal.TypeG2Star

/-!
# Saito's theorem for every simple type

Salisbury, Schultze and Tingley quote Saito's theorem for a simple Lie algebra (Theorem 2.12): for
every reduced word of the longest element the PBW basis spans `L(∞)`, and its classes modulo `q`
are the elements of `B(∞)`. Every simple type other than `G₂` has bonds of multiplicity at most
two, which is `Lusztig.saito`. In type `G₂` the longest element has two reduced words, and `G2.saito`
is the theorem for both. `theorem_2_12` puts them together.

-- Ref: Salisbury, Schultze, Tingley, *Combinatorial descriptions of the crystal structure on
certain PBW bases*, arXiv 1606.01978, Theorem 2.12; Saito, *PBW basis of quantized universal
enveloping algebras*, Publ. RIMS 30 (1994)
-/

namespace QuantumWeight.PBWCrystal

open Weyl

/-- **Saito's theorem, all simple types.** Let `K` be a commutative ring, `q` a unit of `K`, and `S`
a subring with `q ∈ S` and `1 + qS ⊆ Sˣ`; for example `K = ℚ(q)` and `S` the ring of rational
functions without a pole at `0`.

1. Types `A` to `F`, and their sums: for every reduced word of the longest element the PBW
   monomials are a basis of `U_q^-`, their `S`-span is `L(∞)`, and their classes modulo `q L(∞)` are
   the elements of `B(∞)`, each once.
2. Type `G₂`: for both reduced words of the longest element the `S`-span of the PBW monomials is
   `L(∞)`, and their classes are the elements of `B(∞)`, each once.

Cited result: arxiv-1606.01978v2#theorem:2.12 -/
theorem theorem_2_12 {K : Type*} [CommRing K] [Nontrivial K] {q : Kˣ} {S : Subring K}
    (hS : AtZero S q) :
    (∀ {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} {r : I → K}, PosDef C →
      ∀ (hL : Lusztig.Laced C) (G : Lusztig.Good C q r) (k : ∀ i, KashiwaraOps C q i) {w : List I},
        Long C w → Lusztig.IsPBWCrystal hL G S k w) ∧
    (IsUnit (G2.br q 1) → ∀ k : ∀ i, KashiwaraOps G2.cartan q i,
      ∃ M : G2.Dat → G2.Dat, Function.Involutive M ∧
        IsCrystalPair S q (fun i => (k i).f) 1 (G2.B q) (G2.B' q) M) :=
  ⟨fun H _ _ k _ hw => Lusztig.saito H hS k hw, fun hn k => G2.saito hS hn k⟩

end QuantumWeight.PBWCrystal
