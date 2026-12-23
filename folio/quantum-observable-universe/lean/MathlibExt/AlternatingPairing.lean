import Mathlib.LinearAlgebra.Alternating.Uncurry.Fin

/-!
# Pairing an alternating sum with an alternating map

Let `ψ` be an alternating map of degree `n + 1` on a module `P` and `e` a finite family in `P`.  For
any function `D` of an index `b` and an `n`-tuple `z` of indices, the pairing of
`∑ᵢ (-1)ⁱ D(xᵢ, x without xᵢ)` with `ψ(e_x)`, summed over all `(n + 1)`-tuples `x`, is `n + 1` times the
sum over `b` and `z` of the pairing of `D(b, z)` with `ψ(e_b, e_z)`.

* `AlternatingPairing.sum_removeNth`: the formula.
-/

namespace MathlibExt.AlternatingPairing

variable {R P V W Z β : Type*} [CommRing R] [AddCommGroup P] [Module R P] [AddCommGroup V] [Module R V]
  [AddCommGroup W] [Module R W] [AddCommGroup Z] [Module R Z] [Fintype β] {n : ℕ}

/-- **The pairing of an alternating sum with an alternating map.** -/
theorem sum_removeNth (g : W →ₗ[R] V →ₗ[R] Z) (e : β → P) (D : β → (Fin n → β) → W)
    (ψ : P [⋀^Fin (n + 1)]→ₗ[R] V) :
    ∑ x : Fin (n + 1) → β, g (∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) • D (x i) (i.removeNth x))
        (ψ fun i => e (x i)) =
      (n + 1) • ∑ z : Fin n → β, ∑ b, g (D b z) (ψ (Fin.cons (e b) fun i => e (z i))) := by
  have h (i : Fin (n + 1)) : ∑ x : Fin (n + 1) → β,
      g ((-1 : ℤ) ^ (i : ℕ) • D (x i) (i.removeNth x)) (ψ fun j => e (x j)) =
      ∑ z : Fin n → β, ∑ b, g (D b z) (ψ (Fin.cons (e b) fun i => e (z i))) := by
    rw [← (Fin.insertNthEquiv (fun _ => β) i).sum_comp, Fintype.sum_prod_type_right]
    refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun b _ => ?_
    have h₂ : (fun j => e (Fin.insertNthEquiv (fun _ => β) i (b, z) j)) =
        Fin.insertNth (α := fun _ => P) i (e b) fun j => e (z j) := by
      funext j
      change e (Fin.insertNth (α := fun _ => β) i b z j) = _
      refine Fin.succAboveCases i ?_ (fun j => ?_) j
      · rw [Fin.insertNth_apply_same, Fin.insertNth_apply_same]
      · rw [Fin.insertNth_apply_succAbove, Fin.insertNth_apply_succAbove]
    have h₃ : Fin.insertNthEquiv (fun _ => β) i (b, z) i = b :=
      Fin.insertNth_apply_same (α := fun _ => β) i b z
    have h₄ : i.removeNth (Fin.insertNthEquiv (fun _ => β) i (b, z)) = z :=
      Fin.removeNth_insertNth (α := fun _ => β) i b z
    rw [h₂, h₃, h₄, AlternatingMap.map_insertNth, map_zsmul, map_zsmul, LinearMap.smul_apply,
      smul_smul, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_smul]
    rfl
  simp only [map_sum, LinearMap.sum_apply]
  rw [Finset.sum_comm, Finset.sum_congr rfl fun i _ => h i, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin]

end MathlibExt.AlternatingPairing
