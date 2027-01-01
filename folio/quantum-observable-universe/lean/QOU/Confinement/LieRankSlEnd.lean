import Mathlib.Algebra.Lie.Rank
import Mathlib.LinearAlgebra.Trace
import QOU.Confinement.CommutantDimension
import QOU.Confinement.GenericDiagonal
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix

/-!
# `rank 𝔰𝔩(V) = dim V − 1`, basis-free

The Lie algebra `𝔰𝔩(V)` of trace-zero endomorphisms of a finite-dimensional vector space `V`
over an infinite field with `2 ≠ 0` (in particular any field of characteristic zero) has rank
`dim V − 1`. Statement and proof use
`Module.End K V` and `LinearMap.trace`, with no matrices (owner ruling 2026-12-19: restate
over `Module.End`).

* Lower bound: every Engel subalgebra contains the trace-zero part of a commutant, which has
  dimension at least `dim V − 1` (`CommutantDimension`).
* Upper bound: in a basis `b`, the endomorphism `diagEnd b d` with distinct eigenvalues `d`
  has an Engel subalgebra made of endomorphisms diagonal in `b` with trace zero.

Tier: proved.
-/

namespace QOU.Atomicity.LieRankSlEnd

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

open Module LieAlgebra LieSubalgebra

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

variable (K V) in
/-- `𝔰𝔩(V)`: the trace-zero endomorphisms, a Lie subalgebra of `End(V)`. -/
noncomputable def slEnd : LieSubalgebra K (Module.End K V) :=
  { LinearMap.ker (LinearMap.trace K V) with
    lie_mem' := by
      intro a b _ _
      simp [LinearMap.trace_lie] }

omit [FiniteDimensional K V] in
theorem mem_slEnd {f : Module.End K V} : f ∈ slEnd K V ↔ LinearMap.trace K V f = 0 :=
  LinearMap.mem_ker

instance : Module.Finite K (slEnd K V) :=
  Module.Finite.of_injective (slEnd K V).toSubmodule.subtype Subtype.val_injective

/-! ## Lower bound -/

/-- Trace-zero part of the commutant of `x`. -/
noncomputable def slCommutant (x : Module.End K V) : Submodule K (Module.End K V) :=
  (LinearMap.ker ((LinearMap.trace K V).comp (Commutant.commutant x).subtype)).map
    (Commutant.commutant x).subtype

theorem finrank_sub_one_le_finrank_slCommutant (x : Module.End K V) :
    finrank K V - 1 ≤ finrank K (slCommutant x) := by
  have h1 := Commutant.finrank_le_finrank_commutant x
  have h2 := LinearMap.finrank_range_add_finrank_ker
    ((LinearMap.trace K V).comp (Commutant.commutant x).subtype)
  have h3 : finrank K (LinearMap.range
      ((LinearMap.trace K V).comp (Commutant.commutant x).subtype)) ≤ 1 := by
    simpa using Submodule.finrank_le (LinearMap.range
      ((LinearMap.trace K V).comp (Commutant.commutant x).subtype))
  have h4 : finrank K (slCommutant x) = finrank K (LinearMap.ker
      ((LinearMap.trace K V).comp (Commutant.commutant x).subtype)) :=
    (Submodule.equivMapOfInjective _ (Submodule.injective_subtype _) _).finrank_eq.symm
  omega

theorem finrank_sub_one_le_finrank_engel (x : slEnd K V) :
    finrank K V - 1 ≤ finrank K (engel K x) := by
  refine (finrank_sub_one_le_finrank_slCommutant (x : Module.End K V)).trans ?_
  have hmem : ∀ y ∈ slCommutant (x : Module.End K V), y ∈ slEnd K V := by
    intro y hy
    obtain ⟨⟨y', hy'⟩, hk, rfl⟩ := hy
    exact mem_slEnd.mpr hk
  let φ : slCommutant (x : Module.End K V) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨⟨y, hmem y y.2⟩, by
        rw [mem_engel_iff]
        refine ⟨1, ?_⟩
        obtain ⟨⟨y', hy'⟩, hk, hyy⟩ := y.2
        apply Subtype.ext
        have hc : (x : Module.End K V) * y = y * x := by
          rw [← hyy]; exact Commutant.mem_commutant.mp hy'
        simp [LieRing.of_associative_ring_bracket, hc]⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b h => by
    have := congrArg (fun z : engel K x => ((z : slEnd K V) : Module.End K V)) h
    exact Subtype.ext this)

open Cardinal in
theorem finrank_sub_one_le_rank_of_card (hK : (finrank K (slEnd K V) : Cardinal) ≤ #K) :
    finrank K V - 1 ≤ LieAlgebra.rank K (slEnd K V) := by
  obtain ⟨x, hx⟩ := LieAlgebra.exists_isRegular_of_finrank_le_card K (slEnd K V) hK
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hx]
  exact finrank_sub_one_le_finrank_engel x

theorem finrank_sub_one_le_rank [Infinite K] :
    finrank K V - 1 ≤ LieAlgebra.rank K (slEnd K V) := by
  obtain ⟨x, hx⟩ := LieAlgebra.exists_isRegular K (slEnd K V)
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hx]
  exact finrank_sub_one_le_finrank_engel x

/-! ## Upper bound: a regular endomorphism, diagonal in a basis -/

section Basis

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)

/-- The endomorphism with eigenvector `b i` of eigenvalue `d i`. -/
noncomputable def diagEnd (d : ι → K) : Module.End K V :=
  ∑ i, d i • (b.coord i).smulRight (b i)

omit [FiniteDimensional K V] [DecidableEq ι] in
theorem diagEnd_apply (d : ι → K) (v : V) :
    diagEnd b d v = ∑ i, (d i * b.coord i v) • b i := by
  simp [diagEnd, mul_smul, smul_comm (d _)]

omit [FiniteDimensional K V] in
theorem coord_diagEnd (d : ι → K) (i : ι) (v : V) :
    b.coord i (diagEnd b d v) = d i * b.coord i v := by
  rw [diagEnd_apply, map_sum]
  simp [Basis.coord_apply, Finsupp.single_apply]

omit [FiniteDimensional K V] in
theorem diagEnd_basis (d : ι → K) (j : ι) : diagEnd b d (b j) = d j • b j := by
  rw [diagEnd_apply]
  simp [Basis.coord_apply, Finsupp.single_apply]

omit [DecidableEq ι] in
theorem trace_diagEnd (d : ι → K) : LinearMap.trace K V (diagEnd b d) = ∑ i, d i := by
  simp [diagEnd, LinearMap.trace_smulRight]

omit [FiniteDimensional K V] in
/-- Powers of `ad (diagEnd b d)` scale the `(i, j)` coordinate by `(dᵢ − dⱼ)^k`. -/
theorem ad_pow_diagEnd (h y : slEnd K V) (d : ι → K)
    (hd : (h : Module.End K V) = diagEnd b d) (k : ℕ) (i j : ι) :
    b.coord i ((((ad K (slEnd K V) h) ^ k) y : Module.End K V) (b j)) =
      (d i - d j) ^ k * b.coord i ((y : Module.End K V) (b j)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply, ad_apply, LieSubalgebra.coe_bracket,
      LieRing.of_associative_ring_bracket, LinearMap.sub_apply, Module.End.mul_apply,
      Module.End.mul_apply, hd, diagEnd_basis, map_smul, map_sub, coord_diagEnd, map_smul, ih,
      smul_eq_mul]
    ring

/-- The sum of coordinates. -/
def sumMap (ι : Type*) (K : Type u) [Fintype ι] [Field K] : (ι → K) →ₗ[K] K where
  toFun a := ∑ i, a i
  map_add' a c := by simp [Finset.sum_add_distrib]
  map_smul' c a := by simp [Finset.mul_sum]

theorem finrank_ker_sumMap [Nonempty ι] :
    finrank K (LinearMap.ker (sumMap ι K)) = Fintype.card ι - 1 := by
  have hs : Function.Surjective (sumMap ι K) := by
    intro c
    obtain ⟨i₀⟩ := ‹Nonempty ι›
    refine ⟨Pi.single i₀ c, ?_⟩
    simp [sumMap]
  have h := LinearMap.finrank_range_add_finrank_ker (sumMap ι K)
  rw [LinearMap.range_eq_top.mpr hs, finrank_top, Module.finrank_self,
    Module.finrank_fintype_fun_eq_card] at h
  omega

/-- If the eigenvalues `d` are distinct, the Engel subalgebra of `diagEnd b d` has dimension at
most `dim V − 1`: its elements are diagonal in `b` with trace zero. -/
theorem finrank_engel_diagEnd_le [Nonempty ι] (h : slEnd K V) (d : ι → K)
    (hd : (h : Module.End K V) = diagEnd b d) (hinj : Function.Injective d) :
    finrank K (engel K h) ≤ Fintype.card ι - 1 := by
  have hdiag : ∀ y : engel K h, ∀ i j, i ≠ j →
      b.coord i (((y : slEnd K V) : Module.End K V) (b j)) = 0 := by
    intro y i j hij
    obtain ⟨k, hk⟩ := (mem_engel_iff K h (y : slEnd K V)).mp y.2
    have := congrArg (fun z : slEnd K V => b.coord i ((z : Module.End K V) (b j))) hk
    simp only [ad_pow_diagEnd b h _ d hd] at this
    have hne : (d i - d j) ^ k ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr (hinj.ne hij))
    simpa [hne] using this
  have heq : ∀ y : engel K h, ((y : slEnd K V) : Module.End K V) =
      diagEnd b (fun i => b.coord i (((y : slEnd K V) : Module.End K V) (b i))) := by
    intro y
    refine b.ext fun j => b.ext_elem fun i => ?_
    rw [← Basis.coord_apply, ← Basis.coord_apply, coord_diagEnd]
    by_cases hij : i = j
    · subst hij; simp
    · rw [hdiag y i j hij]
      simp [Basis.coord_apply, Ne.symm hij]
  let φ : engel K h →ₗ[K] LinearMap.ker (sumMap ι K) :=
    { toFun := fun y => ⟨fun i => b.coord i (((y : slEnd K V) : Module.End K V) (b i)), by
        rw [LinearMap.mem_ker]
        have h0 := mem_slEnd.mp (y : slEnd K V).2
        rw [heq y, trace_diagEnd] at h0
        exact h0⟩
      map_add' := by intro a c; apply Subtype.ext; funext i; simp
      map_smul' := by intro c a; apply Subtype.ext; funext i; simp }
  rw [← finrank_ker_sumMap (K := K) (ι := ι)]
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun y y' hyy => by
    have := congrArg (fun z : LinearMap.ker (sumMap ι K) => (z : ι → K)) hyy
    apply Subtype.ext; apply Subtype.ext
    rw [heq y, heq y']
    exact congrArg (diagEnd b) this)

/-- A regular element of `𝔰𝔩(V)`: `diagEnd b d` with distinct trace-zero eigenvalues, over an
infinite field with `2 ≠ 0` (`GenericDiagonal.exists_injective_sum_zero`). -/
theorem exists_regular_diagEnd [Infinite K] (h2 : (2 : K) ≠ 0) :
    ∃ (h : slEnd K V) (d : ι → K), (h : Module.End K V) = diagEnd b d ∧
      Function.Injective d := by
  obtain ⟨d, hinj, htr⟩ := GenericDiagonal.exists_injective_sum_zero (ι := ι) h2
  exact ⟨⟨diagEnd b d, mem_slEnd.mpr (by rw [trace_diagEnd, htr])⟩, d, rfl, hinj⟩

open Cardinal in
/-- The same regular element over a domain with at least `(#ι)²` elements. -/
theorem exists_regular_diagEnd_of_card (h2 : (2 : K) ≠ 0)
    (hK : ((Fintype.card ι ^ 2 : ℕ) : Cardinal) ≤ #K) :
    ∃ (h : slEnd K V) (d : ι → K), (h : Module.End K V) = diagEnd b d ∧
      Function.Injective d := by
  obtain ⟨d, hinj, htr⟩ := GenericDiagonal.exists_injective_sum_zero_of_card (ι := ι) h2 hK
  exact ⟨⟨diagEnd b d, mem_slEnd.mpr (by rw [trace_diagEnd, htr])⟩, d, rfl, hinj⟩

end Basis

open Cardinal in
theorem rank_le_finrank_sub_one_of_card (h2 : (2 : K) ≠ 0) [Nontrivial V]
    (hK : ((finrank K V ^ 2 : ℕ) : Cardinal) ≤ #K) :
    LieAlgebra.rank K (slEnd K V) ≤ finrank K V - 1 := by
  let b := Module.finBasis K V
  haveI : Nonempty (Fin (finrank K V)) := Fin.pos_iff_nonempty.mp Module.finrank_pos
  obtain ⟨h, d, hd, hinj⟩ := exists_regular_diagEnd_of_card b h2 (by rwa [Fintype.card_fin])
  have := finrank_engel_diagEnd_le b h d hd hinj
  rw [Fintype.card_fin] at this
  exact (LieAlgebra.rank_le_finrank_engel K h).trans this

open Cardinal in
/-- **`rank 𝔰𝔩(V) = dim V − 1`** over any field with `2 ≠ 0` and at least `(dim V)² + dim V`
elements (all finite fields `𝔽_q`, `q` odd, `q ≥ n² + n`), basis-free. -/
theorem rank_slEnd_of_card (h2 : (2 : K) ≠ 0) [Nontrivial V]
    (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K) :
    LieAlgebra.rank K (slEnd K V) = finrank K V - 1 := by
  have hsl : finrank K (slEnd K V) ≤ finrank K V ^ 2 := by
    have := Submodule.finrank_le (slEnd K V).toSubmodule
    rw [Module.finrank_linearMap, ← sq] at this
    exact this
  refine le_antisymm (rank_le_finrank_sub_one_of_card h2
    ((Nat.cast_le.mpr (by omega)).trans hK)) (finrank_sub_one_le_rank_of_card ?_)
  exact (Nat.cast_le.mpr (by omega)).trans hK

theorem rank_le_finrank_sub_one [Infinite K] (h2 : (2 : K) ≠ 0) [Nontrivial V] :
    LieAlgebra.rank K (slEnd K V) ≤ finrank K V - 1 := by
  let b := Module.finBasis K V
  haveI : Nonempty (Fin (finrank K V)) := Fin.pos_iff_nonempty.mp Module.finrank_pos
  obtain ⟨h, d, hd, hinj⟩ := exists_regular_diagEnd b h2
  have := finrank_engel_diagEnd_le b h d hd hinj
  rw [Fintype.card_fin] at this
  exact (LieAlgebra.rank_le_finrank_engel K h).trans this

/-- **`rank 𝔰𝔩(V) = dim V − 1`** over any infinite field with `2 ≠ 0`, basis-free. -/
theorem rank_slEnd_of_infinite [Infinite K] (h2 : (2 : K) ≠ 0) [Nontrivial V] :
    LieAlgebra.rank K (slEnd K V) = finrank K V - 1 :=
  le_antisymm (rank_le_finrank_sub_one h2) finrank_sub_one_le_rank

/-- **`rank 𝔰𝔩(V) = dim V − 1`** over any field of characteristic zero, basis-free. -/
theorem rank_slEnd [CharZero K] [Nontrivial V] :
    LieAlgebra.rank K (slEnd K V) = finrank K V - 1 :=
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  rank_slEnd_of_infinite two_ne_zero

end QOU.Atomicity.LieRankSlEnd
