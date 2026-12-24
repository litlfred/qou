# Hurwitz B₃ orbit of Bring's dessin monodromy triple (bean `qou-dmkk`)

Exact finite computation (`hurwitz.py`, witness `hurwitz.witness.json`). Exposition only:
no physics identification is made.

- There are 120 generating triples (g₁, g₂, g₃) in S₅ with g₁g₂g₃ = 1 and orders (2, 4, 5)
  in that order. S₅ acts on them by simultaneous conjugation, freely (the centraliser of a
  generating pair is trivial) and transitively: Bring's regular dessin is unique.
- The Hurwitz orbit of one triple has **720 = 3! · 120** elements: all generating triples
  with orders (2, 4, 5) in any order. Modulo simultaneous conjugation it has **6** points,
  one per ordering. So the orbit graph is the S₃ of position orders times an S₅-torsor.
- The braid relation s₀s₁s₀ = s₁s₀s₁ holds on the orbit. The full twist (s₀s₁)³ acts
  trivially (it conjugates every entry by g₁g₂g₃ = 1). So the action factors through
  B₃/⟨(s₀s₁)³⟩ ≅ PSL(2, ℤ), and on the 6 Nielsen classes through B₃ → S₃.
- The corpus words, as permutations of the 720 triples:

| word | cycle type on the orbit | fixed points |
|---|---|---|
| e = s₀s₁s₀ | 2³⁶⁰ | 0 |
| μ = s₀⁴s₁⁻¹ | 8³⁰ 10²⁴ 12²⁰ | 0 |
| τ candidate s₀⁶s₁⁻¹ | 2¹²⁰ 10⁴⁸ | 0 |
| (s₀s₁)³ | 1⁷²⁰ | 720 |

What it realises: a genuine B₃ action on maps (relabelling of Bring's dessin), with the braid
and far-commutation relations only. It does not see the Hecke quadratic relation, and it is not
a map from braid words to curves on the surface (that is `qou-pzsi`).
