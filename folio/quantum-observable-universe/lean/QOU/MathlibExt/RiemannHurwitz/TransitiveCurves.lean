import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder120
import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60Bring

/-!
# Curves whose Weierstrass points are permuted transitively

`transitive_curves`: let `E` be the function field of a curve of genus `g ≥ 3` over an
algebraically closed field of characteristic zero, with exactly `g³ - g` Weierstrass points, which
a finite group `G` of automorphisms permutes transitively. Then

* `g = 3` and `G ≅ S₄`, or
* `g = 3` and the curve is Klein's quartic, or
* `g = 4` and the curve is Bring's curve.

For `g = 4` the group has 60 or 120 elements; the case of 60 elements is `Order60.exists_isBring`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Theorem 3.4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- **Transitive groups on `g³ - g` Weierstrass points: the curves.** -/
theorem transitive_curves (hg : 3 ≤ genus k E)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (G : Subgroup (E ≃ₐ[k] E)) [Finite G]
    (htrans : ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
      ∃ σ ∈ G, ν' = fun f => ν (σ f)) :
    (genus k E = 3 ∧ Nonempty (G ≃* Equiv.Perm (Fin 4))) ∨
      (genus k E = 3 ∧ ∃ u v : E, IsKlein k u v) ∨
      (genus k E = 4 ∧ ∃ x t : E, IsBringModel k x t) := by
  obtain ⟨e, m, h⟩ := exists_type hg hcard G htrans
  have hG := h.card
  rcases h.cases₁ with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · exact .inl ⟨h1, h.mulEquiv_perm_four hcard h1 h2 h3⟩
  · refine .inr (.inl ⟨h1, exists_isKlein_of_card h1 hcard G ?_⟩)
    rw [hG, h1, h2]; norm_num
  · subst h2 h3
    refine .inr (.inr ⟨h1, ?_⟩)
    have h60 : Nat.card G = 60 := by rw [hG, h1]; norm_num
    obtain ⟨z, hz⟩ := Order60.exists_isBring h1 h60 (fun ν => by
        have := h.mem ν
        simp only [List.mem_cons, List.not_mem_nil, or_false] at this
        omega) (by
        have := h.count 2 le_rfl
        rw [h60, show List.count 2 [2, 5, 5] = 1 by decide, one_mul] at this
        change {ν : curvePoints k E | Nat.card (stabilizer G ν) = 2}.ncard = 30
        omega)
    obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
    obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ (by norm_num) (by norm_num)
    exact ⟨x, t, hm⟩
  · subst h2 h3
    exact .inr (.inr ⟨h1, h.exists_isBringModel h1 hcard⟩)
  · exact (h.not_genus_six hcard h1 h2 h3).elim

end RiemannRoch
