# Preregistration: braid words to curves on Bring through Dehn twists (bean `qou-pzsi`)

Written 2026-12-07 before any run. Owner card tap 09:17Z: *"Surface braids on Bring"*.

## Literature first

- Birman–Hilden; Farb–Margalit, *A Primer on Mapping Class Groups*: Dehn twists T_a, T_b
  about simple closed curves with i(a, b) = 1 satisfy the braid relation
  T_a T_b T_a = T_b T_a T_b (Prop. 3.11), so σ₀ ↦ T_a, σ₁ ↦ T_b is a homomorphism
  B₃ → Mod(S). On the one-holed torus this is the corpus map ρ: B₃ → SL(2, ℤ)
  (σ₀ ↦ [1 1; 0 1], σ₁ ↦ [1 0; −1 1]) on homology (`braid-figures` conventions).
- Fricke, Keen: hyperbolic A, B ∈ SL(2, ℝ) with tr[A, B] < −2 generate a Fuchsian group
  whose quotient is a one-holed torus with geodesic boundary of trace −tr[A, B].
- Why the two earlier routes fail (bean, 2026-12-07): homomorphisms B₃ → Δ(2,4,5) have
  cyclic image; lifts through Bring's Belyi map are isometries.

## Construction

1. Pick A, B in Bring's group Γ = O¹(√5) with tr A = tr B = ±(2 + 5φ) (systoles) and
   tr[A, B] < −2. Then T_AB = ℍ/⟨A, B⟩ is a one-holed torus covering Bring (an immersion of
   a one-holed torus whose core curves a, b map to two systoles). Whether it embeds is not
   needed: lengths are computed in Γ.
2. π₁(T_AB) = F(α, β), α ↦ A, β ↦ B. Dehn twists act by the Nielsen automorphisms
   T_a: α ↦ α, β ↦ βα;  T_b: α ↦ αβ⁻¹, β ↦ β
   (on homology these are [1 1; 0 1] and [1 0; −1 1], the corpus ρ).
3. A braid word w ↦ φ_w ∈ Aut(F₂) (letters applied left to right). For a reference curve c
   (α, β, αβ) the image geodesic has length 2 arccosh(|tr φ_w(c)(A, B)|/2), with the trace
   exact in ℤ[φ].

## Predictions

P1. Pairs (A, B) of systoles in Γ with tr[A, B] < −2 exist, and tr[A, B] ∈ ℤ[φ].
P2. (consistency) The braid relation holds on lengths: for every reference curve c and pair,
    tr φ_{σ₀σ₁σ₀}(c) = tr φ_{σ₁σ₀σ₁}(c) up to sign, and the full twist (σ₀σ₁)³ maps every
    curve of the torus to a curve of the same length (it is the boundary twist, which fixes
    the free homotopy class of every closed curve in the interior). Failure means the Nielsen
    formulas are wrong, not the theorem.
P3. Unlike the excluded routes, the map separates braids with equal writhe that are not
    conjugate in B₃: e.g. σ₀³σ₁⁻¹ and σ₀σ₁ (writhe 2) give different lengths for c = α.
P4. Not predicted: the values, and whether they depend on the choice of the pair (A, B) beyond
    the S₅ × C₂ symmetry.

All arithmetic exact (q5.py). No measured value enters.
