import QOU.MathlibExt.Hyperelliptic.Bolza
import QOU.MathlibExt.Hyperelliptic.GenusTwo

/-!
# Hyperelliptic curves with a symmetry of order five

`k` is algebraically closed with `2 ≠ 0` and `5 ≠ 0`. `hyperelliptic_z5_curves` collects:

* the least genus `g ≥ 2` of a curve `y² = G(x, z)` with a faithful `ℤ₅`-symmetry is `2`, and
  `y² = x⁵ z - z⁶` is one (the model of `BraidKnotOctonion.HyperellipticZ5`);
* every function field `F` of degree 2 over `k(x)` with an automorphism of order 5 preserving
  `k(x)` is `y² = G(x, 1)`, with `G` a curve of genus `genus k F` with such a symmetry;
* every function field of genus 2 with an automorphism of order 5, commuting with the
  hyperelliptic involution or not, is `k(x', y')` with `y'² = x'⁵ - 1`.
-/

set_option autoImplicit false

open Polynomial BraidKnotOctonion.HyperellipticZ5

universe u v

namespace RiemannRoch.Hyperelliptic

/-- **Hyperelliptic curves with a symmetry of order five.** -/
theorem hyperelliptic_z5_curves {k : Type v} [Field k] [DecidableEq k] [IsAlgClosed k]
    (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    IsLeast {g : ℕ | 2 ≤ g ∧ ∃ G : MvPolynomial (Fin 2) k, IsCurve g G ∧ HasZ5Symmetry g G} 2 ∧
    (IsCurve 2 (bolza k) ∧ HasZ5Symmetry 2 (bolza k)) ∧
    (∀ (F : Type u) [Field F] [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F]
      [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F]
      [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F],
      Module.finrank (RatFunc k) F = 2 → ∀ (σ : F ≃ₐ[k] F) (τ : RatFunc k ≃ₐ[k] RatFunc k),
      (∀ w, σ (algebraMap (RatFunc k) F w) = algebraMap (RatFunc k) F (τ w)) →
      σ ^ 5 = 1 → σ ≠ 1 →
      ∃ (y : F) (G : MvPolynomial (Fin 2) k), y ^ 2 = algebraMap k[X] F (dehom G) ∧
        IntermediateField.adjoin (RatFunc k) {y} = ⊤ ∧
        IsCurve (genus k F) G ∧ HasZ5Symmetry (genus k F) G) ∧
    ∀ (F : Type u) [Field F] [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F]
      [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F]
      [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F],
      genus k F = 2 → ∀ σ : F ≃ₐ[k] F, σ ^ 5 = 1 → σ ≠ 1 →
      ∃ x' y' : F, y' ^ 2 = x' ^ 5 - 1 ∧ IntermediateField.adjoin k {x', y'} = ⊤ := by
  obtain ⟨h1, h2', h3⟩ := hyperelliptic_z5_classification h2 h5
  exact ⟨h1, h2', fun F _ _ _ _ _ _ _ _ _ hd σ τ hτ hσ5 hσ1 => exists_z5 h2 hd σ τ hτ hσ5 hσ1,
    fun F _ _ _ _ _ _ _ _ _ hg σ hσ5 hσ1 => bolza_of_genus_two h2 h5 hg σ hσ5 hσ1⟩

end RiemannRoch.Hyperelliptic
