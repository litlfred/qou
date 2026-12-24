import CompactQuantumMetrics.BringCanonicalRing.ConeSection
import CompactQuantumMetrics.BringCanonicalRing.NotFinite
import CompactQuantumMetrics.BringCanonicalRing.NotQuantumGroup

/-!
# The classical limit of the quantum determinant family and Bring's canonical ring

`classical_limit_canonical_ring` collects the statements of
`prop:aether-classical-limit-canonical-ring` over a commutative ring `k`.
-/

namespace QOU.BringCanonicalRing

open QOU.AlgebraicSubstrate.OqMat

/-- **Classical limit and canonical ring.** Let `k` be a commutative ring.

1. `O_q(M₂) / (qdet = 1)` is `O_q(SL₂)`, and at `q = 1` the family `O_q(M₂) / (qdet = t)` is
   `k[a, b, c, d] / (ad - bc - t)`.
2. If `5` is invertible and `k` contains `ζ` with `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`, the canonical ring
   `R` of Bring's curve is the quotient of the member `q = 1`, `t = 0` by one cubic.
3. If `k` is non-trivial, no `k`-algebra map `O_q(SL₂) → R` is surjective, for any unit `q`, and
   `R` is not a finite `k`-module.
4. `R` is free over `k[u, v]` on `x₀ⁱ x₁ʲ`, `i < 3`, `j < 2`. It has a perfect form over
   `k[u, v]`, and this form identifies `R(1)` with the graded module `Hom(R, k[u, v](-2))`. -/
theorem classical_limit_canonical_ring (k : Type*) [CommRing k] :
    ((∀ q : kˣ, Nonempty (OqDet k q 1 ≃ₐ[k] OqSL k q 2)) ∧
      ∀ t : k, Nonempty (OqDet k 1 t ≃ₐ[k] ClassicalDet k t)) ∧
    (∀ ζ w : k, 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0 → 5 * w = 1 →
      ∃ f : OqDet k 1 0 →ₐ[k] BringRing k, Function.Surjective f ∧
        ∀ z, f z = 0 ↔ toClassical k 0 z ∈ Ideal.span {coneCubic k}) ∧
    (Nontrivial k → (∀ (q : kˣ) (f : OqSL k q 2 →ₐ[k] BringRing k), ¬ Function.Surjective f) ∧
      ¬ Module.Finite k (BringRing k)) ∧
    (∀ r : BringRing k, ∃! a : Fin 3 → Fin 2 → Param k,
      r = ∑ i, ∑ j, param k (a i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ))) ∧
    (PerfectForm (param k).toRingHom (topForm k) ∧
      ∀ (r : BringRing k) (m : ℕ), r ∈ piece k m ↔ ∀ n, ∀ s ∈ piece k n, ∀ d, d + 3 ≠ m + n →
        MvPolynomial.homogeneousComponent d (topForm k (r * s)) = 0) :=
  ⟨⟨fun q => ⟨equivSL k q⟩, fun t => ⟨equivClassical k t⟩⟩,
    fun _ _ hζ hw => exists_quantumCone_surjection hζ hw,
    fun _ => ⟨fun q f => not_surjective_OqSL q f, not_finite k⟩, existsUnique_expansion,
    perfectForm_topForm k, fun _ _ => mem_piece_iff_topForm⟩

end QOU.BringCanonicalRing
