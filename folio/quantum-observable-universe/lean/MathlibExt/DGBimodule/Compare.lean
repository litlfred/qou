import MathlibExt.DGBimodule.Twist

/-!
# Maps into a tensor product and families of finite support

`P` is a free complex over `S` and `T` with a finite basis in every cohomological degree, and `X`, `Y` are bounded, flat
complexes. The degree one elements act on maps `P → X ⊗ Y` from the outside, by `s` on `X` and `t` on `Y` (`outp`), and from
the inside, by `t'` on `X` and `s'` on `Y` (`innp`). We suppose that the two actions agree on cocycles up to coboundaries.

* `exists_lift_fam`: a family of finite support comes from a map `P → X ⊗ Y`, after a twist.
* `exists_pow_of_famT`: a map with family zero is torsion.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

section MapD

variable {R S T : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : ℤ → Submodule R S}
  {𝒯 : ℤ → Submodule R T} {S' T' : Type u} [Ring S'] [Algebra R S'] [Ring T'] [Algebra R T'] {𝒮' : ℤ → Submodule R S'}
  {𝒯' : ℤ → Submodule R T'} {X : BiCpx 𝒮 𝒯'} {Y : BiCpx 𝒮' 𝒯} {P : BiCpx 𝒮 𝒯}

variable (X Y) in
/-- The action of `s ^ l` on `X` and of `t ^ l` on `Y`. -/
def outp (s : S) (t : T) (l : ℕ) : TenX X Y →ₗ[R] TenX X Y := tmap (Algebra.lsmul R R X.X (s ^ l)) (Algebra.lsmul R R Y.X (t ^ l))
variable (X Y) in
/-- The action of `t' ^ l` on `X` and of `s' ^ l` on `Y`. -/
def innp (s' : S') (t' : T') (l : ℕ) : TenX X Y →ₗ[R] TenX X Y :=
  tmap (Algebra.lsmul R R X.X (t' ^ l)) (Algebra.lsmul R R Y.X (s' ^ l))

variable {s : S} {t : T} {s' : S'} {t' : T'}

theorem outp_tn (l : ℕ) (x : X.X) (y : Y.X) : outp X Y s t l (tn x y) = tn (s ^ l • x) (t ^ l • y) := rfl
theorem innp_tn (l : ℕ) (x : X.X) (y : Y.X) : innp X Y s' t' l (tn x y) = tn (t' ^ l • x) (s' ^ l • y) := rfl

theorem outp_outp (a b : ℕ) (z : TenX X Y) : outp X Y s t a (outp X Y s t b z) = outp X Y s t (a + b) z :=
  LinearMap.congr_fun (ten_ext (f := outp X Y s t a ∘ₗ outp X Y s t b) (g := outp X Y s t (a + b)) fun x y => by
    rw [LinearMap.comp_apply, outp_tn, outp_tn, outp_tn, smul_smul, smul_smul, ← pow_add, ← pow_add]) z
theorem innp_innp (a b : ℕ) (z : TenX X Y) : innp X Y s' t' a (innp X Y s' t' b z) = innp X Y s' t' (a + b) z :=
  LinearMap.congr_fun (ten_ext (f := innp X Y s' t' a ∘ₗ innp X Y s' t' b) (g := innp X Y s' t' (a + b)) fun x y => by
    rw [LinearMap.comp_apply, innp_tn, innp_tn, innp_tn, smul_smul, smul_smul, ← pow_add, ← pow_add]) z
theorem innp_outp (a b : ℕ) (z : TenX X Y) : innp X Y s' t' a (outp X Y s t b z) = outp X Y s t b (innp X Y s' t' a z) :=
  LinearMap.congr_fun (ten_ext (f := innp X Y s' t' a ∘ₗ outp X Y s t b) (g := outp X Y s t b ∘ₗ innp X Y s' t' a)
    fun x y => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, innp_tn, outp_tn, innp_tn, outp_tn, ← smul_comm (s ^ b) (t' ^ a),
        smul_comm (s' ^ a) (t ^ b)]) z

theorem stst_eq (l : ℕ) (z : TenX X Y) : stst s t' s' t X Y l z = outp X Y s t l (innp X Y s' t' l z) :=
  LinearMap.congr_fun (ten_ext (f := stst s t' s' t X Y l) (g := outp X Y s t l ∘ₗ innp X Y s' t' l) fun x y => by
    rw [LinearMap.comp_apply, innp_tn, outp_tn, ← smul_comm (s' ^ l) (t ^ l)]
    exact congrArg₂ tn (st_pow_eq l x) (st_pow_eq l y)) z

theorem isOp_innp (h : IsInternal 𝒮) (h𝒯' : IsInternal 𝒯') (l : ℕ) (hs : s' ^ l ∈ 𝒮' l)
    (ht : t' ^ l ∈ 𝒯' l) : IsOp (ten X Y h) (innp X Y s' t' l) (2 * (l : ℤ)) where
  bilin := ⟨fun a z => LinearMap.congr_fun (ten_ext (f := innp X Y s' t' l ∘ₗ Algebra.lsmul R R (TenX X Y) a)
      (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ innp X Y s' t' l) fun x y =>
        congrArg (tn · (s' ^ l • y)) (smul_comm a (t' ^ l) x).symm) z,
    fun a z => LinearMap.congr_fun (ten_ext (f := innp X Y s' t' l ∘ₗ Algebra.lsmul R R (TenX X Y) a)
      (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ innp X Y s' t' l) fun x y => congrArg (tn (t' ^ l • x)) (smul_comm (s' ^ l) a y)) z⟩
  deg p k z hz := tenGr_induction (K := tenGr X Y (p + 0, k + 2 * l)) (f := innp X Y s' t' l) (fun i j hij x hx y hy =>
    tn_mem (i := (i.1, l + i.2)) (j := (j.1, l + j.2)) (Prod.ext (show i.1 + j.1 = p + 0 by
        rw [add_zero]; exact (Prod.ext_iff.1 hij).1)
      (show (l : ℤ) + i.2 + (l + j.2) = k + 2 * l by have : i.2 + j.2 = k := (Prod.ext_iff.1 hij).2; omega))
      (X.right_mem ht hx) (Y.left_mem hs hy)) hz
  comm z := LinearMap.congr_fun (ten_ext (f := tenD X Y ∘ₗ innp X Y s' t' l) (g := innp X Y s' t' l ∘ₗ tenD X Y) fun x y => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, innp_tn, tenD_tn, tenD_tn, map_add, innp_tn, innp_tn, X.d_right, Y.d_left,
      X.sgn_right h𝒯']) z

theorem isOp_outp (h : IsInternal 𝒮) (hsc : ∀ a : S, s * a = a * s) (htc : ∀ a : T, t * a = a * t) (l : ℕ)
    (hs : s ^ l ∈ 𝒮 l) (ht : t ^ l ∈ 𝒯 l) : IsOp (ten X Y h) (outp X Y s t l) (2 * (l : ℤ)) where
  bilin := ⟨fun a z => LinearMap.congr_fun (ten_ext (f := outp X Y s t l ∘ₗ Algebra.lsmul R R (TenX X Y) a)
      (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ outp X Y s t l) fun x y => congrArg (tn · (t ^ l • y)) (by
        change s ^ l • a • x = a • s ^ l • x
        rw [smul_smul, smul_smul, (Commute.pow_left (show Commute s a from hsc a) l).eq])) z,
    fun a z => LinearMap.congr_fun (ten_ext (f := outp X Y s t l ∘ₗ Algebra.lsmul R R (TenX X Y) a)
      (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ outp X Y s t l) fun x y => congrArg (tn (s ^ l • x)) (by
        change t ^ l • a • y = a • t ^ l • y
        rw [smul_smul, smul_smul, (Commute.pow_left (show Commute t a from htc a) l).eq])) z⟩
  deg p k z hz := tenGr_induction (K := tenGr X Y (p + 0, k + 2 * l)) (f := outp X Y s t l) (fun i j hij x hx y hy =>
    tn_mem (i := (i.1, l + i.2)) (j := (j.1, l + j.2)) (Prod.ext (show i.1 + j.1 = p + 0 by
        rw [add_zero]; exact (Prod.ext_iff.1 hij).1)
      (show (l : ℤ) + i.2 + (l + j.2) = k + 2 * l by have : i.2 + j.2 = k := (Prod.ext_iff.1 hij).2; omega))
      (X.left_mem hs hx) (Y.right_mem ht hy)) hz
  comm z := LinearMap.congr_fun (ten_ext (f := tenD X Y ∘ₗ outp X Y s t l) (g := outp X Y s t l ∘ₗ tenD X Y) fun x y => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, outp_tn, tenD_tn, tenD_tn, map_add, outp_tn, outp_tn, X.d_left, Y.d_right,
      X.sgn_left h]) z

theorem mapD_apply (m : ℤ) (ψ : P.X →ₗ[R] TenX X Y) (x : P.X) :
    mapD m ψ x = tenD X Y (ψ x) - (eps m : R) • ψ (P.d x) := rfl

theorem mapD_comp {h : IsInternal 𝒮} {w : TenX X Y →ₗ[R] TenX X Y} {g : ℤ} (hw : IsOp (ten X Y h) w g) (m : ℤ)
    (ψ : P.X →ₗ[R] TenX X Y) : mapD m (w ∘ₗ ψ) = w ∘ₗ mapD m ψ := LinearMap.ext fun x => by
  rw [LinearMap.comp_apply, mapD_apply, mapD_apply, map_sub, map_smul]
  exact congrArg (· - (eps m : R) • w (ψ (P.d x))) (hw.comm _)

theorem mapD_add (m : ℤ) (ψ ψ' : P.X →ₗ[R] TenX X Y) : mapD m (ψ + ψ') = mapD m ψ + mapD m ψ' := LinearMap.ext fun x => by
  rw [LinearMap.add_apply, mapD_apply, mapD_apply, mapD_apply, LinearMap.add_apply, LinearMap.add_apply, map_add, smul_add]
  abel

theorem mapD_neg (m : ℤ) (ψ : P.X →ₗ[R] TenX X Y) : mapD m (-ψ) = -mapD m ψ := LinearMap.ext fun x => by
  rw [LinearMap.neg_apply, mapD_apply, mapD_apply, LinearMap.neg_apply, LinearMap.neg_apply, map_neg, smul_neg]
  abel

theorem mapD_mapD (h : IsInternal 𝒮) (m m' : ℤ) (hm : m' = m + 1) (ψ : P.X →ₗ[R] TenX X Y) : mapD m' (mapD m ψ) = 0 :=
  LinearMap.ext fun x => by
    subst hm
    rw [mapD_apply, mapD_apply, mapD_apply, map_sub, show tenD X Y (tenD X Y (ψ x)) = 0 from (ten X Y h).d_d _, P.d_d,
      map_zero, smul_zero, map_smul, eps_succ, neg_smul, sub_zero, zero_sub, sub_neg_eq_add, neg_add_cancel]; rfl

/-- A bilinear map with given values on the basis. -/
theorem IsBasis.exists_map {I : Type} {e : I → P.X} {c γ : I → ℤ} (he : IsBasis P e c γ)
    (Z : BiCpx 𝒮 𝒯) {m g : ℤ} (f : I → Z.X) (hf : ∀ i, f i ∈ Z.gr (c i + m, γ i + g)) :
    ∃ ψ : P.X →ₗ[R] Z.X, Bilin (X := P) (Y := Z) ψ ∧ Bideg (X := P) (Y := Z) ψ m g ∧ ∀ i, ψ (e i) = f i := by
  let E := LinearEquiv.ofBijective (ext e) he.bijective
  let ψ : P.X →ₗ[R] Z.X := ext f ∘ₗ E.symm.toLinearMap
  have h1 : ∀ z, ψ (ext e z) = ext f z := fun z => congrArg (ext f) (E.symm_apply_apply z)
  refine ⟨ψ, ⟨fun a x => ?_, fun a x => ?_⟩, fun p k x hx => ?_, fun i => ?_⟩
  · obtain ⟨z, rfl⟩ := he.bijective.2 x
    rw [← ext_left, h1, h1, ext_left]
  · obtain ⟨z, rfl⟩ := he.bijective.2 x
    rw [← ext_right, h1, h1, ext_right]
  · obtain ⟨z, hz, rfl⟩ := he.gr _ x hx
    rw [h1]; exact ext_mem c γ Z.left_mem Z.right_mem hf hz
  · have := h1 (bas R S T i)
    rwa [ext_bas, ext_bas] at this

end MapD

end MathlibExt.DGBimodule
