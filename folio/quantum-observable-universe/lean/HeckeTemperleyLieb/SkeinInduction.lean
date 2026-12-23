import HeckeTemperleyLieb.SkeinModuleSpanning

/-!
# Skein functions over a ring where `q − q⁻¹` need not be invertible

`IsSkein.mem_span_unknot` divides by `z = q − q⁻¹` once, to remove an unlinked strand. Without that division the same
induction gives:

* `IsSkein.mem_of_stab`: if a submodule contains the value at the unknot and is closed under adding an unlinked strand,
  it contains every value.
* `IsSkein.eq_of_stab`: two skein functions that agree at the unknot and change by the same scalar `δ` when an unlinked
  strand is added are equal.

This is what the Jones polynomial needs at the values of `t` where `√t = 1/√t`, such as `t = 1`, and over the integers.
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.OcneanuTraceAnyRing

variable {R : Type*} [CommRing R] {q qi : R} {a : Rˣ} {M : Type*} [AddCommGroup M] [Module R M]

/-- **Skein induction.** A submodule that contains the value of a skein function at the unknot, and with the value at a
closed braid also the value after an unlinked strand is added, contains every value. -/
theorem IsSkein.mem_of_stab {f : BraidClosure → M} (hf : IsSkein q qi a f) (hqi : q * qi = 1) (N : Submodule R M)
    (h1 : f unknot ∈ N)
    (hs : ∀ (m : ℕ) (b : Braid m), f (close ⟨m, b⟩) ∈ N → f (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) ∈ N)
    (c : BraidClosure) : f c ∈ N := by
  obtain ⟨⟨m, b⟩⟩ := c
  change f (close ⟨m, b⟩) ∈ _
  have hu : ∀ (u : Rˣ) {x : M}, x ∈ N → u • x ∈ N := fun u x hx => N.smul_mem (u : R) hx
  have red : ∀ m, (∀ x : Hecke R q qi m, (heckeAct hqi m x
      (⟨fun b => f (close ⟨m, b⟩), hf m⟩ : SkeinFun q qi a M m)).1 1 ∈ N) →
      ∀ b : Braid m, f (close ⟨m, b⟩) ∈ N := by
    intro m h b
    have h' := h (heckeRep q qi hqi m b)
    rw [heckeAct_rep, one_mul] at h'
    simpa using hu (a ^ Multiplicative.toAdd (writhe m b))⁻¹ h'
  induction m with
  | zero =>
      refine red 0 (fun x => ?_) b
      obtain ⟨c, rfl⟩ := eq_smul_one_zero q qi x
      rw [map_smul, map_one]
      exact N.smul_mem c h1
  | succ m ih =>
      refine red (m + 1) (fun x => ?_) b
      induction x using incl_sandwich_induction q qi with
      | h0 => simp
      | hadd x y hx hy => rw [map_add]; exact N.add_mem hx hy
      | hsmul c x hx => rw [map_smul]; exact N.smul_mem c hx
      | hincl x =>
          induction x using heckeRep_induction q qi hqi with
          | hadd x y hx hy => rw [map_add, map_add]; exact N.add_mem hx hy
          | hsmul c x hx => rw [map_smul, map_smul]; exact N.smul_mem c hx
          | hb x =>
              rw [← heckeRep_stab, heckeAct_rep, one_mul]
              exact hu _ (hs m x (ih x))
      | hsand x y =>
          induction x using heckeRep_induction q qi hqi with
          | hadd x x' hx hx' =>
              rw [map_add, add_mul, add_mul, map_add]; exact N.add_mem hx hx'
          | hsmul c x hx =>
              rw [map_smul, smul_mul_assoc, smul_mul_assoc, map_smul]; exact N.smul_mem c hx
          | hb x =>
              induction y using heckeRep_induction q qi hqi with
              | hadd y y' hy hy' => rw [map_add, mul_add, map_add]; exact N.add_mem hy hy'
              | hsmul c y hy =>
                  rw [map_smul, mul_smul_comm, map_smul]; exact N.smul_mem c hy
              | hb y =>
                  have e : heckeIncl R q qi m (heckeRep q qi hqi m x) * top q qi m
                      * heckeIncl R q qi m (heckeRep q qi hqi m y)
                      = (heckeRep q qi hqi (m + 1) (QOU.LinkCarrier.stab m x * σlast m
                          * QOU.LinkCarrier.stab m y) : Hecke R q qi (m + 1)) := by
                    rw [map_mul, map_mul, Units.val_mul, Units.val_mul, heckeRep_stab,
                      heckeRep_stab, σlast, heckeRep_σ]
                  rw [e, heckeAct_rep, one_mul]
                  refine hu _ ?_
                  show f (close ⟨m + 1, _⟩) ∈ N
                  rw [close_mul_comm, ← mul_assoc, ← map_mul,
                    show close ⟨m + 1, QOU.LinkCarrier.stab m (y * x) * σlast m⟩
                      = close ⟨m, y * x⟩ from Quot.sound (MarkovStep.stabPos m _)]
                  exact ih _

/-- **Uniqueness without division.** Skein functions that agree at the unknot, and are multiplied by the same scalar when
an unlinked strand is added, are equal. -/
theorem IsSkein.eq_of_stab {f g : BraidClosure → M} (hf : IsSkein q qi a f) (hg : IsSkein q qi a g) (hqi : q * qi = 1)
    (h1 : f unknot = g unknot) {δ : R}
    (hsf : ∀ (m : ℕ) (b : Braid m), f (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = δ • f (close ⟨m, b⟩))
    (hsg : ∀ (m : ℕ) (b : Braid m), g (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = δ • g (close ⟨m, b⟩)) : f = g := by
  have hd : IsSkein q qi a (fun c => f c - g c) := by
    intro m β γ i
    have e1 := hf m β γ i
    have e2 := hg m β γ i
    simp only [smul_sub]
    rw [← e1, ← e2]; abel
  funext c
  refine sub_eq_zero.1 ((Submodule.mem_bot R).1 (hd.mem_of_stab hqi ⊥ ?_ (fun m b h => ?_) c))
  · rw [h1, sub_self]; exact Submodule.zero_mem _
  · rw [Submodule.mem_bot] at h ⊢
    rw [hsf, hsg, ← smul_sub, h, smul_zero]

end QOU.LinkCarrier
