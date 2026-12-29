import BraidKnotOctonion.SL2LeftTranslations
import QOU.Transcendental.BraidKnotOctonion.FrobeniusPairingSU2

/-!
# The direct limit algebra for `SU(2)`: every item of the example

`direct_limit_algebra_su2_every_item` contains the statements of `direct_limit_algebra_every_item`, over commutative rings, and the case of
the group `SU(2)`: a linear operator on `O(SL₂(ℂ))` is left invariant exactly if it commutes with the left translations by `SU(2)`.

Archimedean step: T1 direct_limit_algebra_su2_every_item — a function in `O(SL₂(ℂ))` that vanishes on `SU(2)` is zero, by the
orthogonality relations for the Haar measure of `SU(2)`.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2DirectLimit

open SL2Coordinate hiding tower
open SL2BraneTower TangentAlgebra MathlibExt.TangentDerivations MathlibExt.SplitTower MathlibExt.InvariantOperators SU2PeterWeyl

universe u

/-- **The direct limit algebra for `SU(2)`, every item**: the tower, its limit algebra, the enveloping algebra at the bottom level, and
the translations by `SU(2)`. -/
theorem direct_limit_algebra_su2_every_item :
    ((∀ (R : Type u) [CommRing R] [Nontrivial R],
      -- the levels, the ascent and the restriction
      ((lev R).A 0 = O R ∧ ∀ n, (lev R).A (n + 1) = TangentAlgebra R (tower (hopfO R) n).carrier) ∧
      (∀ n a, (lev R).l n a = towerIncl (hopfO R) n a ∧ (lev R).r n ((lev R).l n a) = a) ∧
      -- the transition maps are injective and multiplicative; they send the unit to an idempotent that is not the unit
      (∀ n, Function.Injective (fun φ : Module.End R ((lev R).A n) => (lev R).l n ∘ₗ φ ∘ₗ (lev R).r n) ∧
        (∀ φ ψ : Module.End R ((lev R).A n), (lev R).l n ∘ₗ (φ * ψ) ∘ₗ (lev R).r n =
          ((lev R).l n ∘ₗ φ ∘ₗ (lev R).r n) * ((lev R).l n ∘ₗ ψ ∘ₗ (lev R).r n)) ∧
        (lev R).l n ∘ₗ (1 : Module.End R ((lev R).A n)) ∘ₗ (lev R).r n ≠ 1) ∧
      -- every level and its endomorphism algebra contain an infinite linearly independent family
      (∀ n, (∃ v : ℕ → (lev R).A n, LinearIndependent R v) ∧ ∃ v : ℕ → Module.End R ((lev R).A n), LinearIndependent R v) ∧
      -- the union of the levels, with the maps that set the later fibre coordinates to `0`
      ((∀ n, Function.Injective ((lev R).i n)) ∧ (∀ n a, (lev R).i (n + 1) ((lev R).l n a) = (lev R).i n a) ∧
        (∀ x, ∃ n a, (lev R).i n a = x) ∧ (∀ n a, (lev R).p n ((lev R).i n a) = a) ∧
        ∀ n x, (lev R).r n ((lev R).p (n + 1) x) = (lev R).p n x) ∧
      -- the action of `φ ∈ End(Aₙ)` on the union, and the limit algebra: the endomorphisms that factor through a level in this way
      ((∀ n φ x, (lev R).E n φ x = (lev R).i n (φ ((lev R).p n x))) ∧ (∀ n, Function.Injective ((lev R).E n)) ∧
        (∀ n φ ψ, (lev R).E n (φ * ψ) = (lev R).E n φ * (lev R).E n ψ) ∧
        (∀ n φ, (lev R).E (n + 1) ((lev R).l n ∘ₗ φ ∘ₗ (lev R).r n) = (lev R).E n φ) ∧
        (∀ P, P ∈ (lev R).limit ↔ ∃ n φ, (lev R).E n φ = P) ∧
        ∀ (X : Type u) [AddCommGroup X] [Module R X] (f : ∀ n, Module.End R ((lev R).A n) →ₗ[R] X),
          (∀ n φ, f (n + 1) ((lev R).l n ∘ₗ φ ∘ₗ (lev R).r n) = f n φ) →
          ∃! F : (lev R).limit →ₗ[R] X, ∀ n φ, F ⟨(lev R).E n φ, n, φ, rfl⟩ = f n φ) ∧
      -- it has no unit
      (1 : Module.End R (lev R).M) ∉ (lev R).limit ∧ (¬∃ u ∈ (lev R).limit, ∀ P ∈ (lev R).limit, u * P = P) ∧
      ¬∃ u ∈ (lev R).limit, ∀ P ∈ (lev R).limit, P * u = P) ∧
    ∀ (R : Type u) [CommRing R], (∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) →
      -- left-invariant operators commute with left translations; multiplication by `f` is left invariant only for constant `f`
      (∀ P : Module.End R (O R), LeftInvariant (R := R) P → ∀ (g : SL2 R) f, P (bi g 1 f) = bi g 1 (P f)) ∧
      (∀ f : O R, LeftInvariant (R := R) (LinearMap.mulLeft R f) ↔ ∃ r : R, f = algebraMap R _ r) ∧
      -- the ordered monomials in the derivations `L (e 0), L (e 1), L (e 2)` are a basis of the left-invariant differential operators
      ((∀ α r, S (fun a => L (e a : Fin 3 → R)) (MvPolynomial.monomial α r) = r • (List.ofFn fun a => op (fun a => L (e a)) a ^ α a).prod) ∧
        Function.Injective (S fun a => L (e a : Fin 3 → R)) ∧
        ∀ n P, LeftInvariant (R := R) P ∧ DiffOp n P ↔ ∃ p ∈ Low R 3 (n + 1), S (fun a => L (e a)) p = P) ∧
      -- with a square root `i` of `-1`, and `E_a = -(i/2) σ_a`
      ∀ i t : R, i * i = -1 → 2 * t = 1 → ∃ (D : Subalgebra R (Module.End R (O R))) (y : Fin 3 → D),
        -- `D` is the algebra of the left-invariant differential operators, and `y a` is the derivation of `E_a`
        (∀ P, P ∈ D ↔ LeftInvariant (R := R) P ∧ ∃ n, DiffOp n P) ∧
        ((y 0 : Module.End R (O R)) = (L ![0, -(i * t), -(i * t)]).toLinearMap ∧
          (y 1 : Module.End R (O R)) = (L ![0, -t, t]).toLinearMap ∧ (y 2 : Module.End R (O R)) = (L ![-(i * t), 0, 0]).toLinearMap) ∧
        -- `D` is given by three generators and the relations `e_a e_b - e_b e_a = e_c`
        (y 0 * y 1 - y 1 * y 0 = y 2 ∧ y 1 * y 2 - y 2 * y 1 = y 0 ∧ y 2 * y 0 - y 0 * y 2 = y 1) ∧
        (∀ (B : Type u) [Ring B] [Algebra R B] (z : Fin 3 → B), z 0 * z 1 - z 1 * z 0 = z 2 → z 1 * z 2 - z 2 * z 1 = z 0 →
          z 2 * z 0 - z 0 * z 2 = z 1 → ∃! f : D →ₐ[R] B, ∀ a, f (y a) = z a) ∧
        -- `D` is the enveloping algebra of `R³` with the cross product
        (∃ Ψ : UniversalEnvelopingAlgebra R (V3 R) ≃ₐ[R] D, ∀ a, Ψ (UniversalEnvelopingAlgebra.ι R (b3 R a)) = y a) ∧
        -- the order is the degree, and the graded algebra is the polynomial ring
        Function.Bijective (ord (R := R) y) ∧
        (∀ (α : Fin 3 →₀ ℕ) (r : R), ord y (MvPolynomial.monomial α r) = r • (y 0 ^ α 0 * y 1 ^ α 1 * y 2 ^ α 2)) ∧
        (∀ n P, DiffOp n (P : D).1 ↔ ∃ p ∈ Low R 3 (n + 1), ord (R := R) y p = P) ∧
        ∀ m n, ∀ p ∈ Low R 3 (m + 1), ∀ q ∈ Low R 3 (n + 1), ∃ r ∈ Low R 3 (m + n), ord (R := R) y p * ord y q = ord y (p * q + r)) ∧
    -- `S3` is `SU(2)`, and an operator on `O(SL₂(ℂ))` is left invariant exactly if it commutes with the left translations by `SU(2)`
    ((∀ p, quat p ∈ SL2.unitary ℂ) ∧ ∀ u ∈ SL2.unitary ℂ, ∃! p, quat p = u) ∧
    ∀ P : Module.End ℂ (O ℂ), LeftInvariant (R := ℂ) P ↔ ∀ (p : S3) f, P (bi (quat p) 1 f) = bi (quat p) 1 (P f) := by
  refine ⟨direct_limit_algebra_every_item, ⟨quat_mem, fun u hu =>
    (quat_surj u hu).imp fun p hp => ⟨hp, fun r hr => quat_injective (hr.trans hp.symm)⟩⟩,
    fun P => left_invariant_iff ?_ P⟩
  letI : MeasurableSpace S3 := borel S3
  haveI : BorelSpace S3 := ⟨rfl⟩
  obtain ⟨-, -, -, ⟨μ, ⟨m1, m2⟩, -⟩, k⟩ := frobenius_pairing_every_item
  obtain ⟨M, -, -, -, -⟩ := haar_mean μ
  obtain ⟨Q, hQ⟩ := (k μ).2.2.2.1
  exact (fun_items Q quat_mem quat_surj hQ M).1

end QOU.BraidKnot.SL2DirectLimit
