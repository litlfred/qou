import BraidKnotOctonion.WenzlPath.OrthogonalForm

/-!
# Wenzl 1988, Remark 1 after Theorem 2.2

`remark_1`: three facts on the representations of Theorem 2.2, over a commutative ring.

* **At `q = 1` they are Young's orthogonal representations.** The generator is `1 - 2 e_i`, so its
  entries at a tableau with `d = c(i) - c(i+1)` are `1 - 2 a_d = 1/(-d)` on the diagonal and
  `-2 s(d)` beside it, with `(2 s(d)) (2 s(-d)) = 1 - 1/d²`. The three equations are written without
  denominators.
* **The square roots can be avoided.** The family `s(d) = a_d`, `|d| ≥ 2`, is allowed in Theorem
  2.2, and gives representations with the same properties and entries in the ring.
* **The matrix sizes are those of the symmetric group.** Let `1 + q² + ⋯ + q^{2(r-1)}` be a unit
  for `1 ≤ r ≤ m + 1`, and let `Q` be a ring in which `1, …, m + 1` are units, such as `ℚ`. Then
  `H_{m+1}(q)` over `R` and the group algebra of `S_{m+1}` over `Q` are the products, over the
  partitions `λ` of `m + 1`, of the endomorphism algebras of the free modules on the standard
  tableaux of shape `λ`. Wenzl states this over a field; `q` may be a root of unity of large order,
  and `q = 1` is allowed.

Wenzl's parameter is `q²` here.

-- Ref: [wenzl1988] §2, Remark 1 (p. 365).
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl
open QOU.SchurWeyl.SemisimpleCriterion QOU.SchurWeyl.HeckeSeparable

variable {R : Type*} [CommRing R]

/-- `1^c [c]_1 = c`. -/
theorem num_one_one (c : ℤ) : num (1 : R) 1 c = c := by
  cases c <;> simp [num]

/-- `2 d a_d = d + 1` at `q = 1`. -/
theorem coeff_one (h2 : IsUnit (2 : R)) {d : ℤ} (hd : IsUnit (d : R)) :
    2 * d * coeff (1 : R) 1 d = d + 1 := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have ed := Ring.mul_inverse_cancel _ hd
  rw [coeff, num_one_one, num_one_one, one_pow, one_add_one_eq_two]
  push_cast
  linear_combination ((d : R) + 1) * d * Ring.inverse (d : R) * e2 + ((d : R) + 1) * ed

/-- **Wenzl 1988, Remark 1 after Theorem 2.2**, over a commutative ring: at `q = 1` the
representations are Young's orthogonal ones; the square roots can be avoided; and the Hecke algebra
splits into matrix algebras of the same sizes as the group algebra of the symmetric group.

Cited result: wenzl1988#remark:1 -/
theorem remark_1 (m : ℕ) :
    (IsUnit (2 : R) → ∀ s : ℤ → R, Couplings (1 : Rˣ) m s → ∀ d : ℤ, IsUnit (d : R) →
      d * (1 - 2 * coeff (1 : R) 1 d) = -1 ∧
        (2 ≤ d.natAbs → d.natAbs ≤ m → (d : R) ^ 2 * ((2 * s d) * (2 * s (-d))) = d ^ 2 - 1)) ∧
    (∀ u : Rˣ, SeparatedUpTo u (m + 1) →
      ∃ π : ∀ μ : YoungDiagram, Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m →ₐ[R]
          Module.End R (SeminormalGeneral.SYT μ (m + 1) → R),
        (∀ (μ : YoungDiagram) (i : Fin m) (T : SeminormalGeneral.SYT μ (m + 1)),
          π μ (projGen (u : R) ((u⁻¹ : Rˣ) : R) i) (vec R T)
            = coeff (u : R) ((u⁻¹ : Rˣ) : R) (cellDist T i) • vec R T +
              if hT : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
                (if (cellDist T i).natAbs = 1 then 0
                  else coeff (u : R) ((u⁻¹ : Rˣ) : R) (cellDist T i)) •
                  vec R (⟨_, hT⟩ : SeminormalGeneral.SYT μ (m + 1)) else 0) ∧
        Function.Bijective (fun x (lam : Nat.Partition (m + 1)) => π (partitionShape lam) x)) ∧
    (∀ q qi : R, q * qi = 1 →
      (∀ r, 1 ≤ r → r ≤ m + 1 → IsUnit (∑ i ∈ range r, q ^ (2 * i))) →
      Nonempty (Hecke R q qi m ≃ₐ[R] ∀ lam : Nat.Partition (m + 1),
        Module.End R (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → R)) ∧
      ∀ (Q : Type*) [CommRing Q], (∀ k : ℕ, 1 ≤ k → k ≤ m + 1 → IsUnit (k : Q)) →
        Nonempty (MonoidAlgebra Q (Equiv.Perm (Fin (m + 1))) ≃ₐ[Q] ∀ lam : Nat.Partition (m + 1),
          Module.End Q (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → Q))) := by
  refine ⟨fun h2 s hs d hd => ?_, fun u h => ?_, fun q qi hq hN => ⟨?_, fun Q _ hQ => ?_⟩⟩
  · have e := coeff_one h2 hd
    refine ⟨by linear_combination -e, fun h3 h4 => ?_⟩
    have hd' : IsUnit ((-d : ℤ) : R) := by rw [Int.cast_neg]; exact hd.neg
    have e' := coeff_one h2 hd'
    have e1 := hs.mul d h3 h4
    simp only [Units.val_one, inv_one] at e1
    push_cast at e'
    linear_combination 4 * (d : R) ^ 2 * e1 + 2 * d * coeff (1 : R) 1 (-d) * e - (d + 1) * e'
  · obtain ⟨π, h1, -, -, h3, -⟩ := theorem_2_2 h (couplings_coeff u m)
    exact ⟨π, h1, h3⟩
  · obtain ⟨e, -⟩ := HeckeSplit.exists_split_quantum_integers q qi hq m hN
    exact ⟨e⟩
  · obtain ⟨e, -⟩ := HeckeSplit.exists_split_quantum_integers (1 : Q) 1 (mul_one 1) m
      fun k h1 h2 => by simpa using hQ k h1 h2
    exact ⟨(AlgEquiv.ofBijective _ (toGroupAlgebra_bijective Q m)).symm.trans e⟩

end QOU.WenzlPath
