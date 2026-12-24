/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.GaroufalidisZagierTorsionDenominators

/-!
# The Borel transform of the `4₁` perturbative series, without denominators

Owner, 2026-12-07: card "What should I formalize for the 4₁ large-order law?", choice
"Formal side only"; then "rewrite w/o denominators".

**Where the coefficients come from.** The Kashaev state sum of `4₁` is expanded around its
geometric saddle. Its connected loop cumulants are the rationals `z_k`
(`GaroufalidisZagierTorsionDenominators.z41`, `k = 1..9`; computed symbolically from Wick
cumulants plus Euler–Maclaurin boundary terms in
`computations/probes/all_orders_kashaev_saddle_and_knot_cuts_probe.py`, and entered in Lean as
a table, not derived there). Exponentiating them by the Faà di Bruno recursion gives
`a_k = garoufalidisExpCoeff k`, proved equal in lowest terms to Garoufalidis' OEIS
`A301732(k)/A301733(k)`.

**Without denominators.** Write `v = ħ/(72√3)`, `ħ = 2π/N`. The series is
`Z = Σ_k a_k v^{[k]}` (divided powers, so no `k!`), and every `A301733(k)` divides
`1925 = 5²·7·11` for `k ≤ 9`. So `N_k := 1925·a_k` is an integer (`intCoeff_eq`), and
`1925·Z = Σ_k N_k v^{[k]}`. Its Borel transform is `Σ_n N_{n+1} η^{[n]}` (`borel`), and it is
defined over **any** commutative ring with divided powers, not only over `ℚ` (`borel_coeff`).

**Ratios, cross-multiplied.** The large-order quantity is `N_{k+1}/(k(k+1)·N_k)`. Proved here
for `k = 1..8`, as integer inequalities:

- `ratio_bounds`: `30·k(k+1)·N_k < N_{k+1} < 35·k(k+1)·N_k`;
- `ratio_strictAnti`: from `k = 2` to `k = 8` the ratio decreases strictly,
  `N_{k+2}·k(k+1)·N_k < N_{k+1}²·(k+1)(k+2)`.

Not proved here: the limit of that ratio, `36√3/Vol(4₁) = 30.7166…`, which is the radius of
convergence of the Borel transform. That is archimedean (a T2 bound for every `k` and a T3
identification of the nearest singularity with the other critical point of the state
integral). The finite-`k` probe is `computations/probes/resurgence_41_large_order/`.
No measured value appears.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightBorelDividedPower

open QOU.Core.GaroufalidisZagierTorsionDenominators

/-- `N_k = 1925·a_k` for `k = 0..9`, as integers (`1925 = 5²·7·11`). -/
def intCoeff : ℕ → ℤ
  | 0 => 1925
  | 1 => 21175
  | 2 => 1341725
  | 3 => 278875135
  | 4 => 107181285365
  | 5 => 67178317728775
  | 6 => 62720014891436045
  | 7 => 81663969054801776335
  | 8 => 141434695028537730649445
  | 9 => 314448350114708453548687447
  | _ => 0

/-- The table is `1925 · a_k` exactly: no denominator is left for `k ≤ 9`. -/
theorem intCoeff_eq :
    ∀ k ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
      (intCoeff k : ℚ) = 1925 * garoufalidisExpCoeff k := by
  intro k hk
  rw [(oeis_A301732_A301733_bridge k hk).2.2]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    norm_num [intCoeff, oeisA301732, oeisA301733]

/-- The Borel transform of `1925·Z` in divided-power form, `Σ_n N_{n+1} η^{[n]}`, over any
commutative ring with divided powers. -/
noncomputable def borel {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)
    (η : A) : PowerSeries A :=
  DividedPowers.dpSeries hI (fun n => (intCoeff (n + 1) : A)) η

theorem borel_coeff {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I) (η : A)
    (n : ℕ) : PowerSeries.coeff n (borel hI η) = (intCoeff (n + 1) : A) * hI.dpow n η := by
  simp [borel, DividedPowers.dpSeries]

/-- `30·k(k+1)·N_k < N_{k+1} < 35·k(k+1)·N_k` for `k = 1..8`. -/
theorem ratio_bounds :
    ∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8] : List ℕ),
      30 * (k * (k + 1) : ℤ) * intCoeff k < intCoeff (k + 1) ∧
        intCoeff (k + 1) < 35 * (k * (k + 1) : ℤ) * intCoeff k := by
  decide

/-- The large-order ratio decreases strictly from `k = 2` to `k = 8`:
`N_{k+2}·k(k+1)·N_k < N_{k+1}²·(k+1)(k+2)`. -/
theorem ratio_strictAnti :
    ∀ k ∈ ([2, 3, 4, 5, 6, 7] : List ℕ),
      intCoeff (k + 2) * (k * (k + 1) : ℤ) * intCoeff k <
        intCoeff (k + 1) ^ 2 * ((k + 1) * (k + 2) : ℤ) := by
  decide

end QOU.Core.FigureEightBorelDividedPower
