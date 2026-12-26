import MathlibExt.DGBimodule.Grading

/-!
# A complex of bimodules from a family of submodules

`ofFamily`: in a module `V` with commuting actions of `S` and `T`, a family of independent submodules `gr (p, g)` that the
homogeneous elements of `S` and `T` respect, and a differential defined on the ambient module, give a complex of
bimodules whose terms are the submodules.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G] [DecidableEq G]
  {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}
  {V : Type u} [AddCommGroup V] [Module R V] [Module S V] [Module T V] [IsScalarTower R S V] [IsScalarTower R T V]
  [SMulCommClass S T V]

theorem smul_mem_iSup {S : Type u} [Ring S] [Algebra R S] {𝒮 : G → Submodule R S} {V : Type u} [AddCommGroup V] [Module R V]
    [Module S V] [IsScalarTower R S V] (hS : IsInternal 𝒮) {gr : ℤ × G → Submodule R V}
    (h : ∀ {p : ℤ} {g h : G} {a : S} {x : V}, a ∈ 𝒮 g → x ∈ gr (p, h) → a • x ∈ gr (p, g + h)) (a : S) {x : V}
    (hx : x ∈ ⨆ i, gr i) : a • x ∈ ⨆ i, gr i := by
  refine Submodule.iSup_induction gr (motive := fun x => a • x ∈ ⨆ i, gr i) hx (fun i x hx => ?_)
    (by simp only [smul_zero]; exact zero_mem _) (fun x y hx hy => by simp only [smul_add]; exact add_mem hx hy)
  refine induction hS (p := fun a => a • x ∈ ⨆ i, gr i) (by simp only [zero_smul]; exact zero_mem _)
    (fun a b ha hb => by simp only [add_smul]; exact add_mem ha hb) (fun g a ha => ?_) a
  exact Submodule.mem_iSup_of_mem (i.1, g + i.2) (h ha (show x ∈ gr (i.1, i.2) from hx))

/-- The action of `S` on a submodule that it preserves. -/
@[reducible] def subModule {S : Type u} [Ring S] {V : Type u} [AddCommGroup V] [Module R V] [Module S V]
    (K : Submodule R V) (h : ∀ (a : S) {x : V}, x ∈ K → a • x ∈ K) : Module S K :=
  letI : SMul S K := ⟨fun a x => ⟨a • x.1, h a x.2⟩⟩
  Function.Injective.module S K.subtype.toAddMonoidHom Subtype.val_injective fun _ _ => rfl

/-- The complex whose terms are the submodules `gr (p, g)` of `V`. The maps `π i` show that they are independent. -/
def ofFamily (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (gr : ℤ × G → Submodule R V) (π : ℤ × G → V →ₗ[R] V)
    (h1 : ∀ i, ∀ x ∈ gr i, π i x = x) (h0 : ∀ i j, j ≠ i → ∀ x ∈ gr j, π i x = 0)
    (left_mem : ∀ {p : ℤ} {g h : G} {a : S} {x : V}, a ∈ 𝒮 g → x ∈ gr (p, h) → a • x ∈ gr (p, g + h))
    (right_mem : ∀ {p : ℤ} {g h : G} {b : T} {x : V}, b ∈ 𝒯 g → x ∈ gr (p, h) → b • x ∈ gr (p, g + h))
    (d : V →ₗ[R] V) (d_left : ∀ (a : S) (x : V), d (a • x) = a • d x) (d_right : ∀ (b : T) (x : V), d (b • x) = b • d x)
    (d_mem : ∀ {p : ℤ} {g : G} {x : V}, x ∈ gr (p, g) → d x ∈ gr (p + 1, g)) (d_d : ∀ x : V, d (d x) = 0) :
    BiCpx 𝒮 𝒯 :=
  letI : Module S (⨆ i, gr i : Submodule R V) := subModule _ fun a _ => smul_mem_iSup hS left_mem a
  letI : Module T (⨆ i, gr i : Submodule R V) := subModule _ fun a _ => smul_mem_iSup hT right_mem a
  haveI : IsScalarTower R S (⨆ i, gr i : Submodule R V) := ⟨fun r a x => Subtype.ext (smul_assoc r a x.1)⟩
  haveI : IsScalarTower R T (⨆ i, gr i : Submodule R V) := ⟨fun r a x => Subtype.ext (smul_assoc r a x.1)⟩
  haveI : SMulCommClass S T (⨆ i, gr i : Submodule R V) := ⟨fun a b x => Subtype.ext (smul_comm a b x.1)⟩
  { X := (⨆ i, gr i : Submodule R V)
    gr := fun i => (gr i).comap (⨆ i, gr i).subtype
    internal := isInternal_iSup π h1 h0
    left_mem := fun ha hx => left_mem ha hx
    right_mem := fun ha hx => right_mem ha hx
    d := d.restrict fun x hx => Submodule.iSup_induction gr (motive := fun x => d x ∈ ⨆ i, gr i) hx
      (fun i x hx => Submodule.mem_iSup_of_mem (i.1 + 1, i.2) (d_mem (show x ∈ gr (i.1, i.2) from hx)))
      (by simp only [map_zero]; exact zero_mem _) fun x y hx hy => by simp only [map_add]; exact add_mem hx hy
    d_left := fun a x => Subtype.ext (d_left a x.1)
    d_right := fun a x => Subtype.ext (d_right a x.1)
    d_mem := fun hx => d_mem hx
    d_d := fun x => Subtype.ext (d_d x.1) }

end MathlibExt.DGBimodule
