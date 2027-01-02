/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BraidThreeDimThree.NormalForm

/-!
# A crossing with a quadratic relation gives no irreducible three-dimensional braid representation

If `a b a = b a b` on a 3-dimensional space over a field (a commutative ring with `IsField`) and `a` satisfies a quadratic relation `(a - λ)(a - μ) = 0` (a Hecke-type
crossing, two eigenvalues), then the pair `(a, b)` has a common eigenvector, so it is reducible. Classical (an irreducible
representation of the Hecke algebra `H₃` has dimension at most `2`); this file gives the short direct proof used in the corpus.

Method: `range (a - μ) ≤ ker (a - λ)` and rank–nullity give `dim ker (a - λ) + dim ker (a - μ) ≥ 3`, so some eigenspace `K`
of `a` has dimension at least `2`. The braid relation makes `b` conjugate to `a` by `g = a b`, so `g K` is an eigenspace of
`b` for the same eigenvalue; two planes in a 3-dimensional space meet in a line, which both maps fix.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

open Module

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V] [Module.Finite k V]

/-- The eigenspace `ker (a - ν)`. -/
def eig (a : V ≃ₗ[k] V) (ν : k) : Submodule k V := LinearMap.ker ((a : V →ₗ[k] V) - ν • LinearMap.id)

omit [Module.Finite k V] in
theorem mem_eig {a : V ≃ₗ[k] V} {ν : k} {v : V} : v ∈ eig a ν ↔ a v = ν • v := by
  simp [eig, sub_eq_zero]

/-- Some eigenspace of a quadratic `a` has dimension at least `2`. -/
theorem exists_big_eig (hk : IsField k) (hV : finrank k V = 3) {a : V ≃ₗ[k] V} {l m : k}
    (hq : ∀ v, a (a v) - (l + m) • a v + (l * m) • v = 0) : ∃ ν, 2 ≤ finrank k (eig a ν) := by
  letI := hk.toField
  let f : V →ₗ[k] V := (a : V →ₗ[k] V) - m • LinearMap.id
  have hrange : LinearMap.range f ≤ eig a l := by
    rintro _ ⟨v, rfl⟩
    rw [mem_eig]
    have := hq v
    simp only [f, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, LinearEquiv.coe_coe, map_sub,
      map_smul]
    rw [smul_sub, smul_smul]
    rw [← sub_eq_zero]
    rw [show a (a v) - m • a v - (l • a v - (l * m) • v) = a (a v) - (l + m) • a v + (l * m) • v by
      rw [add_smul]; abel]
    exact this
  have h1 := LinearMap.finrank_range_add_finrank_ker f
  have h2 := Submodule.finrank_mono hrange
  have hker : LinearMap.ker f = eig a m := rfl
  rw [hker, hV] at h1
  by_cases h : 2 ≤ finrank k (eig a l)
  · exact ⟨l, h⟩
  · exact ⟨m, by omega⟩

/-- **No irreducible three-dimensional braid representation from a quadratic crossing.** -/
theorem not_irreducible_of_quadratic (hk : IsField k) (hV : finrank k V = 3) {a b : V ≃ₗ[k] V} (hab : a * b * a = b * a * b) {l m : k}
    (hq : ∀ v, a (a v) - (l + m) • a v + (l * m) • v = 0) : ¬ IsIrreduciblePair a b := by
  letI := hk.toField
  intro hirr
  obtain ⟨ν, hν⟩ := exists_big_eig hk hV hq
  let g : V ≃ₗ[k] V := a * b
  have hbg : ∀ v, b (g v) = g (a v) := fun v => by
    have := congrArg (fun h : V ≃ₗ[k] V => h v) hab
    simpa [g, LinearEquiv.mul_apply] using this.symm
  have hmap : (eig a ν).map (g : V →ₗ[k] V) ≤ eig b ν := by
    rintro _ ⟨v, hv, rfl⟩
    rw [SetLike.mem_coe, mem_eig] at hv
    rw [mem_eig]
    simp only [LinearEquiv.coe_coe]
    rw [hbg, hv, map_smul]
  have hgdim : finrank k ((eig a ν).map (g : V →ₗ[k] V)) = finrank k (eig a ν) :=
    LinearEquiv.finrank_map_eq g (eig a ν)
  have hb2 : 2 ≤ finrank k (eig b ν) := le_trans (by rw [hgdim]; exact hν) (Submodule.finrank_mono hmap)
  have hsum := Submodule.finrank_sup_add_finrank_inf_eq (eig a ν) (eig b ν)
  have hsup : finrank k ↥(eig a ν ⊔ eig b ν) ≤ 3 := hV ▸ Submodule.finrank_le _
  have hinf : 1 ≤ finrank k ↥(eig a ν ⊓ eig b ν) := by omega
  have hne : eig a ν ⊓ eig b ν ≠ ⊥ := fun h0 => by rw [h0, finrank_bot] at hinf; omega
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  have hva : a v = ν • v := mem_eig.1 (Submodule.mem_inf.1 hv).1
  have hvb : b v = ν • v := mem_eig.1 (Submodule.mem_inf.1 hv).2
  have inv : ∀ h : V ≃ₗ[k] V, h v = ν • v → ∀ x ∈ Submodule.span k {v}, h x ∈ Submodule.span k {v} := by
    intro h hh x hx
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hx
    rw [map_smul, hh, smul_smul]
    exact Submodule.mem_span_singleton.2 ⟨c * ν, rfl⟩
  rcases hirr _ (inv a hva) (inv b hvb) with h0 | h0
  · exact hv0 ((Submodule.span_singleton_eq_bot).1 h0)
  · have := finrank_span_singleton (K := k) hv0
    rw [h0, finrank_top, hV] at this
    omega

end MathlibExt.BraidThreeDimThree
