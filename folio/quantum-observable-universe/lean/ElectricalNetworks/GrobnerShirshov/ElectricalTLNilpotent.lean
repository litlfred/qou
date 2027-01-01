import ElectricalNetworks.NonabelianKron
import ElectricalNetworks.GrobnerShirshov.ElectricalTL

/-!
# The two electrical braid relations are one

`MathlibExt.Electrical.electrical_braid` (nilpotent realisation, `e² = f² = 0`) and
`QOU.GrobnerShirshov.ElectricalTL.electrical_starTriangle` (Temperley–Lieb realisation at loop
value `d = 0`) state the Lam–Pylyavskyy relation under the same hypotheses: a `TLPair 0 e f` is
exactly a nilpotent pair with `efe = e`, `fef = f`. The sign convention `e' = −e` sends
`TLPair d` to `TLPair (−d)` and `u_e(t)` to `u_{e'}(−t)`, so at `d = 0` it only reverses the
signs of the three parameters.
-/

namespace QOU.GrobnerShirshov.ElectricalTL

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- A loop-value-zero Temperley–Lieb pair is the nilpotent electrical pair. -/
theorem tlPair_zero_iff (e f : A) :
    TLPair (0 : K) e f ↔ e * e = 0 ∧ f * f = 0 ∧ e * f * e = e ∧ f * e * f = f := by
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by simpa using h1, by simpa using h2, h3, h4⟩
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by simpa using h1, by simpa using h2, h3, h4⟩

/-- **Sign convention `e' = −e`.** Negating both generators changes the loop value `d` to `−d`. -/
theorem tlPair_neg {d : K} {e f : A} (h : TLPair d e f) : TLPair (-d) (-e) (-f) where
  sq₁ := by rw [neg_mul_neg, h.sq₁, neg_smul, smul_neg, neg_neg]
  sq₂ := by rw [neg_mul_neg, h.sq₂, neg_smul, smul_neg, neg_neg]
  b₁ := by rw [neg_mul_neg, mul_neg, h.b₁]
  b₂ := by rw [neg_mul_neg, mul_neg, h.b₂]

theorem u_neg (t : K) (e : A) : u t (-e) = u (-t) e := by simp [u]

/-- The Temperley–Lieb star–triangle at `d = 0` is `electrical_braid`: the same identity, proved
from the nilpotent relations. -/
theorem electrical_starTriangle_of_braid {e f : A} (h : TLPair (0 : K) e f) (a b c Si : K)
    (hS : (a + c + a * b * c) * Si = 1) :
    u a e * u b f * u c e = u (b * c * Si) f * u (a + c + a * b * c) e * u (a * b * Si) f := by
  obtain ⟨h1, h2, h3, h4⟩ := (tlPair_zero_iff (K := K) e f).1 h
  exact MathlibExt.Electrical.electrical_braid e f h1 h2 h3 h4 a b c Si hS

end QOU.GrobnerShirshov.ElectricalTL
