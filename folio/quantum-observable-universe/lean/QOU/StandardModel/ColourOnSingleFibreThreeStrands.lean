import QOU.StandardModel.ColourStabilizerAction
import QOU.Core.OctonionSU3RankSix

/-!
# QOU.StandardModel.ColourOnSingleFibreThreeStrands — colour cannot act on the single-fibre three-strand space compatibly with braiding and the fibre gauge group

`conj:sm-colour-stabilizer-action` asks for a faithful action of the colour algebra
`𝔰𝔲(3)` (the octonion stabilizer, dimension `8`) on "the three-strand state space".  Its
Lean class `ColourStabilizerAction g V` asks only for an injective **linear** map
`g →ₗ End V`.  This module makes two points precise.

1. **As formalised, the class is a dimension count.**  `colourStabilizerAction_of_finrank_le`:
   whenever `finrank g ≤ (finrank V)²` an instance exists.  For the single-fibre three-strand
   space `V^{⊗3} = ℚ⁸` (`dim V = 2`) it holds trivially (`8 ≤ 64`).  So an instance says
   nothing about colour.
2. **With the compatibility the physics needs, it fails.**  Model `V^{⊗3}` at `q = 1` by
   `Fin 8 → ℚ` (basis `|abc⟩`, `a, b, c ∈ {0, 1}`).  The braiding acts through the slot
   swaps `P₁₂, P₂₃` (the `q = 1` Hecke generators) and the fibre gauge algebra `𝔰𝔩₂` through
   the raising and lowering operators `Eₜ, Fₜ` (the coproduct on three slots).  An operator
   that commutes with all four lies in the span of two explicit operators
   (`commutant_eq_combination`).  The commutant has dimension `≤ 2 < 8`, so **no injective
   linear map from `𝔰𝔲(3)` lands in it** (`no_colour_action_commuting_with_braiding_and_su2`).

So colour cannot act on the single-fibre three-strand states while commuting with both the
braiding and the fibre gauge group.  This is a scope-(b) exclusion with the invariant named:
the commutant of `S₃ × 𝔰𝔩₂` on `(ℚ²)^{⊗3}` is the two-dimensional algebra of the
multiplicity-free decomposition `V^{⊗3} = S^{(3)} ⊗ V_{3/2} ⊕ S^{(2,1)} ⊗ V_{1/2}`.  For
comparison (computed by exact linear algebra, not formalised here): the commutant of `𝔰𝔩₂`
alone already has dimension `5 < 8`, so commuting with the fibre gauge algebra is by itself
enough for the dimension exclusion; the commutant of the braiding alone,
`End(S³V) ⊕ End(V)`, has dimension `20`, and a dimension count does not exclude it.

Operators on `Fin 8 → ℚ` are written by their kernels (`kop M`) and read back entrywise
(`ent X i j`).  Classical (`q = 1`) statement; base `ℚ`; no empirical input.
-/

namespace QOU.StandardModel.ColourOnSingleFibre

open Module

/-! ## 1. The class is a dimension count -/

/-- If `finrank g ≤ (finrank V)²` then `ColourStabilizerAction g V` holds: any
finite-dimensional space embeds linearly in one of at least its dimension. -/
theorem colourStabilizerAction_of_finrank_le
    (g : Type*) [AddCommGroup g] [Module ℚ g] [FiniteDimensional ℚ g]
    (V : Type*) [AddCommGroup V] [Module ℚ V] [FiniteDimensional ℚ V]
    (h : finrank ℚ g ≤ finrank ℚ V * finrank ℚ V) :
    ColourStabilizerAction g V := by
  have hEnd : finrank ℚ (Module.End ℚ V) = finrank ℚ V * finrank ℚ V :=
    Module.finrank_linearMap ℚ ℚ V V
  have h' : finrank ℚ g ≤ finrank ℚ (Module.End ℚ V) := hEnd ▸ h
  set a := finrank ℚ g
  set b := finrank ℚ (Module.End ℚ V)
  let eg : g ≃ₗ[ℚ] (Fin a → ℚ) := LinearEquiv.ofFinrankEq _ _ (by simp [a])
  let eE : Module.End ℚ V ≃ₗ[ℚ] (Fin b → ℚ) := LinearEquiv.ofFinrankEq _ _ (by simp [b])
  let ι : (Fin a → ℚ) →ₗ[ℚ] (Fin b → ℚ) :=
    { toFun := fun x k => if hk : k.1 < a then x ⟨k.1, hk⟩ else 0
      map_add' := by intro x y; funext k; by_cases hk : k.1 < a <;> simp [hk]
      map_smul' := by intro c x; funext k; by_cases hk : k.1 < a <;> simp [hk] }
  have hι : Function.Injective ι := by
    intro x y hxy
    funext i
    have := congrFun hxy (Fin.castLE h' i)
    simpa [ι, i.2] using this
  obtain ⟨Φ, hΦ⟩ : ∃ Φ : g →ₗ[ℚ] Module.End ℚ V, Function.Injective Φ :=
    ⟨eE.symm.toLinearMap ∘ₗ ι ∘ₗ eg.toLinearMap,
      eE.symm.injective.comp (hι.comp eg.injective)⟩
  exact ⟨⟨Φ, hΦ⟩⟩

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M` on `n → R`; `ent X i j` reads
an entry back. The operators below are written by their kernels on the basis `|abc⟩`. -/
section Kernel
variable {R : Type*} [CommRing R] {m n p : Type*} [Fintype n]

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n]

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

omit [Fintype n] in
theorem single_eq_smul (k : n) (c : R) : (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext j; by_cases h : j = k <;> simp [Pi.single_apply, h]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  simp only [map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

theorem eq_kop_ent (X : (n → R) →ₗ[R] (m → R)) : X = kop (ent X) :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, kop_apply]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by simp only [apply_eq_sum, h]

theorem ent_comp [DecidableEq p] (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R))
    (i : m) (j : p) : ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

omit [Fintype n] in
theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

omit [Fintype n] in
theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

omit [Fintype n] in
theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

omit [Fintype n] in
theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

omit [Fintype n] in
theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

end Kernel

/-! ## 2. The single-fibre three-strand space at `q = 1` -/

/-- Swap of slots 1 and 2 on `(ℚ²)^{⊗3}`, basis `|abc⟩ ↦ index 4a + 2b + c`. -/
def P₁₂ : Module.End ℚ (Fin 8 → ℚ) :=
  kop ![![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ)]]

/-- Swap of slots 2 and 3. -/
def P₂₃ : Module.End ℚ (Fin 8 → ℚ) :=
  kop ![![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ)]]

/-- The `𝔰𝔩₂` raising operator on three slots, `e ⊗ 1 ⊗ 1 + 1 ⊗ e ⊗ 1 + 1 ⊗ 1 ⊗ e`. -/
def Eₜ : Module.End ℚ (Fin 8 → ℚ) :=
  kop ![![(0 : ℚ), (1 : ℚ), (1 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (1 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-- The `𝔰𝔩₂` lowering operator on three slots. -/
def Fₜ : Module.End ℚ (Fin 8 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (1 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (1 : ℚ), (1 : ℚ), (0 : ℚ)]]

/-- First spanning element of the commutant. -/
def B₀ : Module.End ℚ (Fin 8 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (1 : ℚ), ((-1/2) : ℚ), (0 : ℚ), ((-1/2) : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), ((-1/2) : ℚ), (1 : ℚ), (0 : ℚ), ((-1/2) : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), ((-1/2) : ℚ), ((-1/2) : ℚ), (0 : ℚ)],
    ![(0 : ℚ), ((-1/2) : ℚ), ((-1/2) : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), ((-1/2) : ℚ), (0 : ℚ), (1 : ℚ), ((-1/2) : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), ((-1/2) : ℚ), (0 : ℚ), ((-1/2) : ℚ), (1 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-- Second spanning element of the commutant. -/
def B₁ : Module.End ℚ (Fin 8 → ℚ) :=
  kop ![![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (1/2 : ℚ), (0 : ℚ), (1/2 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (1/2 : ℚ), (0 : ℚ), (0 : ℚ), (1/2 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1/2 : ℚ), (1/2 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (1/2 : ℚ), (1/2 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1/2 : ℚ), (0 : ℚ), (0 : ℚ), (1/2 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1/2 : ℚ), (0 : ℚ), (1/2 : ℚ), (0 : ℚ), (0 : ℚ)],
    ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ)]]

set_option linter.unusedSimpArgs false in
set_option linter.unreachableTactic false in
set_option linter.unnecessarySeqFocus false in
set_option maxHeartbeats 4000000 in
/-- **The commutant of braiding and `𝔰𝔩₂` is two-dimensional.**  An operator commuting with
`P₁₂, P₂₃, Eₜ, Fₜ` is `X₆₆ • B₀ + X₇₇ • B₁`.  Certificate: exact Gaussian elimination
over `ℚ`. -/
theorem commutant_eq_combination (X : Module.End ℚ (Fin 8 → ℚ))
    (h12 : X * P₁₂ = P₁₂ * X) (h23 : X * P₂₃ = P₂₃ * X)
    (hE : X * Eₜ = Eₜ * X) (hF : X * Fₜ = Fₜ * X) :
    X = ent X 6 6 • B₀ + ent X 7 7 • B₁ := by
  have e12 := fun a b => congrArg (fun T => ent T a b) h12
  have e23 := fun a b => congrArg (fun T => ent T a b) h23
  have eE := fun a b => congrArg (fun T => ent T a b) hE
  have eF := fun a b => congrArg (fun T => ent T a b) hF
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 1 2) + -(e12 2 1) + -(e12 3 3) + (-1/2) * (e12 3 6) + (-2) * (e23 1 1) + (eE 0 1) + (eE 1 3) + (1/2) * (eE 1 6) + (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (-2/3) * (e23 0 1) + (1/3) * (eF 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (1/3) * (e23 0 1) + (1/3) * (eF 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 0 3) + (1/2) * (eF 0 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (2/3) * (e12 0 2) + (1/3) * (e23 0 1) + (1/3) * (eF 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 0 3) + (1/2) * (eF 0 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 0 3) + (e23 0 5) + (1/2) * (eF 0 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (eF 0 3)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/3) * (e12 2 0) + (2/3) * (e23 1 0) + (-1/3) * (eE 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 1 2) + -(e12 3 3) + (e12 3 5) + (1/2) * (e12 3 6) + -(e23 3 5) + (e23 5 6) + (eE 1 3) + (-1/2) * (eE 1 6)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 1 2) + (-1/2) * (e12 3 5) + (-1/2) * (e12 3 6) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 1 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/6) * (e12 0 2) + (-1/2) * (e12 1 3) + (-1/3) * (e23 0 1) + (1/6) * (eF 0 0) + (1/2) * (eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 1 2) + (-1/2) * (e12 3 5) + (-1/2) * (e12 3 6) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 1 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/6) * (e12 0 2) + (1/2) * (e12 1 3) + (-1/3) * (e23 0 1) + (1/6) * (eF 0 0) + (1/2) * (eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (e12 1 3) + (e12 2 3) + (1/3) * (e23 0 1) + (e23 1 3) + (e23 1 5) + -(eE 0 3) + (1/3) * (eF 0 0) + -(eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 0 3) + (1/3) * (e12 2 7) + (1/3) * (e23 0 5) + (2/3) * (e23 1 7) + (-1/3) * (eE 0 7) + (1/2) * (eF 0 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/3) * (e12 2 0) + (-1/3) * (e23 1 0) + (-1/3) * (eE 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 1 2) + (-1/2) * (e12 3 5) + (-1/2) * (e12 3 6) + -(e23 1 1) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 1 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 1 2) + -(e12 3 3) + (e12 3 5) + (1/2) * (e12 3 6) + -(e23 1 2) + -(e23 3 5) + (e23 5 6) + (eE 1 3) + (-1/2) * (eE 1 6)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/6) * (e12 0 2) + (-1/2) * (e12 1 3) + (-1/3) * (e23 0 1) + -(e23 1 3) + (1/6) * (eF 0 0) + (1/2) * (eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 1 2) + (-1/2) * (e12 3 5) + (-1/2) * (e12 3 6) + -(e23 1 4) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 1 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (e12 1 3) + (e12 2 3) + (1/3) * (e23 0 1) + (e23 1 3) + -(eE 0 3) + (1/3) * (eF 0 0) + -(eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/6) * (e12 0 2) + (1/2) * (e12 1 3) + (-1/3) * (e23 0 1) + -(e23 1 6) + (1/6) * (eF 0 0) + (1/2) * (eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 0 3) + (1/3) * (e12 2 7) + (1/3) * (e23 0 5) + (-1/3) * (e23 1 7) + (-1/3) * (eE 0 7) + (1/2) * (eF 0 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 3 0) + (-1/2) * (eE 1 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (1/2) * (e12 3 1) + (1/3) * (e23 1 0) + (-1/6) * (eE 0 0) + (-1/2) * (eE 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (1/2) * (e12 3 1) + (1/3) * (e23 1 0) + (e23 3 1) + (-1/6) * (eE 0 0) + (-1/2) * (eE 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (e12 3 5) + (e23 5 6)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (-1/2) * (e12 3 1) + (e12 3 2) + (1/3) * (e23 1 0) + -(e23 3 1) + (-1/6) * (eE 0 0) + (1/2) * (eE 1 1) + -(eE 1 2)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 3 5) + (-1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 3 5) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (1/2) * (e12 1 3) + (1/2) * (e12 2 3) + (1/2) * (e12 3 7) + (-1/6) * (e23 0 1) + (1/2) * (e23 1 3) + (1/2) * (e23 1 5) + (-1/2) * (eE 0 3) + (-1/2) * (eE 1 7) + (1/3) * (eF 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-2/3) * (e12 2 0) + (-1/3) * (e23 1 0) + (-1/3) * (eE 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 1 2) + -(e12 2 1) + (-1/2) * (e12 3 5) + (-1/2) * (e12 3 6) + -(e23 1 1) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 1 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 1 2) + -(e12 2 2) + (-1/2) * (e12 3 5) + (-1/2) * (e12 3 6) + -(e23 1 4) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 1 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (e12 1 3) + (1/3) * (e23 0 1) + (e23 1 3) + -(eE 0 3) + (1/3) * (eF 0 0) + -(eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 1 2) + -(e12 2 4) + -(e12 3 3) + (e12 3 5) + (1/2) * (e12 3 6) + -(e23 1 2) + -(e23 3 5) + (e23 5 6) + (eE 1 3) + (-1/2) * (eE 1 6)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/6) * (e12 0 2) + (-1/2) * (e12 1 3) + -(e12 2 5) + (-1/3) * (e23 0 1) + -(e23 1 3) + (1/6) * (eF 0 0) + (1/2) * (eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/6) * (e12 0 2) + (1/2) * (e12 1 3) + -(e12 2 6) + (-1/3) * (e23 0 1) + -(e23 1 6) + (1/6) * (eF 0 0) + (1/2) * (eF 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 0 3) + (-2/3) * (e12 2 7) + (1/3) * (e23 0 5) + (-1/3) * (e23 1 7) + (-1/3) * (eE 0 7) + (1/2) * (eF 0 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 3 0) + (-1/2) * (eE 1 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (-1/2) * (e12 3 1) + (1/3) * (e23 1 0) + (-1/6) * (eE 0 0) + (-1/2) * (eE 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (-1/2) * (e12 3 1) + (1/3) * (e23 1 0) + -(e23 3 1) + (-1/6) * (eE 0 0) + (1/2) * (eE 1 1) + -(eE 1 2)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      -(e12 3 3) + (-1/2) * (e12 3 5) + (-1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (1/2) * (e12 3 1) + -(e12 3 4) + (1/3) * (e23 1 0) + (e23 3 1) + (-1/6) * (eE 0 0) + (-1/2) * (eE 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (e23 5 6)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 3 5) + -(e12 3 6) + (1/2) * (e23 3 5) + (-1/2) * (e23 5 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (1/2) * (e12 1 3) + (1/2) * (e12 2 3) + (-1/2) * (e12 3 7) + (-1/6) * (e23 0 1) + (1/2) * (e23 1 3) + (1/2) * (e23 1 5) + (-1/2) * (eE 0 3) + (-1/2) * (eE 1 7) + (1/3) * (eF 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/2) * (e12 3 0) + -(e23 5 0) + (-1/2) * (eE 1 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (-1/2) * (e12 3 1) + (1/3) * (e23 1 0) + -(e23 3 1) + -(e23 5 1) + (-1/6) * (eE 0 0) + (1/2) * (eE 1 1) + -(eE 1 2)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (-1/2) * (e12 3 1) + (1/3) * (e23 1 0) + -(e23 5 2) + (-1/6) * (eE 0 0) + (-1/2) * (eE 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      -(e12 3 3) + (-1/2) * (e12 3 5) + (-1/2) * (e23 3 5) + -(e23 5 3) + (-1/2) * (e23 5 6) + (1/2) * (eE 3 7)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/6) * (e12 2 0) + (-1/2) * (e12 3 1) + (e12 6 2) + (1/3) * (e23 1 0) + -(e23 5 2) + (-1/6) * (eE 0 0) + (-1/2) * (eE 1 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      -(e12 3 3) + (-1/2) * (e12 3 5) + (e12 6 3) + (-1/2) * (e23 3 5) + -(e23 5 3) + (-1/2) * (e23 5 6) + (1/2) * (eE 3 7)
  · simp [ent_add, ent_smul, ent_kop, B₀, B₁]
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (-1/3) * (e12 0 2) + (1/2) * (e12 1 3) + (1/2) * (e12 2 3) + (-1/2) * (e12 3 7) + (-1/6) * (e23 0 1) + (1/2) * (e23 1 3) + (1/2) * (e23 1 5) + -(e23 5 7) + (-1/2) * (eE 0 3) + (-1/2) * (eE 1 7) + (1/3) * (eF 0 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      -(eE 3 0)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 3 0) + (-1/2) * (eE 1 0) + -(eE 3 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 3 0) + (e23 7 1) + (-1/2) * (eE 1 0) + -(eE 3 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/3) * (e12 2 0) + (e12 3 1) + (2/3) * (e23 1 0) + (e23 3 1) + (-1/3) * (eE 0 0) + -(eE 1 1) + -(eE 3 3)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/2) * (e12 3 0) + (e12 7 2) + (e23 7 1) + (-1/2) * (eE 1 0) + -(eE 3 1)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/3) * (e12 2 0) + (e12 3 1) + (e12 7 3) + (2/3) * (e23 1 0) + (e23 3 1) + (-1/3) * (eE 0 0) + -(eE 1 1) + -(eE 3 3)
  · linear_combination (norm := (simp [ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_eight, P₁₂, P₂₃, Eₜ, Fₜ, B₀, B₁] <;> ring1))
      (1/3) * (e12 2 0) + (e12 3 1) + (e12 7 3) + (2/3) * (e23 1 0) + (e23 3 1) + (e23 7 5) + (-1/3) * (eE 0 0) + -(eE 1 1) + -(eE 3 3)
  · simp [ent_add, ent_smul, ent_kop, B₀, B₁]

/-- The commutant of the braiding and the fibre gauge algebra on `(ℚ²)^{⊗3}`. -/
def commutant : Submodule ℚ (Module.End ℚ (Fin 8 → ℚ)) where
  carrier := {X | X * P₁₂ = P₁₂ * X ∧ X * P₂₃ = P₂₃ * X ∧ X * Eₜ = Eₜ * X ∧ X * Fₜ = Fₜ * X}
  add_mem' := by
    rintro X Y ⟨a1, a2, a3, a4⟩ ⟨b1, b2, b3, b4⟩
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [add_mul, mul_add, *]
  zero_mem' := by simp
  smul_mem' := by
    rintro c X ⟨a1, a2, a3, a4⟩
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [smul_mul_assoc, mul_smul_comm, *]

theorem commutant_le_span : commutant ≤ Submodule.span ℚ {B₀, B₁} := by
  rintro X ⟨h12, h23, hE, hF⟩
  rw [commutant_eq_combination X h12 h23 hE hF]
  exact Submodule.add_mem _
    (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
    (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))

theorem finrank_commutant_le_two : finrank ℚ commutant ≤ 2 := by
  have hset : ({B₀, B₁} : Set (Module.End ℚ (Fin 8 → ℚ))) = Set.range ![B₀, B₁] := by
    ext x; simp; tauto
  calc finrank ℚ commutant ≤ finrank ℚ (Submodule.span ℚ ({B₀, B₁} : Set _)) :=
        Submodule.finrank_mono commutant_le_span
    _ ≤ Fintype.card (Fin 2) := by rw [hset]; exact finrank_range_le_card _
    _ = 2 := Fintype.card_fin 2

open QOU.MathlibExt.OctonionDerivations in
/-- **No colour action on single-fibre three-strand states compatible with braiding and the
fibre gauge group.**  No injective linear map sends the colour algebra `su3 e₁` (dimension
`8`) into operators on `(ℚ²)^{⊗3}` that commute with the slot swaps and with `𝔰𝔩₂`. -/
theorem no_colour_action_commuting_with_braiding_and_su2 :
    ¬ ∃ Φ : ↥(su3 (Pi.single 1 1)) →ₗ[ℚ] commutant, Function.Injective Φ := by
  rintro ⟨Φ, hΦ⟩
  have h8 := finrank_su3_e1
  have := LinearMap.finrank_le_finrank_of_injective hΦ
  have := finrank_commutant_le_two
  omega

end QOU.StandardModel.ColourOnSingleFibre
