import Mathlib.Algebra.Lie.Classical
import Mathlib.Algebra.Lie.Rank
import QOU.Confinement.CommutantDimension

/-!
# `rank 𝔰𝔩ₙ = n − 1`

* `card_sub_one_le_rank` (any infinite field, any characteristic): every Engel subalgebra
  `engel x ⊇ ker (ad x)` and the trace-zero part of the commutant of `x` has dimension
  `≥ n − 1` (`CommutantDimension`); a regular element realises `rank = finrank (engel x)`.
* `rank_le_card_sub_one` (characteristic zero): the trace-zero diagonal element with distinct
  entries `σ(i) − c` has Engel subalgebra inside the trace-zero diagonals (`toral n K`),
  because `(ad h)^k` scales the `(i, j)` entry by `(dᵢ − dⱼ)^k`.
* `rank_sl` : `LieAlgebra.rank K (sl n K) = card n − 1`.
* `finrank_toral` : the trace-zero diagonals (the Lie algebra of the diagonal torus of `SLₙ`)
  have dimension `card n − 1`.

Field-bound: `LieAlgebra.rank` is characterised through regular elements and Engel
subalgebras, which Mathlib provides over a field.

-- Ref: [leitner2026] T4 (rank G = rank Lie G); Humphreys, *Introduction to Lie Algebras and
--      Representation Theory*, §15 (Cartan subalgebras, regular elements).
Tier: proved.
-/

set_option synthInstance.maxHeartbeats 400000

namespace QOU.Atomicity.LieRankSl

open Matrix Module LieAlgebra LieSubalgebra LieAlgebra.SpecialLinear

universe u

variable {n K : Type u} [Fintype n] [DecidableEq n] [Field K]

/-- Diagonal trace-zero matrices: the Lie algebra of the diagonal torus of `SLₙ`. -/
def toral (n K : Type u) [Fintype n] [DecidableEq n] [Field K] : Submodule K (Matrix n n K) where
  carrier := {A | (∀ i j, i ≠ j → A i j = 0) ∧ A.trace = 0}
  add_mem' := by
    rintro A B ⟨hA, tA⟩ ⟨hB, tB⟩
    exact ⟨fun i j h => by simp [hA i j h, hB i j h], by simp [tA, tB]⟩
  zero_mem' := ⟨fun _ _ _ => rfl, by simp⟩
  smul_mem' := by
    rintro c A ⟨hA, tA⟩
    exact ⟨fun i j h => by simp [hA i j h], by simp [tA]⟩

/-- The sum map on `n → K`. -/
def sumMap (n K : Type u) [Fintype n] [Field K] : (n → K) →ₗ[K] K where
  toFun d := ∑ i, d i
  map_add' := by intro a b; simp [Finset.sum_add_distrib]
  map_smul' := by intro c a; simp [Finset.mul_sum]

theorem finrank_ker_sumMap [Nonempty n] :
    finrank K (LinearMap.ker (sumMap n K)) = Fintype.card n - 1 := by
  obtain ⟨i0⟩ := ‹Nonempty n›
  have hsurj : LinearMap.range (sumMap n K) = ⊤ := by
    rw [LinearMap.range_eq_top]
    intro c; exact ⟨Pi.single i0 c, by simp [sumMap]⟩
  have h := LinearMap.finrank_range_add_finrank_ker (sumMap n K)
  rw [hsurj, finrank_top, Module.finrank_self, Module.finrank_fintype_fun_eq_card] at h
  omega

/-- `toral n K ≃ ker (Σ)` via the diagonal. -/
def toralEquiv : toral n K ≃ₗ[K] LinearMap.ker (sumMap n K) where
  toFun A := ⟨fun i => (A : Matrix n n K) i i, by
    simpa [sumMap, Matrix.trace] using A.2.2⟩
  invFun d := ⟨Matrix.diagonal d, fun i j h => by simp [h], by
    rw [Matrix.trace_diagonal]; exact LinearMap.mem_ker.mp d.2⟩
  map_add' := by intro a b; ext; simp
  map_smul' := by intro c a; ext; simp
  left_inv := by
    rintro ⟨A, hA, _⟩
    ext i j
    by_cases h : i = j
    · subst h; simp
    · simp [h, hA i j h]
  right_inv := by intro d; ext; simp

theorem finrank_toral [Nonempty n] : finrank K (toral n K) = Fintype.card n - 1 := by
  rw [toralEquiv.finrank_eq, finrank_ker_sumMap]


/-! ## Lower bound: every element of `𝔰𝔩ₙ` has a centralizer of dimension `≥ n - 1` -/

/-- The commutant of a matrix. -/
def matCommutant (x : Matrix n n K) : Submodule K (Matrix n n K) where
  carrier := {y | x * y = y * x}
  add_mem' := by
    intro a b (ha : x * a = a * x) (hb : x * b = b * x)
    show x * (a + b) = (a + b) * x
    rw [mul_add, add_mul, ha, hb]
  zero_mem' := by show x * 0 = 0 * x; simp
  smul_mem' := by
    intro c a (ha : x * a = a * x)
    show x * (c • a) = (c • a) * x
    rw [Matrix.mul_smul, Matrix.smul_mul, ha]

theorem card_le_finrank_matCommutant (x : Matrix n n K) :
    Fintype.card n ≤ finrank K (matCommutant x) := by
  have h := QOU.Atomicity.Commutant.finrank_le_finrank_commutant (Matrix.toLin' x)
  rw [Module.finrank_fintype_fun_eq_card] at h
  refine h.trans (le_of_eq ?_)
  let e : Module.End K (n → K) ≃ₗ[K] Matrix n n K := LinearMap.toMatrix'
  have hmap : (QOU.Atomicity.Commutant.commutant (Matrix.toLin' x)).map e.toLinearMap =
      matCommutant x := by
    ext y
    simp only [Submodule.mem_map, QOU.Atomicity.Commutant.mem_commutant]
    constructor
    · rintro ⟨g, hg, rfl⟩
      show x * LinearMap.toMatrix' g = LinearMap.toMatrix' g * x
      have := congrArg LinearMap.toMatrix' hg
      simpa [LinearMap.toMatrix'_mul] using this
    · intro (hy : x * y = y * x)
      refine ⟨Matrix.toLin' y, ?_, by simp [e]⟩
      rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, ← Matrix.toLin'_mul, ← Matrix.toLin'_mul, hy]
  rw [← hmap]
  exact (Submodule.equivMapOfInjective e.toLinearMap e.injective _).finrank_eq

/-- Trace-zero part of the commutant. -/
def slCommutant (x : Matrix n n K) : Submodule K (Matrix n n K) :=
  LinearMap.ker ((Matrix.traceLinearMap n K K).comp (matCommutant x).subtype) |>.map
    (matCommutant x).subtype

theorem card_sub_one_le_finrank_slCommutant (x : Matrix n n K) :
    Fintype.card n - 1 ≤ finrank K (slCommutant x) := by
  have h1 := card_le_finrank_matCommutant x
  have h2 := LinearMap.finrank_range_add_finrank_ker
    ((Matrix.traceLinearMap n K K).comp (matCommutant x).subtype)
  have h3 : finrank K (LinearMap.range
      ((Matrix.traceLinearMap n K K).comp (matCommutant x).subtype)) ≤ 1 := by
    simpa using Submodule.finrank_le (LinearMap.range
      ((Matrix.traceLinearMap n K K).comp (matCommutant x).subtype))
  have h4 : finrank K (slCommutant x) = finrank K (LinearMap.ker
      ((Matrix.traceLinearMap n K K).comp (matCommutant x).subtype)) :=
    (Submodule.equivMapOfInjective _ (Submodule.injective_subtype _) _).finrank_eq.symm
  omega

instance : Module.Finite K (sl n K) :=
  Module.Finite.of_injective (sl n K).toSubmodule.subtype Subtype.val_injective

/-- **Lower bound `rank 𝔰𝔩ₙ ≥ n - 1`** (any field with enough elements, any characteristic):
every Engel subalgebra contains the centralizer, of dimension `≥ n - 1`. -/
theorem card_sub_one_le_finrank_engel (x : sl n K) :
    Fintype.card n - 1 ≤ finrank K (engel K x) := by
  refine (card_sub_one_le_finrank_slCommutant (x : Matrix n n K)).trans ?_
  have hmem : ∀ y ∈ slCommutant (x : Matrix n n K), y ∈ sl n K := by
    intro y hy
    obtain ⟨⟨y', hy'⟩, hk, rfl⟩ := hy
    simp only [LinearMap.mem_ker, LinearMap.comp_apply, Submodule.subtype_apply,
      Matrix.traceLinearMap_apply] at hk
    simpa [sl, LinearMap.mem_ker] using hk
  let φ : slCommutant (x : Matrix n n K) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨⟨y, hmem y y.2⟩, by
        rw [mem_engel_iff]
        refine ⟨1, ?_⟩
        obtain ⟨⟨y', hy'⟩, hk, hyy⟩ := y.2
        apply Subtype.ext
        have hc : (x : Matrix n n K) * y = y * x := by rw [← hyy]; exact hy'
        simp [LieRing.of_associative_ring_bracket, hc]⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b h => by
    have := congrArg (fun z : engel K x => ((z : sl n K) : Matrix n n K)) h
    exact Subtype.ext this)

theorem card_sub_one_le_rank [Infinite K] :
    Fintype.card n - 1 ≤ LieAlgebra.rank K (sl n K) := by
  obtain ⟨x, hx⟩ := LieAlgebra.exists_isRegular K (sl n K)
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hx]
  exact card_sub_one_le_finrank_engel x


/-! ## Upper bound: a regular diagonal element -/

/-- Powers of `ad (diagonal d)` act on matrix entries by `(dᵢ - dⱼ)^k`. -/
theorem ad_pow_diagonal_apply (h y : sl n K) (d : n → K)
    (hd : (h : Matrix n n K) = Matrix.diagonal d) (k : ℕ) (i j : n) :
    (((LieAlgebra.ad K (sl n K) h) ^ k) y : Matrix n n K) i j = (d i - d j) ^ k * (y : Matrix n n K) i j := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply, LieAlgebra.ad_apply, LieSubalgebra.coe_bracket,
      LieRing.of_associative_ring_bracket, Matrix.sub_apply, hd, Matrix.diagonal_mul,
      Matrix.mul_diagonal, ih]
    ring

/-- If `d` is injective and `diagonal d ∈ 𝔰𝔩ₙ`, its Engel subalgebra is at most `n - 1`
dimensional (it consists of trace-zero diagonal matrices). -/
theorem finrank_engel_diagonal_le [Nonempty n] (h : sl n K) (d : n → K)
    (hd : (h : Matrix n n K) = Matrix.diagonal d) (hinj : Function.Injective d) :
    finrank K (engel K h) ≤ Fintype.card n - 1 := by
  have hT : ∀ y : engel K h, ((y : sl n K) : Matrix n n K) ∈ toral n K := by
    intro y
    obtain ⟨k, hk⟩ := (mem_engel_iff K h (y : sl n K)).mp y.2
    refine ⟨fun i j hij => ?_, ?_⟩
    · have := congrArg (fun z : sl n K => (z : Matrix n n K) i j) hk
      simp only [ad_pow_diagonal_apply h _ d hd] at this
      have hne : (d i - d j) ^ k ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr (hinj.ne hij))
      simpa [hne] using this
    · exact (y : sl n K).2
  let φ : engel K h →ₗ[K] toral n K :=
    { toFun := fun y => ⟨((y : sl n K) : Matrix n n K), hT y⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  rw [← finrank_toral (K := K) (n := n)]
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b hab => by
    have := congrArg (fun z : toral n K => (z : Matrix n n K)) hab
    exact Subtype.ext (Subtype.ext this))

/-- A regular diagonal element of `𝔰𝔩ₙ` in characteristic zero. -/
theorem exists_regular_diagonal [CharZero K] [Nonempty n] :
    ∃ (h : sl n K) (d : n → K), (h : Matrix n n K) = Matrix.diagonal d ∧ Function.Injective d := by
  let σ := Fintype.equivFin n
  let c : K := (∑ i, ((σ i : ℕ) : K)) / Fintype.card n
  let d : n → K := fun i => ((σ i : ℕ) : K) - c
  have hN : (Fintype.card n : K) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have htr : (Matrix.diagonal d).trace = 0 := by
    rw [Matrix.trace_diagonal]
    simp only [d, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, c]
    field_simp
    ring
  refine ⟨⟨Matrix.diagonal d, by simpa [sl, LinearMap.mem_ker] using htr⟩, d, rfl, ?_⟩
  intro i j hij
  have : ((σ i : ℕ) : K) = ((σ j : ℕ) : K) := by simpa [d] using hij
  exact σ.injective (Fin.ext (by exact_mod_cast this))

theorem rank_le_card_sub_one [CharZero K] [Nonempty n] :
    LieAlgebra.rank K (sl n K) ≤ Fintype.card n - 1 := by
  obtain ⟨h, d, hd, hinj⟩ := exists_regular_diagonal (n := n) (K := K)
  exact (LieAlgebra.rank_le_finrank_engel K h).trans (finrank_engel_diagonal_le h d hd hinj)

/-- **`rank 𝔰𝔩ₙ = n - 1`** over any field of characteristic zero. -/
theorem rank_sl [CharZero K] [Nonempty n] :
    LieAlgebra.rank K (sl n K) = Fintype.card n - 1 := by
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  exact le_antisymm rank_le_card_sub_one card_sub_one_le_rank

end QOU.Atomicity.LieRankSl
