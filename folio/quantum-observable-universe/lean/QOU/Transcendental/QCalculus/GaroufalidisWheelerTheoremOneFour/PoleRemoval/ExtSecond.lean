/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleRemoval.ExtFirst

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ext_second`

The product that removes the first poles in `z`.

Archimedean step: T3 `ext_second`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem ext_second {x : StateParam ι} (hx : 0 < x.2.im) (h1 : GenericLower x.1.2.2 x.2) (h4 : ∀ i j, ¬ LatCone x.2 (-(polePoint x.1.2.2 x.2 j + x.1.2.1 i)))
    (h3 : ∀ m n : ℤ, x.1.1 ≠ m + n * x.2) {n : ℤ} {L : ℕ} (hz : secondArg x = L + n * x.2) :
    ExtendsAt (fun p => residueSum p * (1 - e ((secondArg p - L) / p.2))) (planeUnion planeMap planeConst) x := by
  have hτ0 : x.2 ≠ 0 := by intro h0; rw [h0] at hx; simp at hx
  have eL : ∀ p : StateParam ι, e ((p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) / p.2) * e (-1 / p.2) ^ L = e ((secondArg p - L) / p.2) := fun p => by
    rw [← e_nat_mul, ← e_add, secondArg]; congr 1; ring
  have key : ∀ j, ∃ f, MultiAnalytic f (seriesOne x j) ∧ ∀ᶠ w' in 𝓝 (seriesOne x j), ArgOK w' → (1 - w'.1 * w'.2.2.2 ^ L) * qhCont w' = f w' := fun j =>
    qhCont_pole L (seriesOne_wok hx h1 j) (by simp only [seriesOne]; rw [eL, hz, add_sub_cancel_left, mul_div_cancel_right₀ _ hτ0, e_int])
  choose f f1 f2 using key
  have hO : ∀ j, ArgOK (seriesTau x j) := fun j n hn => by
    simp only [seriesTau] at hn; rw [← e_nat_mul, ← e_add] at hn
    obtain ⟨m, hm⟩ := e_eq_one hn
    exact h3 m (-n) (by push_cast; linear_combination hm)
  refine ⟨_, MultiAnalytic.sum Finset.univ fun j _ => (MultiAnalytic.of_analyticAt (poleResidue_an hx h1 h4 j)).mul
    (((qhCont_ana (seriesTau_wok hx h1 j) (hO j)).comp (φ := fun p => seriesTau p j) (an_seriesTau x j) rfl).mul ((f1 j).comp (φ := fun p => seriesOne p j) (an_seriesOne hτ0 j) rfl)), ?_⟩
  have hc : ContinuousAt (fun p : StateParam ι => p.2.im) x := by fun_prop
  filter_upwards [eventually_all.2 fun j => (an_seriesOne hτ0 j).continuousAt.eventually (f2 j), hc.eventually (lt_mem_nhds hx)] with p h5 h6 hb
  rw [residueSum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← h5 j (seriesOne_ok h6 hb j).2]
  simp only [seriesOne, eL]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
