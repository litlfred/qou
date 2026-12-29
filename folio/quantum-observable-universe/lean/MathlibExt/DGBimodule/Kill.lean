import MathlibExt.DGBimodule.Cone

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Endomorphisms that act as zero on the cohomology of `Hom (P, Y)`

* `Kills P Y w g`: the endomorphism `w` of `Y`, of internal degree `g`, takes cocycles of `Hom (P, Y)` to coboundaries.
* `Kills.iff`: this passes along quasi-isomorphisms, if `P` is a complex of projectives that is zero in large degrees.
* `twist`: the symmetry `X ⊗ Y → Y ⊗ X` with the sign `(-1)^(p q)`.
* `kills_left`: if `z` on the left and `b` on the right of `I` are homotopic and `Y` is isomorphic to `I` in the derived
  category, then `z ⊗ 1 - b ⊗ 1` acts as zero on the cohomology of `Hom (P, Y ⊗ F)`.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T S' T' : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring S']
  [Algebra R S'] [Ring T'] [Algebra R T'] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {𝒮' : G → Submodule R S'} {𝒯' : G → Submodule R T'}

theorem eps_zero : (eps 0 : R) = 1 := by simp [eps]

/-- An endomorphism of internal degree `g` that commutes with everything. -/
structure IsOp (Y : BiCpx 𝒮 𝒯) (w : Y.X →ₗ[R] Y.X) (g : G) : Prop where
  bilin : Bilin (X := Y) (Y := Y) w
  deg : Bideg (X := Y) (Y := Y) w 0 g
  comm : ∀ y, Y.d (w y) = w (Y.d y)

/-- Cocycles of `Hom (P, Y)` are taken to coboundaries by `w`. -/
def Kills (P Y : BiCpx 𝒮 𝒯) (w : Y.X →ₗ[R] Y.X) (g : G) : Prop :=
  ∀ (m : ℤ) (k : G) (φ : P.X →ₗ[R] Y.X), Bilin φ → Bideg φ m k → (∀ x, Y.d (φ x) = (eps m : R) • φ (P.d x)) →
    ∃ ψ : P.X →ₗ[R] Y.X, Bilin ψ ∧ Bideg ψ (m - 1) (k + g) ∧ ∀ x, w (φ x) = Y.d (ψ x) + (eps m : R) • ψ (P.d x)

variable {P Y Y' : BiCpx 𝒮 𝒯}

theorem Kills.iff (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (hP : Projective P) (hb : P.BoundedAbove) {ρ : BiCpx.Hom Y Y'}
    (hρ : ρ.IsQuasiIso) {g : G} {w : Y.X →ₗ[R] Y.X} {w' : Y'.X →ₗ[R] Y'.X} (hw : IsOp Y w g) (hw' : IsOp Y' w' g)
    (h : ∀ y, ρ.f (w y) = w' (ρ.f y)) : Kills P Y w g ↔ Kills P Y' w' g := by
  have hρd : Bideg ρ.f 0 (0 : G) := fun p k x hx => by rw [add_zero, add_zero]; exact ρ.mem hx
  constructor
  · intro H m k φ h1 h2 hd
    obtain ⟨φ', a1, a2, a3, ψ, b1, b2, b3⟩ := hom_surj hS hT hP hb hρ h1 h2 hd
    obtain ⟨χ, c1, c2, c3⟩ := H m k φ' a1 a2 a3
    refine ⟨ρ.f ∘ₗ χ + w' ∘ₗ ψ, ((bilin_hom ρ).comp c1).add (hw'.bilin.comp b1),
      (hρd.comp c2 (add_zero _) (add_zero _)).add (hw'.deg.comp b2 (add_zero _) rfl), fun x => ?_⟩
    rw [b3, map_add, ← h, c3, map_add, map_add, map_smul, map_smul, ρ.comm, ← hw'.comm, LinearMap.add_apply,
      LinearMap.add_apply, map_add, smul_add]
    exact add_add_add_comm _ _ _ _
  · intro H m k φ h1 h2 hd
    obtain ⟨χ, c1, c2, c3⟩ := H m k (ρ.f ∘ₗ φ) ((bilin_hom ρ).comp h1) (hρd.comp h2 (add_zero _) (add_zero _)) fun x => by
      rw [LinearMap.comp_apply, ← ρ.comm, hd, map_smul]; rfl
    refine hom_inj hS hT hP hb hρ (φ := w ∘ₗ φ) (hw.bilin.comp h1) (hw.deg.comp h2 (add_zero _) rfl) (fun x => ?_)
      ⟨χ, c1, c2, fun x => (h _).trans (c3 x)⟩
    rw [LinearMap.comp_apply, hw.comm, hd, map_smul]; rfl

/-- A property that passes along quasi-isomorphisms in both directions is a property of the derived category. -/
theorem BiCpx.QIso.iff {p : BiCpx 𝒮 𝒯 → Prop} (h : ∀ (X Y : BiCpx 𝒮 𝒯) (φ : BiCpx.Hom X Y), φ.IsQuasiIso → (p X ↔ p Y))
    (hXY : BiCpx.QIso Y Y') : p Y ↔ p Y' := by
  induction hXY with
  | rel X Y h' => obtain ⟨φ, h'⟩ := h'; exact h X Y φ h'
  | refl X => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

/-! ### Exchange of the two actions -/

/-- The same map between the complexes with the actions exchanged. -/
def BiCpx.Hom.swap (φ : BiCpx.Hom Y Y') : BiCpx.Hom Y.swap Y'.swap := ⟨φ.f, φ.right, φ.left, φ.mem, φ.comm⟩

theorem BiCpx.QIso.swap (h : BiCpx.QIso Y Y') : BiCpx.QIso Y.swap Y'.swap :=
  h.map BiCpx.swap fun _ _ φ hφ => ⟨φ.swap, ⟨hφ.surj, hφ.inj⟩⟩

theorem Projective.swap (h : Projective P) : Projective P.swap := fun M N π h1 h2 h3 φ h4 h5 => by
  obtain ⟨ψ, a, b, c⟩ := h M.swap N.swap π h1 ⟨h2.right, h2.left⟩ h3 φ ⟨h4.right, h4.left⟩ h5
  exact ⟨ψ, ⟨a.right, a.left⟩, b, c⟩

theorem Kills.swap {w : Y.X →ₗ[R] Y.X} {g : G} (h : Kills P Y w g) : Kills P.swap Y.swap w g := fun m k φ h1 h2 h3 => by
  obtain ⟨ψ, a, b, c⟩ := h m k φ ⟨h1.right, h1.left⟩ h2 h3
  exact ⟨ψ, ⟨a.right, a.left⟩, b, c⟩

/-! ### The symmetry of the tensor product -/

section Twist

variable (X : BiCpx 𝒮 𝒯') (F : BiCpx 𝒮' 𝒯)

/-- The projection to the even degrees, for `b = 0`, or to the odd degrees, for `b = 1`. -/
def par (X : BiCpx 𝒮 𝒯) (b : ℤ) : X.X →ₗ[R] X.X := diag X.internal fun i => if i.1 % 2 = b then 1 else 0

variable {X F}

theorem par_apply {X : BiCpx 𝒮 𝒯} (b : ℤ) {i : ℤ × G} {x : X.X} (hx : x ∈ X.gr i) :
    par X b x = if i.1 % 2 = b then x else 0 := by
  rw [par, diag_apply _ _ hx]; split_ifs
  · exact one_smul _ _
  · exact zero_smul _ _

theorem par_mem {X : BiCpx 𝒮 𝒯} (b : ℤ) {i : ℤ × G} {x : X.X} (hx : x ∈ X.gr i) : par X b x ∈ X.gr i := by
  rw [par_apply b hx]; split_ifs
  · exact hx
  · exact zero_mem _

theorem par_d {X : BiCpx 𝒮 𝒯} {b c : ℤ} (h : b = 0 ∧ c = 1 ∨ b = 1 ∧ c = 0) (x : X.X) : par X b (X.d x) = X.d (par X c x) := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := par X b ∘ₗ X.d) (g := X.d ∘ₗ par X c) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, par_apply b (X.d_mem (p := i.1) (g := i.2) hx), par_apply c hx]
  by_cases hi : i.1 % 2 = c
  · rw [if_pos hi, if_pos (by change (i.1 + 1) % 2 = b; omega)]
  · rw [if_neg hi, if_neg (by change ¬ (i.1 + 1) % 2 = b; omega), map_zero]

theorem eps_even {p : ℤ} (h : p % 2 = 0) : (eps p : R) = 1 := by
  rw [eps, Int.negOnePow_even p (Int.even_iff.2 h)]; simp
theorem eps_odd {p : ℤ} (h : p % 2 = 1) : (eps p : R) = -1 := by
  rw [eps, Int.negOnePow_odd p (Int.odd_iff.2 h)]; simp

theorem par_sgn_zero {X : BiCpx 𝒮 𝒯} (x : X.X) : par X 0 (X.sgn x) = par X 0 x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := par X 0 ∘ₗ X.sgn) (g := par X 0) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, X.sgn_apply hx, map_smul, par_apply 0 hx]
  split_ifs with h
  · rw [eps_even h, one_smul]
  · rw [smul_zero]

theorem par_sgn_one {X : BiCpx 𝒮 𝒯} (x : X.X) : par X 1 (X.sgn x) = -par X 1 x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := par X 1 ∘ₗ X.sgn) (g := -par X 1) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, X.sgn_apply hx, map_smul, LinearMap.neg_apply, par_apply 1 hx]
  split_ifs with h
  · rw [eps_odd h, neg_smul, one_smul]
  · rw [smul_zero, neg_zero]

theorem par_linear {X : BiCpx 𝒮 𝒯} (hS : IsInternal 𝒮) (b : ℤ) (a : S) (x : X.X) : par X b (a • x) = a • par X b x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := par X b ∘ₗ Algebra.lsmul R R X.X a)
    (g := Algebra.lsmul R R X.X a ∘ₗ par X b) fun i x hx => ?_) x
  refine induction hS (p := fun a => par X b (a • x) = a • par X b x) (by simp only [zero_smul, map_zero])
    (fun a b ha hb => by simp only [add_smul, map_add, ha, hb]) (fun g a ha => ?_) a
  change par X b (a • x) = a • par X b x
  rw [par_apply b (X.left_mem (p := i.1) ha hx), par_apply b hx]
  split_ifs
  · rfl
  · rw [smul_zero]

/-- The exchange of the factors, without signs. -/
def flip : TenX X F →ₗ[R] TenX F.swap X.swap := (TensorProduct.comm R X.X F.X).toLinearMap

theorem flip_tn (x : X.X) (y : F.X) : flip (tn x y : TenX X F) = tn (X := F.swap) (Y := X.swap) y x := rfl

variable (X F) in
/-- The map `x ⊗ y ↦ (-1)^(p q) y ⊗ x`, for `x` of degree `p` and `y` of degree `q`. -/
def twistMap : TenX X F →ₗ[R] TenX F.swap X.swap :=
  flip ∘ₗ (tmap (par X 0) LinearMap.id + tmap (par X 1) F.sgn)

theorem twistMap_tn (x : X.X) (y : F.X) : twistMap X F (tn x y) =
    tn (X := F.swap) (Y := X.swap) y (par X 0 x) + tn (X := F.swap) (Y := X.swap) (F.sgn y) (par X 1 x) := rfl

/-- The symmetry of the tensor product, as a map of complexes. -/
def twist (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) : BiCpx.Hom (ten X F hS) (ten F.swap X.swap hT).swap where
  f := twistMap X F
  left a z := LinearMap.congr_fun (ten_ext (f := twistMap X F ∘ₗ Algebra.lsmul R R (TenX X F) a)
    (g := Algebra.lsmul R R (TenX F.swap X.swap) a ∘ₗ twistMap X F) fun x y => by
      change twistMap X F (tn (a • x) y) = a • twistMap X F (tn x y)
      rw [twistMap_tn, twistMap_tn, par_linear hS, par_linear hS, smul_add]; rfl) z
  right a z := LinearMap.congr_fun (ten_ext (f := twistMap X F ∘ₗ Algebra.lsmul R R (TenX X F) a)
    (g := Algebra.lsmul R R (TenX F.swap X.swap) a ∘ₗ twistMap X F) fun x y => by
      change twistMap X F (tn x (a • y)) = a • twistMap X F (tn x y)
      rw [twistMap_tn, twistMap_tn, F.sgn_right hT, smul_add]; rfl) z
  mem {k z} hz := tenGr_induction (f := twistMap X F) (K := tenGr F.swap X.swap k)
    (fun i j hij x hx y hy => add_mem (tn_mem (X := F.swap) (Y := X.swap) ((add_comm j i).trans hij) hy (par_mem 0 hx))
      (tn_mem (X := F.swap) (Y := X.swap) ((add_comm j i).trans hij) (F.sgn_mem hy) (par_mem 1 hx))) hz
  comm z := LinearMap.congr_fun (ten_ext (f := twistMap X F ∘ₗ tenD X F) (g := tenD F.swap X.swap ∘ₗ twistMap X F)
    fun x y => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, tenD_tn, map_add, twistMap_tn, twistMap_tn, twistMap_tn, map_add,
        tenD_tn, tenD_tn, par_d (Or.inl ⟨rfl, rfl⟩), par_d (Or.inr ⟨rfl, rfl⟩), par_sgn_zero, par_sgn_one, F.sgn_d]
      change _ = tn (X := F.swap) (Y := X.swap) (F.d y) (par X 0 x) +
        tn (X := F.swap) (Y := X.swap) (F.sgn y) (X.d (par X 0 x)) + (tn (X := F.swap) (Y := X.swap) (F.d (F.sgn y)) (par X 1 x) +
        tn (X := F.swap) (Y := X.swap) (F.sgn (F.sgn y)) (X.d (par X 1 x)))
      have e : tn (X := F.swap) (Y := X.swap) (-F.d (F.sgn y)) (-par X 1 x) =
          tn (X := F.swap) (Y := X.swap) (F.d (F.sgn y)) (par X 1 x) := by
        change (-F.d (F.sgn y)) ⊗ₜ[R] (-par X 1 x) = (F.d (F.sgn y)) ⊗ₜ[R] (par X 1 x)
        rw [TensorProduct.neg_tmul, TensorProduct.tmul_neg, neg_neg]
      rw [e, F.sgn_sgn]
      abel) z

theorem par_par {X : BiCpx 𝒮 𝒯} (x : X.X) : par X 0 x + par X 1 x = x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := par X 0 + par X 1) (g := LinearMap.id) fun i x hx => ?_) x
  rw [LinearMap.add_apply, par_apply 0 hx, par_apply 1 hx, LinearMap.id_apply]
  obtain h | h := Int.emod_two_eq_zero_or_one i.1 <;> simp [h]

theorem twist_twist (z : TenX X F) : twistMap F.swap X.swap (twistMap X F z) = z :=
  LinearMap.congr_fun (hom_ext (tensor_internal X.internal F.internal) (f := twistMap F.swap X.swap ∘ₗ twistMap X F)
    (g := LinearMap.id) fun k z hz => by
      have := tenGr_induction (k := k) (f := twistMap F.swap X.swap ∘ₗ twistMap X F - LinearMap.id) (K := ⊥)
        (fun i j _ x hx y hy => ?_) hz
      · exact sub_eq_zero.1 ((Submodule.mem_bot R).1 this)
      · rw [Submodule.mem_bot, LinearMap.sub_apply, sub_eq_zero, LinearMap.comp_apply, twistMap_tn, map_add]
        have a0 := fun b => par_apply (X := X) b hx
        have b0 := fun b => par_apply (X := F) b hy
        refine (congrArg₂ (· + ·) (twistMap_tn (X := F.swap) (F := X.swap) y (par X 0 x))
          (twistMap_tn (X := F.swap) (F := X.swap) (F.sgn y) (par X 1 x))).trans ?_
        change tn (par X 0 x) (par F 0 y) + tn (X.sgn (par X 0 x)) (par F 1 y) + (tn (par X 1 x) (par F 0 (F.sgn y)) +
          tn (X.sgn (par X 1 x)) (par F 1 (F.sgn y))) = tn x y
        rw [par_sgn_zero, par_sgn_one, X.sgn_apply (par_mem 0 hx), X.sgn_apply (par_mem 1 hx), a0, a0, b0, b0]
        obtain h | h := Int.emod_two_eq_zero_or_one i.1 <;> obtain h' | h' := Int.emod_two_eq_zero_or_one j.1 <;>
          simp [h, h', eps_even, eps_odd, TensorProduct.tmul_neg, TensorProduct.neg_tmul, tn]) z

theorem twist_isQuasiIso (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) : (twist (X := X) (F := F) hS hT).IsQuasiIso where
  surj y hy := ⟨twistMap F.swap X.swap y, ((twist (X := F.swap) (F := X.swap) hT hS).comm y).symm.trans
    ((congrArg _ hy).trans (map_zero _)), 0, ((twist_twist (X := F.swap) (F := X.swap) y).symm.trans (add_zero _).symm).trans
      (congrArg (_ + ·) (map_zero _).symm)⟩
  inj x hx := by
    rintro ⟨z, hz⟩
    refine ⟨twistMap F.swap X.swap z, ?_⟩
    exact ((twist_twist x).symm.trans (congrArg _ hz)).trans ((twist (X := F.swap) (F := X.swap) hT hS).comm z)

/-- The statement for `X ⊗ F` follows from the statement for `F ⊗ X` with the actions exchanged. -/
theorem Kills.of_twist (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) {P : BiCpx 𝒮 𝒯} {w : TenX X F →ₗ[R] TenX X F}
    {w' : TenX F.swap X.swap →ₗ[R] TenX F.swap X.swap} {g : G} (H : Kills P.swap (ten F.swap X.swap hT) w' g)
    (h : ∀ z, twistMap X F (w z) = w' (twistMap X F z)) : Kills P (ten X F hS) w g := by
  intro m k φ h1 h2 h3
  let θ : BiCpx.Hom (ten X F hS) (ten F.swap X.swap hT).swap := twist hS hT
  let θ' : BiCpx.Hom (ten F.swap X.swap hT) (ten X F hS).swap := twist (X := F.swap) (F := X.swap) hT hS
  have e : ∀ z, θ'.f (θ.f z) = z := twist_twist
  obtain ⟨ψ, a1, a2, a3⟩ := H m k (θ.f ∘ₗ φ)
    ⟨fun a x => (congrArg θ.f (h1.right a x)).trans (θ.right a _), fun a x => (congrArg θ.f (h1.left a x)).trans (θ.left a _)⟩
    (fun p l x hx => θ.mem (h2 p l x hx)) fun x => by
      refine (θ.comm (φ x)).symm.trans ((congrArg θ.f (h3 x)).trans (map_smul θ.f _ _))
  refine ⟨θ'.f ∘ₗ ψ, ⟨fun a x => (congrArg θ'.f (a1.right a x)).trans (θ'.right a _),
    fun a x => (congrArg θ'.f (a1.left a x)).trans (θ'.left a _)⟩, fun p l x hx => θ'.mem (a2 p l x hx), fun x => ?_⟩
  refine (e (w (φ x))).symm.trans ((congrArg θ'.f ((h (φ x)).trans (a3 x))).trans ?_)
  rw [map_add, map_smul]
  exact congrArg (· + _) (θ'.comm (ψ x))

end Twist

/-! ### Homotopic actions -/

section Left

variable {I X : BiCpx 𝒮 𝒯'} {F : BiCpx 𝒮' 𝒯} {z : S} {b : T'} {g : G}

/-- Left multiplication by `z` minus right multiplication by `b`. -/
def diff (X : BiCpx 𝒮 𝒯') (z : S) (b : T') : X.X →ₗ[R] X.X := Algebra.lsmul R R X.X z - Algebra.lsmul R R X.X b

theorem diff_apply (X : BiCpx 𝒮 𝒯') (z : S) (b : T') (x : X.X) : diff X z b x = z • x - b • x := rfl

theorem diff_mem (hz : z ∈ 𝒮 g) (hb : b ∈ 𝒯' g) {i : ℤ × G} {x : X.X} (hx : x ∈ X.gr i) :
    diff X z b x ∈ X.gr (i.1, g + i.2) := sub_mem (X.left_mem hz hx) (X.right_mem hb hx)

theorem diff_d (x : X.X) : X.d (diff X z b x) = diff X z b (X.d x) := by
  rw [diff_apply, diff_apply, map_sub, X.d_left, X.d_right]

theorem diff_sgn (hz : z ∈ 𝒮 g) (hb : b ∈ 𝒯' g) (x : X.X) : X.sgn (diff X z b x) = diff X z b (X.sgn x) := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := X.sgn ∘ₗ diff X z b) (g := diff X z b ∘ₗ X.sgn) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, X.sgn_apply hx, X.sgn_apply (diff_mem hz hb hx), map_smul]

theorem isOp_diff (hS : IsInternal 𝒮) (hz : z ∈ 𝒮 g) (hb : b ∈ 𝒯' g) (hzc : ∀ a : S, z * a = a * z) :
    IsOp (ten X F hS) (tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id) g where
  bilin := by
    refine ⟨fun a w => LinearMap.congr_fun (ten_ext
      (f := tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id ∘ₗ Algebra.lsmul R R (TenX X F) a)
      (g := Algebra.lsmul R R (TenX X F) a ∘ₗ tmap (diff X z b) LinearMap.id) fun x y => ?_) w, fun a w =>
      LinearMap.congr_fun (ten_ext
      (f := tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id ∘ₗ Algebra.lsmul R R (TenX X F) a)
      (g := Algebra.lsmul R R (TenX X F) a ∘ₗ tmap (diff X z b) LinearMap.id) fun x y => rfl) w⟩
    change tn (diff X z b (a • x)) y = tn (a • diff X z b x) y
    rw [diff_apply, diff_apply, smul_sub, smul_smul, hzc, mul_smul, ← smul_comm a b]
  deg p k w hw := tenGr_induction (f := tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id) (fun i j hij x hx y hy =>
    tn_mem (i := (i.1, g + i.2)) (Prod.ext_iff.2 ⟨(congrArg Prod.fst hij).trans (add_zero p).symm, by
      have : i.2 + j.2 = k := congrArg Prod.snd hij
      change g + i.2 + j.2 = k + g
      rw [add_assoc, this, add_comm]⟩) (diff_mem hz hb hx) hy) hw
  comm w := LinearMap.congr_fun (ten_ext (f := tenD X F ∘ₗ tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id)
    (g := tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id ∘ₗ tenD X F) fun x y => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, tmap_tn, tenD_tn, tenD_tn, map_add, tmap_tn, tmap_tn, diff_d,
        diff_sgn hz hb]; rfl) w

theorem kills_homotopy (hS : IsInternal 𝒮) {P : BiCpx 𝒮 𝒯} {ψ : I.X →ₗ[R] I.X} (h1 : ∀ (a : S) x, ψ (a • x) = a • ψ x)
    (h2 : Bideg (X := I) (Y := I) ψ (-1) g) (h : ∀ x, diff I z b x = I.d (ψ x) + ψ (I.d x)) :
    Kills P (ten I F hS) (tmap (X' := I) (Y' := F) (diff I z b) LinearMap.id) g := by
  have hs : ∀ x, I.sgn (ψ x) = -ψ (I.sgn x) := fun x => LinearMap.congr_fun (hom_ext I.internal (f := I.sgn ∘ₗ ψ)
    (g := -(ψ ∘ₗ I.sgn)) fun i x hx => by
      rw [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.comp_apply, I.sgn_apply hx, I.sgn_apply (h2 i.1 i.2 x hx),
        map_smul, ← neg_smul]
      exact congrArg (· • ψ x) (eps_pred i.1)) x
  let Ψ : TenX I F →ₗ[R] TenX I F := tmap ψ LinearMap.id
  have key : ∀ w, tmap (X' := I) (Y' := F) (diff I z b) LinearMap.id w = tenD I F (Ψ w) + Ψ (tenD I F w) := fun w =>
    LinearMap.congr_fun (ten_ext (g := tenD I F ∘ₗ Ψ + Ψ ∘ₗ tenD I F) fun x y => by
      change tn (diff I z b x) y = tn (I.d (ψ x)) y + tn (I.sgn (ψ x)) (F.d y) + (tn (ψ (I.d x)) y + tn (ψ (I.sgn x)) (F.d y))
      rw [h, hs, add_tn, neg_tn]; abel) w
  intro m k φ f1 f2 f3
  refine ⟨Ψ ∘ₗ φ, ⟨fun a x => ?_, fun a x => ?_⟩, fun p l x hx => ?_, fun x => ?_⟩
  · refine (congrArg Ψ (f1.left a x)).trans ?_
    exact LinearMap.congr_fun (ten_ext (f := Ψ ∘ₗ Algebra.lsmul R R (TenX I F) a)
      (g := Algebra.lsmul R R (TenX I F) a ∘ₗ Ψ) fun x y => congrArg (tn · y) (h1 a x)) (φ x)
  · refine (congrArg Ψ (f1.right a x)).trans ?_
    exact LinearMap.congr_fun (ten_ext (f := Ψ ∘ₗ Algebra.lsmul R R (TenX I F) a)
      (g := Algebra.lsmul R R (TenX I F) a ∘ₗ Ψ) fun x y => rfl) (φ x)
  · refine tenGr_induction (f := Ψ) (fun i j hij x hx y hy => tn_mem (i := (i.1 + -1, i.2 + g)) ?_ (h2 i.1 i.2 x hx) hy)
      (f2 p l x hx)
    have e1 : i.1 + j.1 = p + m := congrArg Prod.fst hij
    have e2 : i.2 + j.2 = l + k := congrArg Prod.snd hij
    refine Prod.ext ?_ ?_
    · change i.1 + -1 + j.1 = p + (m - 1); omega
    · change i.2 + g + j.2 = l + (k + g); rw [add_right_comm, e2, add_assoc]
  · refine (key (φ x)).trans ?_
    rw [show tenD I F (φ x) = _ from f3 x, map_smul]; rfl

/-- **If `z` on the left and `b` on the right of `I` are homotopic, then `z ⊗ 1` and `b ⊗ 1` agree on the cohomology of
`Hom (P, X ⊗ F)`**, for `X` isomorphic to `I` in the derived category and `F` bounded and flat. -/
theorem kills_left (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) {P : BiCpx 𝒮 𝒯} (hP : Projective P) (hb : P.BoundedAbove)
    [Module.Flat R F.X] (hF : F.Bounded) (hz : z ∈ 𝒮 g) (hzc : ∀ a : S, z * a = a * z) (hb' : b ∈ 𝒯' g)
    {ψ : I.X →ₗ[R] I.X} (h1 : ∀ (a : S) x, ψ (a • x) = a • ψ x)
    (h2 : Bideg (X := I) (Y := I) ψ (-1) g) (h : ∀ x, diff I z b x = I.d (ψ x) + ψ (I.d x)) (hX : BiCpx.QIso X I) :
    Kills P (ten X F hS) (tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id) g :=
  (hX.iff (p := fun X => Kills P (ten X F hS) (tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id) g)
    fun X Y ρ hρ => Kills.iff hS hT hP hb (tenMap_isQuasiIso hS hF hρ) (isOp_diff hS hz hb' hzc) (isOp_diff hS hz hb' hzc)
      fun w => LinearMap.congr_fun (ten_ext
        (f := tmap (X' := Y) (Y' := F) ρ.f LinearMap.id ∘ₗ tmap (X' := X) (Y' := F) (diff X z b) LinearMap.id)
        (g := tmap (X' := Y) (Y' := F) (diff Y z b) LinearMap.id ∘ₗ tmap ρ.f LinearMap.id) fun x y =>
          congrArg (tn · y) (by rw [diff_apply, diff_apply, map_sub, ρ.left, ρ.right])) w).2
    (kills_homotopy hS h1 h2 h)

end Left

end MathlibExt.DGBimodule
