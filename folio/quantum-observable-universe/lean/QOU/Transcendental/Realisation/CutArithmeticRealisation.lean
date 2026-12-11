import QOU.Core.CutArithmetic
import QOU.Transcendental.Realisation.CutRealisation

/-!
# QOU.Transcendental.Realisation.CutArithmeticRealisation — cut arithmetic realises to real arithmetic

Bean `qou-tnz2`. The real point of a sum, product or monotone image of located
cuts is the sum, product or image of the real points:

* `realise_add`: `realise (add c d) = realise c + realise d`;
* `realise_mulPos`: `realise (mulPos c d) = realise c * realise d`;
* `realise_map`: if `G : ℝ → ℝ` is monotone and `G q` is the real point of
  `F.f q` for every rational `q`, then `realise (map F c) = G (realise c)`.
  (Continuity is not needed here; it enters only through the modulus that
  makes `map F c` located.)

Archimedean step: T2 exists_unique_real

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.CutArithmeticRealisation

open QOU.Core.LawvereCut QOU.Core.CutArithmetic QOU.Core.CutArithmetic.Cut
open QOU.Transcendental.Realisation.CutRealisation

theorem realise_eq_of_realPoint (c : Cut ℚ) (hc : c.Located) {x : ℝ} (hx : RealPoint c x) :
    realise c hc = x :=
  (exists_unique_real c hc).unique (realise_spec c hc) hx

theorem realise_add (c d : Cut ℚ) (hc : c.Located) (hd : d.Located) :
    realise (add c d) (add_located hc hd) = realise c hc + realise d hd := by
  apply realise_eq_of_realPoint
  have sc := realise_spec c hc
  have sd := realise_spec d hd
  constructor
  · rintro r ⟨a, b, ha, hb, hr⟩
    have h1 := sc.1 a ha; have h2 := sd.1 b hb
    have : (r : ℝ) ≤ a + b := by exact_mod_cast hr
    linarith
  · rintro r ⟨a, b, ha, hb, hr⟩
    have h1 := sc.2 a ha; have h2 := sd.2 b hb
    have : ((a : ℝ) + b) ≤ r := by exact_mod_cast hr
    linarith

theorem realise_mulPos (c d : Cut ℚ) (hc : c.Located) (hd : d.Located) (hcp : Pos c)
    (hdp : Pos d) :
    realise (mulPos c d) (mulPos_located hc hd hcp hdp) = realise c hc * realise d hd := by
  apply realise_eq_of_realPoint
  have sc := realise_spec c hc
  have sd := realise_spec d hd
  obtain ⟨p, hp, hp0⟩ := hcp
  obtain ⟨q, hq, hq0⟩ := hdp
  have hx : (0 : ℝ) < realise c hc := lt_of_lt_of_le (by exact_mod_cast hp0) (sc.1 p hp)
  have hy : (0 : ℝ) < realise d hd := lt_of_lt_of_le (by exact_mod_cast hq0) (sd.1 q hq)
  constructor
  · rintro r ⟨a, b, ha, hb, ha0, hb0, hr⟩
    have h1 := sc.1 a ha; have h2 := sd.1 b hb
    have : (r : ℝ) ≤ a * b := by exact_mod_cast hr
    have : (a : ℝ) * b ≤ realise c hc * realise d hd :=
      mul_le_mul h1 h2 (by exact_mod_cast hb0.le) hx.le
    linarith
  · rintro r ⟨a, b, ha, hb, ha0, hb0, hr⟩
    have h1 := sc.2 a ha; have h2 := sd.2 b hb
    have : ((a : ℝ) * b) ≤ r := by exact_mod_cast hr
    have : realise c hc * realise d hd ≤ (a : ℝ) * b :=
      mul_le_mul h1 h2 hy.le (by exact_mod_cast ha0.le)
    linarith

theorem realise_map (F : MonoCutFamily) (c : Cut ℚ) (hc : c.Located) (hF : F.Modulus c)
    (G : ℝ → ℝ) (hG : Monotone G) (hGF : ∀ q : ℚ, RealPoint (F.f q) (G q)) :
    realise (map F c) (map_located F c hF) = G (realise c hc) := by
  apply realise_eq_of_realPoint
  have sc := realise_spec c hc
  constructor
  · rintro r ⟨a, ha, hr⟩
    exact ((hGF a).1 r hr).trans (hG (sc.1 a ha))
  · rintro s ⟨b, hb, hs⟩
    exact (hG (sc.2 b hb)).trans ((hGF b).2 s hs)

end QOU.Transcendental.Realisation.CutArithmeticRealisation
