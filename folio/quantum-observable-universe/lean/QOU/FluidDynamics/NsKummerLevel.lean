import Mathlib.Data.ZMod.Basic

/-!
# The Kummer level of the NS obstruction, without a hypothesis that assumes it

Milestone b9cj, lot `qou-f7lt`; block `conj:ns-kummer-specialisation`.

The block's cohomological input is textbook: on a closed oriented surface
`S`, the Kummer sequence `1 → μ_n → 𝔾_m → 𝔾_m → 1` gives
`H²(S, μ_n) ≅ ℤ/n`, and the boundary of a line-bundle class `ξ` is its first
Chern class reduced mod `n`; for `ξ` the unit tangent bundle,
`c₁(ξ)[S] = χ_eu(S)` (Poincaré--Hopf). That identification is cited, not
formalised here. What the block then concludes is arithmetic in `ℤ/n`, and
that is what is proved, with the obstruction at level `n` *defined* as the
reduction of the integer `χ` and no class field asserting the result:

* `kummerLevel_eq_zero_iff`: the level-`n` obstruction vanishes iff `n ∣ χ`.
* `kummerLevel_ne_zero_of_gt`: for `χ ≠ 0`, it is nonzero at every level
  `n > |χ|`, so the tower has infinitely many non-vanishing levels.
-/

namespace QOU.FluidDynamics.NsKummerLevel

/-- The obstruction at Kummer level `n`: the integer `χ` reduced mod `n`. -/
def kummerLevel (χ : ℤ) (n : ℕ) : ZMod n := (χ : ZMod n)

theorem kummerLevel_eq_zero_iff (χ : ℤ) (n : ℕ) :
    kummerLevel χ n = 0 ↔ (n : ℤ) ∣ χ :=
  ZMod.intCast_zmod_eq_zero_iff_dvd χ n

theorem kummerLevel_ne_zero_of_gt (χ : ℤ) (hχ : χ ≠ 0) (n : ℕ)
    (hn : χ.natAbs < n) : kummerLevel χ n ≠ 0 := by
  rw [Ne, kummerLevel_eq_zero_iff]
  intro hdvd
  have h1 : (n : ℤ) ∣ (χ.natAbs : ℤ) := by
    rw [Int.natCast_natAbs]; exact (dvd_abs _ _).mpr hdvd
  have h2 : n ∣ χ.natAbs := by exact_mod_cast h1
  have h3 : n ≤ χ.natAbs := Nat.le_of_dvd (Int.natAbs_pos.mpr hχ) h2
  omega

/-- Bring's surface: `χ_eu(Σ₄) = -6` gives vanishing exactly at the levels
`1, 2, 3, 6`. -/
theorem kummerLevel_bring (n : ℕ) :
    kummerLevel (-6) n = 0 ↔ n ∣ 6 := by
  rw [kummerLevel_eq_zero_iff]
  constructor
  · intro h
    have : (n : ℤ) ∣ 6 := by simpa using (dvd_neg.mp h)
    exact_mod_cast this
  · intro h
    have : (n : ℤ) ∣ 6 := by exact_mod_cast h
    exact dvd_neg.mpr this

end QOU.FluidDynamics.NsKummerLevel
