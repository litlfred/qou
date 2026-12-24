# Preregistration: compare bond letters against corpus principles; ¹⁴C on the T3 graph

Date: 2026-12-03. Owner card (relayed): "Reopen, compare letters" for the 2026-11-25 choice of V(2)³.
Written and committed before any computation below. No letter is adopted, no row is wired.

## Letters

V(2)³ (ruled), B10 = V(1)V(2)²V(1)V(2)², B10 reverse, the plain interface swap σ₂. Also the family
V(2)ᵏ, k = 1..6, as the bond analogue of the gluon-slot derivation (#7876: the γγ rule fixes the
unit V and not the count; reading 3 over the whole word picks the count).

## Principles tested, per letter

1. γγ rule: is the letter a word in the vertices V(s) = σ_sσ_{s+1}⁻¹?
2. Reading 3 (the confinement half of qou-ales, whole word): every two-row level character of F·X
   non-negative, at q₀ and at q = 1. Exact over ℚ(q) with `bond_word_options/hecke_exact.py`.
3. Locality: how many strands the letter moves, and whether it acts on the interface only.
4. #7876 method: γγ unit + reading 3 picks the count k in V(2)ᵏ.

For each: does the principle force (a) a non-zero exchange weight at order h⁰ (letter non-trivial at
q = 1), and (b) the physical isospin sign (T = 0 binds more)?

## Predictions

- P1. σ₂ passes reading 3 at q₀ (low confidence: T = σ₂ − h/2 fails at level 4 by −h³·…, and
  σ₂ adds +h/2 times the free characters).
- P2. In V(2)ᵏ, k = 1..6, exactly k = 3 and k = 6 pass reading 3 at q₀ (the ones that are the
  identity at q = 1).
- P3. No principle in 1–4 forces (a). γγ + reading 3 + fewest letters gives V(2)³, which has
  neither (a) nor (b). (b) follows from (a) for every letter in this list (PR #11078, C4); whether
  it follows for every classically non-trivial γγ letter is tested on the 126-word alphabet of
  `gg_enum.py` at q = 1, prediction: yes for all non-trivial words.

## ¹⁴C on the T3 graph

The T3 ruling (2026-11-27) gives 3⌊A/2⌋ bonds; its constructed graph at A = 14 is the Möbius ladder
C₁₄(1, 7) (`nucleus_bond_valence_probe.cubic_class1`), 21 bonds. PR #11063 used the 13-bond chain.

- P4. The ladder is bipartite, so by Lieb–Mattis the isobar isospins are T = |T_z| for a letter with
  w₀ > w₁ and T = A/2 for V(2)³, as on the chain.
- P5. The gap λ_min(T=1) − λ_min(T=0) of Σ t_a·t_b on the ladder lies between the chain (0.2462) and
  the complete graph (1); expected 0.4 to 0.7.
- Comparison only, after computing: κ_eff = E₀(w₀ − w₁)·gap/2 per letter against κ* = 1.2084 MeV.

Scope (a) for every negative. Every unproved step is labelled Conditional; nothing enters a proof.
