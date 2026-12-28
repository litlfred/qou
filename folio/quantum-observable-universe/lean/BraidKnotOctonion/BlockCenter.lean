import BraidKnotOctonion.HashBlockIdempotent
import BraidKnotOctonion.StandardTableauUnique
import HeckeTemperleyLieb.SeminormalBridge

/-!
# The central elements of a block of the Hecke algebra

`R` is a commutative ring, `q` a unit, and `[k]_Q`, `Q = q²`, is a unit for `1 ≤ k ≤ m + 1`. Then
`H_{m+1}(q) ≅ ∏_λ End(V_λ)`, and `e_λ = blockIdem h lam` is the unit of the block `λ`.

* `block_mem_center_iff_scalar`: an element of the block is central in `H` exactly when it is a multiple of `e_λ`.
* `block_central_iff_row_or_column`: over a nontrivial ring the whole block is central exactly when `λ` is one row
  or one column.
-/

namespace QOU.SchurWeyl.BlockCenter

open QOU.BraidKnot QOU.Mathlib QOU.SchurWeyl.SemisimpleCriterion QOU.SchurWeyl.UniformSplitting
  QOU.SchurWeyl.HashBlock

variable {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ} (h : QIntUnits q (m + 1))

/-- An element of the block `λ` acts as `0` on the other blocks. -/
theorem rep_block_of_ne {lam mu : Nat.Partition (m + 1)} {x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m}
    (hx : blockIdem h lam * x * blockIdem h lam = x) (hne : mu ≠ lam) : rep h (partitionShape mu) x = 0 := by
  rw [← hx, map_mul, rep_blockIdem, if_neg hne, mul_zero]

/-- Two elements of the block `λ` that agree on `V_λ` are equal. -/
theorem block_ext {lam : Nat.Partition (m + 1)} {x y : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m}
    (hx : blockIdem h lam * x * blockIdem h lam = x) (hy : blockIdem h lam * y * blockIdem h lam = y)
    (hxy : rep h (partitionShape lam) x = rep h (partitionShape lam) y) : x = y :=
  ext_rep h fun mu => by
    by_cases hm : mu = lam
    · subst hm; exact hxy
    · rw [rep_block_of_ne h hx hm, rep_block_of_ne h hy hm]

/-- A multiple of `e_λ` is in the block. -/
theorem smul_blockIdem_mem (lam : Nat.Partition (m + 1)) (c : R) :
    blockIdem h lam * (c • blockIdem h lam) * blockIdem h lam = c • blockIdem h lam := by
  rw [mul_smul_comm, smul_mul_assoc, blockIdem_mul_self, blockIdem_mul_self]

/-- **The central elements of the block of `λ` are the multiples of `e_λ`.** -/
theorem block_mem_center_iff_scalar {lam : Nat.Partition (m + 1)} {x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m}
    (hx : blockIdem h lam * x * blockIdem h lam = x) :
    x ∈ Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) ↔ ∃ c : R, x = c • blockIdem h lam := by
  constructor
  · intro hc
    have h1 := congrArg Subtype.val ((blockBasis h).sum_repr ⟨x, hc⟩)
    have h2 : ∑ mu, (blockBasis h).repr ⟨x, hc⟩ mu • blockIdem h mu = x := by
      simpa [centreIdem] using h1
    refine ⟨(blockBasis h).repr ⟨x, hc⟩ lam, block_ext h hx (smul_blockIdem_mem h lam _) ?_⟩
    rw [map_smul, rep_blockIdem, if_pos rfl, ← rep_sum_smul h _ lam, h2]
  · rintro ⟨c, rfl⟩
    exact Subalgebra.smul_mem _ (blockIdem_mem_center h lam) c

/-- Every operator on `V_λ` is the action of an element of the block. -/
theorem exists_block_of_end (lam : Nat.Partition (m + 1))
    (φ : Module.End R (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R)) :
    ∃ x, blockIdem h lam * x * blockIdem h lam = x ∧ rep h (partitionShape lam) x = φ := by
  refine ⟨(splitting h).symm (Pi.single lam φ), (splitting h).injective ?_, ?_⟩
  · rw [map_mul, map_mul, splitting_blockIdem, AlgEquiv.apply_symm_apply, ← Pi.single_mul, ← Pi.single_mul,
      one_mul, mul_one]
  · rw [← splitting_apply, AlgEquiv.apply_symm_apply, Pi.single_eq_same]

/-- **The whole block of `λ` is central exactly when `λ` is one row or one column.** -/
theorem block_central_iff_row_or_column [Nontrivial R] (lam : Nat.Partition (m + 1)) :
    (∀ x, blockIdem h lam * x * blockIdem h lam = x →
      x ∈ Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)) ↔
      (1, 0) ∉ partitionShape lam ∨ (0, 1) ∉ partitionShape lam := by
  rw [← SytUnique.subsingleton_syt_iff,
    (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)).subsingleton_congr]
  constructor
  · intro hc
    refine ⟨fun T U => ?_⟩
    by_contra hTU
    obtain ⟨x, hx, hr⟩ := exists_block_of_end h lam (elem T U)
    obtain ⟨c, rfl⟩ := (block_mem_center_iff_scalar h hx).mp (hc x hx)
    rw [map_smul, rep_blockIdem, if_pos rfl] at hr
    have h1 := congrFun (congrArg (fun A => A (Pi.single U 1)) hr) T
    simp [hTU] at h1
  · intro hs x hx
    obtain ⟨T⟩ : Nonempty (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) := inferInstance
    refine (block_mem_center_iff_scalar h hx).mpr ⟨rep h (partitionShape lam) x (Pi.single T 1) T,
      block_ext h hx (smul_blockIdem_mem h lam _) ?_⟩
    rw [map_smul, rep_blockIdem, if_pos rfl]
    refine LinearMap.pi_ext' fun U => LinearMap.ext_ring (funext fun V => ?_)
    obtain rfl := Subsingleton.elim U T
    obtain rfl := Subsingleton.elim V U
    simp

end QOU.SchurWeyl.BlockCenter
