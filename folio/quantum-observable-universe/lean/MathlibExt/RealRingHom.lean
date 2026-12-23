import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Ring homomorphisms to the real numbers

The ring homomorphisms from a commutative ring to `ℝ` are those to `ℂ` that are fixed by the
conjugation.

* `RealRingHom.card_ringHom_real`: the two sets have the same number of elements.
-/

namespace MathlibExt.RealRingHom

/-- The ring homomorphisms to `ℝ` are those to `ℂ` that are fixed by the conjugation. -/
theorem card_ringHom_real (K : Type) [CommRing K] : Nat.card (K →+* ℝ) =
    Nat.card {φ : K →+* ℂ // (starRingEnd ℂ).comp φ = φ} := by
  refine Nat.card_congr <| Equiv.ofBijective (fun φ => ⟨Complex.ofRealHom.comp φ,
    RingHom.ext fun x => Complex.conj_ofReal _⟩) ⟨fun φ ψ h => RingHom.ext fun x => ?_, fun φ => ?_⟩
  · exact Complex.ofReal_injective (RingHom.congr_fun (congrArg Subtype.val h) x)
  · have h (x : K) : φ.1 x ∈ Complex.ofRealHom.range := by
      obtain ⟨r, hr⟩ := Complex.conj_eq_iff_real.1 (RingHom.congr_fun φ.2 x)
      exact ⟨r, hr.symm⟩
    let e := RingEquiv.ofLeftInverse (f := Complex.ofRealHom) Complex.ofReal_re
    refine ⟨e.symm.toRingHom.comp (φ.1.codRestrict _ h), Subtype.ext <| RingHom.ext fun x => ?_⟩
    exact congrArg Subtype.val (e.apply_symm_apply ⟨φ.1 x, h x⟩)

end MathlibExt.RealRingHom
