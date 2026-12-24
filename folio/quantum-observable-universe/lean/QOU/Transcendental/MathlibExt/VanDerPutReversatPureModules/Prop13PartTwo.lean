import QCalculus.VanDerPutReversatIrreducible
import QOU.Transcendental.MathlibExt.VanDerPutReversatPureModules

/-!
# `VanDerPutReversatPureModules`: Prop. 1.3 (2) proved

The algebra is in `QCalculus.VanDerPutReversatIrreducible`, over any field and any `q` that is not a root
of unity. The one archimedean input is that `0 < ‖q‖ < 1` makes `q` such a number.

Archimedean step: T2 prop1_3_part2
-/

set_option autoImplicit false

namespace VanDerPutReversat

/-- **van der Put–Reversat, Prop. 1.3 (2)**: `Res E(c z^{t/n})` is irreducible, has slope `t/n`
with a cyclic vector, and its only endomorphisms are the constants.

Cited result: afst-2007-6-16-3-665-0#proposition:1.3 -/
theorem prop1_3_part2 : Prop1_3_part2 := by
  intro q hq hq1 n hn t hg p c hp hc hpq
  have hu : ∀ m : ℤ, m ≠ 0 → (Units.mk0 q hq) ^ m ≠ 1 := by
    intro m hm h
    have h1 := congrArg (fun u : ℂˣ => ‖(u : ℂ)‖) h
    simp only [Units.val_zpow_eq_zpow_val, Units.val_mk0, norm_zpow, Units.val_one,
      norm_one] at h1
    exact hm ((zpow_right_injective₀ (norm_pos_iff.mpr hq) hq1.ne) (by simpa using h1))
  have hp' : (Units.mk0 p hp) ^ n = Units.mk0 q hq := Units.ext (by simpa using hpq)
  refine ⟨⟨?_, fun W hW => ?_⟩, ?_, fun f => ?_⟩
  · have : Nonempty (Fin n) := ⟨⟨0, Nat.pos_of_ne_zero hn⟩⟩
    exact Function.nontrivial
  · exact QCalculus.VanDerPutReversat.irreducible hn hu hp' hg W fun v hv => (hW v).mp hv
  · exact QCalculus.VanDerPutReversat.cyclic hn hp' hg
  · exact QCalculus.VanDerPutReversat.endo_scalar hn hu hp' hg f

end VanDerPutReversat
