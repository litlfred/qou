/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.CompositionCosetSum
import HeckeTemperleyLieb.MathasYoungEigen
import HeckeTemperleyLieb.TrivialCentralIdempotent

/-!
# The Murphy symmetriser on a fixed vector, and the Poincaré polynomial of a Young subgroup

Step 1 of the ring-level Specht form (issue #20185). Let `c` be a composition of `n + 1`, `S_c`
its Young subgroup and `x_c = Σ_{w ∈ S_c} T_w` Murphy's symmetriser in `H_{n+1}(q)`, over any
commutative ring. Put `P_c(q) = Σ_{w ∈ S_c} q^{ℓ(w)}`, the Poincaré polynomial of `S_c`.

* `Tw_smul_of_eigen`: if every in-block generator `T_i` acts on a vector `f` of an `H`-module by
  `q`, then `T_w f = q^{ℓ(w)} f` for every `w ∈ S_c`. The induction is the one of Mathas'
  Lemma 3.2 (`CompositionMurphy.xComp_mul_Tw`), on the left: a non-identity `w ∈ S_c` has a
  descent `i` inside a block, `T_w = T_i T_v` with `ℓ(v) = ℓ(w) − 1`.
* `xComp_smul_of_eigen`: hence `x_c f = P_c(q) f`.
* `poincare_eq_mul`: `P(q) = (Σ_{e ∈ D_c} q^{ℓ(e)}) · P_c(q)`, where `P` is the Poincaré
  polynomial of `S_{n+1}` and `D_c` the minimal left coset representatives. Every `w` is `e v` for
  exactly one pair `e ∈ D_c`, `v ∈ S_c` (Mathas, Proposition 3.3), and `ℓ(e v) = ℓ(e) + ℓ(v)`.
* `isUnit_poincareComp`: so `P_c(q)` is a unit whenever `P(q) = [1]_q [2]_q ⋯ [n+1]_q` is.

Ring-first: any commutative ring, no division.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Lemma 3.2 and Proposition 3.3
-/

namespace QOU.BraidKnot.MurphyPoincareYoung

open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionMinimal
open QOU.BraidKnot.CompositionMurphy QOU.BraidKnot.CompositionCosetSum QOU.BraidKnot.HeckeMurphy
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis Equiv
open QOU.Hecke.IwahoriHecke (σ)

variable (K : Type*) [CommRing K] (q : K) {n : ℕ}

/-- **The Poincaré polynomial of the Young subgroup** `S_c`, at `q`. -/
noncomputable def poincareComp (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] : K :=
  ∑ v ∈ ({w | w ∈ youngOfComp c} : Finset (Perm (Fin (n + 1)))),
    q ^ (permCoxeterSystem n).length v

section Fixed

variable {M : Type*} [AddCommGroup M] [Module K M] [Module (QOU.Hecke.IwahoriHecke K q n) M]
  [IsScalarTower K (QOU.Hecke.IwahoriHecke K q n) M]

/-- **`T_w f = q^{ℓ(w)} f` on a vector fixed up to `q` by the in-block generators.** -/
theorem Tw_smul_of_eigen (c : Composition (n + 1)) (f : M)
    (hf : ∀ i : Fin n, c.index i.castSucc = c.index i.succ → σ K q n i • f = q • f) :
    ∀ w ∈ youngOfComp c, Tw K q n w • f = q ^ (permCoxeterSystem n).length w • f := by
  suffices h : ∀ L, ∀ w ∈ youngOfComp c, (permCoxeterSystem n).length w = L →
      Tw K q n w • f = q ^ L • f from fun w hw => h _ w hw rfl
  intro L
  induction L with
  | zero =>
    intro w _ hL
    rw [(permCoxeterSystem n).length_eq_zero_iff.mp hL, Tw_one, one_smul, pow_zero, one_smul]
  | succ L ih =>
    intro w hw hL
    have hw1 : w ≠ 1 := by
      rintro rfl; rw [(permCoxeterSystem n).length_one] at hL; omega
    obtain ⟨i, hi⟩ : ∃ i : Fin n, ¬ w i.castSucc < w i.succ := by
      by_contra hcon; push_neg at hcon; exact hw1 (eq_one_of_no_descent w hcon)
    have hdesc : w i.succ < w i.castSucc :=
      lt_of_le_of_ne (not_lt.mp hi) (fun h => Fin.castSucc_lt_succ (i := i) |>.ne (w.injective h.symm))
    have hblock := descent_same_block c hw hdesc
    set v := w * sw i with hv
    have hvw : v * sw i = w := by rw [hv, mul_assoc, Equiv.swap_mul_self, mul_one]
    have hvasc : v i.castSucc < v i.succ := by
      simp only [hv, Perm.mul_apply, sw, Equiv.swap_apply_left, Equiv.swap_apply_right]
      exact hdesc
    have hlen : (permCoxeterSystem n).length v = L := by
      have := (QOU.Hecke.Inversions.length_mul_swap_eq_succ_iff v i).mpr hvasc
      rw [show v * Equiv.swap i.castSucc i.succ = w from hvw, hL] at this
      omega
    have hsi : sw i ∈ youngOfComp c := mem_youngOfComp_sw.mpr hblock
    have hvmem : v ∈ youngOfComp c := (youngOfComp c).mul_mem hw hsi
    have hT : Tw K q n w = σ K q n i * Tw K q n v := by
      rw [σ_mul_Tw_of_lt K q n i v hvasc, hvw]
    rw [hT, mul_smul, ih v hvmem hlen, smul_comm, hf i hblock, smul_smul, pow_succ]

/-- **`x_c f = P_c(q) f`** on a vector fixed up to `q` by the in-block generators. -/
theorem xComp_smul_of_eigen (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    (f : M) (hf : ∀ i : Fin n, c.index i.castSucc = c.index i.succ → σ K q n i • f = q • f) :
    xComp K q c • f = poincareComp K q c • f := by
  rw [xComp, murphySum, poincareComp, Finset.sum_smul, Finset.sum_smul]
  refine Finset.sum_congr rfl fun w hw => ?_
  exact Tw_smul_of_eigen K q c f hf w (by simpa using hw)

end Fixed

/-! ### The Poincaré polynomial of `S_c` divides that of `S_{n+1}` -/

instance decIsDistinguishedL (c : Composition (n + 1)) : DecidablePred (IsDistinguishedL c) :=
  fun e => by unfold IsDistinguishedL IsDistinguished; infer_instance

/-- **`P(q) = (Σ_{e ∈ D_c} q^{ℓ(e)}) · P_c(q)`.** -/
theorem poincare_eq_mul (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] :
    QOU.BraidKnot.TrivialCentralIdempotent.poincare K q n
      = (∑ e ∈ ({e | IsDistinguishedL c e} : Finset (Perm (Fin (n + 1)))),
          q ^ (permCoxeterSystem n).length e) * poincareComp K q c := by
  rw [poincareComp, Finset.sum_mul_sum, ← Finset.sum_product']
  symm
  refine Finset.sum_bij (fun p _ => p.1 * p.2) (fun _ _ => Finset.mem_univ _) ?_ ?_ ?_
  · rintro ⟨e₁, v₁⟩ h₁ ⟨e₂, v₂⟩ h₂ heq
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at h₁ h₂
    change e₁ * v₁ = e₂ * v₂ at heq
    have hmem : e₂⁻¹ * e₁ ∈ youngOfComp c := by
      have : e₂⁻¹ * e₁ = v₂ * v₁⁻¹ := by
        rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← heq, mul_inv_cancel_right]
      rw [this]
      exact (youngOfComp c).mul_mem h₂.2 ((youngOfComp c).inv_mem h₁.2)
    have he := eq_of_mul_mem h₁.1 h₂.1 hmem
    subst he
    simp only [mul_right_inj] at heq
    rw [heq]
  · intro w _
    obtain ⟨e, ⟨he, hem⟩, -⟩ := existsUnique_isDistinguishedL c w
    refine ⟨(e, e⁻¹ * w), ?_, by simp⟩
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and]
    refine ⟨he, ?_⟩
    have := (youngOfComp c).inv_mem hem
    simpa [mul_inv_rev] using this
  · rintro ⟨e, v⟩ h
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at h
    rw [length_mul_eq_add_of_isDistinguishedL h.1 h.2, pow_add]

/-- **`P_c(q)` is a unit whenever `P(q)` is.** -/
theorem isUnit_poincareComp (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    (h : IsUnit (QOU.BraidKnot.TrivialCentralIdempotent.poincare K q n)) :
    IsUnit (poincareComp K q c) := by
  rw [poincare_eq_mul K q c] at h
  exact isUnit_of_mul_isUnit_right h

end QOU.BraidKnot.MurphyPoincareYoung
