/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.TensorEmbeddingGL

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Kohno assembly for `𝔤𝔩_d`: the algebraic part, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KohnoAssemblyGL`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the base-point match with the
KZ side, the continuity in the coupling and the assembly at complex couplings.

* `permRepN`, `permRepN_apply`: the permutation representation of `S_k` on `V^{⊗k}`, `V = R^d`.
* `rCheckN_one_apply`: at `q = 1` Jimbo's `𝔤𝔩_d` `Ř` is the flip.
* `rCheckN_map`, `embedPairN_map`, `strandBraidN_map`: the Jimbo generator commutes with any
  ring map of coefficients.
* `strandBraidN_quad`: the Hecke quadratic, for `q * qi = 1` in a commutative ring (restated
  from a field with `q ≠ 0`, `qi = q⁻¹`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoAssemblyGL

open QOU.IwahoriHecke.TensorEmbedGL

variable {d : ℕ}

section Perm

variable {R : Type*} [CommRing R] {k : ℕ}

/-- The permutation representation of `S_k` on `V^{⊗k}`, `V = R^d`, in the coordinate model
`(Fin k → Fin d) → R`: `permRepN σ a b = 1` iff `b = a ∘ σ`. -/
def permRepN : Equiv.Perm (Fin k) →* Matrix (Fin k → Fin d) (Fin k → Fin d) R where
  toFun σ := Matrix.of fun a b => if b = a ∘ σ then 1 else 0
  map_one' := by
    ext a b
    simp only [Equiv.Perm.coe_one, Function.comp_id, Matrix.of_apply, Matrix.one_apply]
    simp only [eq_comm]
  map_mul' σ τ := by
    ext a b
    simp only [Matrix.of_apply, Matrix.mul_apply, Equiv.Perm.coe_mul, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_eq_single (a ∘ σ)]
    · simp only [Function.comp_assoc, if_true]
      try (split_ifs with h <;> simp [h])
    · intro c _ hc; simp [hc]
    · simp

theorem permRepN_apply (σ : Equiv.Perm (Fin k)) (a b : Fin k → Fin d) :
    (permRepN σ : Matrix _ _ R) a b = if b = a ∘ σ then 1 else 0 := rfl

/-- At `q = 1` Jimbo's `𝔤𝔩_d` `Ř` is the flip `e_x ⊗ e_y ↦ e_y ⊗ e_x`. -/
theorem rCheckN_one_apply (a b : Fin d × Fin d) :
    rCheckN (1 : R) 1 a b = if a = (b.2, b.1) then 1 else 0 := by
  rw [rCheckN_apply, sub_self]
  by_cases hab : a = b
  · subst hab
    by_cases h : a.1 = a.2
    · simp [h]
      intro hne
      exact absurd (Prod.ext (x := a) (y := (a.2, a.2)) h rfl) hne
    · have : a ≠ (a.2, a.1) := fun e => h (congrArg Prod.fst e)
      simp [h, this]
  · rw [if_neg hab]

end Perm

section JimboFamily

variable {R S : Type*} [CommRing R] [CommRing S]

theorem rCheckN_map (f : R →+* S) (q qi : R) :
    (rCheckN (d := d) q qi).map f = rCheckN (f q) (f qi) := by
  ext a b
  simp only [Matrix.map_apply, rCheckN_apply]
  split_ifs <;> simp

theorem embedPairN_map (f : R →+* S) {n : ℕ} (i j : Fin n)
    (M : Matrix (Fin d × Fin d) (Fin d × Fin d) R) :
    (embedPair i j M).map f = embedPair i j (M.map f) := by
  ext a b
  simp only [Matrix.map_apply, embedPair_apply]
  split_ifs <;> simp

/-- The `𝔤𝔩_d` Jimbo generator commutes with change of coefficients. -/
theorem strandBraidN_map (f : R →+* S) {m : ℕ} (q qi : R) (j : Fin m) :
    (strandBraid (d := d) q qi j).map f = strandBraid (f q) (f qi) j := by
  simp only [strandBraid, braidAt, embedPairN_map, rCheckN_map]

/-- **The Hecke quadratic of the `𝔤𝔩_d` Jimbo generator**, over any commutative ring, for
`q * qi = 1`. -/
theorem strandBraidN_quad {m : ℕ} {q qi : R} (hq : q * qi = 1) (j : Fin m) :
    strandBraid (d := d) q qi j * strandBraid q qi j =
      (q - qi) • strandBraid q qi j + (q * qi) • (1 : Matrix (Fin (m + 1) → Fin d) _ R) := by
  have h := isHeckeGenerator_braidAt (R := R) (d := d) q qi (i := j.castSucc) (j := j.succ)
    (by simp [Fin.ext_iff]) hq
  have h' : strandBraid (d := d) q qi j * strandBraid q qi j =
      algebraMap R _ (q - qi) * strandBraid q qi j + 1 := h
  rw [h', hq, one_smul, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]

end JimboFamily

end QOU.Mass.KohnoAssemblyGL
