import HeckeTemperleyLieb.ProjectorWeightStep

/-!
# The entry `±1/([n+1][n+2])` of the dual of the Temperley–Lieb trace form

`TLFin K δ n` is the Temperley–Lieb algebra with the generators `e 0, …, e (n-1)` on `n + 1` strands and loop value `δ`. The chain is
the word `e (n-1) ⋯ e 1 e 0`: every generator once, in order along the strands.

* `IsChainCoeff φ`: `φ` is `1` on the chain, and `0` on `1` (for `n > 0`), on every `e j x` with `j` not the last place, and on every
  `x e j` with `j` not the first place. In the diagram basis this is the coefficient of the chain: every other diagram has another cup
  or another cap, or is `1`.
* `chainCoeff`, `isChainCoeff_chainCoeff`: such a `φ` exists, over every commutative ring. It is a matrix coefficient of an explicit
  module.
* `IsChainCoeff.jw`: its value on the Jones–Wenzl projector is `(-1)ⁿ/[n+1]`.
* `dualOne`, `loop_dualOne_one`, `loop_dualOne_mul`: `jw/[n+2]` is dual to `1` for the loop trace `δ^(n+1) τ`: it pairs to `1` with `1`
  and to `0` with every word that begins with a generator.
* `dual_entry`: so the entry is `(-1)ⁿ/([n+1][n+2])`. `dual_entry_normalised`: for the trace `τ` with `τ 1 = 1` it is `δ^(n+1)` times
  this. The normalisation of the trace is a choice.

With `N = n + 1` strands the entry is `(-1)^(N-1)/([N][N+1])`. No statement about a coupling is made.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.TemperleyLiebMarkov

open QOU.MathlibExt.TemperleyLieb

variable {K : Type*} [CommRing K] (δ : K)

/-- The word `e (n-1) ⋯ e 0`. -/
noncomputable def chain : ∀ n : ℕ, TLFin K δ n
  | 0 => 1
  | n + 1 => e K δ adjFin (Fin.last n) * incl δ n (chain n)

/-- The coefficient of the chain. -/
structure IsChainCoeff {n : ℕ} (φ : TLFin K δ n →ₗ[K] K) : Prop where
  chain : φ (chain δ n) = 1
  one : 0 < n → φ 1 = 0
  left : ∀ j : Fin n, (j : ℕ) + 1 ≠ n → ∀ x, φ (e K δ adjFin j * x) = 0
  right : ∀ j : Fin n, (j : ℕ) ≠ 0 → ∀ x, φ (x * e K δ adjFin j) = 0

variable {δ}

/-- One strand less: `x ↦ φ (e_last x)`. -/
noncomputable def descend {n : ℕ} (φ : TLFin K δ (n + 1) →ₗ[K] K) : TLFin K δ n →ₗ[K] K :=
  φ ∘ₗ LinearMap.mulLeft K (e K δ adjFin (Fin.last n)) ∘ₗ (incl δ n).toLinearMap

theorem descend_apply {n : ℕ} (φ : TLFin K δ (n + 1) →ₗ[K] K) (x : TLFin K δ n) :
    descend φ x = φ (e K δ adjFin (Fin.last n) * incl δ n x) := rfl

theorem IsChainCoeff.descend {n : ℕ} {φ : TLFin K δ (n + 1) →ₗ[K] K} (h : IsChainCoeff δ φ) : IsChainCoeff δ (descend φ) where
  chain := h.chain
  one hn := by
    rw [descend_apply, map_one, mul_one, ← one_mul (e K δ adjFin (Fin.last n))]
    exact h.right _ (by simpa using hn.ne') 1
  left j hj x := by
    have hc : Commute (e K δ adjFin (Fin.last n)) (e K δ adjFin (Fin.castSucc j)) :=
      e_farCommute (by simp only [adjFin, Fin.val_last, Fin.val_castSucc]; omega)
    rw [descend_apply, map_mul (incl δ n), incl_e, ← mul_assoc, hc.eq, mul_assoc]
    exact h.left _ (by rw [Fin.val_castSucc]; omega) _
  right j hj x := by
    rw [descend_apply, map_mul (incl δ n), incl_e, ← mul_assoc]
    exact h.right _ (by rwa [Fin.val_castSucc]) _

/-- On the left only the augmentation of the smaller algebra is seen. -/
theorem IsChainCoeff.incl_mul {n : ℕ} {φ : TLFin K δ (n + 1) →ₗ[K] K} (h : IsChainCoeff δ φ) (y : TLFin K δ n) :
    ∀ z, φ (incl δ n y * z) = augmentation K δ adjFin y * φ z := by
  induction mem_adjoin_e y using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨j, rfl⟩ := hy
    intro z
    rw [incl_e, augmentation_e, zero_mul]
    exact h.left _ (by rw [Fin.val_castSucc]; omega) z
  | algebraMap r => intro z; simp [Algebra.algebraMap_eq_smul_one]
  | add y y' _ _ hy hy' => intro z; rw [map_add, add_mul, map_add, hy, hy', map_add, add_mul]
  | mul y y' _ _ hy hy' => intro z; rw [map_mul (incl δ n), mul_assoc, hy, hy', map_mul, mul_assoc]

theorem aug_jw (n : ℕ) : augmentation K δ adjFin (jw δ n) = 1 := by
  induction n with
  | zero => rw [jw, map_one]
  | succ n ih => rw [jw_succ_stepWeight, map_sub, map_smul, map_mul, map_mul, augmentation_e, aug_incl, ih]; simp

/-- One step: no unit is needed. -/
theorem IsChainCoeff.jw_succ {n : ℕ} {φ : TLFin K δ (n + 1) →ₗ[K] K} (h : IsChainCoeff δ φ) :
    φ (jw δ (n + 1)) = -(stepWeight δ (n + 1) * TemperleyLiebMarkov.descend φ (jw δ n)) := by
  have e1 := h.incl_mul (jw δ n) 1
  rw [mul_one, h.one n.succ_pos, mul_zero] at e1
  rw [jw_succ_stepWeight, map_sub, e1, map_smul, mul_assoc, h.incl_mul, aug_jw, one_mul, zero_sub, smul_eq_mul, descend_apply]

/-- **The coefficient of the chain in the projector on `n + 1` strands is `(-1)ⁿ/[n+1]`.** -/
theorem IsChainCoeff.jw {n : ℕ} (hu : ∀ k ≤ n, IsUnit (qint δ (k + 1))) {φ : TLFin K δ n →ₗ[K] K} (h : IsChainCoeff δ φ) :
    φ (jw δ n) = (-1) ^ n * Ring.inverse (qint δ (n + 1)) := by
  induction n with
  | zero =>
    have := h.chain
    rw [TemperleyLiebMarkov.chain] at this
    rw [TemperleyLiebMarkov.jw, this]; simp
  | succ n ih =>
    rw [h.jw_succ, ih (fun k hk => hu k (by omega)) h.descend, stepWeight]
    linear_combination ((-1) ^ (n + 1) * Ring.inverse (qint δ (n + 1 + 1))) * Ring.mul_inverse_cancel _ (hu n (by omega))

/-! ## Existence -/

/-- `e i` acts on sequences: the value `w i + δ w (i+1) + w (i+2)` at the place `i + 1`. -/
def chainOp (δ : K) (i : ℕ) : Module.End K (ℕ → K) where
  toFun w k := if k = i + 1 then w i + δ * w (i + 1) + w (i + 2) else 0
  map_add' v w := by funext k; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' r w := by funext k; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

theorem chainOp_apply (i : ℕ) (w : ℕ → K) (k : ℕ) :
    chainOp δ i w k = if k = i + 1 then w i + δ * w (i + 1) + w (i + 2) else 0 := rfl

/-- The module of the chain. -/
noncomputable def chainRep (δ : K) (n : ℕ) : TLFin K δ n →ₐ[K] Module.End K (ℕ → K) :=
  lift K δ adjFin (fun i => chainOp δ i)
    (fun i => by
      rw [← Algebra.smul_def]
      ext1 w; funext k
      rw [show (δ • chainOp δ i) w k = δ * chainOp δ i w k from rfl]
      simp only [Module.End.mul_apply, chainOp_apply]
      split_ifs <;> first | omega | simp)
    (fun i j h => by
      ext1 w; funext k
      simp only [adjFin] at h
      simp only [Module.End.mul_apply, chainOp_apply]
      split_ifs <;> first | omega | simp)
    (fun i j h => by
      rcases eq_or_ne i j with rfl | hne
      · rfl
      rw [ne_eq, Fin.ext_iff] at hne
      ext1 w; funext k
      simp only [adjFin] at h
      simp only [Module.End.mul_apply, chainOp_apply]
      split_ifs <;> first | omega | simp)

theorem chainRep_e {n : ℕ} (i : Fin n) : chainRep δ n (e K δ adjFin i) = chainOp δ i := lift_e _ _ _ _ _ _ _ i

theorem chainRep_incl (n : ℕ) (x : TLFin K δ n) : chainRep δ (n + 1) (incl δ n x) = chainRep δ n x := by
  have : (chainRep δ (n + 1)).comp (incl δ n) = chainRep δ n := hom_ext _ _ _ _ _ fun i => by simp [chainRep_e]
  exact AlgHom.congr_fun this x

theorem chainRep_chain (n : ℕ) : chainRep δ n (chain δ n) (Pi.single 0 1) = Pi.single n 1 := by
  induction n with
  | zero => simp [chain]
  | succ n ih =>
    rw [chain, map_mul, Module.End.mul_apply, chainRep_incl, ih, chainRep_e]
    funext k
    simp [chainOp_apply, Pi.single_apply]

/-- The coefficient of the chain, as a matrix coefficient. -/
noncomputable def chainCoeff (δ : K) (n : ℕ) : TLFin K δ n →ₗ[K] K :=
  LinearMap.proj n ∘ₗ LinearMap.applyₗ (Pi.single 0 1 : ℕ → K) ∘ₗ (chainRep δ n).toLinearMap

theorem chainCoeff_apply (n : ℕ) (x : TLFin K δ n) : chainCoeff δ n x = chainRep δ n x (Pi.single 0 1) n := rfl

/-- **The coefficient of the chain exists over every commutative ring.** -/
theorem isChainCoeff_chainCoeff (n : ℕ) : IsChainCoeff δ (chainCoeff δ n) where
  chain := by rw [chainCoeff_apply, chainRep_chain, Pi.single_eq_same]
  one hn := by rw [chainCoeff_apply, map_one, Module.End.one_apply, Pi.single_eq_of_ne hn.ne']
  left j hj x := by
    rw [chainCoeff_apply, map_mul, Module.End.mul_apply, chainRep_e, chainOp_apply]; simp [Ne.symm hj]
  right j hj x := by
    have : chainOp δ j (Pi.single 0 1 : ℕ → K) = 0 := by
      funext k; simp [chainOp_apply, hj]
    rw [chainCoeff_apply, map_mul, Module.End.mul_apply, chainRep_e, this, map_zero, Pi.zero_apply]

/-! ## The dual of `1` -/

variable {ε : K} (T : MarkovTower δ ε)

/-- The projector divided by its closed value. -/
noncomputable def dualOne (δ : K) (n : ℕ) : TLFin K δ n := Ring.inverse (qint δ (n + 2)) • jw δ n

/-- The loop trace: every closed loop counts `δ`. -/
noncomputable def loopTrace (n : ℕ) : TLFin K δ n →ₗ[K] K := δ ^ (n + 1) • T.τ n

theorem loop_dualOne_one (hε : δ * ε = 1) {n : ℕ} (hu : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1))) :
    loopTrace T n (dualOne δ n * 1) = 1 := by
  have h := tau_jw_of_isUnit T hε n (fun k hk => hu k (by omega)) fun m hm => jw_spec_of_isUnit δ m fun k hk => hu k (by omega)
  have e1 : δ ^ (n + 1) * ε ^ (n + 1) = 1 := by rw [← mul_pow, hε, one_pow]
  rw [mul_one, dualOne, loopTrace, map_smul, LinearMap.smul_apply, h, smul_eq_mul, smul_eq_mul]
  linear_combination (qint δ (n + 2) * Ring.inverse (qint δ (n + 2))) * e1 + Ring.mul_inverse_cancel _ (hu (n + 1) le_rfl)

theorem loop_dualOne_mul {n : ℕ} (hu : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (i : Fin n) (x : TLFin K δ n) :
    loopTrace T n (dualOne δ n * (e K δ adjFin i * x)) = 0 := by
  rw [dualOne, smul_mul_assoc, ← mul_assoc, (jw_spec_of_isUnit δ n hu).1 i, zero_mul, smul_zero, map_zero]

/-- **The entry of the dual form**, for the loop trace. It has content when `[n+2]` is a unit too; otherwise both sides are `0`. -/
theorem dual_entry {n : ℕ} (hu : ∀ k ≤ n, IsUnit (qint δ (k + 1))) {φ : TLFin K δ n →ₗ[K] K} (h : IsChainCoeff δ φ) :
    φ (dualOne δ n) = (-1) ^ n * (Ring.inverse (qint δ (n + 1)) * Ring.inverse (qint δ (n + 2))) := by
  rw [dualOne, map_smul, h.jw hu, smul_eq_mul]; ring

/-- **The entry for the trace with `τ 1 = 1`**: the dual of `1` is `δ^(n+1)` times the one of the loop trace. -/
theorem dual_entry_normalised (hε : δ * ε = 1) {n : ℕ} (hu : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1)))
    {φ : TLFin K δ n →ₗ[K] K} (h : IsChainCoeff δ φ) :
    T.τ n (δ ^ (n + 1) • dualOne δ n) = 1 ∧ φ (δ ^ (n + 1) • dualOne δ n) =
      (-1) ^ n * δ ^ (n + 1) * (Ring.inverse (qint δ (n + 1)) * Ring.inverse (qint δ (n + 2))) := by
  have h1 := loop_dualOne_one T hε hu
  rw [mul_one, loopTrace, LinearMap.smul_apply] at h1
  refine ⟨by rw [map_smul, h1], ?_⟩
  rw [map_smul, dual_entry (fun k hk => hu k (by omega)) h, smul_eq_mul]; ring

end QOU.MathlibExt.TemperleyLiebMarkov
