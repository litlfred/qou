import QOU.Transcendental.MathlibExt.RationalPlus.BglCover

/-!
# RationalPlus: `Hmap_nmap_bijective`

* `Hmap_nmap_bijective`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

theorem Hmap_nmap_bijective {G H : Type u} [Group G] [Group H] (e : G ≃* H) (n : ℕ) :
    Function.Bijective (Hmap k (nmap e.toMonoidHom) n) := by
  refine Function.bijective_iff_has_inverse.2 ⟨Hmap k (nmap e.symm.toMonoidHom) n,
    fun z => ?_, fun z => ?_⟩
  · refine (Hmap_comp _ _ _ _).symm.trans ?_
    rw [← nmap_comp, show e.symm.toMonoidHom.comp e.toMonoidHom = MonoidHom.id G from
      MonoidHom.ext e.symm_apply_apply, nmap_id, Hmap_id]
  · refine (Hmap_comp _ _ _ _).symm.trans ?_
    rw [← nmap_comp, show e.toMonoidHom.comp e.symm.toMonoidHom = MonoidHom.id H from
      MonoidHom.ext e.apply_symm_apply, nmap_id, Hmap_id]

end KTheory
