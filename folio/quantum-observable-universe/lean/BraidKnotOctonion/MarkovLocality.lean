import BraidKnotOctonion.MarkovTraceGramDeterminant

/-!
# Markov locality of a single crossing

`markov_locality_every_item`: for a unit `q` of a commutative ring and any `z` there is exactly one
Markov trace `T` on the tower of Hecke algebras with parameter `z`, and it changes by the factor `z`
when the last strand is added with a crossing `σ_n`, and by `z - (q - q⁻¹)` when it is added with `σ_n⁻¹`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MarkovLocality

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.MarkovTraceGram

/-- The inverse of the last generator is `σ - (q - q⁻¹)`, on both sides. -/
theorem sub_inverse {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (n : ℕ) (i : Fin n) :
    Hecke.σ R q qi n i * (Hecke.σ R q qi n i - (q - qi) • 1) = 1 ∧
      (Hecke.σ R q qi n i - (q - qi) • 1) * Hecke.σ R q qi n i = 1 := by
  have h := Hecke.σ_quadratic R q qi n i
  constructor
  · rw [mul_sub, h]; simp [hq]
  · rw [sub_mul, h]; simp [hq]

/-- **`prop:trace-locality-meets-gs-non-locality`**, every item. -/
theorem markov_locality_every_item {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (z : R) :
    ∃ T : MarkovTraceFamily R q qi z,
      (∀ (S : MarkovTraceFamily R q qi z) (n : ℕ) (x : Hecke R q qi n), S.tr n x = T.tr n x) ∧
      ∀ n : ℕ, ∃ s : (Hecke R q qi (n + 1))ˣ, (s : Hecke R q qi (n + 1)) = Hecke.σ R q qi (n + 1) (Fin.last n) ∧
        ∀ x : Hecke R q qi n,
          T.tr (n + 1) (HeckeInclusion.heckeIncl R q qi n x * s) = z * T.tr n x ∧
          T.tr (n + 1) (HeckeInclusion.heckeIncl R q qi n x * ((s⁻¹ : (Hecke R q qi (n + 1))ˣ) :
            Hecke R q qi (n + 1))) = (z - (q - qi)) * T.tr n x := by
  obtain ⟨T, hT, -⟩ := markov_trace_gram (z := z) hq
  refine ⟨T, hT, fun n => ⟨⟨Hecke.σ R q qi (n + 1) (Fin.last n), _, (sub_inverse hq (n + 1) (Fin.last n)).1,
    (sub_inverse hq (n + 1) (Fin.last n)).2⟩, rfl, fun x => ⟨T.tr_markov n x, ?_⟩⟩⟩
  change T.tr (n + 1) (_ * (Hecke.σ R q qi (n + 1) (Fin.last n) - (q - qi) • 1)) = _
  simp only [mul_sub, mul_smul_comm, mul_one, map_sub, map_smul, T.tr_markov, T.tr_incl, smul_eq_mul]
  ring

end QOU.SchurWeyl.MarkovLocality
