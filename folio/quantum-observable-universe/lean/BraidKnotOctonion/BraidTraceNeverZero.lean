import BraidKnotOctonion.MassClassRingHom
import Mathlib.Algebra.CharZero.Defs

/-!
# The Markov trace of a braid is never zero

At `q = 1` the braiding of two strands is the exchange of two tensor factors. The operator of a braid
is then a permutation of the basis states, and its trace is the number of states that the permutation
fixes. A constant state is always fixed, so this number is not zero. A trace that vanished in the
ground ring would vanish at `q = 1` as well. So no braid has trace zero (`braidTrace_ne_zero`) and no
braid class has mass zero (`massClass_ne_zero`), whatever link it closes to.
-/

set_option autoImplicit false

namespace QOU.Torsion.BraidTraceNeverZero

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.QuantumTrace
open QOU.IwahoriHecke.RMatrix QOU.MathlibExt.SkeinRelation
open QOU.IwahoriHecke.JonesNormalisation QOU.IwahoriHecke.BraidGroup
open QOU.Torsion.MassTraceMarkov QOU.Torsion.MassTraceMarkovClass QOU.Torsion.MassClassRingHom

variable {S : Type*} [CommRing S] {m : ℕ}

/-- The operator that permutes the tensor factors by `σ`. -/
def permOp (σ : Equiv.Perm (Fin (m + 1))) :
    Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) S :=
  Matrix.of fun f g => if f = g ∘ σ then 1 else 0

theorem permOp_one : (permOp 1 : Matrix (Fin (m + 1) → Fin 2) _ S) = 1 := by
  ext f g
  simp [permOp, Matrix.one_apply]

theorem permOp_mul (σ τ : Equiv.Perm (Fin (m + 1))) :
    (permOp σ * permOp τ : Matrix (Fin (m + 1) → Fin 2) _ S) = permOp (τ * σ) := by
  ext f g
  simp only [permOp, Matrix.mul_apply, Matrix.of_apply, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq' Finset.univ (g ∘ τ)]
  simp [Equiv.Perm.coe_mul, Function.comp_assoc]

/-- At `q = 1` the braiding of strand `a` exchanges two neighbouring tensor factors. -/
theorem strandBraid_one (a : Fin m) :
    (strandBraid 1 1 a : Matrix _ _ S) = permOp (Equiv.swap a.castSucc a.succ) := by
  have hne : a.castSucc ≠ a.succ := by simp [Fin.ext_iff]
  ext f g
  have key : f = g ∘ Equiv.swap a.castSucc a.succ ↔
      (∀ k, k ≠ a.castSucc → k ≠ a.succ → f k = g k) ∧
        f a.castSucc = g a.succ ∧ f a.succ = g a.castSucc := by
    constructor
    · rintro rfl
      exact ⟨fun k h1 h2 => by simp [Equiv.swap_apply_of_ne_of_ne h1 h2], by simp, by simp⟩
    · rintro ⟨h, h1, h2⟩
      funext k
      by_cases hk : k = a.castSucc
      · subst hk; simpa using h1
      by_cases hk' : k = a.succ
      · subst hk'; simpa using h2
      · simpa [Equiv.swap_apply_of_ne_of_ne hk hk'] using h k hk hk'
  simp only [strandBraid, braidAt, embedPair_apply, rCheck_apply, permOp, Matrix.of_apply, key,
    ite_and, Prod.mk.injEq]
  split_ifs <;> simp_all

/-- At `q = 1` the operator of a word permutes the tensor factors. -/
theorem hol_one (ℓs : List (Fin m × Bool)) :
    ∃ σ : Equiv.Perm (Fin (m + 1)), (hol 1 1 ℓs : Matrix _ _ S) = permOp σ := by
  induction ℓs with
  | nil => exact ⟨1, by simp [permOp_one]⟩
  | cons ℓ ℓs ih =>
    obtain ⟨σ, hσ⟩ := ih
    refine ⟨σ * Equiv.swap ℓ.1.castSucc ℓ.1.succ, ?_⟩
    have ht : (transport 1 1 ℓ : Matrix _ _ S) = strandBraid 1 1 ℓ.1 := by
      unfold transport
      split_ifs <;> simp [negCrossing]
    rw [hol_cons, hσ, ht, strandBraid_one, permOp_mul]

/-- The trace of a permutation of the factors counts the fixed states, and there is at least one. -/
theorem trace_permOp (σ : Equiv.Perm (Fin (m + 1))) :
    ∃ N : ℕ, 0 < N ∧ Matrix.trace (permOp σ : Matrix (Fin (m + 1) → Fin 2) _ S) = N := by
  refine ⟨(Finset.univ.filter fun f : Fin (m + 1) → Fin 2 => f = f ∘ σ).card,
    Finset.card_pos.mpr ⟨fun _ => 0, by simp [funext_iff]⟩, ?_⟩
  simp [Matrix.trace, permOp, Finset.sum_boole]

variable {R : Type*} [CommRing R] (q qi wi : R)

/-- **The trace of a braid is never zero.** `R` is a ground ring that can be evaluated at `q = 1` in
characteristic zero. -/
theorem braidTrace_ne_zero [CharZero S] (φ : R →+* S) (hφ : φ q = 1) (hqi : q * qi = 1)
    (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2)
    (β : BraidGroupN m) : braidTrace q qi hqi w wi β ≠ 0 := by
  obtain ⟨ℓs, rfl⟩ := exists_wordBraid β
  intro h
  have hφi : φ qi = 1 := by
    have := congrArg φ hqi
    rwa [map_mul, hφ, one_mul, map_one] at this
  have hsw : (siteWeight (φ ∘ w) : Matrix (Fin (m + 1) → Fin 2) _ S) = 1 := by
    have : φ ∘ w = fun _ => 1 := by
      funext i
      fin_cases i <;> simp [h0, h1, hφ]
    rw [this]
    simp [siteWeight]
  obtain ⟨σ, hσ⟩ := hol_one (S := S) ℓs
  obtain ⟨N, hN, htr⟩ := trace_permOp (S := S) σ
  have h2 : (2 : S) * φ wi = 1 := by
    have := congrArg φ hw
    rw [map_mul, map_add, map_pow, hφ, map_one, one_pow] at this
    rwa [← one_add_one_eq_two]
  have e := congrArg φ h
  rw [braidTrace_wordBraid, map_mul, map_pow, trace_map, (φ.mapMatrix).map_mul, siteWeight_map,
    hol_map, hsw, one_mul, hφ, hφi, hσ, htr, map_zero] at e
  have : (N : S) = 0 := by
    have e' : (2 : S) ^ (m + 1) * (φ wi ^ (m + 1) * N) = 0 := by rw [e, mul_zero]
    rwa [← mul_assoc, ← mul_pow, h2, one_pow, one_mul] at e'
  exact hN.ne' (by exact_mod_cast this)

/-- **The mass of a braid class is never zero.** -/
theorem massClass_ne_zero [CharZero S] (φ : R →+* S) (hφ : φ q = 1) (hqi : q * qi = 1)
    (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2)
    (c : BraidClass) : massClass q qi wi hqi w hw h0 h1 c ≠ 0 := by
  obtain ⟨m, ℓs, rfl⟩ := exists_word_of_braidClass c
  intro h
  rw [massClass_classOf, jonesFn, mul_assoc] at h
  rw [Units.mul_right_eq_zero, Units.mul_right_eq_zero] at h
  exact braidTrace_ne_zero q qi wi φ hφ hqi w hw h0 h1 _ h

end QOU.Torsion.BraidTraceNeverZero
