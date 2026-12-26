/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import MathlibExt.UqSlNoetherian
import MathlibExt.FilteredReesNoetherian

/-!
# The Rees algebra of `U_q(sl_{m+1})` is left and right Noetherian

`UqSl.filtration` is the filtration of `U = U_q(sl_{m+1})` by the number of letters `E`, `F`, as
a `MathlibExt.RigidDual.RingFiltration`.  Its associated graded ring is Noetherian
(`UqSl.gr_isNoetherianRing`), so its Rees algebra is left Noetherian
(`RingFiltration.rees_isNoetherianRing`).  The anti-automorphism `τ : E ↦ E, F ↦ F, K ↦ K⁻¹`
maps each filtration step onto itself, so the Rees algebra is also right Noetherian
(`RingFiltration.rees_isNoetherianRing_op`).  This discharges the Noetherian hypothesis on the
Rees algebra in the Rees dualizing-complex construction, for this filtration.
-/

set_option autoImplicit false

noncomputable section

namespace UqSl

open MathlibExt.RigidDual FilteredGr

variable {R : Type*} [CommRing R] (q qi c : R) (m : ℕ)

/-- The filtration by the number of letters `E`, `F`, as a filtration by submodules. -/
def filtration : RingFiltration R (U q qi c m) where
  F n :=
    { (Fil q qi c (m := m) n).toAddSubmonoid with
      smul_mem' := fun r _ h => smul_mem_Fil q qi c r h }
  mono _ _ h := Fil_mono q qi c h
  one_mem := (fil_isFiltration q qi c m).one_mem
  mul_mem := Fil_mul q qi c

theorem filtration_exhaustive : ∀ a, ∃ n, a ∈ (filtration q qi c m).F n :=
  (fil_isFiltration q qi c m).exhaustive

/-- **The Rees algebra of `U_q(sl_{m+1})` is left Noetherian.** -/
theorem rees_isNoetherianRing [IsNoetherianRing R] {t : R} (hq : q * qi = 1)
    (ht : t * (q ^ 2 + 1) = 1) : IsNoetherianRing (filtration q qi c m).Rees := by
  haveI := gr_isNoetherianRing q qi c (m := m) hq ht
  exact RingFiltration.rees_isNoetherianRing' _ _ (fil_isFiltration q qi c m) fun _ _ => Iff.rfl

variable {q qi c m}

/-- `τ` swaps `K` and `K⁻¹` and fixes `E`, `F`; `swapK` records the generator it sends to `g`. -/
def swapK : Gen m → Gen m
  | .E i => .E i
  | .F i => .F i
  | .K i => .Ki i
  | .Ki i => .K i

theorem tau_gen_swapK (g : Gen m) :
    (tau q qi c (gen q qi c (swapK g))).unop = gen q qi c g := by
  rw [tau_gen]; cases g <;> rfl

theorem deg_swapK (g : Gen m) : deg (swapK g) = deg g := by cases g <;> rfl

theorem tau_word (w : List (Gen m)) :
    (tau q qi c (wordProd q qi c w)).unop ∈ Fil q qi c (wdeg w) := by
  induction w with
  | nil =>
    simp only [wordProd, List.map_nil, List.prod_nil, map_one, MulOpposite.unop_one]
    exact (fil_isFiltration q qi c m).one_mem
  | cons g w ih =>
    have hg : (tau q qi c (gen q qi c g)).unop ∈ Fil q qi c (deg g) := by
      have := tau_gen_swapK (q := q) (qi := qi) (c := c) (swapK g)
      have e : swapK (swapK g) = g := by cases g <;> rfl
      rw [e] at this
      rw [this, ← deg_swapK]
      exact gen_mem_Fil q qi c _
    have h := Fil_mul q qi c ih hg
    have e : wordProd q qi c (g :: w) = gen q qi c g * wordProd q qi c w := by
      simp [wordProd]
    rw [e, map_mul, MulOpposite.unop_mul]
    exact Fil_mono q qi c (by simp [wdeg]; omega) h

theorem tau_word_surj (w : List (Gen m)) :
    ∃ a ∈ Fil q qi c (wdeg w), (tau q qi c a).unop = wordProd q qi c w := by
  induction w with
  | nil =>
    refine ⟨1, (fil_isFiltration q qi c m).one_mem, ?_⟩
    simp [wordProd]
  | cons g w ih =>
    obtain ⟨a, ha, e⟩ := ih
    refine ⟨a * gen q qi c (swapK g), ?_, ?_⟩
    · have h := Fil_mul q qi c ha (gen_mem_Fil q qi c (swapK g))
      exact Fil_mono q qi c (by rw [deg_swapK]; simp [wdeg]; omega) h
    · rw [map_mul, MulOpposite.unop_mul, tau_gen_swapK, e]
      simp [wordProd]

theorem tau_mem (n : ℕ) (a : U q qi c m) (ha : a ∈ Fil q qi c n) :
    (tau q qi c a).unop ∈ Fil q qi c n := by
  induction ha using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨r, w, hw, rfl⟩ := ha
    rw [map_smul, MulOpposite.unop_smul]
    exact smul_mem_Fil q qi c r (Fil_mono q qi c hw (tau_word w))
  | zero => simp
  | add a b _ _ ha hb => rw [map_add, MulOpposite.unop_add]; exact add_mem ha hb
  | neg a _ ha => rw [map_neg, MulOpposite.unop_neg]; exact neg_mem ha

theorem tau_surj (n : ℕ) (b : U q qi c m) (hb : b ∈ Fil q qi c n) :
    ∃ a ∈ Fil q qi c n, (tau q qi c a).unop = b := by
  induction hb using AddSubgroup.closure_induction with
  | mem b hb =>
    obtain ⟨r, w, hw, rfl⟩ := hb
    obtain ⟨a, ha, e⟩ := tau_word_surj (q := q) (qi := qi) (c := c) w
    refine ⟨r • a, smul_mem_Fil q qi c r (Fil_mono q qi c hw ha), ?_⟩
    rw [map_smul, MulOpposite.unop_smul, e]
  | zero => exact ⟨0, zero_mem _, by simp⟩
  | add a b _ _ ha hb =>
    obtain ⟨a', ha', e⟩ := ha
    obtain ⟨b', hb', e'⟩ := hb
    exact ⟨a' + b', add_mem ha' hb', by rw [map_add, MulOpposite.unop_add, e, e']⟩
  | neg a _ ha =>
    obtain ⟨a', ha', e⟩ := ha
    exact ⟨-a', neg_mem ha', by rw [map_neg, MulOpposite.unop_neg, e]⟩

variable (q qi c m)

/-- **The Rees algebra of `U_q(sl_{m+1})` is right Noetherian.** -/
theorem rees_isNoetherianRing_op [IsNoetherianRing R] {t : R} (hq : q * qi = 1)
    (ht : t * (q ^ 2 + 1) = 1) : IsNoetherianRing (filtration q qi c m).Reesᵐᵒᵖ := by
  haveI := rees_isNoetherianRing q qi c m hq ht
  exact RingFiltration.rees_isNoetherianRing_op _ (tau q qi c).toRingHom
    (fun n a ha => tau_mem n a ha) (fun n b hb => tau_surj n b hb)

end UqSl

end
