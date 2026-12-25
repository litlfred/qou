import BraidKnotOctonion.HeckeSchurOrthogonality
import HeckeTemperleyLieb.HeckeCocenterCycleTypes
import BraidKnotOctonion.ObservationTraceEveryN

/-!
# QOU.SchurWeyl.HeckeCharacterTable — the Hecke character table is invertible for every `n`

For `μ ⊢ n = m + 1` let `w_μ ∈ H_n(q)` be the block word of `μ` (`cycleWord`), one element per
cycle type. Over a field of characteristic `0`, with `q ≠ 0` not a root of unity:

* `heckeCharTable_bijective`: the square table `A_{μλ} = χ_λ(w_μ)` is invertible.
* `trace_eq_sum_heckeChar`: every trace on `H_n(q)` is a unique combination of the irreducible
  characters.
* `jones_markov_weights_unique`: the system `Σ_λ χ_λ(w_μ) y_λ = z^{n - len μ}` has exactly one
  solution, for every `z`; `markov_eq_sum_iff`: it consists of the weights of the Markov trace.
* `sum_numSYT_mul_weight`: the weights of a normalised trace satisfy `Σ_λ f^λ y_λ = 1`.

Proof. If `Σ_λ c_λ χ_λ(w_μ) = 0` for all `μ`, the trace `Σ c_λ χ_λ` vanishes on one word for each
cycle type, so it vanishes (`trace_eq_zero_of_cycleWord`, any commutative ring with `q` a unit). The
irreducible characters are linearly independent (`heckeChar_linearIndependent`), so `c = 0`. The
table is square because both sides are indexed by the partitions of `n`.

LaTeX label: `prop:jones-markov-weights-unique`

-- Ref: [geckpfeiffer2000] §8.2 (character table on minimal length elements)
-/

namespace QOU.SchurWeyl

open QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.HeckeTraceReversal
open QOU.IwahoriHecke.HeckeCocenter
open QOU.Mathlib (StandardYoungTableau partitionShape)

section Ring

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The element `w_μ` of `H_{m+1}(q)` attached to a partition `μ` of `m + 1`. -/
noncomputable def cycleWord (q qi : R) (m : ℕ) (mu : Nat.Partition (m + 1)) : Hecke R q qi m :=
  blockWord (hgen q qi m) mu.parts.toList

theorem presEquivHecke_blockWord (q qi : R) (m : ℕ) {L : List ℕ} (hL : L.sum ≤ m + 1) :
    presEquivHecke q qi m (blockWord (pgen m (q - qi) (q * qi)) L) =
      blockWord (hgen q qi m) L :=
  map_blockWord (presEquivHecke q qi m).toAlgHom
    (fun i hi => by
      show presEquivHecke q qi m _ = _
      rw [presEquivHecke_pgen q qi m hi, hgen_of_lt q qi m hi]) L hL

/-- **A trace on `H_{m+1}(q)` that vanishes on one word for each cycle type is zero.** Any
commutative ring, `q · qi = 1`, values in any module. -/
theorem trace_eq_zero_of_cycleWord {q qi : R} (hq : q * qi = 1) (m : ℕ)
    (t : Hecke R q qi m →ₗ[R] M) (hcyc : ∀ x y, t (x * y) = t (y * x))
    (h : ∀ mu : Nat.Partition (m + 1), t (cycleWord q qi m mu) = 0) : t = 0 := by
  set e := presEquivHecke q qi m
  have hφ : ∀ x y, (t ∘ₗ e.toLinearMap) (x * y) = (t ∘ₗ e.toLinearMap) (y * x) := by
    intro x y; simp [hcyc]
  have key := trace_eq_zero_of_blockWord (N := m) (a := q - qi) (b := q * qi) m le_rfl
    (t ∘ₗ e.toLinearMap) (fun x _ y _ => hφ x y) (by
      intro L hpos hsum
      let mu : Nat.Partition (m + 1) :=
        ⟨(L : Multiset ℕ), fun {i} hi => hpos i (by simpa using hi), by simpa using hsum⟩
      have hperm : L.Perm mu.parts.toList := by
        rw [← Multiset.coe_eq_coe, Multiset.coe_toList]
      rw [trace_blockWord_perm (b' := 1) (by rw [hq, one_mul]) hperm m le_rfl hsum.le _
        (fun x _ y _ => hφ x y)]
      show t (e _) = 0
      rw [presEquivHecke_blockWord q qi m (by rw [← hperm.sum_eq, hsum])]
      exact h mu)
  ext x
  simpa using key (e.symm x) (mem_Hk_top _ _ _ _)

/-- **A trace on `H_{m+1}(q)` is determined by its values on one word for each cycle type.** -/
theorem trace_ext_cycleWord {q qi : R} (hq : q * qi = 1) (m : ℕ)
    {t t' : Hecke R q qi m →ₗ[R] M} (hcyc : ∀ x y, t (x * y) = t (y * x))
    (hcyc' : ∀ x y, t' (x * y) = t' (y * x))
    (h : ∀ mu : Nat.Partition (m + 1), t (cycleWord q qi m mu) = t' (cycleWord q qi m mu)) :
    t = t' :=
  sub_eq_zero.mp (trace_eq_zero_of_cycleWord hq m (t - t')
    (fun x y => by simp [hcyc x y, hcyc' x y]) (fun mu => by simp [h mu]))

/-- The number of letters of `w_μ` is `(m + 1) - len μ`. -/
theorem sum_parts_pred {n : ℕ} (mu : Nat.Partition n) :
    (mu.parts.toList.map (· - 1)).sum = n - Multiset.card mu.parts := by
  have aux : ∀ L : List ℕ, (∀ p ∈ L, 0 < p) → (L.map (· - 1)).sum + L.length = L.sum := by
    intro L
    induction L with
    | nil => simp
    | cons p L ih =>
      intro hL
      have h1 := hL p (by simp)
      have h2 := ih fun r hr => hL r (by simp [hr])
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega
  have h := aux mu.parts.toList fun p hp => mu.parts_pos (Multiset.mem_toList.mp hp)
  rw [Multiset.length_toList, Multiset.sum_toList, mu.parts_sum] at h
  omega

/-- **The Markov trace on `w_μ`** is `z^{n - len μ}`. -/
theorem markov_cycleWord (q qi : R) (m : ℕ) (z : R) (t : Hecke R q qi m →ₗ[R] R) (h1 : t 1 = 1)
    (hcyc : ∀ x y, t (x * y) = t (y * x))
    (hmk : ∀ k, k < m → ∀ x ∈ Algebra.adjoin R (hgen q qi m '' Set.Iio k),
      t (x * hgen q qi m k) = z * t x) (mu : Nat.Partition (m + 1)) :
    t (cycleWord q qi m mu) = z ^ (m + 1 - Multiset.card mu.parts) := by
  set e := presEquivHecke q qi m
  have he : ∀ k, k < m → e (pgen m (q - qi) (q * qi) k) = hgen q qi m k := fun k hk => by
    rw [presEquivHecke_pgen q qi m hk, hgen_of_lt q qi m hk]
  have hs : mu.parts.toList.sum = m + 1 := by rw [Multiset.sum_toList, mu.parts_sum]
  have h := markov_blockWord z (t ∘ₗ e.toLinearMap) (by intro x y; simp [hcyc]) (by
    intro k hk x hx
    have hx' : e x ∈ Algebra.adjoin R (hgen q qi m '' Set.Iio k) := by
      induction hx using Algebra.adjoin_induction with
      | mem x hx =>
        obtain ⟨i, hi, rfl⟩ := hx
        exact Algebra.subset_adjoin ⟨i, hi, (he i (lt_trans hi hk)).symm⟩
      | algebraMap r => rw [AlgEquiv.commutes]; exact Subalgebra.algebraMap_mem _ r
      | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
      | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy
    have := hmk k hk _ hx'
    simpa [he k hk] using this) mu.parts.toList hs.le
  rw [sum_parts_pred] at h
  rw [cycleWord, ← presEquivHecke_blockWord q qi m hs.le]
  simpa [h1] using h

end Ring

variable {K : Type*} [Field K] [CharZero K]

theorem heckeChar_cyclic (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ)
    (lam : Nat.Partition (m + 1)) (x y : Hecke K q q⁻¹ m) :
    heckeChar q hq0 hq2 m lam (x * y) = heckeChar q hq0 hq2 m lam (y * x) := by
  rw [heckeChar_apply, heckeChar_apply, map_mul, map_mul, Pi.mul_apply, Pi.mul_apply]
  show ∑ k, ∑ l, _ * _ = ∑ k, ∑ l, _ * _
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- **The character table** `A_{μλ} = χ_λ(w_μ)` of `H_{m+1}(q)`, as the linear map
`y ↦ (∑_λ χ_λ(w_μ) y_λ)_μ`. -/
noncomputable def heckeCharTable (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) : (Nat.Partition (m + 1) → K) →ₗ[K] (Nat.Partition (m + 1) → K) where
  toFun y mu := ∑ lam, heckeChar q hq0 hq2 m lam (cycleWord q q⁻¹ m mu) * y lam
  map_add' y y' := by funext mu; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c y := by
    funext mu
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => mul_left_comm _ _ _

theorem heckeCharTable_apply (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (y : Nat.Partition (m + 1) → K) (mu : Nat.Partition (m + 1)) :
    heckeCharTable q hq0 hq2 m y mu =
      (∑ lam, y lam • heckeChar q hq0 hq2 m lam) (cycleWord q q⁻¹ m mu) := by
  simp [heckeCharTable, LinearMap.sum_apply, mul_comm]

theorem sum_heckeChar_cyclic (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (y : Nat.Partition (m + 1) → K) (x x' : Hecke K q q⁻¹ m) :
    (∑ lam, y lam • heckeChar q hq0 hq2 m lam) (x * x') =
      (∑ lam, y lam • heckeChar q hq0 hq2 m lam) (x' * x) := by
  simp only [LinearMap.sum_apply, LinearMap.smul_apply]
  exact Finset.sum_congr rfl fun lam _ => by rw [heckeChar_cyclic]

/-- **The Hecke character table is invertible, for every `n = m + 1`**, over a field of
characteristic `0` with `q ≠ 0` not a root of unity. -/
theorem heckeCharTable_bijective (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) : Function.Bijective (heckeCharTable q hq0 hq2 m) := by
  have hinj : Function.Injective (heckeCharTable q hq0 hq2 m) := by
    intro y y' h
    have h0 : ∑ lam, (y - y') lam • heckeChar q hq0 hq2 m lam = 0 := by
      refine trace_eq_zero_of_cycleWord (mul_inv_cancel₀ hq0) m _
        (sum_heckeChar_cyclic q hq0 hq2 m _) fun mu => ?_
      rw [← heckeCharTable_apply, map_sub, h, sub_self]; rfl
    funext lam
    exact sub_eq_zero.mp
      (Fintype.linearIndependent_iff.mp (heckeChar_linearIndependent q hq0 hq2 m) _ h0 lam)
  exact ⟨hinj, LinearMap.injective_iff_surjective.mp hinj⟩

/-- **The table system has exactly one solution**, for every right-hand side. -/
theorem heckeCharTable_existsUnique (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (b : Nat.Partition (m + 1) → K) :
    ∃! y : Nat.Partition (m + 1) → K, ∀ mu,
      ∑ lam, heckeChar q hq0 hq2 m lam (cycleWord q q⁻¹ m mu) * y lam = b mu := by
  obtain ⟨y, hy, hu⟩ := (heckeCharTable_bijective q hq0 hq2 m).existsUnique b
  exact ⟨y, fun mu => congrFun hy mu, fun y' hy' => hu y' (funext hy')⟩

/-- **The irreducible characters are a basis of the traces**: every trace on `H_{m+1}(q)` is a
unique combination of them. -/
theorem trace_eq_sum_heckeChar (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (t : Hecke K q q⁻¹ m →ₗ[K] K) (hcyc : ∀ x y, t (x * y) = t (y * x)) :
    ∃! y : Nat.Partition (m + 1) → K, t = ∑ lam, y lam • heckeChar q hq0 hq2 m lam := by
  have key : ∀ y : Nat.Partition (m + 1) → K,
      t = ∑ lam, y lam • heckeChar q hq0 hq2 m lam ↔
        ∀ mu, ∑ lam, heckeChar q hq0 hq2 m lam (cycleWord q q⁻¹ m mu) * y lam =
          t (cycleWord q q⁻¹ m mu) := by
    intro y
    have hv : ∀ mu, ∑ lam, heckeChar q hq0 hq2 m lam (cycleWord q q⁻¹ m mu) * y lam =
        (∑ lam, y lam • heckeChar q hq0 hq2 m lam) (cycleWord q q⁻¹ m mu) :=
      heckeCharTable_apply q hq0 hq2 m y
    constructor
    · intro h mu; rw [hv, ← h]
    · intro h
      exact trace_ext_cycleWord (mul_inv_cancel₀ hq0) m hcyc (sum_heckeChar_cyclic q hq0 hq2 m y)
        fun mu => by rw [← hv, h]
  simpa only [key] using heckeCharTable_existsUnique q hq0 hq2 m fun mu => t (cycleWord q q⁻¹ m mu)

/-- **The Jones–Markov weights are unique, for every `n`.** The system
`Σ_λ χ_λ(w_μ) y_λ = z^{n - len μ}` has exactly one solution. -/
theorem jones_markov_weights_unique (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (z : K) :
    ∃! y : Nat.Partition (m + 1) → K, ∀ mu : Nat.Partition (m + 1),
      ∑ lam, heckeChar q hq0 hq2 m lam (cycleWord q q⁻¹ m mu) * y lam =
        z ^ (m + 1 - Multiset.card mu.parts) :=
  heckeCharTable_existsUnique q hq0 hq2 m _

/-- **The solution is the character expansion of the Markov trace.** -/
theorem markov_eq_sum_iff (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (z : K) (t : Hecke K q q⁻¹ m →ₗ[K] K) (h1 : t 1 = 1)
    (hcyc : ∀ x y, t (x * y) = t (y * x))
    (hmk : ∀ k, k < m → ∀ x ∈ Algebra.adjoin K (hgen q q⁻¹ m '' Set.Iio k),
      t (x * hgen q q⁻¹ m k) = z * t x) (y : Nat.Partition (m + 1) → K) :
    t = ∑ lam, y lam • heckeChar q hq0 hq2 m lam ↔
      ∀ mu : Nat.Partition (m + 1),
        ∑ lam, heckeChar q hq0 hq2 m lam (cycleWord q q⁻¹ m mu) * y lam =
          z ^ (m + 1 - Multiset.card mu.parts) := by
  have hv : ∀ mu, ∑ lam, heckeChar q hq0 hq2 m lam (cycleWord q q⁻¹ m mu) * y lam =
      (∑ lam, y lam • heckeChar q hq0 hq2 m lam) (cycleWord q q⁻¹ m mu) :=
    heckeCharTable_apply q hq0 hq2 m y
  constructor
  · intro h mu
    rw [hv, ← h, markov_cycleWord q q⁻¹ m z t h1 hcyc hmk mu]
  · intro h
    exact trace_ext_cycleWord (mul_inv_cancel₀ hq0) m hcyc (sum_heckeChar_cyclic q hq0 hq2 m y)
      fun mu => by rw [← hv, h, markov_cycleWord q q⁻¹ m z t h1 hcyc hmk mu]

/-- **Normalisation of the weights**: if `t 1 = 1` and `t = Σ_λ y_λ χ_λ`, then
`Σ_λ f^λ y_λ = 1`, with `f^λ` the number of standard tableaux of shape `λ`. -/
theorem sum_numSYT_mul_weight (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (t : Hecke K q q⁻¹ m →ₗ[K] K) (h1 : t 1 = 1) (y : Nat.Partition (m + 1) → K)
    (h : t = ∑ lam, y lam • heckeChar q hq0 hq2 m lam) :
    ∑ lam, (Fintype.card (StandardYoungTableau (partitionShape lam)) : K) * y lam = 1 := by
  rw [← h1, h, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun lam _ => ?_
  rw [LinearMap.smul_apply, heckeChar_apply, map_one, Pi.one_apply, smul_eq_mul, mul_comm]
  congr 1
  simp

/-- **The trace law for every `n`**: `tr_M = Σ_λ y_λ χ_λ` for exactly one family `y`, and the
observable is the same sum after evaluation. Field form of
`ObservationTrace.observation_eq_sum_heckeCharOf`. -/
theorem ObservationTrace.observation_eq_sum_heckeChar {S : Type*} [CommRing S] (q z : K)
    (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (ev : K →+* S) (m : ℕ) :
    ∃! y : Nat.Partition (m + 1) → K,
      OcneanuTraceAnyRing.tr q q⁻¹ z m = ∑ lam, y lam • heckeChar q hq0 hq2 m lam ∧
      ∀ x, ObservationTrace.observation q q⁻¹ z ev m x =
        ∑ lam, ev (y lam) * ev (heckeChar q hq0 hq2 m lam x) := by
  obtain ⟨y, hy, huniq⟩ := trace_eq_sum_heckeChar q hq0 hq2 m (OcneanuTraceAnyRing.tr q q⁻¹ z m)
    (OcneanuTraceAnyRing.cyc_sym q q⁻¹ z m).1
  refine ⟨y, ⟨hy, fun x => ?_⟩, fun y' h => huniq y' h.1⟩
  rw [ObservationTrace.observation, hy]
  simp [LinearMap.sum_apply, map_sum]

end QOU.SchurWeyl
