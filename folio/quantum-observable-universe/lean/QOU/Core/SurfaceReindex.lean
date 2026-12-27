import QOU.Core.SurfaceGluing

/-!
# QOU.Core.SurfaceReindex — other names for the triangles of a surface

`Glue.reindex E π` is the surface `E` in which the triangle `π s` has the name `s`.

* `relab_reindex`, `relab_relab`, `flip_reindex`: how this goes together with new names for the vertices, and with a flip.
* `slotAt`, `nameAt`: in a sequence of flips where the surface gets new names after each flip, by `θ i` for the triangles and by `κ i` for
  their vertices, these are the names of a triangle in the surface `i`, if nothing is renamed.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {S : Type*}

namespace Glue

/-- The surface in which the triangle `π s` has the name `s`. -/
def reindex (E : Glue S (Fin 3)) (π : Equiv.Perm S) : Glue S (Fin 3) := fun s k s' σ => E (π s) k (π s') σ

theorem relab_reindex (E : Glue S (Fin 3)) (π : Equiv.Perm S) (ρ : S → Equiv.Perm (Fin 3)) :
    (E.relab ρ).reindex π = (E.reindex π).relab fun s => ρ (π s) := rfl

theorem relab_relab (E : Glue S (Fin 3)) (ρ ρ' : S → Equiv.Perm (Fin 3)) : (E.relab ρ).relab ρ' = E.relab fun s => ρ s * ρ' s := by
  funext s k s' σ
  show E s (ρ s (ρ' s k)) s' (ρ s' * (ρ' s' * σ * (ρ' s)⁻¹) * (ρ s)⁻¹) = E s ((ρ s * ρ' s) k) s' (ρ s' * ρ' s' * σ * (ρ s * ρ' s)⁻¹)
  rw [Equiv.Perm.mul_apply]
  congr 1

theorem relab_one (E : Glue S (Fin 3)) : E.relab (fun _ => 1) = E := by
  funext s k s' σ
  show E s k s' (1 * σ * 1⁻¹) = _
  rw [one_mul, inv_one, mul_one]

theorem IsSurf.reindex {E : Glue S (Fin 3)} (h : IsSurf E) (π : Equiv.Perm S) : IsSurf (E.reindex π) where
  symm e := h.symm e
  unique e e' := ⟨π.injective (h.unique e e').1, (h.unique e e').2⟩
  total s k := by
    obtain ⟨s', σ, e⟩ := h.total (π s) k
    exact ⟨π.symm s', σ, by show E _ _ (π (π.symm s')) _; rwa [π.apply_symm_apply]⟩
  ne e h' := h.ne e (Prod.ext (congrArg π (Prod.mk.inj h').1) (Prod.mk.inj h').2)

/-- A flip in the new names. -/
theorem flip_reindex [DecidableEq S] (E : Glue S (Fin 3)) (π : Equiv.Perm S) (f g : S) :
    (E.flip f g).reindex π = (E.reindex π).flip (π.symm f) (π.symm g) := by
  have h1 : ∀ s t, π s = t ↔ s = π.symm t := fun s t => π.eq_symm_apply.symm
  have hd : ∀ s k, down f g (π s) k = (π (down (π.symm f) (π.symm g) s k).1, (down (π.symm f) (π.symm g) s k).2) := fun s k => by
    unfold down
    simp only [h1]
    split_ifs <;> simp
  funext s k s' σ
  show ((_ ∧ _ ∧ _) ∨ _) = ((_ ∧ _ ∧ _) ∨ _)
  simp only [Diag, hd, h1]
  rfl

end Glue

theorem Respects.reindex {X R : Type*} [CommRing R] [LinearOrder R] {E : Glue S (Fin 3)} {μ : S → Point (Fin 3) R 2 → X} (h : Respects R E μ)
    (π : Equiv.Perm S) : Respects R (E.reindex π) fun s => μ (π s) := fun _ _ _ _ e a ha => h _ _ _ _ e a ha

theorem IsMarked.reindex_perm {Z R : Type*} [CommRing R] [LinearOrder R] {μ : S → Point (Fin 3) R 2 → Z} (h : IsMarked μ) (π : Equiv.Perm S) :
    IsMarked fun s => μ (π s) where
  one ha e := ⟨π.injective (h.one ha e).1, (h.one ha e).2⟩
  two u v w huv huw := by
    have key : ∀ {u v : S × Point (Fin 3) R 2}, (π u.1, u.2) = (π v.1, v.2) → u = v := fun e =>
      Prod.ext (π.injective (Prod.mk.inj e).1) (Prod.mk.inj e).2
    exact (h.two (π u.1, u.2) (π v.1, v.2) (π w.1, w.2) huv huw).imp key (Or.imp key key)
  surj z := by
    obtain ⟨s, a, e⟩ := h.surj z
    exact ⟨π.symm s, a, by rwa [π.apply_symm_apply]⟩

/-- The name of a triangle in the surface `i`. -/
def slotAt (θ : ℕ → Equiv.Perm S) : ℕ → Equiv.Perm S
  | 0 => 1
  | i + 1 => θ i * slotAt θ i

/-- The names of its vertices. -/
def nameAt (θ : ℕ → Equiv.Perm S) (κ : ℕ → S → Equiv.Perm (Fin 3)) : ℕ → S → Equiv.Perm (Fin 3)
  | 0 => fun _ => 1
  | i + 1 => fun s => κ i (slotAt θ i s)

end QOU.Core.SimplexGluing
