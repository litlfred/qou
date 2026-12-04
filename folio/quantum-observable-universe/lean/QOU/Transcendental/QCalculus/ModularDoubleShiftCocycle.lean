import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Topology.Algebra.InfiniteSum.Constructions
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-!
# Algebraic Modular-Double Index-Shift Cocycle (`qou-dk7p` Batch S2d)

Pure algebraic and monoid-level `tprod` backbone extracted from `PhiBProd`
(`0` `Complex.exp`, `0` `Real.pi`, `0` `Real.sqrt`, `0` analytic convergence API,
`0` imports from `QOU/Transcendental/`):

1. **`[CommRing R]` Finite Pochhammer / Formal `AdicCut` Shift Cocycle:**
   - Defines the odd-exponent multiplicative factor `oddShiftFactor q w k = 1 + q^{2k+1} w`
     and the even-exponent shifted factor `evenShiftFactor q w k = 1 + q^{2k} w`.
   - Proves `evenShiftFactor_zero : evenShiftFactor q w 0 = 1 + w`,
     `evenShiftFactor_succ : evenShiftFactor q w (k + 1) = oddShiftFactor q (q * w) k`,
     and the division-free truncated-product cocycle (`finProd_evenShiftFactor_succ`):
     `∏_{k < N + 1} (1 + q^{2k} w) = (1 + w) * ∏_{k < N} (1 + q^{2k+1} (q w))`
     at every formal / `q`-adic truncation cut `N : ℕ`.
   - Over `[CommRing R]` with `q : Rˣ`, proves `oddShiftFactor_inv_mul`:
     `1 + q^{2k+1} (q⁻¹ w) = 1 + q^{2k} w`, giving the finite multiplicative shift equation
     `finProd_oddShiftFactor_shift`.

2. **Monoid-Level Infinite-Product Index Shift & Ratio Skeleton:**
   - Rebuilds `succEquivCompl : ℕ ≃ ({0}ᶜ : Set ℕ)` and `tprod_eq_zero_mul_succ`
     over any `[CommMonoid M] [TopologicalSpace M] [T2Space M]`:
     `∏' k, f k = f 0 * ∏' k, f (k + 1)`.
   - Proves the multiplicative infinite-product cocycle `tprod_oddShiftFactor_shift`:
     `(∏' k, (1 + q^{2k+1} (q⁻¹ w))) = (1 + w) * ∏' k, (1 + q^{2k+1} (q w))`.
   - Packages the modular-double quotient `modularDoubleRatio numF denF z = (∏' k, numF z k) / (∏' k, denF z k)`.

-- Ref: [faddeev1995] L. D. Faddeev, Lett. Math. Phys. 34 (1995) 249.
-- Ref: [leitner2026] bean qou-dk7p (Batch S2d strangler split of PhiBProd)
-/

namespace QOU.MathlibExt.ModularDoubleShiftCocycle

section CommRingCocycle

variable {R : Type*} [CommRing R]

/-- Odd-exponent multiplicative shift factor `1 + q^{2k+1} w` over `[CommRing R]`. -/
def oddShiftFactor (q w : R) (k : ℕ) : R :=
  1 + q ^ (2 * k + 1) * w

/-- Even-exponent multiplicative shift factor `1 + q^{2k} w` over `[CommRing R]`. -/
def evenShiftFactor (q w : R) (k : ℕ) : R :=
  1 + q ^ (2 * k) * w

@[simp]
theorem evenShiftFactor_zero (q w : R) :
    evenShiftFactor q w 0 = 1 + w := by
  unfold evenShiftFactor
  ring

theorem evenShiftFactor_succ (q w : R) (k : ℕ) :
    evenShiftFactor q w (k + 1) = oddShiftFactor q (q * w) k := by
  unfold evenShiftFactor oddShiftFactor
  ring

/-- **Division-Free Finite Shift Cocycle (`[CommRing R]`, Formal `AdicCut` Truncation):**
At every finite truncation cut `N : ℕ`,
`∏_{k < N + 1} (1 + q^{2k} w) = (1 + w) * ∏_{k < N} (1 + q^{2k+1} (q w))`. -/
theorem finProd_evenShiftFactor_succ (q w : R) (N : ℕ) :
    (∏ k ∈ Finset.range (N + 1), evenShiftFactor q w k) =
      (1 + w) * ∏ k ∈ Finset.range N, oddShiftFactor q (q * w) k := by
  rw [Finset.prod_range_succ', evenShiftFactor_zero, mul_comm]
  congr 1
  exact Finset.prod_congr rfl fun k _ => evenShiftFactor_succ q w k

end CommRingCocycle

section UnitCocycle

variable {R : Type*} [CommRing R]

theorem oddShiftFactor_inv_mul (q : Rˣ) (w : R) (k : ℕ) :
    oddShiftFactor (q : R) ((↑q⁻¹ : R) * w) k = evenShiftFactor (q : R) w k := by
  unfold oddShiftFactor evenShiftFactor
  rw [pow_succ, mul_assoc, Units.mul_inv_cancel_left]

/-- **Multiplicative Finite Shift Cocycle (`[CommRing R]`, `q : Rˣ`):**
`∏_{k < N + 1} (1 + q^{2k+1} (q⁻¹ w)) = (1 + w) * ∏_{k < N} (1 + q^{2k+1} (q w))`. -/
theorem finProd_oddShiftFactor_shift (q : Rˣ) (w : R) (N : ℕ) :
    (∏ k ∈ Finset.range (N + 1), oddShiftFactor (q : R) ((↑q⁻¹ : R) * w) k) =
      (1 + w) * ∏ k ∈ Finset.range N, oddShiftFactor (q : R) ((q : R) * w) k := by
  have hcongr : ∀ k ∈ Finset.range (N + 1),
      oddShiftFactor (q : R) ((↑q⁻¹ : R) * w) k = evenShiftFactor (q : R) w k :=
    fun k _ => oddShiftFactor_inv_mul q w k
  rw [Finset.prod_congr rfl hcongr, finProd_evenShiftFactor_succ]

end UnitCocycle

section MonoidInfiniteShift

/-- `ℕ ≃ ({0}ᶜ : Set ℕ)` by `k ↦ k + 1`. -/
def succEquivCompl : ℕ ≃ ({0}ᶜ : Set ℕ) where
  toFun k := ⟨k + 1, by simp⟩
  invFun x := x.1 - 1
  left_inv k := by simp
  right_inv x := by
    obtain ⟨n, hn⟩ := x
    have hn0 : n ≠ 0 := by simpa using hn
    exact Subtype.ext (Nat.succ_pred_eq_of_ne_zero hn0)

/-- Split off the `k = 0` factor of a `tprod` over `ℕ` in any Hausdorff commutative monoid,
assuming the shifted tail is multipliable. -/
theorem tprod_eq_zero_mul_succ {M : Type*} [CommMonoid M] [TopologicalSpace M]
    [T2Space M] [ContinuousMul M]
    {f : ℕ → M} (hf : Multipliable fun k => f (k + 1)) :
    ∏' k, f k = f 0 * ∏' k, f (k + 1) := by
  classical
  have hshift : (fun k : ℕ => f ((succEquivCompl k : ℕ))) = fun k => f (k + 1) := rfl
  have hg : Multipliable fun x : ({0}ᶜ : Set ℕ) => f x := by
    rw [← succEquivCompl.multipliable_iff]
    exact hf
  have hs : Multipliable fun x : ({0} : Set ℕ) => f x :=
    (hasProd_unique _).multipliable
  have key := hs.tprod_mul_tprod_compl hg
  have hsingle : (∏' x : ({0} : Set ℕ), f x) = f 0 := tprod_singleton 0 f
  have hcompl : (∏' x : ({0}ᶜ : Set ℕ), f x) = ∏' k, f (k + 1) := by
    rw [← succEquivCompl.tprod_eq (fun x : ({0}ᶜ : Set ℕ) => f x), hshift]
  rw [hsingle, hcompl] at key
  exact key.symm

/-- **Multiplicative Infinite-Product Shift Cocycle:**
For a unit `q : Kˣ` in any Hausdorff topological commutative ring `K`, if `k ↦ 1 + q^{2k+1}(q w)` is multipliable,
`(∏' k, (1 + q^{2k+1}(q⁻¹ w))) = (1 + w) * ∏' k, (1 + q^{2k+1}(q w))`. -/
theorem tprod_oddShiftFactor_shift {K : Type*} [CommRing K] [TopologicalSpace K]
    [T2Space K] [ContinuousMul K]
    (q : Kˣ) (w : K)
    (hmul : Multipliable (oddShiftFactor (q : K) ((q : K) * w))) :
    (∏' k, oddShiftFactor (q : K) ((↑q⁻¹ : K) * w) k) =
      (1 + w) * ∏' k, oddShiftFactor (q : K) ((q : K) * w) k := by
  have hdown : oddShiftFactor (q : K) ((↑q⁻¹ : K) * w) = evenShiftFactor (q : K) w :=
    funext (oddShiftFactor_inv_mul q w)
  have hup : oddShiftFactor (q : K) ((q : K) * w) = fun k => evenShiftFactor (q : K) w (k + 1) :=
    funext fun k => (evenShiftFactor_succ (q : K) w k).symm
  have hmul' : Multipliable fun k => evenShiftFactor (q : K) w (k + 1) := hup ▸ hmul
  calc (∏' k, oddShiftFactor (q : K) ((↑q⁻¹ : K) * w) k)
      = ∏' k, evenShiftFactor (q : K) w k := by rw [hdown]
    _ = evenShiftFactor (q : K) w 0 * ∏' k, evenShiftFactor (q : K) w (k + 1) :=
        tprod_eq_zero_mul_succ hmul'
    _ = (1 + w) * ∏' k, oddShiftFactor (q : K) ((q : K) * w) k := by
        rw [evenShiftFactor_zero, hup]

/-- Generic modular-double quotient `(∏' k, numF z k) / (∏' k, denF z k)`. -/
noncomputable def modularDoubleRatio {Z K : Type*} [CommMonoid K] [Div K] [TopologicalSpace K]
    (numF denF : Z → ℕ → K) (z : Z) : K :=
  (∏' k, numF z k) / (∏' k, denF z k)

end MonoidInfiniteShift

end QOU.MathlibExt.ModularDoubleShiftCocycle
