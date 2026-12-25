import QOU.MassTheory.MTower.VermaJimboSlotAlignment

/-!
# QOU.MassTheory.MTower.FramingLevelNotExclusive

**N20: the vertical (framing) reading of slot levels does not give one quantum per level**
(2026-12-13; owner question "can slot levels as states be derived from horizontal vs vertical of
Dirac/framing coaction?").

`prop:mtower-verma-origin` derives the slot weights `K_m = q^{−(2m+1)}` as the de-framing of a
one-strand framing `m`. In the frame coaction of `rem:dirac-operator-origin` the framing is the
vertical (fibre) direction and the braiding of strands is horizontal. Read that way, a framing
level is a **central grading** on a strand's space `V`, not a basis label of `V`: two strands at
the same level `m` carry the same scalar on `V ⊗ V`, and the braiding acts on `V`'s own labels.

For a rank-two strand space (`Fin 2`, the derived rank of the fibre functor) the `−q⁻¹` channel is
not zero: `wedge` (`e₀ ⊗ e₁ − q⁻¹ e₁ ⊗ e₀`) is a sign state (`wedge_isSign`) with a nonzero
coefficient (`wedge_ne_zero`), and grading both strands by the same level weight keeps it a sign
state (`sameLevel_pair_isSign`). So under the cited exclusion principle **two strands may share a
framing level**; the vertical reading allows up to `rank V = 2` quanta per level, i.e. a
spin-doubled exclusion slot, not the one-quantum slot `1 + x K_m` of the current chart.

Generic commutative ring with `q`, `q² + 1` units, nontrivial. No `sorry`, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.FramingLevelNotExclusive

open QOU.EightfoldWay.HeckeSignChannelIsFermi QOU.MTower.VermaJimboSlotAlignment

variable {K : Type*} [CommRing K]

/-- The `q`-wedge `e₀ ⊗ e₁ − q⁻¹ e₁ ⊗ e₀` on a rank-two strand pair. -/
noncomputable def wedge (q : K) : Fin 2 → Fin 2 → K :=
  fun k l => if k = 0 ∧ l = 1 then 1 else if k = 1 ∧ l = 0 then -Ring.inverse q else 0

theorem wedge_isSign {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    IsSignState q (wedge q) := by
  rw [sign_iff hq h2]
  refine ⟨fun k => ?_, fun k l hkl => ?_⟩
  · fin_cases k <;> simp [wedge]
  · fin_cases k <;> fin_cases l <;> simp_all [wedge]

theorem wedge_ne_zero [Nontrivial K] (q : K) : wedge q 0 1 ≠ 0 := by
  simp [wedge]

/-- Two strands graded by the **same** framing level weight `c` (any `c`, e.g. `q^{−(2m+1)}`)
still have a nonzero `−q⁻¹`-channel pair state: a framing level does not exclude a second strand. -/
theorem sameLevel_pair_isSign {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (c : K) :
    IsSignState q (gradePair (fun _ : Fin 2 => c) (wedge q)) :=
  gradePair_isSign _ (wedge_isSign hq h2)

theorem sameLevel_pair_ne_zero [Nontrivial K] [IsDomain K] (q : K) {c : K} (hc : c ≠ 0) :
    gradePair (fun _ : Fin 2 => c) (wedge q) 0 1 ≠ 0 := by
  simp [gradePair, wedge, hc]

/-- **A polarisation restores exclusion.** If both strands at a level are in one fixed weight state
`e_i` of `V` (the pair state is supported on `(i, i)` only), the `−q⁻¹` channel is zero there:
one quantum per level. Which state is fixed is the polarisation; the mirror `q ↦ q⁻¹` swaps the two
states (`HeckeSignChannelIsFermi.sign_mirror_iff_rev`), so a uniform polarisation is one bit. -/
theorem polarised_sign_eq_zero {n : ℕ} {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (i : Fin n) {f : Fin n → Fin n → K} (hsupp : ∀ k l, ¬(k = i ∧ l = i) → f k l = 0)
    (hf : IsSignState q f) : f = 0 := by
  funext k l
  by_cases h : k = i ∧ l = i
  · obtain ⟨hk, hl⟩ := h
    rw [hk, hl]
    exact ((sign_iff hq h2 f).1 hf).1 i
  · exact hsupp k l h

end QOU.MTower.FramingLevelNotExclusive
