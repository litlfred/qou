import MathlibExt.OrbitChains
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finite.Card
import Mathlib.Data.Fintype.EquivFin

/-!
# Simplices whose signed sum vanishes cancel in pairs

A group `G` acts on a set `X`. Let `t f` be finitely many tuples of different points, with signs `e f`. Suppose that the signed sum of the tuples
vanishes modulo translates and signed permutations, and that no tuple is a permutation of itself after a translation by `g ≠ 1`. Then the tuples cancel in
pairs: there is an involution `σ` such that `t (σ f)` is a translate of a permutation of `t f`, with the opposite sign (`exists_matching`).

So every cycle of simplices modulo `G` is a gluing of simplices along their faces.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrbitChains

open Finsupp Equiv

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X] {m : ℕ}

/-- Translates of permutations. -/
def Similar (G : Type) [Group G] [MulAction G X] (s t : Fin m → X) : Prop := ∃ (g : G) (π : Perm (Fin m)), t = g • (s ∘ π)

theorem Similar.refl (s : Fin m → X) : Similar G s s := ⟨1, 1, (one_smul G _).symm⟩

theorem Similar.symm {s t : Fin m → X} : Similar G s t → Similar G t s := by
  rintro ⟨g, π, rfl⟩
  refine ⟨g⁻¹, π⁻¹, funext fun i => ?_⟩
  show s i = g⁻¹ • g • s (π (π⁻¹ i))
  rw [inv_smul_smul, Perm.coe_inv, Equiv.apply_symm_apply]

theorem Similar.trans {s t u : Fin m → X} : Similar G s t → Similar G t u → Similar G s u := by
  rintro ⟨g, π, rfl⟩ ⟨g', π', rfl⟩
  exact ⟨g' * g, π * π', funext fun i => (mul_smul g' g _).symm⟩

/-- **The signed count of the tuples that are similar to `s`** vanishes on the relations. -/
theorem exists_count {s : Fin m → X} (hs : Function.Injective s) (H : ∀ (g : G) (π : Perm (Fin m)), g • s = s ∘ π → π = 1) :
    ∃ χ : (Fin m → X) → R, (∀ (g : G) (π : Perm (Fin m)), χ (g • (s ∘ π)) = ((Perm.sign π : ℤ) : R)) ∧ (∀ t, ¬ Similar G s t → χ t = 0) ∧
      ∀ z ∈ rel R G X m, (z.sum fun t a => a * χ t) = 0 := by
  have hu : ∀ (g g' : G) (π π' : Perm (Fin m)), g • (s ∘ π) = g' • (s ∘ π') → π = π' := fun g g' π π' h => by
    have h1 : (g'⁻¹ * g) • s = s ∘ ⇑(π' * π⁻¹) := funext fun i => by
      have h2 := congrFun h (π⁻¹ i)
      change g • s (π (π⁻¹ i)) = g' • s (π' (π⁻¹ i)) at h2
      rw [show π (π⁻¹ i) = i from π.apply_symm_apply i] at h2
      show (g'⁻¹ * g) • s i = s (π' (π⁻¹ i))
      rw [mul_smul, h2, inv_smul_smul]
    exact (mul_inv_eq_one.1 (H _ _ h1)).symm
  have hex : ∀ t : Fin m → X, ∃ v : R, (∀ (g : G) (π : Perm (Fin m)), t = g • (s ∘ π) → v = ((Perm.sign π : ℤ) : R)) ∧ (¬ Similar G s t → v = 0) := fun t => by
    by_cases ht : Similar G s t
    · obtain ⟨g, π, rfl⟩ := ht
      exact ⟨((Perm.sign π : ℤ) : R), fun g' π' h => by rw [hu _ _ _ _ h], fun h => absurd ⟨g, π, rfl⟩ h⟩
    · exact ⟨0, fun g π h => absurd ⟨g, π, h⟩ ht, fun _ => rfl⟩
  choose χ h1 h2 using hex
  refine ⟨χ, fun g π => h1 _ g π rfl, h2, fun z hz => ?_⟩
  -- the value on a permutation
  have hperm : ∀ (t : Fin m → X) (π : Perm (Fin m)), χ (t ∘ π) = ((Perm.sign π : ℤ) : R) * χ t := fun t π => by
    by_cases ht : Similar G s t
    · obtain ⟨g, π', rfl⟩ := ht
      rw [h1 _ g π' rfl, h1 ((g • (s ∘ π')) ∘ π) g (π' * π) rfl, Perm.sign_mul]
      push_cast
      ring
    · rw [h2 _ ht, h2 _ fun h => ht (h.trans ⟨1, π⁻¹, funext fun i => ?_⟩), mul_zero]
      show t i = (1 : G) • t (π (π⁻¹ i))
      rw [one_smul, Perm.coe_inv, Equiv.apply_symm_apply]
  have hsmul : ∀ (t : Fin m → X) (g : G), χ (g • t) = χ t := fun t g => by
    by_cases ht : Similar G s t
    · obtain ⟨g', π', rfl⟩ := ht
      rw [h1 _ g' π' rfl, h1 _ (g * g') π' (mul_smul _ _ _).symm]
    · rw [h2 _ ht, h2 _ fun h => ht (h.trans ⟨g⁻¹, 1, (inv_smul_smul g t).symm⟩)]
  let L : C R X m →ₗ[R] R := Finsupp.linearCombination R χ
  have hL : ∀ z, L z = z.sum fun t a => a * χ t := fun z => rfl
  rw [← hL]
  have key : rel R G X m ≤ LinearMap.ker L := by
    refine Submodule.span_le.2 ?_
    rintro _ ((⟨t, ht, rfl⟩ | ⟨t, g, rfl⟩) | ⟨t, π, rfl⟩)
    · rw [SetLike.mem_coe, LinearMap.mem_ker, Finsupp.linearCombination_single, one_smul]
      refine h2 _ ?_
      rintro ⟨g, π, rfl⟩
      exact ht ((MulAction.injective g).comp (hs.comp π.injective))
    · rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, Finsupp.linearCombination_single, Finsupp.linearCombination_single, hsmul, sub_self]
    · rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, map_smul, Finsupp.linearCombination_single, Finsupp.linearCombination_single, hperm, one_smul,
        one_smul, smul_eq_mul, sub_self]
  exact key hz

/-- **Tuples whose signed sum vanishes cancel in pairs.** -/
theorem exists_matching [CharZero R] {Φ : Type} [Fintype Φ] {t : Φ → Fin m → X} (ht : ∀ f, Function.Injective (t f)) (e : Φ → ℤˣ)
    (H : ∀ f (g : G) (π : Perm (Fin m)), g • t f = t f ∘ π → π = 1) (h : ∑ f, single (t f) ((e f : ℤ) : R) ∈ rel R G X m) :
    ∃ σ : Φ → Φ, (∀ f, σ (σ f) = f) ∧ ∀ f, ∃ (g : G) (π : Perm (Fin m)), t (σ f) = g • (t f ∘ π) ∧ e (σ f) = -(Perm.sign π * e f) := by
  let S : Setoid Φ := ⟨fun f f' => Similar G (t f) (t f'), fun _ => .refl _, .symm, .trans⟩
  haveI : DecidableEq (Quotient S) := (_root_.Finite.equivFin (Quotient S)).injective.decidableEq
  have hr : ∀ f, Similar G (t (Quotient.mk S f).out) (t f) := fun f => Quotient.mk_out (s := S) f
  choose g π hg using hr
  -- the sign of a tuple with respect to the representative
  let s : Φ → ℤˣ := fun f => e f * Perm.sign (π f)
  have hsum : ∀ q : Quotient S, ∑ f, (if Quotient.mk S f = q then ((s f : ℤ) : R) else 0) = 0 := fun q => by
    obtain ⟨χ, h1, h2, h3⟩ := exists_count (R := R) (G := G) (ht q.out) (H q.out)
    have h4 := h3 _ h
    rw [← Finsupp.sum_finset_sum_index (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _] at h4
    refine Eq.trans (Finset.sum_congr rfl fun f _ => ?_) h4
    rw [Finsupp.sum_single_index (zero_mul _)]
    split_ifs with hf
    · subst hf
      conv_rhs => rw [hg f, h1]
      simp only [s, Units.val_mul, Int.cast_mul]
    · rw [h2 _ fun h5 => hf ((Quotient.sound (s := S) (.symm h5)).trans (Quotient.out_eq q)), mul_zero]
  have hs : ∀ f, s f = 1 ∨ s f = -1 := fun f => Int.units_eq_one_or _
  have hcard : ∀ q : Quotient S, Fintype.card {f : {f // s f = 1} // Quotient.mk S f.1 = q} = Fintype.card {f : {f // s f = -1} // Quotient.mk S f.1 = q} := fun q => by
    have e1 := hsum q
    have e2 : ∀ f, (if Quotient.mk S f = q then ((s f : ℤ) : R) else 0) =
        (if s f = 1 ∧ Quotient.mk S f = q then 1 else 0) - if s f = -1 ∧ Quotient.mk S f = q then 1 else 0 := fun f => by
      by_cases hq : Quotient.mk S f = q
      · obtain h | h := hs f <;> simp [h, hq]
      · simp [hq]
    simp only [e2, Finset.sum_sub_distrib, Finset.sum_boole, sub_eq_zero, Nat.cast_inj] at e1
    rw [Fintype.card_congr (Equiv.subtypeSubtypeEquivSubtypeInter (fun f => s f = 1) fun f => Quotient.mk S f = q),
      Fintype.card_congr (Equiv.subtypeSubtypeEquivSubtypeInter (fun f => s f = -1) fun f => Quotient.mk S f = q), Fintype.card_subtype, Fintype.card_subtype]
    exact e1
  let E : {f // s f = 1} ≃ {f // s f = -1} := Equiv.ofFiberEquiv (f := fun f => Quotient.mk S f.1) (g := fun f => Quotient.mk S f.1) fun q =>
    Fintype.equivOfCardEq (hcard q)
  have hE : ∀ f, Quotient.mk S (E f).1 = Quotient.mk S f.1 := fun f => Equiv.ofFiberEquiv_map (f := fun f : {f // s f = 1} => Quotient.mk S f.1)
    (g := fun f : {f // s f = -1} => Quotient.mk S f.1) _ f
  have h1 : (1 : ℤˣ) ≠ -1 := by decide
  -- similar tuples with opposite signs
  have hop : ∀ f f', Quotient.mk S f' = Quotient.mk S f → s f' = -s f → ∃ (g : G) (π : Perm (Fin m)), t f' = g • (t f ∘ π) ∧ e f' = -(Perm.sign π * e f) :=
    fun f f' hq hs' => by
      refine ⟨g f' * (g f)⁻¹, (π f)⁻¹ * π f', funext fun i => ?_, ?_⟩
      · have e1 := congrFun (hg f') i
        have e2 := congrFun (hg f) ((π f)⁻¹ (π f' i))
        change t f' i = g f' • t (Quotient.mk S f').out (π f' i) at e1
        change _ = g f • t (Quotient.mk S f).out (π f ((π f)⁻¹ (π f' i))) at e2
        rw [show π f ((π f)⁻¹ (π f' i)) = π f' i from (π f).apply_symm_apply _] at e2
        show t f' i = (g f' * (g f)⁻¹) • t f ((π f)⁻¹ (π f' i))
        rw [e1, hq, e2, mul_smul, inv_smul_smul]
      · have e3 : e f' * Perm.sign (π f') = -(e f * Perm.sign (π f)) := hs'
        rw [Perm.sign_mul, Perm.sign_inv]
        obtain h4 | h4 := Int.units_eq_one_or (Perm.sign (π f')) <;> obtain h5 | h5 := Int.units_eq_one_or (Perm.sign (π f)) <;>
          rw [h4, h5] at e3 ⊢ <;> simpa [neg_eq_iff_eq_neg] using e3
  refine ⟨fun f => if hf : s f = 1 then (E ⟨f, hf⟩).1 else (E.symm ⟨f, (hs f).resolve_left hf⟩).1, fun f => ?_, fun f => ?_⟩
  · by_cases hf : s f = 1
    · have h2 : ¬ s (E ⟨f, hf⟩).1 = 1 := fun h => h1 (h.symm.trans (E ⟨f, hf⟩).2)
      simp only [dif_pos hf, dif_neg h2, Subtype.coe_eta, Equiv.symm_apply_apply]
    · have h2 : s (E.symm ⟨f, (hs f).resolve_left hf⟩).1 = 1 := (E.symm ⟨f, _⟩).2
      simp only [dif_neg hf, dif_pos h2, Subtype.coe_eta, Equiv.apply_symm_apply]
  · by_cases hf : s f = 1
    · simp only [dif_pos hf]
      exact hop _ _ (hE ⟨f, hf⟩) ((E ⟨f, hf⟩).2.trans (by rw [hf]))
    · have hf' := (hs f).resolve_left hf
      simp only [dif_neg hf]
      refine hop _ _ ?_ ((E.symm ⟨f, hf'⟩).2.trans (by rw [hf', neg_neg]))
      have := hE (E.symm ⟨f, hf'⟩)
      rw [Equiv.apply_symm_apply] at this
      exact this.symm

end MathlibExt.OrbitChains
