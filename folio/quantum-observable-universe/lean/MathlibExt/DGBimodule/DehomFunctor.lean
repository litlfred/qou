import MathlibExt.DGBimodule.DehomExact
import MathlibExt.DGBimodule.Homogeneous

/-!
# Setting `t = 1` is a functor that preserves quasi-isomorphisms
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T}

open Dehom BiCpx

variable {X Y : BiCpx 𝒮 𝒯} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B}

theorem hom_st (φ : BiCpx.Hom X Y) (x : X.X) : φ.f (st X s t x) = st Y s t (φ.f x) := by
  rw [st_apply, st_apply, φ.left, φ.right]

theorem hom_st_pow (φ : BiCpx.Hom X Y) (k : ℕ) (x : X.X) : φ.f ((st X s t ^ k) x) = (st Y s t ^ k) (φ.f x) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, hom_st, ih]

theorem hom_rel (φ : BiCpx.Hom X Y) : rel X s t ≤ (rel Y s t).comap φ.f :=
  rel_le (fun x => by rw [Submodule.mem_comap, map_sub, φ.left, φ.right]; exact sub_mem_rel _)
    fun _ _ _ hx => odd_mem_rel (φ.mem hx)

theorem hom_lam (hS : IsPointOne 𝒮 s πS) (φ : BiCpx.Hom X Y) (u : S) (x : X.X) :
    φ.f (lam X hS t u x) = lam Y hS t u (φ.f x) :=
  hom_induction hS (p := fun u => φ.f (lam X hS t u x) = lam Y hS t u (φ.f x))
    (by simp only [map_zero, LinearMap.zero_apply]) (fun a b ha hb => by simp only [map_add, LinearMap.add_apply, ha, hb])
    (fun n u hu => by simp only [lam_apply hS hu, φ.left, φ.right]) u

theorem hom_lamR (hT : IsPointOne 𝒯 t πT) (φ : BiCpx.Hom X Y) (u : T) (x : X.X) :
    φ.f (lamR hT s u x) = lamR hT s u (φ.f x) :=
  hom_induction hT (p := fun u => φ.f (lamR hT s u x) = lamR hT s u (φ.f x))
    (by simp only [map_zero, LinearMap.zero_apply]) (fun a b ha hb => by simp only [map_add, LinearMap.add_apply, ha, hb])
    (fun n u hu => by simp only [lamR_apply hT hu, φ.left, φ.right]) u

variable (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT)

/-- The map induced by a map of complexes. -/
def dehomMap (φ : BiCpx.Hom X Y) :
    BiCpx.Hom (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT) (dehom (𝒜 := 𝒜) (ℬ := ℬ) Y hS hT) where
  f := (rel X s t).mapQ (rel Y s t) φ.f (hom_rel φ)
  left a z := by
    obtain ⟨u, rfl⟩ := hS.surjective a
    obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
    rw [dcls_left]
    exact (congrArg (dcls 𝒜 ℬ hS hT) (hom_lam hS φ u x)).trans (dcls_left hS hT u (φ.f x)).symm
  right a z := by
    obtain ⟨u, rfl⟩ := hT.surjective a
    obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
    rw [dcls_right]
    exact (congrArg (dcls 𝒜 ℬ hS hT) (hom_lamR hT φ u x)).trans (dcls_right hS hT u (φ.f x)).symm
  mem {i z} hz := by
    obtain ⟨N, hN⟩ := exists_dcls hS hT hz
    obtain ⟨x, hx, rfl⟩ := hN N le_rfl
    exact dcls_mem hS hT (φ.mem hx)
  comm z := by
    obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
    exact congrArg (dcls 𝒜 ℬ hS hT) (φ.comm x)

theorem dehomMap_dcls (φ : BiCpx.Hom X Y) (x : X.X) :
    (dehomMap (𝒜 := 𝒜) (ℬ := ℬ) hS hT φ).f (dcls 𝒜 ℬ hS hT x) = dcls 𝒜 ℬ hS hT (φ.f x) := rfl

theorem dehomMap_isQuasiIso {φ : BiCpx.Hom X Y} (h : φ.IsQuasiIso) :
    (dehomMap (𝒜 := 𝒜) (ℬ := ℬ) hS hT φ).IsQuasiIso := by
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i y hy hd => ?_) fun i x hx hd hz => ?_
  · obtain ⟨N, hN⟩ := exists_dcls_cocycle hS hT hy hd
    obtain ⟨y, -, hy', rfl⟩ := hN N le_rfl
    obtain ⟨x, hx, z, rfl⟩ := h.surj y hy'
    exact ⟨dcls 𝒜 ℬ hS hT x, by rw [dcls_d, hx, map_zero], dcls 𝒜 ℬ hS hT z, by rw [dehomMap_dcls, dcls_d, ← map_add]⟩
  · obtain ⟨N, hN⟩ := exists_dcls_cocycle hS hT hx hd
    obtain ⟨x, hx', hxd, rfl⟩ := hN N le_rfl
    obtain ⟨k, w, -, hw⟩ := exists_of_dcls_coboundary hS hT (φ.mem hx')
      (exists_homogeneous (X := dehom (𝒜 := 𝒜) (ℬ := ℬ) Y hS hT) (dcls_mem hS hT (φ.mem hx')) hz)
    rw [← hom_st_pow] at hw
    obtain ⟨v, hv⟩ := h.inj _ (by rw [← st_pow_d, hxd, map_zero]) ⟨w, hw⟩
    exact ⟨dcls 𝒜 ℬ hS hT v, by rw [dcls_d, ← hv, dcls_st_pow]⟩

theorem QIso.dehom (h : BiCpx.QIso X Y) :
    BiCpx.QIso (dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT) (dehom (𝒜 := 𝒜) (ℬ := ℬ) Y hS hT) :=
  h.map (fun X => DGBimodule.dehom X hS hT) fun _ _ φ hφ => ⟨dehomMap hS hT φ, dehomMap_isQuasiIso hS hT hφ⟩

end MathlibExt.DGBimodule
