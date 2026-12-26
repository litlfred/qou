import BraidKnotOctonion.WenzlPath.RootOfUnityTraces
import BraidKnotOctonion.WenzlPath.Positivity

/-!
# Wenzl 1988, Theorem 3.6

The two parts of the theorem, over rings that have the properties of `ℝ ⊂ ℂ` used in the proof.
Part (a) is for a generic parameter `q = p²`, part (b) for the primitive `e`-th roots of unity
`q = u²` that are `e^{±2πi/e}` in the case of `ℂ`.
-/

set_option autoImplicit false

universe v

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeSeparable
open QOU.SchurWeyl.GenericParameter
open QOU.Mathlib (partitionShape)
open Alcove

/-- **Wenzl 1988, Theorem 3.6.** Let `K ⊂ L` be an Archimedean ordered commutative ring in a commutative
star-ordered domain, such as `ℝ ⊂ ℂ`: `K` is the set of selfadjoint elements of `L`, with the induced order,
and its nonnegative elements have square roots (`Scalars`).

(a) Let `R` be a commutative ring and `q = r²`, where `r` and all `1 - r^m`, `m ≠ 0`, are units. A trace on
`H_∞(q)` with weight vector `W` is a Markov trace with `tr(e_i) = η` if and only if `W_λ = s_λ(η, q)`.
Let `q = p²` with `p ∈ K` positive and all `1 - p^m`, `m ≠ 0`, units. The Markov trace with parameter
`η ∈ L` is positive if and only if `η ∈ K` and
(α) `η` lies between `1/(1+q)` and `q/(1+q)`, or (β) `η = a_k(q)` for some `k ≠ 0`.
In case (α) the trace is faithful. In case (β) the weight of `λ` is not `0` exactly if `λ` has at most `k`
columns, for `k > 0`, or at most `|k|` rows, for `k < 0`.

(b) Let `q = u²` be a primitive `e`-th root of unity with `star u = u⁻¹` and `[d] ≥ 0` for `0 < d < e`,
which is `q = e^{±2πi/e}` in `ℂ`. A Markov trace with parameter `η` that factors over a star representation of
`H_∞(q)` exists if and only if `η = a_{-k}(q)` with `1 ≤ k ≤ e - 1`. The representation that belongs to this
trace is `π^{(k,e)}`, and its weight vector is `(s_{λ,k}(q))`, where `λ` runs over the `(k,e)`-diagrams. Here
`s_{λ,k}(q)` is Wenzl's (3.8) after cancellation, `weylWeight` (`weylWeight_eq_schurWeight`,
`weylWeight_eq_of_root`, `map_weylWeight`).

Cited result: wenzl1988#theorem:3.6
-/
theorem wenzl_theorem_3_6 {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {L : Type v} [CommRing L] [StarRing L] [PartialOrder L] [StarOrderedRing L]
    [NoZeroDivisors L] {φ : K →+* L} (hφ : Scalars φ) :
    -- (a), the weight vector
    (∀ (R : Type v) [CommRing R] (r r' : R) (_ : r * r' = 1) (_ : GenericUnits r) (τ : TraceTower r r')
      (W : YoungDiagram → R) (_ : τ.IsWeight W) (η : R), τ.IsMarkov η ↔
        ∀ n (lam : Nat.Partition (n + 1)), W (partitionShape lam)
          = schurWeight r (1 - η * (1 + r ^ 2)) (r ^ 2 - η * (1 + r ^ 2)) (partitionShape lam)) ∧
    -- (a), positivity
    (∀ (p : Kˣ) (_ : 0 < (p : K)) (_ : GenericUnits (p : K)) (η : L),
      ((∃ τ : TraceTower ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L), τ.IsMarkov η ∧ τ.IsPositive hφ) ↔
        ∃ y : K, φ y = η ∧ (InInterval ((p : K) ^ 2) y ∨
          ∃ k : ℤ, k ≠ 0 ∧ y = coeff (p : K) ((p⁻¹ : Kˣ) : K) k)) ∧
      ∀ τ : TraceTower ((up φ p : Lˣ) : L) (((up φ p)⁻¹ : Lˣ) : L), τ.IsMarkov η →
        ∀ y : K, φ y = η →
          (InInterval ((p : K) ^ 2) y → ∀ n (x : HL φ p n),
            τ.tr n (x * hstar (star_up hφ) (star_up_inv hφ) n x) = 0 ↔ x = 0) ∧
          ∀ k : ℕ, k ≠ 0 →
            (y = coeff (p : K) ((p⁻¹ : Kˣ) : K) k → ∀ n (T : Tab n), 0 ≤ τ.tr n (pathIdem _ _ T) ∧
              (τ.tr n (pathIdem _ _ T) ≠ 0 ↔ ∀ c ∈ (partitionShape T.1).cells, c.2 < k)) ∧
            (y = coeff (p : K) ((p⁻¹ : Kˣ) : K) (-k) → ∀ n (T : Tab n), 0 ≤ τ.tr n (pathIdem _ _ T) ∧
              (τ.tr n (pathIdem _ _ T) ≠ 0 ↔ ∀ c ∈ (partitionShape T.1).cells, c.1 < k))) ∧
    -- (b)
    ∀ (u : Lˣ) (hu : star (u : L) = ((u⁻¹ : Lˣ) : L)) (e : ℕ) (h : Root u e) (_ : PosRoot u e),
      (∀ η : L, (∃ (τ : TraceTower (u : L) ((u⁻¹ : Lˣ) : L)) (ρ : StarRep.{v, v} u hu),
          τ.IsMarkov η ∧ FactorsOver τ ρ)
        ↔ ∃ k : ℕ, 1 ≤ k ∧ k < e ∧ η = coeff (u : L) ((u⁻¹ : Lˣ) : L) (-k)) ∧
      (∃ s : ℤ → L, AlcCouplings u e s ∧ (∀ d, star (s d) = s d) ∧ ∀ d, s (-d) = s d) ∧
      ∀ (k : ℕ) (_ : 1 ≤ k) (_ : k < e) (s : ℤ → L) (hs : AlcCouplings u e s)
        (_ : ∀ d, star (s d) = s d) (_ : ∀ d, s (-d) = s d)
        (τ : TraceTower (u : L) ((u⁻¹ : Lˣ) : L))
        (_ : τ.IsMarkov (coeff (u : L) ((u⁻¹ : Lˣ) : L) (-k)))
        (n : ℕ) (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) n),
        0 ≤ τ.tr n (x * ustar u.mul_inv hu n x) ∧
        (τ.tr n (x * ustar u.mul_inv hu n x) = 0 ↔ piRep k h hs n x = 0) ∧
        ∃ shape : Path e k (n + 1) → YoungDiagram,
          (∀ w, (shape w).colLen 0 ≤ k ∧ (shape w).rowLen 0 + k ≤ (shape w).rowLen (k - 1) + e ∧
            (shape w).cells.card = n + 1 ∧
            ∀ r : Fin k, pos w.1 (n + 1) r = (shape w).rowLen r - (r : ℕ)) ∧
          τ.tr n x = ∑ w, weylWeight u k (shape w) * piRep k h hs n x (Pi.single w 1) w := by
  have hinj : ∀ z : K, φ z = 0 → z = 0 := fun z hz =>
    le_antisymm (neg_nonneg.1 ((hφ.nonneg_iff _).1 (by rw [map_neg, hz, neg_zero])))
      ((hφ.nonneg_iff _).1 hz.ge)
  refine ⟨fun R _ r r' hr hg τ W hW η => isMarkov_iff_weight hr hg τ hW η, fun p hp hg η => ⟨?_, ?_⟩,
    fun u hu e h hp => wenzl_theorem_3_6_b hu h hp fun x hx => ?_⟩
  · constructor
    · rintro ⟨τ, hτ, h⟩
      exact (positive_iff hφ hp hg hτ).1 h
    · intro h
      obtain ⟨τ, hτ, _⟩ := exists_markov (Units.mul_inv (up φ p)) (generic_up (φ := φ) hg) η
      exact ⟨τ, hτ, (positive_iff hφ hp hg hτ).2 h⟩
  · rintro τ hτ y rfl
    have hW := weight_eq hg hτ
    refine ⟨fun hy n x => faithful_of_mem hφ hp hg hτ hy n x, fun k hk => ⟨?_, ?_⟩⟩
    · rintro rfl n T
      rw [hW n T]
      have h1 := weight_columns hp hg hk (partitionShape T.1)
      exact ⟨(hφ.nonneg_iff _).2 h1.1, Iff.trans (not_congr ⟨hinj _, fun h => (congrArg φ h).trans (map_zero φ)⟩) h1.2⟩
    · rintro rfl n T
      rw [hW n T]
      have h1 := weight_rows hp hg hk (partitionShape T.1)
      exact ⟨(hφ.nonneg_iff _).2 h1.1, Iff.trans (not_congr ⟨hinj _, fun h => (congrArg φ h).trans (map_zero φ)⟩) h1.2⟩
  · obtain ⟨z, rfl⟩ := hφ.exists_of_star x (IsSelfAdjoint.of_nonneg hx).star_eq
    obtain ⟨y, hy⟩ := hφ.exists_sqrt z ((hφ.nonneg_iff _).1 hx)
    exact ⟨φ y, hφ.star_map y, by rw [← map_mul, hy]⟩

end QOU.WenzlPath
