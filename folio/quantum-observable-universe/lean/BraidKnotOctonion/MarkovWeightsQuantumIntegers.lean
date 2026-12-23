import BraidKnotOctonion.HeckeCharacterBaseChange
import BraidKnotOctonion.SchurTwoBranching
import HeckeTemperleyLieb.OcneanuTraceAnyRing

/-!
# The weights of the Markov trace where the quantum integers are units

Let `q` be a unit of the commutative ring `R` such that `[1]_q, …, [n+1]_q` and `[2]_q` are units; `q`
may be a root of unity of large order. Then the Markov trace of parameter `z = q³/(q² + 1)` on
`H_{n+1}(R, q)` is `Σ_λ s_λ(q, q⁻¹)/[2]^{n+1} χ^λ`, with `χ^λ` the character of the free module on the
standard tableaux of shape `λ` (`markov_trace_quantum_integers`).

Proof. Over the fractions of `ℤ[t^{±1}, [1]⁻¹, [2]⁻¹, …]` this is `markov_trace_eq_sum_schur`. The
trace, the characters and the weights are defined over the universal ring, so the identity holds there
and maps to `R`.

LaTeX label: `prop:wedderburn-trace-identity`
-/

namespace QOU.SchurWeyl.MarkovWeights

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.CharTableRing
open QOU.SchurWeyl.HeckeSpecialization QOU.SchurWeyl.HeckeSeparable
open QOU.Mathlib.RSSYTSchur

theorem map_schurTwo {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (x y : R)
    (μ : YoungDiagram) : φ (schurTwo x y μ) = schurTwo (φ x) (φ y) μ := by
  have h : ∀ i, φ (![x, y] i) = ![φ x, φ y] i := fun i => by fin_cases i <;> rfl
  simp only [schurTwo, bsum, map_sum, map_prod, h]

theorem map_inverse_of_isUnit {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {a : R}
    (ha : IsUnit a) : φ (Ring.inverse a) = Ring.inverse (φ a) := by
  obtain ⟨u, rfl⟩ := ha
  rw [Ring.inverse_unit]
  exact (Ring.inverse_unit (Units.map (φ : R →* S) u)).symm

/-- `[2]_q = q + q⁻¹` is a unit when `1 + q²` is. -/
theorem isUnit_two {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (h : IsUnit (∑ i ∈ range 2, q ^ (2 * i))) : IsUnit (q + qi) ∧ IsUnit (q ^ 2 + 1) := by
  have e : ∑ i ∈ range 2, q ^ (2 * i) = q ^ 2 + 1 := by
    rw [sum_range_succ, sum_range_one]; ring
  rw [e] at h
  refine ⟨?_, h⟩
  have h2 : q + qi = qi * (q ^ 2 + 1) := by linear_combination (-q) * hqi
  rw [h2]
  exact (isUnit_of_mul_eq_one qi q ((mul_comm _ _).trans hqi)).mul h

theorem map_param {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {q : R}
    (h : IsUnit (q ^ 2 + 1)) : φ (q ^ 3 * Ring.inverse (q ^ 2 + 1))
      = φ q ^ 3 * Ring.inverse (φ q ^ 2 + 1) := by
  rw [map_mul, map_inverse_of_isUnit φ h, map_pow, map_add, map_pow, map_one]

theorem map_weight {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {q qi : R}
    (h : IsUnit (q + qi)) (k : ℕ) (μ : YoungDiagram) :
    φ (schurTwo q qi μ * Ring.inverse ((q + qi) ^ k))
      = schurTwo (φ q) (φ qi) μ * Ring.inverse ((φ q + φ qi) ^ k) := by
  rw [map_mul, map_schurTwo, map_inverse_of_isUnit φ (h.pow _), map_pow, map_add]

/-- The formula over a domain `U` with a unit `t` whose image in the fractions is not a root of unity,
and over every ring that receives `U`. -/
theorem markov_trace_of_univ {U : Type*} [CommRing U] [IsDomain U] [CharZero (FractionRing U)]
    (t ti : U) (hti : t * ti = 1) (hu : GenericUnits (algebraMap U (FractionRing U) t)) (n : ℕ)
    (hUn : ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, t ^ (2 * i)))
    (h2 : IsUnit (t + ti)) (h2' : IsUnit (t ^ 2 + 1)) {R : Type*} [CommRing R] (ψ : U →+* R)
    {e : Hecke R (ψ t) (ψ ti) n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
      Module.End R (StandardYoungTableau (partitionShape lam) → R)} (he : ByContents e)
    (T : HeckeCoset.MarkovTraceFamily R (ψ t) (ψ ti) (ψ t ^ 3 * Ring.inverse (ψ t ^ 2 + 1)))
    (x : Hecke R (ψ t) (ψ ti) n) :
    T.tr n x = ∑ lam : Nat.Partition (n + 1), schurTwo (ψ t) (ψ ti) (partitionShape lam)
      * Ring.inverse ((ψ t + ψ ti) ^ (n + 1)) * blockChar e lam x := by
  let ι := algebraMap U (FractionRing U)
  let TU := OcneanuTraceAnyRing.ocneanuTraceFamily t ti (t ^ 3 * Ring.inverse (t ^ 2 + 1))
  obtain ⟨eU, heU⟩ := HeckeSplit.exists_split_quantum_integers t ti hti n hUn
  have ht : ι t * ι ti = 1 := by rw [← map_mul, hti, map_one]
  obtain ⟨eK, heK⟩ := HeckeSplit.exists_split_quantum_integers (ι t) (ι ti) ht n
    fun k h1 h2 => by simpa only [map_sum, map_pow] using (hUn k h1 h2).map ι
  -- over the domain
  have key : ∀ y : Hecke U t ti n, TU.tr n y = ∑ lam : Nat.Partition (n + 1),
      schurTwo t ti (partitionShape lam) * Ring.inverse ((t + ti) ^ (n + 1))
        * blockChar eU lam y := by
    intro y
    apply IsFractionRing.injective U (FractionRing U)
    have h3 : ∀ T' : HeckeCoset.MarkovTraceFamily (FractionRing U) (ι t) (ι ti)
        (ι (t ^ 3 * Ring.inverse (t ^ 2 + 1))), T'.tr n (heckeMap ι _ _ n y) =
          ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
            schurTwo (ι t) (ι ti) ν.1 * Ring.inverse ((ι t + ι ti) ^ (n + 1))
              * (SeminormalRep.seminormalRepOf (ι t) (ι ti) ht hu n ν.2
                (heckeMap ι _ _ n y)).trace := by
      rw [map_param ι h2']
      exact fun T' => markov_trace_eq_sum_schur (ι t) (ι ti) ht hu T' n _
    refine ((tr_heckeMap ι TU (OcneanuTraceAnyRing.ocneanuTraceFamily _ _ _) n y).symm.trans
      (h3 _)).trans ?_
    rw [map_sum, ← Equiv.sum_comp (partitionShapeEquiv (n + 1))]
    refine sum_congr rfl fun lam _ => ?_
    refine Eq.trans ?_ (map_mul ι _ _).symm
    rw [map_weight ι h2, ← blockChar_heckeMap ι hti hUn heU heK,
      blockChar_eq_character ht hu heK, HeckeFrobenius.character_eq]
    rfl
  -- over `R`
  have hs : ∀ x, (∑ lam : Nat.Partition (n + 1), (schurTwo (ψ t) (ψ ti) (partitionShape lam)
      * Ring.inverse ((ψ t + ψ ti) ^ (n + 1))) • blockChar e lam) x
        = ∑ lam : Nat.Partition (n + 1), schurTwo (ψ t) (ψ ti) (partitionShape lam)
          * Ring.inverse ((ψ t + ψ ti) ^ (n + 1)) * blockChar e lam x := fun x => by
    rw [LinearMap.sum_apply]; rfl
  rw [← hs]
  refine LinearMap.congr_fun (ext_heckeMap ψ fun y => ?_) x
  have h5 : ∀ T' : HeckeCoset.MarkovTraceFamily R (ψ t) (ψ ti)
      (ψ (t ^ 3 * Ring.inverse (t ^ 2 + 1))),
      T'.tr n (heckeMap ψ _ _ n y) = ψ (TU.tr n y) := fun T' => tr_heckeMap ψ TU T' n y
  rw [map_param ψ h2'] at h5
  rw [h5 T, key, map_sum, hs]
  refine sum_congr rfl fun lam _ => ?_
  rw [map_mul, map_weight ψ h2, ← blockChar_heckeMap ψ hti hUn heU he]

/-- **The weights of the Markov trace.** Let `q`, `[2]_q` and `[1]_q, …, [n+1]_q` be units of `R`
(`q^{k-1} [k]_q = 1 + q² + ⋯ + q^{2(k-1)}`). On any splitting of `H_{n+1}(R, q)` over the partitions of
`n + 1` with the Jucys–Murphy elements acting by contents, a Markov trace of parameter `q³/(q² + 1)` is
`Σ_λ s_λ(q, q⁻¹)/[2]^{n+1} χ^λ`. -/
theorem markov_trace_quantum_integers {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (n : ℕ) (hN : ∀ k, 1 ≤ k → k ≤ max n 1 + 1 → IsUnit (∑ i ∈ range k, q ^ (2 * i)))
    {e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
      Module.End R (StandardYoungTableau (partitionShape lam) → R)} (he : ByContents e)
    (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
    (x : Hecke R q qi n) :
    T.tr n x = ∑ lam : Nat.Partition (n + 1),
      schurTwo q qi (partitionShape lam) * Ring.inverse ((q + qi) ^ (n + 1)) * blockChar e lam x := by
  obtain ⟨ψ, h1, h2⟩ := exists_univ_hom q qi hqi (max n 1) hN
  subst h1 h2
  have hU := HeckeSplit.isUnit_tUnit (max n 1)
  obtain ⟨h2U, h2U'⟩ := isUnit_two (HeckeSplit.tUnit (max n 1)).mul_inv
    (hU 2 (by omega) (Nat.succ_le_succ (le_max_right n 1)))
  exact markov_trace_of_univ _ _ (HeckeSplit.tUnit (max n 1)).mul_inv
    (HeckeSplit.genericUnits_tUnit _) n
    (fun k h1 h2 => hU k h1 (h2.trans (Nat.succ_le_succ (le_max_left n 1)))) h2U h2U' ψ he T x

/-- **`prop:wedderburn-trace-identity`.**

1. If the Hecke algebra splits, `H ≃ ∏ᵢ End(R^{dᵢ})`, every trace `τ` with `τ(1) = 1` is
   `Σ yᵢ χᵢ`, and `Σ dᵢ yᵢ = 1`.
2. Let `[2]_q` and `[1]_q, …, [n+1]_q` be units. Then the algebra splits, with one block for each
   partition `λ` of `n + 1`, of rank the number `f^λ` of standard tableaux and with the
   Jucys–Murphy elements acting by contents, and every Markov trace of parameter `q³/(q² + 1)` is
   `Σ y_λ χ^λ` with `y_λ = s_λ(q, q⁻¹)/[2]^{n+1}`.
3. For these `y_λ`, `Σ f^λ y_λ = 1` as soon as `[2]` is a unit. -/
theorem wedderburn_trace_identity_quantum_integers {R : Type*} [CommRing R] (q qi : R)
    (hqi : q * qi = 1) (n : ℕ) :
    (∀ (ι : Type) [Fintype ι] [DecidableEq ι] (d : ι → ℕ)
      (E : Hecke R q qi n ≃ₐ[R] ∀ i, Module.End R (Fin (d i) → R)) (τ : Hecke R q qi n →ₗ[R] R),
      (∀ x y, τ (x * y) = τ (y * x)) → τ 1 = 1 →
      ∃ y : ι → R, (∀ x, τ x = ∑ i, y i * LinearMap.trace R _ (E x i)) ∧
        ∑ i, (d i : R) * y i = 1) ∧
    ((∀ k, 1 ≤ k → k ≤ max n 1 + 1 → IsUnit (∑ i ∈ range k, q ^ (2 * i))) →
      ∃ e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
          Module.End R (StandardYoungTableau (partitionShape lam) → R),
        ByContents e ∧
        (∀ (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
          (x : Hecke R q qi n), T.tr n x = ∑ lam : Nat.Partition (n + 1),
            schurTwo q qi (partitionShape lam) * Ring.inverse ((q + qi) ^ (n + 1))
              * blockChar e lam x) ∧
        ∀ lam, blockChar e lam 1 = (numStandardYoungTableaux (partitionShape lam) : R)) ∧
    (IsUnit (q + qi) → ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (numStandardYoungTableaux ν.1 : R)
          * (schurTwo q qi ν.1 * Ring.inverse ((q + qi) ^ (n + 1))) = 1) := by
  obtain ⟨h1, h2, -⟩ := wedderburn_trace_identity q qi hqi n
  refine ⟨h1, fun hN => ?_, h2⟩
  obtain ⟨e, he⟩ := HeckeSplit.exists_split_quantum_integers q qi hqi n
    fun k h1 h2 => hN k h1 (h2.trans (Nat.succ_le_succ (le_max_left n 1)))
  refine ⟨e, he, fun T x => markov_trace_quantum_integers hqi n hN he T x, fun lam => ?_⟩
  rw [blockChar_one, numStandardYoungTableaux_eq_natCard, Nat.card_eq_fintype_card]

end QOU.SchurWeyl.MarkovWeights
