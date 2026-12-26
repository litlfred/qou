import QOU.BraidsAndKnots.RationalAssociator.ExpHalfTrunc
import QOU.BraidsAndKnots.RationalAssociator.NilAssociator
import QOU.BraidsAndKnots.RationalAssociator.PentagonObstruction
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.TensorProduct.Finite
import Mathlib.Tactic.LinearCombination

/-!
# The KZ fallback for a rational associator: what the descent actually needs

The descent `rational_associator_of_tower` (`RationalAssociator/AssociatorChain.lean`) turns a
`GroupLikeKAssociatorTower K E` into rational associators modulo every `N`. Since 2026-11-28
(owner ruling, audit §17p) the tower takes a **per-level** exponential `E : ℕ → F2` with
`ExpFamily E`. This file records why the previous fixed-`E` form could not be met for the
exponential, and states the KZ hypothesis in the per-level form.

1. **A fixed polynomial `E` gives no tower at `μ ≠ 0`.**
   `hexagon_sq_eq`: if `Φ` is an associator in `U4 N` for `E`, then in every commutative
   `ℚ`-algebra, for every `y` with `y ^ N = 0`, `(E(2y))² = (E(y))⁴`, where `E(x) = eval x 0 E`.
   (Send every generator `tᵢⱼ` to `y`: the hexagon becomes `E(2y) = F·E(y)·F·E(y)·F` with
   `F = Φ(y, y)`, and inversion gives `F² = 1`.) For `expHalfPoly = 1 + X/2 + X²/8` this fails
   at `y = 8z`, `z⁴ = 0`, `z³ ≠ 0`, so `not_assocU4_expHalfPoly`: there is **no** associator for
   `expHalfPoly` in `U4 N`, `N ≥ 4`, and `not_groupLikeKAssociatorTower_expHalfPoly`: the
   constant tower `fun _ => expHalfPoly` is false over every nontrivial commutative `ℚ`-algebra `K`.
   `tower_forces_square_law`: for any compatible family, `E_M(2y)² = E_M(y)⁴` whenever
   `y ^ N = 0`, `N ≤ M`. For a constant family this forces the square law at every nilpotency
   order (informally: `E = 1`); for `expHalfTrunc` it is consistent, since `expHalfTrunc M` is the
   exponential modulo degree `M`.
2. **The per-level target.** `expHalfTrunc N = Σ_{k<N} X^k / (2^k k!)`
   (`RationalAssociator/ExpHalfTrunc.lean`). `KZAssociatorExists K` asks, for every `N ≥ 2`, for
   a group-like `K`-associator for `expHalfTrunc N` modulo `N`; `kzAssociatorExists_iff_tower`:
   this is exactly `GroupLikeKAssociatorTower K expHalfTrunc`. It is what Drinfeld's KZ associator
   provides over `ℂ` (after rescaling by `2πi`). It is not proved in this file; the instance
   for `ℂ` is in `QOU/Transcendental/BraidsAndKnots/NilAssociatorKZ.lean`.
3. **Low levels, unconditionally** (in `ExpHalfTrunc.lean`). `assocU4_three`, `GL_three`,
   `kzLevel_three`: `1 + [X, Y]/24` at level `3`.
4. **The descent, conditional.** `rational_associator_of_kz`: under `[KZAssociatorExists K]`,
   for every `N ≥ 2` there is a rational `Φ`, an associator for `expHalfTrunc N` modulo `N`,
   group-like modulo `FF2 N`, obtained from `rational_associator_of_tower expFamily_expHalfTrunc`.
   Conditional on the class. The class holds over every commutative `ℚ`-algebra
   (`kzAssociatorExists_of_algebra`, `AllLevelsTower.lean`), from the `ℂ` instance and descent.
5. **From a natural associator.** `NilAssociator.exists_assoc`: a natural associator on the nilpotent
   elements of a class of `K`-algebras that contains the finite ones, evaluated at the generators of
   the free algebra modulo words of length `N` and lifted to `K⟨X, Y⟩`, is a group-like `K`-associator
   modulo `N`.

Nothing in this file is analytic: no limit, integral, `exp`, `π` or `ζ`. It used to sit behind
the transcendental boundary as the interface to the analytic KZ construction
(`AssociatorKZ.lean`, `DrinfeldAssociator.lean`). Under the per-theorem strangler (owner
2026-12-04, bean `qou-tnz5`) it moved out: the statement is algebraic over any commutative
`ℚ`-algebra `K`, and
the only archimedean step, an instance `KZAssociatorExists ℂ` from KZ holonomy (T2), stays in
`QOU/Transcendental/`. Audit:
`docs/audits/2026-11-27-grt-action-pentagon-derivation.md` §17o, §17p.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget

open QOU.BraidsAndKnots.RationalAssociator TensorProduct Friedrichs Polynomial

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-! ### 1. The hexagon on a single nilpotent element -/

/-- Sending all six generators of `U4 N` to one element `y` with `y ^ N = 0` of a commutative
`ℚ`-algebra. -/
noncomputable def diagMap {C : Type*} [CommRing C] [Algebra ℚ C] (N : ℕ) (y : C)
    (hy : y ^ N = 0) : U4 N →ₐ[ℚ] C :=
  lift N (fun _ => y)
    ⟨Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _,
      Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _,
      Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _⟩
    (fun w hw => by rw [List.map_const', List.prod_replicate, hw, hy])

/-- **The hexagon forces `E(2y)² = E(y)⁴`.** If `Φ` is an associator in `U4 N` for `E`, then
for every `y` with `y ^ N = 0` in a commutative `ℚ`-algebra, `(eval (y + y) 0 E)² =
(eval y 0 E)⁴`. -/
theorem hexagon_sq_eq {C : Type*} [CommRing C] [Algebra ℚ C] {N : ℕ} {E Φ : F2}
    (h : AssocU4 N E Φ) (y : C) (hy : y ^ N = 0) :
    (eval (y + y) 0 E) ^ 2 = (eval y 0 E) ^ 4 := by
  set f := diagMap N y hy
  have ht : ∀ i, f (t N i) = y := fun i => lift_t _ _ _ _ i
  have hx := congrArg f h.hex
  simp only [map_mul, QOU.BraidsAndKnots.RationalAssociator.map_eval, map_add, map_zero,
    ht] at hx
  have hi := congrArg f (h.inv (t N 0) (t N 0) (t_mem_Fil_one 0) (t_mem_Fil_one 0))
  simp only [map_mul, QOU.BraidsAndKnots.RationalAssociator.map_eval, map_one, ht] at hi
  set F := eval y y Φ
  set e := eval y 0 E
  linear_combination (eval (y + y) 0 E + F * e * F * e * F) * hx + (e ^ 4 * (F ^ 4 + F ^ 2 + 1)) * hi

/-- `expHalfPoly` has constant term `1`. -/
theorem algebraMapInv_expHalfPoly : FreeAlgebra.algebraMapInv expHalfPoly = 1 := by
  simp [expHalfPoly, FreeAlgebra.algebraMapInv]

/-- The test algebra `ℚ[X]/(X⁴)` and its element `z = X`. -/
private abbrev Tst := Polynomial ℚ ⧸ Ideal.span {(X : ℚ[X]) ^ 4}

private theorem z_pow_four : (Ideal.Quotient.mk _ X : Tst) ^ 4 = 0 := by
  rw [← map_pow, Ideal.Quotient.eq_zero_iff_mem]
  exact Ideal.mem_span_singleton_self _

private theorem z_pow_three_ne : (Ideal.Quotient.mk _ X : Tst) ^ 3 ≠ 0 := by
  rw [← map_pow, Ne, Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]
  intro hd
  have := Polynomial.natDegree_le_of_dvd hd (pow_ne_zero 3 X_ne_zero)
  simp at this

private theorem expHalf_eight_mul {C : Type*} [CommRing C] [Algebra ℚ C] (z : C) :
    expHalf ((8 : C) * z) = 1 + 4 * z + 8 * (z * z) := by
  unfold expHalf
  rw [Algebra.smul_def, Algebra.smul_def]
  have h1 : algebraMap ℚ C (1 / 2) * (8 * z) = 4 * z := by
    rw [← mul_assoc, ← map_ofNat (algebraMap ℚ C) 8, ← map_mul]; norm_num
    exact congrArg (· * z) (map_ofNat (algebraMap ℚ C) 4)
  have h2 : algebraMap ℚ C (1 / 8) * (8 * z * (8 * z)) = 8 * (z * z) := by
    rw [show (8 : C) * z * (8 * z) = 64 * (z * z) by ring, ← mul_assoc,
      ← map_ofNat (algebraMap ℚ C) 64, ← map_mul]; norm_num
    exact congrArg (· * (z * z)) (map_ofNat (algebraMap ℚ C) 8)
  rw [h1, h2]

/-- **No associator for `expHalfPoly` modulo `N ≥ 4`.** The hexagon with the degree-2
polynomial `1 + X/2 + X²/8` in place of `exp(X/2)` has no solution in `U4 N` once words of
length `3` survive. -/
theorem not_assocU4_expHalfPoly {N : ℕ} (hN : 4 ≤ N) (Φ : F2) :
    ¬ AssocU4 N expHalfPoly Φ := by
  intro h
  set z : Tst := Ideal.Quotient.mk _ X
  have hz4 : z ^ 4 = 0 := z_pow_four
  have hy : ((8 : Tst) * z) ^ N = 0 := by
    obtain ⟨k, rfl⟩ : ∃ k, N = 4 + k := ⟨N - 4, by omega⟩
    rw [mul_pow, pow_add z, hz4]; simp
  have key := hexagon_sq_eq h _ hy
  rw [eval_expHalfPoly, eval_expHalfPoly,
    show (8 : Tst) * z + 8 * z = 8 * (2 * z) by ring, expHalf_eight_mul,
    expHalf_eight_mul] at key
  have h128 : (128 : Tst) * z ^ 3 = 0 := by
    linear_combination (-1 : Tst) * key -
      (1152 + 5120 * z + 8192 * z ^ 2 + 8192 * z ^ 3 + 4096 * z ^ 4) * hz4
  have hinv : algebraMap ℚ Tst (1 / 128) * 128 = 1 := by
    rw [← map_ofNat (algebraMap ℚ Tst) 128, ← map_mul]; norm_num
  have h3 : z ^ 3 = 0 := by
    linear_combination algebraMap ℚ Tst (1 / 128) * h128 - z ^ 3 * hinv
  exact z_pow_three_ne h3

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- **The fixed-`E` tower is false for `expHalfPoly`, over every nontrivial
commutative `ℚ`-algebra `K`.** By the descent, a tower would give a rational associator for
`expHalfPoly` modulo `4`, which `not_assocU4_expHalfPoly` excludes. -/
theorem not_groupLikeKAssociatorTower_expHalfPoly [Nontrivial K] :
    ¬ GroupLikeKAssociatorTower K (fun _ => expHalfPoly) := by
  intro hT
  obtain ⟨Φ, hA, -⟩ := rational_associator_of_tower (expFamily_const algebraMapInv_expHalfPoly) hT
    (by norm_num : 2 ≤ 4)
  exact not_assocU4_expHalfPoly le_rfl Φ hA

/-- **The single-level form at level `4`, over every nontrivial commutative `ℚ`-algebra `K`**:
no group-like `K`-associator for `expHalfPoly` modulo `4`. -/
theorem not_exists_assocK_expHalfPoly_four [Nontrivial K] :
    ¬ ∃ Ψ : K ⊗[ℚ] F2, AssocK K 4 expHalfPoly Ψ ∧ GLK K 4 Ψ := by
  rintro ⟨Ψ, hK, hG⟩
  obtain ⟨Φ, hA, -⟩ := rational_associator_of_groupLikeK (by norm_num : 2 ≤ 4)
    algebraMapInv_expHalfPoly hK hG
  exact not_assocU4_expHalfPoly le_rfl Φ hA

/-- **What any tower forces on its exponentials.** If a tower exists over some nontrivial
commutative `ℚ`-algebra `K` for a compatible family `E`, then at every level `M ≥ 2` and for every `y` with `y ^ N = 0`, `N ≤ M`,
in every commutative `ℚ`-algebra, `E_M(2y)² = E_M(y)⁴`. For a constant family `E` this is the
square law on `E` for nilpotents of every order. -/
theorem tower_forces_square_law [Nontrivial K] {E : ℕ → F2} (hE : ExpFamily E)
    (hT : GroupLikeKAssociatorTower K E) {C : Type*} [CommRing C] [Algebra ℚ C] (y : C)
    {N M : ℕ} (hy : y ^ N = 0) (hNM : N ≤ M) (hM : 2 ≤ M) :
    (eval (y + y) 0 (E M)) ^ 2 = (eval y 0 (E M)) ^ 4 := by
  have hy' : y ^ M = 0 := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hNM
    rw [pow_add, hy, zero_mul]
  obtain ⟨Φ, hA, -⟩ := rational_associator_of_tower hE hT hM
  exact hexagon_sq_eq hA y hy'

/-! ### 2. The KZ hypothesis, per level

The per-level exponential `expHalfTrunc`, its compatibility `expFamily_expHalfTrunc` and the
unconditional level-`3` results now live in `RationalAssociator/ExpHalfTrunc.lean`. -/

variable (K) in
/-- **The KZ hypothesis, per level.** For every `N ≥ 2` there is a `K`-associator modulo `N`
for the exponential `expHalfTrunc N`, group-like modulo `FF2K N`. For `K = ℂ` this is the
content of Drinfeld's theorem that `Φ_KZ(t/(2πi))` satisfies inversion, the pentagon and the
hexagon with `e^{t/2}` and is group-like; the instance for `ℂ` is
proved in `QOU/Transcendental/BraidsAndKnots/NilAssociatorKZ.lean`. -/
class KZAssociatorExists : Prop where
  exists_assoc : ∀ N : ℕ, 2 ≤ N →
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ

/-- **The KZ hypothesis is the per-level tower.** `KZAssociatorExists K` is exactly
`GroupLikeKAssociatorTower K expHalfTrunc`. -/
theorem KZAssociatorExists.tower [KZAssociatorExists K] :
    GroupLikeKAssociatorTower K expHalfTrunc :=
  ⟨KZAssociatorExists.exists_assoc⟩

theorem kzAssociatorExists_iff_tower :
    KZAssociatorExists K ↔ GroupLikeKAssociatorTower K expHalfTrunc :=
  ⟨fun _ => KZAssociatorExists.tower, fun h => ⟨h.exists_assoc⟩⟩

/-! ### 3. The descent, conditional on the KZ hypothesis -/

/-- **Rational associators modulo every `N ≥ 2`, conditional on `KZAssociatorExists K`.**
For the per-level exponential `expHalfTrunc N` there is a rational associator modulo `N`,
group-like modulo `FF2 N`. The instance for `ℂ` is in
`QOU/Transcendental/BraidsAndKnots/NilAssociatorKZ.lean`. -/
theorem rational_associator_of_kz [Nontrivial K] [KZAssociatorExists K] {N : ℕ} (hN : 2 ≤ N) :
    ∃ Φ : F2, AssocU4 N (expHalfTrunc N) Φ ∧ GL N Φ :=
  rational_associator_of_tower expFamily_expHalfTrunc (KZAssociatorExists.tower (K := K)) hN

end QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget

/-! ### 4. Natural associators on nilpotent elements -/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs KZTowerTarget

local notation "F2" => FreeAlgebra ℚ (Fin 2)

universe u

section Finite

variable (K : Type u) [CommRing K] [Algebra ℚ K]

/-- The free algebra modulo the words of length `N`: the ideal. -/
def wordIdeal (N : ℕ) : Ideal (K ⊗[ℚ] F2) where
  carrier := FFK K N
  zero_mem' := zero_mem _
  add_mem' := add_mem
  smul_mem' a _ hx := FFK_mul_left a hx

instance (N : ℕ) : (wordIdeal K N).IsTwoSided := ⟨fun a hx => FFK_mul_right a hx⟩

/-- `K ⊗ (ℚ⟨X, Y⟩ ⊗ ℚ⟨X, Y⟩)`, as a `K`-algebra. -/
def Square : Type u := K ⊗[ℚ] (F2 ⊗[ℚ] F2)

noncomputable instance : Ring (Square K) := inferInstanceAs (Ring (K ⊗[ℚ] (F2 ⊗[ℚ] F2)))

noncomputable instance : Algebra K (Square K) :=
  inferInstanceAs (Algebra K (K ⊗[ℚ] (F2 ⊗[ℚ] F2)))

/-- The same for the tensor square, with the total length. -/
def wordIdeal₂ (N : ℕ) : Ideal (Square K) where
  carrier := (FF2K K N : Set (K ⊗[ℚ] (F2 ⊗[ℚ] F2)))
  zero_mem' := zero_mem (FF2K K N)
  add_mem' := fun ha hb => add_mem (S := Submodule ℚ (K ⊗[ℚ] (F2 ⊗[ℚ] F2))) ha hb
  smul_mem' a _ hx := FF2K_mul_left a hx

instance (N : ℕ) : (wordIdeal₂ K N).IsTwoSided := ⟨fun a hx => FF2K_mul_right a hx⟩

/-- The words of length less than `N` are finitely many. -/
lemma finite_words {X : Type*} [Finite X] (N : ℕ) : {w : List X | w.length < N}.Finite := by
  refine (Set.finite_iUnion fun i : Fin N =>
    Set.finite_range fun v : Fin i → X => List.ofFn v).subset fun w hw => ?_
  exact Set.mem_iUnion.mpr ⟨⟨w.length, hw⟩, w.get, List.ofFn_get w⟩

/-- A quotient of a `K`-algebra is finite if all but finitely many elements of a spanning family
lie in
the ideal. -/
theorem finite_quotient {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A] (I : Ideal A)
    [I.IsTwoSided] {ι : Type*} (g : ι → A) (hg : ∀ x, x ∈ Submodule.span K (Set.range g))
    {S : Set ι} (hS : S.Finite) (hI : ∀ i, i ∉ S → g i ∈ I) : Module.Finite K (A ⧸ I) := by
  refine ⟨⟨(hS.image fun i => Ideal.Quotient.mk I (g i)).toFinset, ?_⟩⟩
  rw [Set.Finite.coe_toFinset, eq_top_iff]
  rintro x -
  obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective x
  have h := Submodule.mem_map_of_mem (f := (Ideal.Quotient.mkₐ K I).toLinearMap) (hg x)
  rw [Submodule.map_span] at h
  refine Submodule.span_le.mpr ?_ h
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
  by_cases hi : i ∈ S
  · exact Submodule.subset_span ⟨i, hi, rfl⟩
  · change Ideal.Quotient.mk I (g i) ∈ _
    rw [Ideal.Quotient.eq_zero_iff_mem.mpr (hI i hi)]
    exact zero_mem _

lemma span_words (x : K ⊗[ℚ] F2) : x ∈ Submodule.span K (Set.range fun w : List (Fin 2) =>
    (1 : K) ⊗ₜ[ℚ] (w.map (FreeAlgebra.ι ℚ)).prod) := by
  have hk (k : K) (y : F2) : k ⊗ₜ[ℚ] y = k • ((1 : K) ⊗ₜ[ℚ] y) := by
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  induction x using TensorProduct.induction_on with
  | zero => exact zero_mem _
  | add x y hx hy => exact add_mem hx hy
  | tmul k y =>
    rw [hk]
    refine Submodule.smul_mem _ _ ?_
    have hy : y ∈ FF 0 := mem_FF_zero y
    unfold FF at hy
    induction hy using Submodule.span_induction with
    | zero => rw [tmul_zero]; exact zero_mem _
    | add a b _ _ ha hb => rw [tmul_add]; exact add_mem ha hb
    | smul r a _ ha =>
      rw [← smul_tmul, hk]
      exact Submodule.smul_mem _ _ ha
    | mem y hy => obtain ⟨w, -, rfl⟩ := hy; exact Submodule.subset_span ⟨w, rfl⟩

lemma span_words₂ (x : K ⊗[ℚ] (F2 ⊗[ℚ] F2)) :
    x ∈ Submodule.span K (Set.range fun w : List (Fin 2) × List (Fin 2) =>
      (1 : K) ⊗ₜ[ℚ] ((w.1.map (FreeAlgebra.ι ℚ)).prod ⊗ₜ[ℚ] (w.2.map (FreeAlgebra.ι ℚ)).prod)) := by
  have hk (k : K) (y : F2 ⊗[ℚ] F2) : k ⊗ₜ[ℚ] y = k • ((1 : K) ⊗ₜ[ℚ] y) := by
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  have hx := mem_FF2K_zero x
  unfold FF2K at hx
  induction hx using Submodule.span_induction with
  | zero => exact zero_mem _
  | add x y _ _ hx hy => exact add_mem hx hy
  | smul r x _ hx => rw [← algebraMap_smul K r x]; exact Submodule.smul_mem _ _ hx
  | mem x hx =>
    obtain ⟨k, v, w, -, rfl⟩ := hx
    rw [hk]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨(v, w), rfl⟩)

instance finite_word (N : ℕ) : Module.Finite K ((K ⊗[ℚ] F2) ⧸ wordIdeal K N) :=
  finite_quotient _ _ (span_words K) (finite_words N) fun w hw =>
    tmul_mem_FFK 1 (word_mem_FF w (not_lt.mp hw))

/-- The words in two sets of letters, as elements of the tensor square. -/
def word₂ (w : List (Fin 2) × List (Fin 2)) : Square K :=
  (1 : K) ⊗ₜ[ℚ] ((w.1.map (FreeAlgebra.ι ℚ)).prod ⊗ₜ[ℚ] (w.2.map (FreeAlgebra.ι ℚ)).prod)

lemma word₂_mem (N : ℕ) (w : List (Fin 2) × List (Fin 2))
    (hw : w ∉ {w : List (Fin 2) | w.length < N} ×ˢ {w : List (Fin 2) | w.length < N}) :
    word₂ K w ∈ FF2K K N := by
  refine Submodule.subset_span ⟨1, w.1, w.2, ?_, rfl⟩
  by_contra h
  exact hw ⟨show w.1.length < N by omega, show w.2.length < N by omega⟩

instance finite_word₂ (N : ℕ) : Module.Finite K (Square K ⧸ wordIdeal₂ K N) :=
  finite_quotient (wordIdeal₂ K N) (word₂ K) (span_words₂ K) ((finite_words N).prod (finite_words N))
    (word₂_mem K N)

instance finite_U4 (N : ℕ) : Module.Finite ℚ (U4 N) := by
  refine ⟨⟨((finite_words (X := Fin 6) N).image fun w => (w.map (t N)).prod).toFinset, ?_⟩⟩
  rw [Set.Finite.coe_toFinset, eq_top_iff]
  rintro x -
  have hx := mem_Fil_zero x
  unfold Fil at hx
  refine Submodule.span_le.mpr ?_ hx
  rintro _ ⟨w, -, rfl⟩
  by_cases h : w.length < N
  · exact Submodule.subset_span ⟨w, h, rfl⟩
  · have h0 : (w.map (t N)).prod = 0 := eq_zero_of_mem_Fil (word_mem_Fil w (not_lt.mp h))
    rw [h0]; exact zero_mem _

end Finite

namespace NilAssociator

variable {K : Type u} [CommRing K] [Algebra ℚ K]
  {P : ∀ (B : Type u) [Ring B] [Algebra K B], Prop} (Ψ : NilAssociator K P)

lemma eval_expHalf {B : Type*} [Ring B] [Algebra K B] [Algebra ℚ B] [IsScalarTower ℚ K B] (N : ℕ)
    (x : B) : eval x 0 (expHalfTrunc N) = expHalfK K N x := by
  rw [expHalfTrunc, map_sum, expHalfK]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [map_smul, map_pow, eval_X, algebraMap_smul]


section Square

variable (K)

/-- The coproduct, with values in `Square K`. -/
def copS : K ⊗[ℚ] F2 →ₐ[K] Square K := copK K

/-- `p ↦ p ⊗ 1`, with values in `Square K`. -/
def i1S : K ⊗[ℚ] F2 →ₐ[K] Square K := i1K K

/-- `p ↦ 1 ⊗ p`, with values in `Square K`. -/
def i2S : K ⊗[ℚ] F2 →ₐ[K] Square K := i2K K

lemma cop_gen (i : Fin 2) : copS K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) =
    i1S K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) + i2S K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) := by
  have h : copK K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) =
      i1K K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) + i2K K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) := by
    rw [copK_tmul, i1K_tmul, i2K_tmul, ← tmul_add]
    exact congrArg _ (cop_g _)
  exact h

lemma commute_S (a b : K ⊗[ℚ] F2) : Commute (i1S K a) (i2S K b) := i1K_mul_i2K a b

end Square

lemma evK_zero_ι (i : Fin 2) : evK (0 : K) 0 ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) = 0 := by
  rw [evK_one_tmul]; fin_cases i <;> simp [eval]

/-- Words of positive length vanish at `(0, 0)`. -/
lemma evK_zero_of_mem {N : ℕ} (hN : 1 ≤ N) : ∀ {x}, x ∈ wordIdeal K N → evK (0 : K) 0 x = 0 := by
  rintro _ ⟨z, rfl⟩
  induction z using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | tmul k p =>
    rw [LinearMap.lTensor_tmul, evK_tmul]
    obtain ⟨p, hp⟩ := p
    suffices h : eval (0 : K) 0 p = 0 by
      change _ * eval (0 : K) 0 p = 0; rw [h, mul_zero]
    unfold FF at hp
    induction hp using Submodule.span_induction with
    | zero => exact map_zero _
    | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
    | smul r a _ ha => rw [map_smul, ha, smul_zero]
    | mem p hp =>
      obtain ⟨w, hw, rfl⟩ := hp
      obtain ⟨i, w, rfl⟩ := List.exists_cons_of_length_pos (lt_of_lt_of_le hN hw)
      rw [List.map_cons, List.prod_cons, map_mul]
      have : eval (0 : K) 0 (FreeAlgebra.ι ℚ i) = 0 := by fin_cases i <;> simp [eval]
      rw [this, zero_mul]

include Ψ in
/-- **A natural associator gives a group-like associator modulo words of length `N`**, if its class of
algebras contains the finite ones. -/
theorem exists_assoc (hP : ∀ (B : Type u) [Ring B] [Algebra K B] [Module.Finite K B], P B) {N : ℕ}
    (hN : 1 ≤ N) :
    ∃ Z : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Z ∧ GLK K N Z := by
  haveI : Fact (P K) := ⟨hP K⟩
  haveI : Fact (P ((K ⊗[ℚ] F2) ⧸ wordIdeal K N)) := ⟨hP _⟩
  haveI : Fact (P (Square K ⧸ wordIdeal₂ K N)) := ⟨hP _⟩
  have hg (i : Fin 2) : IsNilpotent (Ideal.Quotient.mk (wordIdeal K N)
      ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i)) := by
    refine ⟨N, ?_⟩
    rw [← map_pow, Algebra.TensorProduct.tmul_pow, one_pow]
    refine Ideal.Quotient.eq_zero_iff_mem.mpr (tmul_mem_FFK 1 ?_)
    have := word_mem_FF (List.replicate N i) (List.length_replicate).ge
    rwa [List.map_replicate, List.prod_replicate] at this
  obtain ⟨Z, hZ⟩ := Ideal.Quotient.mk_surjective (Ψ.Φ _ _ (hg 0) (hg 1))
  haveI : Fact (P (K ⊗[ℚ] U4 N)) :=
    ⟨haveI : Module.Finite K (K ⊗[ℚ] U4 N) := Module.Finite.base_change ℚ K (U4 N); hP _⟩
  -- the values in `K ⊗ U4 N`
  have hn {a : U4 N} (ha : a ∈ Fil N 1) : ιK K N a ^ N = 0 := by
    rw [← map_pow, eq_zero_of_mem_Fil (pow_mem_Fil ha N), map_zero]
  have hv {a b : U4 N} (ha : a ∈ Fil N 1) (hb : b ∈ Fil N 1) :
      evK (ιK K N a) (ιK K N b) Z = Ψ.Φ _ _ ⟨N, hn ha⟩ ⟨N, hn hb⟩ := by
    have e0 : evK (ιK K N a) (ιK K N b) ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ 0) = ιK K N a := by
      rw [evK_one_tmul]; simp [eval]
    have e1 : evK (ιK K N a) (ιK K N b) ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ 1) = ιK K N b := by
      rw [evK_one_tmul]; simp [eval]
    rw [Ψ.map_lift (wordIdeal K N) hZ (evK (ιK K N a) (ιK K N b))
      (fun x hx => eq_zero_of_mem_FilK (evK_mem_FilK ha hb hx)) (by rw [e0]; exact ⟨N, hn ha⟩)
      (by rw [e1]; exact ⟨N, hn hb⟩)]
    exact Ψ.congr e0 e1 _ _ _ _
  have ht (i : Fin 6) : t N i ∈ Fil N 1 := t_mem_Fil_one i
  have dk := dk4 N
  have cm {a b : U4 N} (h : Commute a b) : Commute (ιK K N a) (ιK K N b) := h.map _
  refine ⟨Z, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · -- the constant term
    have hz : IsNilpotent (0 : K) := IsNilpotent.zero
    have e := evK_zero_ι (K := K)
    rw [Ψ.map_lift (wordIdeal K N) hZ (evK (0 : K) 0) (fun _ h => evK_zero_of_mem hN h)
      (by rw [e]; exact hz) (by rw [e]; exact hz),
      Ψ.congr (e 0) (e 1) _ _ hz hz]
    exact Ψ.zero hz
  · intro a b ha hb
    rw [hv ha hb, hv hb ha]
    exact Ψ.swap _ _ _ _
  · have h1 := add_mem (ht 1) (ht 3)
    have h := Ψ.hexagon (ιK K N (t N 0)) (ιK K N (t N 1)) (ιK K N (t N 3))
      ⟨by rw [← map_add]; exact cm dk.n12_3, by rw [← map_add]; exact cm dk.n13_2,
        by rw [← map_add]; exact cm dk.n23_1⟩ ⟨N, hn (ht 0)⟩ ⟨N, hn (ht 1)⟩ ⟨N, hn (ht 3)⟩
      ⟨N, by rw [← map_add]; exact hn (add_mem (ht 0) (ht 3))⟩ N (hn (ht 0)) (hn (ht 1)) (hn (ht 3))
      (by rw [← map_add]; exact hn h1)
    unfold HexagonF
    beta_reduce
    rw [eval_expHalf (K := K), eval_expHalf (K := K), eval_expHalf (K := K), hv (ht 1) (ht 0),
      hv (ht 3) (ht 1), hv (ht 0) (ht 3)]
    exact h
  · have hs {i j : Fin 6} : IsNilpotent (ιK K N (t N i) + ιK K N (t N j)) :=
      ⟨N, by rw [← map_add]; exact hn (add_mem (ht i) (ht j))⟩
    have hs3 {i j l : Fin 6} : IsNilpotent (ιK K N (t N i) + ιK K N (t N j) + ιK K N (t N l)) :=
      ⟨N, by rw [← map_add, ← map_add]; exact hn (add_mem (add_mem (ht i) (ht j)) (ht l))⟩
    have h := Ψ.pentagon (ιK K N (t N 0)) (ιK K N (t N 1)) (ιK K N (t N 2)) (ιK K N (t N 3))
      (ιK K N (t N 4)) (ιK K N (t N 5))
      (dk.map' (ιK K N).toRingHom)
      ⟨N, hn (ht 0)⟩ ⟨N, hn (ht 3)⟩ ⟨N, hn (ht 5)⟩ hs hs hs hs hs3 hs3
    unfold PentagonF
    beta_reduce
    simp only [← map_add] at h ⊢
    rw [hv (ht 0) (add_mem (ht 3) (ht 4)), hv (add_mem (ht 1) (ht 3)) (ht 5), hv (ht 3) (ht 5),
      hv (add_mem (ht 0) (ht 1)) (add_mem (ht 4) (ht 5)), hv (ht 0) (ht 3)]
    exact h
  · -- group-likeness
    exact Ψ.group_like (wordIdeal K N) (wordIdeal₂ K N) hZ (copS K) (i1S K) (i2S K)
      (fun _ h => copK_mem h) (fun _ h => i1K_mem h) (fun _ h => i2K_mem h)
      (cop_gen K 0) (cop_gen K 1) (commute_S K)

end NilAssociator

end QOU.BraidsAndKnots.RationalAssociator
