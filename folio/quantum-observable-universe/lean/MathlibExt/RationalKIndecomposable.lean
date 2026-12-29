import MathlibExt.LevelBlocks
import MathlibExt.PrimitiveAdditiveForm

/-!
# The indecomposable part of the rational K-group of degree three

Let `R` be a commutative ring. The rational K-group `K_n(R)_ℚ` is the primitive part of
`H_n(GL(R); ℚ)`. Two kinds of classes in `H_n(GL(R); ℚ)` come from smaller objects:

* the additivity relations `μ_* z - (p₁)_* z - (p₂)_* z`, for the block sum
  `μ : GL(R) × GL(R) → GL(R)` and `z ∈ H_n(GL(R) × GL(R); ℚ)` (`KTheory.BlockGroup.additivity`);
* the classes of `GL_1(R)` in the upper left corner, the image of `H_n(Rˣ; ℚ)`.

The quotient by both is `KTheory.RationalKInd R n`. For `n = 3` it is the indecomposable K-group
`K_3^ind(R)` tensored with `ℚ`, the quotient of `K_3(R)_ℚ` by the symbols `{a, b, c}` of three units; the proof is
`MilnorSymbol.ker_toRationalKInd` in `MathlibExt.MilnorSymbolQuotient`.

* `KTheory.BlockGroup.additivity_sup_primitive`: the additivity relations and the primitive classes
  span the homology. So a class modulo the additivity relations is the class of a primitive element.
* `KTheory.toRationalKInd_surjective`: `K_n(R)_ℚ → K_n^ind(R)_ℚ` is surjective.
* `KTheory.levelToInd`: the map `H_n(GL_N(R); ℚ) → K_n^ind(R)_ℚ`.

Reference: A. A. Suslin (1991), *K_3 of a field, and the Bloch group*, Proc. Steklov Inst. Math. 183,
217-239.
-/

universe u

namespace KTheory

namespace BlockGroup

variable {R : Type u} [Ring R] {Γ : Type u} [Group Γ] (B : BlockGroup R Γ) (k : Type u) [CommRing k]
  (n : ℕ)

/-- The difference between the block sum and the sum of the two projections, on homology. -/
noncomputable def additivityDefect : groupHomology (Rep.trivial k (Γ × Γ) k) n →ₗ[k]
    groupHomology (Rep.trivial k Γ k) n :=
  homologyMap k B.mul n - homologyMap k (MonoidHom.fst Γ Γ) n - homologyMap k (MonoidHom.snd Γ Γ) n

/-- The additivity relations. -/
noncomputable def additivity : Submodule k (groupHomology (Rep.trivial k Γ k) n) :=
  LinearMap.range (B.additivityDefect k n)

/-- **The additivity relations and the primitive classes span the homology.** -/
theorem additivity_sup_primitive [Algebra ℚ k] [SSet.SplitChains k] {n : ℕ} (hn : n ≠ 0) :
    B.additivity k n ⊔ primitiveHomology k Γ n = ⊤ := by
  have h := B.eq_zero_of_primitive (l := (B.additivity k n ⊔ primitiveHomology k Γ n).mkQ)
    (fun z => ?_) hn fun x hx => (Submodule.Quotient.mk_eq_zero _).2 (Submodule.mem_sup_right hx)
  · rw [← Submodule.ker_mkQ (B.additivity k n ⊔ primitiveHomology k Γ n), h, LinearMap.ker_zero]
  · refine sub_eq_zero.1 ?_
    rw [← map_add, ← map_sub, ← sub_sub]
    exact (Submodule.Quotient.mk_eq_zero _).2 (Submodule.mem_sup_left ⟨z, rfl⟩)

end BlockGroup

variable (R : Type) [CommRing R] (n : ℕ)

/-- The classes that come from the additivity relations and from `GL_1(R)`. -/
noncomputable def decomposable : Submodule ℚ (groupHomology (Rep.trivial ℚ (stableGL R) ℚ) n) :=
  (stableBlocks R).additivity ℚ n ⊔ LinearMap.range (homologyMap ℚ (Subgroup.inclusion (levelGL_le_stableGL R 1)) n)

/-- The indecomposable part of the rational K-group; for `n = 3` it is `K_3^ind(R) ⊗ ℚ`. -/
abbrev RationalKInd : Type := groupHomology (Rep.trivial ℚ (stableGL R) ℚ) n ⧸ decomposable R n

/-- `K_n(R)_ℚ → K_n^ind(R)_ℚ`. -/
noncomputable def toRationalKInd : RationalK R n →ₗ[ℚ] RationalKInd R n :=
  (decomposable R n).mkQ ∘ₗ Submodule.subtype _

variable {n} in
theorem toRationalKInd_surjective (hn : n ≠ 0) : Function.Surjective (toRationalKInd R n) := fun y => by
  obtain ⟨x, rfl⟩ := (decomposable R n).mkQ_surjective y
  have hx : x ∈ (stableBlocks R).additivity ℚ n ⊔ primitiveHomology ℚ (stableGL R) n :=
    (stableBlocks R).additivity_sup_primitive ℚ hn ▸ Submodule.mem_top
  obtain ⟨a, ha, z, hz, rfl⟩ := Submodule.mem_sup.1 hx
  refine ⟨⟨z, hz⟩, ?_⟩
  have h0 : (decomposable R n).mkQ a = 0 :=
    (Submodule.Quotient.mk_eq_zero _).2 (Submodule.mem_sup_left ha)
  rw [map_add, h0, zero_add]
  rfl

/-- `H_n(GL_N(R); ℚ) → K_n^ind(R)_ℚ`. -/
noncomputable def levelToInd (N : ℕ) :
    groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) n →ₗ[ℚ] RationalKInd R n :=
  (decomposable R n).mkQ ∘ₗ homologyMap ℚ (Subgroup.inclusion (levelGL_le_stableGL R N)) n

/-- `GL_1(R)` maps to zero. -/
theorem levelToInd_one : levelToInd R n 1 = 0 := LinearMap.ext fun x =>
  (Submodule.Quotient.mk_eq_zero _).2 (Submodule.mem_sup_right ⟨x, rfl⟩)

end KTheory
