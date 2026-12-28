import QOU.BraidsAndKnots.GenBraid.GenusFormula

/-!
# The torus links `T(2, n)`, every item

`two_strand_torus_every_item`: components, Conway polynomial with its recursion and the value for `T(2, 8)`, genus
in both parities, and the surface of the closed braid.

-- Ref: [leitner2026] quantum-observable-universe/knots-particles-confinement/torus-link-t2n-genus.md
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier hiding conway
open Polynomial QOU.BraidKnot QOU.Knot.BraidClosure QOU.Observations.TorusLinkT2nConway

/-- `∇₈ = z⁷ + 6 z⁵ + 10 z³ + 4 z`. -/
theorem conway_eight : conway 8 = X ^ 7 + 6 * X ^ 5 + 10 * X ^ 3 + 4 * X := by
  simp only [conway]; ring

/-- **The torus links `T(2, n)`, every item**: (1) the number of components; (2) the Conway polynomial, its recursion,
degree and leading coefficient, and `∇₈`; (3) the genus, `k - 1` for `n = 2 k` and `k` for `n = 2 k + 1`, attained by
the surface of the closed braid, of Euler characteristic `2 - n`; and `T(2, 8)` has two components, genus `3` and a
surface with `χ = -6`. -/
theorem two_strand_torus_every_item :
    (∀ n : ℕ, 0 < n →
      (closureLink (toBraidWord (pos (torusWord 1 n)))).k = Nat.gcd 2 n ∧
      (n % 2 = 0 → (closureLink (toBraidWord (pos (torusWord 1 n)))).k = 2) ∧
      (n % 2 = 1 → (closureLink (toBraidWord (pos (torusWord 1 n)))).k = 1) ∧
      (∀ P, HasConway.{0} ⟦closureLink (toBraidWord (pos (torusWord 1 n)))⟧ P ↔ P = conway n) ∧
      (conway n).Monic ∧ (conway n).natDegree = n - 1 ∧
      2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) + Nat.gcd 2 n = n ∧
      (∀ k, n = 2 * k → seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) = k - 1) ∧
      (∀ k, n = 2 * k + 1 → seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) = k) ∧
      (braidSurface (toBraidWord (pos (torusWord 1 n)))).Connected ∧
      (braidSurface (toBraidWord (pos (torusWord 1 n)))).euler = 2 - n ∧
      (2 : ℤ) - n = 2 - 2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) - Nat.gcd 2 n) ∧
    (conway 0 = 0 ∧ conway 1 = 1 ∧ ∀ n, conway (n + 2) = X * conway (n + 1) + conway n) ∧
    conway 8 = X ^ 7 + 6 * X ^ 5 + 10 * X ^ 3 + 4 * X ∧
    (closureLink (toBraidWord (pos (torusWord 1 8)))).k = 2 ∧
    seifertGenus (closureLink (toBraidWord (pos (torusWord 1 8)))) = 3 ∧
    (braidSurface (toBraidWord (pos (torusWord 1 8)))).euler = -6 := by
  have even : ∀ n, n % 2 = 0 → Nat.gcd 2 n = 2 := fun n hn => Nat.gcd_eq_left (Nat.dvd_of_mod_eq_zero hn)
  have odd : ∀ n, n % 2 = 1 → Nat.gcd 2 n = 1 := fun n hn =>
    (Nat.coprime_two_left.2 (Nat.odd_iff.2 hn))
  refine ⟨fun n hn => ?_, ⟨rfl, rfl, fun _ => rfl⟩, conway_eight, ?_, ?_, ?_⟩
  · obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := two_strand_torus hn
    refine ⟨h1, fun h => h1.trans (even n h), fun h => h1.trans (odd n h), h2, h3, h4, h5, fun k hk => ?_,
      fun k hk => ?_, h6, h7, h8⟩
    · rw [even n (by omega)] at h5; omega
    · rw [odd n (by omega)] at h5; omega
  · exact (two_strand_torus (by norm_num : 0 < 8)).1
  · have h := (two_strand_torus (by norm_num : 0 < 8)).2.2.2.2.1
    rw [even 8 rfl] at h; omega
  · exact (two_strand_torus (by norm_num : 0 < 8)).2.2.2.2.2.2.1.trans (by norm_num)

end QOU.MathlibExt.PL.GeomBraid
