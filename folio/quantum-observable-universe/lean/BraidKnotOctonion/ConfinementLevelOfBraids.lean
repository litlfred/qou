import BraidKnotOctonion.HeckeWedderburnAnyChar
import HeckeTemperleyLieb.SytRowSuperstandard
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.RingTheory.Ideal.Basic

/-!
# Every braid has the top confinement level

Give each block `λ` of `H_{n+1}(q)`, for `q` not a root of unity, an energy `E λ` in a linear order.
`confinementIdeal c` is the sum of the blocks of energy at most `c`. The confinement level of an
element is the least level at which it lies in this increasing family of ideals.

A braid acts by an invertible element, and an ideal that contains an invertible element is
everything. So the image of a braid lies in `confinementIdeal c` exactly when `c` bounds all the
energies (`braid_mem_iff`), and all braids on `n + 1` strands have the same level
(`braid_mem_iff_braid_mem`).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ConfinementLevelOfBraids

open QOU.Mathlib Hecke

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
  (n : ℕ) {V : Type*} [LinearOrder V] (E : Nat.Partition (n + 1) → V)

/-- The sum of the blocks of energy at most `c`: the elements whose components in the other blocks
are `0`. -/
def confinementIdeal (c : V) : Ideal (Hecke K q q⁻¹ n) where
  carrier := {x | ∀ lam, c < E lam → AnyChar.heckeProductF q hq0 hq2 n x lam = 0}
  add_mem' hx hy lam h := by rw [map_add, Pi.add_apply, hx lam h, hy lam h, add_zero]
  zero_mem' lam _ := by rw [map_zero]; rfl
  smul_mem' a x hx lam h := by rw [smul_eq_mul, map_mul, Pi.mul_apply, hx lam h, mul_zero]

theorem confinementIdeal_mono {c d : V} (h : c ≤ d) :
    confinementIdeal q hq0 hq2 n E c ≤ confinementIdeal q hq0 hq2 n E d :=
  fun _ hx lam hl => hx lam (h.trans_lt hl)

/-- **An invertible element lies in the ideal of level `c` exactly when `c` bounds every
energy.** -/
theorem mem_iff_of_isUnit {x : Hecke K q q⁻¹ n} (hx : IsUnit x) (c : V) :
    x ∈ confinementIdeal q hq0 hq2 n E c ↔ ∀ lam, E lam ≤ c := by
  constructor
  · intro h lam
    by_contra hlam
    have h1 := h lam (not_le.1 hlam)
    have h2 : IsUnit (AnyChar.heckeProductF q hq0 hq2 n x lam) :=
      (hx.map (AnyChar.heckeProductF q hq0 hq2 n)).map (Pi.evalMonoidHom _ lam)
    rw [h1] at h2
    exact not_isUnit_zero h2
  · exact fun h lam hl => absurd (h lam) (not_le.2 hl)

/-- The action of braid words: the letter `i` acts by the generator `σ_i`, which is invertible. -/
noncomputable def braidWord : FreeGroup (Fin n) →* (Hecke K q q⁻¹ n)ˣ :=
  FreeGroup.lift fun i => σUnit K q q⁻¹ n (mul_inv_cancel₀ hq0) i

/-- **A braid lies in the ideal of level `c` exactly when `c` bounds every energy.** -/
theorem braid_mem_iff (w : FreeGroup (Fin n)) (c : V) :
    (braidWord q hq0 n w : Hecke K q q⁻¹ n) ∈ confinementIdeal q hq0 hq2 n E c
      ↔ ∀ lam, E lam ≤ c :=
  mem_iff_of_isUnit q hq0 hq2 n E (Units.isUnit _) c

/-- **All braids on the same number of strands have the same confinement level.** -/
theorem braid_mem_iff_braid_mem (w w' : FreeGroup (Fin n)) (c : V) :
    (braidWord q hq0 n w : Hecke K q q⁻¹ n) ∈ confinementIdeal q hq0 hq2 n E c
      ↔ (braidWord q hq0 n w' : Hecke K q q⁻¹ n) ∈ confinementIdeal q hq0 hq2 n E c :=
  (braid_mem_iff q hq0 hq2 n E w c).trans (braid_mem_iff q hq0 hq2 n E w' c).symm

end QOU.SchurWeyl.ConfinementLevelOfBraids
