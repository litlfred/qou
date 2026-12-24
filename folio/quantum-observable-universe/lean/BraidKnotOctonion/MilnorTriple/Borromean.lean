import BraidKnotOctonion.MilnorTriple.Markov

set_option autoImplicit false

/-!
# The Borromean braid has triple linking number one

The closure of `(σ₀ σ₁⁻¹)³` has three components with all linking numbers zero, and its triple
linking number is `1` or `-1` according to the order of the components, over every commutative
ring. So the invariant is not identically zero.
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier Finset

/-- The braid `(σ₀ σ₁⁻¹)³`. -/
def borromean : Braid 2 := (σ 0 * (σ 1)⁻¹) ^ 3

theorem perm_borromean : perm 2 borromean = 1 := by
  simp only [borromean, map_pow, map_mul, map_inv, perm_σ]
  decide

/-- Its three components, one for each strand. -/
def borromeanComp (p : Fin 3) : Comp borromean := comp borromean p

theorem borromeanComp_injective : Function.Injective borromeanComp := by
  intro p q h
  have := (comp_eq_iff borromean p q).1 h
  rw [perm_borromean] at this
  simpa using this

theorem total_σ_inv {X A : Type*} [AddCommGroup A] {Q : Rack X} (w : Q.Cocycle A) {m : ℕ}
    (i : Fin m) (t : Fin (m + 1) → X) : w.total (σ i)⁻¹ t =
      -w.wt (Rack.uncrossFun Q i t i.castSucc) (Rack.uncrossFun Q i t i.succ) := by
  rw [w.total_inv, show w.col (σ i)⁻¹ t = Rack.uncrossFun Q i t from ?_, w.total_σ]
  conv_lhs => rw [← Rack.cross_uncross (Q := Q) i t, ← w.col_σ]
  exact w.col_inv_col _ _

theorem col_σ_inv {X A : Type*} [AddCommGroup A] {Q : Rack X} (w : Q.Cocycle A) {m : ℕ}
    (i : Fin m) (t : Fin (m + 1) → X) : w.col (σ i)⁻¹ t = Rack.uncrossFun Q i t := by
  conv_lhs => rw [← Rack.cross_uncross (Q := Q) i t, ← w.col_σ]
  exact w.col_inv_col _ _

/-- Over the integers, the labelling that starts at zero closes and has weight `ε`. -/
theorem borromean_int : ∃ r : ℤ, (r = 1 ∨ r = -1) ∧ IsTriple borromean borromeanComp r := by
  let w := tripleCocycle (R := ℤ) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide)
  let t : Fin 3 → Lab ℤ := fun p => (some p, 0)
  have h : w.act 2 borromean (t, 0) = (t, w.total borromean t) ∧
      (w.total borromean t = 1 ∨ w.total borromean t = -1) := by
    have h1 : w.col borromean t = t ∧ (w.total borromean t = 1 ∨ w.total borromean t = -1) := by
      simp only [borromean, pow_succ, pow_zero, one_mul, w.total_mul, w.col_mul, w.total_σ, w.col_σ,
        total_σ_inv, col_σ_inv]
      decide
    exact ⟨by rw [w.act_eq, h1.1, zero_add], h1.2⟩
  refine ⟨_, h.2, t, ⟨fun p => ?_, fun p hp => absurd hp (by simp [t]), ?_⟩, rfl⟩
  · exact ((tag_eq_some borromeanComp_injective _ p).2 rfl).symm
  · rw [← w.col_eq]; exact congrArg Prod.fst h.1

/-- **The Borromean value is a unit over every commutative ring**; the three linking numbers are
zero. -/
theorem borromean_triple (R : Type*) [CommRing R] :
    linkGcd borromean borromeanComp = 0 ∧
      ∃ r : R, (r = 1 ∨ r = -1) ∧ IsTriple borromean borromeanComp r := by
  obtain ⟨r, hr, h⟩ := borromean_int
  constructor
  · have := (linkGcd_cast_eq_zero_iff borromean borromeanComp_injective ℤ).2
      ((exists_labelling_iff borromean borromeanComp_injective).1 (by
        obtain ⟨t, ht, -⟩ := h; exact ⟨t, ht⟩))
    exact_mod_cast this
  · refine ⟨_, ?_, h.map (Int.castRingHom R)⟩
    rcases hr with rfl | rfl <;> simp

end BraidKnotOctonion.MilnorTriple
