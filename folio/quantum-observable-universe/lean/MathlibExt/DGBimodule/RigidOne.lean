import MathlibExt.DGBimodule.RigidMap

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The complex of maps into `F ⊗ F` at `t = 1`

`homOuter_one`: let `z` be central of degree one in `L`, and `A = L / (z - 1)`. Under the hypotheses `CompareData`, the complex
`homOuter P F` at `z = 1`, shifted by `-1`, is isomorphic in the derived category to `homOuter P' F'`, where `P'` is `P` at
`z = 1` and `F'` is `F` at `z = 1`, shifted by `-1`.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L A : Type u} [CommRing R] [Ring L] [Algebra R L] [Ring A] [Algebra R A] {𝓛 : ℤ → Submodule R L} {z : L}
  {π : L →ₐ[R] A} (hS : IsPointOne 𝓛 z π)

/-- A complex of bimodules at `z = 1`. -/
abbrev atOne (F : Bi 𝓛) : Bi (triv R A) := dehom F hS hS.op

/-- The map `x ↦ z^(-(g - n)) x z^(-n)`, for `x` of degree `g`, from `F` to `F` at `z = 1`. -/
abbrev kL (F : Bi 𝓛) (n : ℤ) : F.X →ₗ[R] (atOne hS F).X := kp (triv R A) (opGr (triv R A)) F hS hS.op n

/-- The map `x ↦ z^(-n) x z^(-(g - n))`, for `x` of degree `g`, from `F` to `F` at `z = 1`. -/
abbrev kR (F : Bi 𝓛) (n : ℤ) : F.X →ₗ[R] (atOne hS F).X :=
  IsDehom.kap (X := F.swap) (Y := (atOne hS F).swap) (op z) z (dcls (triv R A) (opGr (triv R A)) hS hS.op) (2 * n)

theorem kL_isNormal (F : Bi 𝓛) : IsNormal z (op z) π (AlgHom.op π) F (atOne hS F) (kL hS F) :=
  (isDehom_dehom hS hS.op F).isNormal
theorem kR_isNormal (F : Bi 𝓛) : IsNormal (op z) z (AlgHom.op π) π F.swap (atOne hS F).swap (kR hS F) :=
  (isDehom_dehom hS hS.op F).swap.isNormal

theorem exists_twists (F : Bi 𝓛) : ∃ ρ σ, IsTwist (X := F) (X₁ := atOne hS F) (kL hS F) ρ σ ∧
    IsTwist (X := F) (X₁ := atOne hS F) (kR hS F) σ ρ := by
  obtain ⟨ρ, σ, h⟩ := exists_twist (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op F
  refine ⟨ρ, σ, h, ⟨h.op', h.op, fun n x => ?_, h.inv', h.inv⟩⟩
  have hD := isDehom_dehom (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op F
  have key : ∀ (m : ℤ) (i : ℤ × ℤ), ∀ x ∈ F.gr i, kR hS F m x = kL hS F (i.2 - m) x := fun m i x hx => by
    have a := hD.swap.kap_eq (e := 2 * m) (i := i) (x := x) hx (a := (2 * m - i.2).toNat) (b := (i.2 - 2 * m).toNat) (by omega)
    have b := hD.kap_eq (e := 2 * (i.2 - m)) hx (a := (i.2 - 2 * m).toNat) (b := (2 * m - i.2).toNat) (by omega)
    refine a.trans (Eq.trans ?_ b.symm)
    exact congrArg _ (smul_comm (z ^ (i.2 - 2 * m).toNat) (op z ^ (2 * m - i.2).toNat) x).symm
  refine LinearMap.congr_fun (hom_ext F.internal (f := σ ∘ₗ kR hS F n) (g := kR hS F (n + 1)) fun i x hx => ?_) x
  rw [LinearMap.comp_apply, key _ i x hx, key _ i x hx, show i.2 - n = i.2 - (n + 1) + 1 by ring]
  have := h.kap (i.2 - (n + 1)) x
  refine (congrArg σ this.symm).trans ?_
  exact LinearMap.congr_fun h.inv' _

section Map

variable (P F : Bi 𝓛) (η : P.X →ₗ[R] P.X)

/-- The complex `F` at `z = 1`, shifted by `-1`. -/
abbrev shOne (F : Bi 𝓛) : Bi (triv R A) := (atOne hS F).shift (-1)

/-- The complex of maps at `z = 1`. -/
abbrev homOne : Bi (triv R A) := homOuter (atOne hS P) (shOne hS F) triv_graded.internal

/-- The normalisation of an element of degree `2 n`, with values in the shifted complex. -/
def nrm (n : ℤ) : TenX F F →ₗ[R] TenX (shOne hS F) (shOne hS F) :=
  shJ (atOne hS F) ∘ₗ normT (kL hS F) (kR hS F) (fun _ => 1) n 0

theorem nrm_apply (n g : ℤ) (w : TenX F F) :
    nrm hS F n w = shJ (atOne hS F) (normT (kL hS F) (kR hS F) (fun _ => 1) n g w) :=
  congrArg (shJ (atOne hS F)) (normT_one n 0 g w)

/-- `c` is the image of `ψ` under the comparison map. -/
def IsCmp (n : ℤ) (ψ : P.X →ₗ[R] TenX F F) (c : (homOne hS P F).X) : Prop :=
  ∀ k x, homVal c (kL hS P k x) = nrm hS F n (ψ (η x))

variable {P F η}

theorem IsCmp.unique {n : ℤ} {ψ : P.X →ₗ[R] TenX F F} {c c' : (homOne hS P F).X} (h : IsCmp hS P F η n ψ c)
    (h' : IsCmp hS P F η n ψ c') : c = c' :=
  Subtype.ext (kp_ext hS hS.op (f := homVal c) (g := homVal c') fun _ k x _ => (h k x).trans (h' k x).symm)

theorem exists_isCmp (hη : Bilin (X := P) (Y := P) η) (hη' : Bideg (X := P) (Y := P) η (-1) 1) {m n : ℤ}
    {ψ : P.X →ₗ[R] TenX F F} (hψ : ψ ∈ homGr P F (m, 2 * n)) :
    ∃ c ∈ (homOne hS P F).gr (m + 1, ()), IsCmp hS P F η n ψ c := by
  have hL := hS.graded.internal
  have hA := (triv_graded (R := R) (A := A)).internal
  obtain ⟨h1, h2⟩ := (mem_homGr hL).1 hψ
  have f1 : IsFam (M := ten (atOne hS F) (atOne hS F) hA) π (AlgHom.op π) (famT (kL hS F) (kR hS F) (fun _ => 1) n (ψ ∘ₗ η)) :=
    famT_isFam (kL_isNormal hS F) (kR_isNormal hS F) hA hL _ n (h1.comp hη)
  have f2 : FamDeg (M := ten (atOne hS F) (atOne hS F) hA) (famT (kL hS F) (kR hS F) (fun _ => 1) n (ψ ∘ₗ η)) (m - 1) :=
    famT_deg (kL_isNormal hS F) (kR_isNormal hS F) hA hL _ n (h2.comp hη' (by ring) rfl)
  obtain ⟨φ, hφ⟩ := exists_of_isFam (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op f1
  have b1 := ofFam_bilin hS hS.op f1 hφ
  have b2 := ofFam_deg hS hS.op f2 hφ
  have b3 : shJ (atOne hS F) ∘ₗ φ ∈ homGr (atOne hS P) (shOne hS F) (m + 1, ()) := by
    refine (mem_homGr hA).2 ⟨⟨fun a x => ?_, fun a x => ?_⟩, fun p _ x hx => ?_⟩
    · exact (congrArg (shJ (atOne hS F)) (b1.left a x)).trans (shJ_left (atOne hS F) hA a _)
    · exact (congrArg (shJ (atOne hS F)) (b1.right a x)).trans (shJ_right (atOne hS F) a _)
    · have := shJ_mem (atOne hS F) (b2 p x hx)
      rw [show p + (m - 1) + 2 = p + (m + 1) by ring] at this
      exact this
  refine ⟨homMk hA _ b3, homMk_mem hA b3, fun k x => ?_⟩
  refine (congrArg (shJ (atOne hS F)) (hφ k x)).trans ?_
  exact (nrm_apply hS F n (k + n) _).symm

variable (F) in
/-- **The comparison map**, with the sign that makes it compatible with the differentials. -/
theorem exists_cmpMap (hη : Bilin (X := P) (Y := P) η) (hη' : Bideg (X := P) (Y := P) η (-1) 1) :
    ∃ C : (homOuter P F hS.graded.internal).X →ₗ[R] (homOne hS P F).X,
      (∀ m n, ∀ ψ ∈ (homOuter P F hS.graded.internal).gr (m, 2 * n), C ψ ∈ (homOne hS P F).gr (m + 1, ()) ∧
        ∀ k x, homVal (C ψ) (kL hS P k x) = (eps m : R) • nrm hS F n (homVal ψ (η x))) ∧
      ∀ m n, ∀ ψ ∈ (homOuter P F hS.graded.internal).gr (m, 2 * n + 1), C ψ = 0 := by
  let Y := homOuter P F hS.graded.internal
  have h : ∀ i : ℤ × ℤ, ∀ ψ : Y.gr i, i.2 % 2 = 0 → ∃ c ∈ (homOne hS P F).gr (i.1 + 1, ()),
      IsCmp hS P F η (i.2 / 2) (homVal ψ.1) c := fun i ψ hi => by
    refine exists_isCmp hS hη hη' (m := i.1) ?_
    rw [show 2 * (i.2 / 2) = i.2 by omega]; exact ψ.2
  choose c hc hc' using h
  let f : ∀ i : ℤ × ℤ, Y.gr i →ₗ[R] (homOne hS P F).X := fun i => if hi : i.2 % 2 = 0 then
    { toFun := fun ψ => c i ψ hi
      map_add' := fun ψ χ => IsCmp.unique hS (hc' i _ hi) fun k x => by
        change homVal (c i ψ hi) _ + homVal (c i χ hi) _ = nrm hS F _ (homVal ψ.1 (η x) + homVal χ.1 (η x))
        rw [hc' i ψ hi, hc' i χ hi, map_add]
      map_smul' := fun r ψ => IsCmp.unique hS (hc' i _ hi) fun k x => by
        change r • homVal (c i ψ hi) _ = nrm hS F _ (r • homVal ψ.1 (η x))
        rw [hc' i ψ hi, map_smul] } else 0
  let C₀ : Y.X →ₗ[R] (homOne hS P F).X := glue Y.internal f
  refine ⟨C₀ ∘ₗ Y.sgn, fun m n ψ hψ => ?_, fun m n ψ hψ => ?_⟩
  · have hi : ((m, 2 * n) : ℤ × ℤ).2 % 2 = 0 := by change 2 * n % 2 = 0; omega
    have e : C₀ ψ = c (m, 2 * n) ⟨ψ, hψ⟩ hi := by
      refine (glue_apply Y.internal _ hψ).trans ?_
      simp only [f, dif_pos hi]; rfl
    rw [LinearMap.comp_apply, Y.sgn_apply hψ, map_smul, e]
    refine ⟨Submodule.smul_mem _ _ (hc _ _ hi), fun k x => congrArg ((eps m : R) • ·) ((hc' _ _ hi k x).trans ?_)⟩
    rw [show ((m, 2 * n) : ℤ × ℤ).2 / 2 = n by change 2 * n / 2 = n; omega]
  · have hi : ¬ ((m, 2 * n + 1) : ℤ × ℤ).2 % 2 = 0 := by change ¬ (2 * n + 1) % 2 = 0; omega
    rw [LinearMap.comp_apply, Y.sgn_apply hψ, map_smul]
    refine (congrArg ((eps m : R) • ·) ((glue_apply Y.internal _ hψ).trans ?_)).trans (smul_zero _)
    simp only [f, dif_neg hi]; rfl

end Map

section Main

variable {P F : Bi 𝓛} {η : P.X →ₗ[R] P.X} {I : Type} {e : I → P.X} {c γ : I → ℤ}
  {ρ σ ρ' σ' : (atOne hS F).X →ₗ[R] (atOne hS F).X}

theorem st_pow_val (l : ℕ) (ψ : (homOuter P F hS.graded.internal).X) (x : P.X) :
    homVal ((Dehom.st (homOuter P F hS.graded.internal) z (op z) ^ l) ψ) x = innp F F z (op z) l (homVal ψ x) := by
  rw [st_pow_eq]
  exact LinearMap.congr_fun (ten_ext (f := Algebra.lsmul R R (SqX F) (z ^ l) ∘ₗ Algebra.lsmul R R (SqX F) (op z ^ l))
    (g := innp F F z (op z) l) fun x y => rfl) (homVal ψ x)

variable (P F η) in
/-- The values of the comparison map on homogeneous elements. -/
structure IsCmpMap (C : (homOuter P F hS.graded.internal).X →ₗ[R] (homOne hS P F).X) : Prop where
  even : ∀ m n, ∀ ψ ∈ (homOuter P F hS.graded.internal).gr (m, 2 * n), C ψ ∈ (homOne hS P F).gr (m + 1, ()) ∧
    ∀ k x, homVal (C ψ) (kL hS P k x) = (eps m : R) • nrm hS F n (homVal ψ (η x))
  odd : ∀ m n, ∀ ψ ∈ (homOuter P F hS.graded.internal).gr (m, 2 * n + 1), C ψ = 0

/-- Two elements of the complex at `z = 1` are equal if the underlying maps agree on the images of `P`. -/
theorem homOne_ext {c c' : (homOne hS P F).X} (h : ∀ k x, homVal c (kL hS P k x) = homVal c' (kL hS P k x)) : c = c' :=
  Subtype.ext (kp_ext hS hS.op (f := homVal _) (g := homVal _) fun _ k x _ => h k x)

theorem even_or_odd (g : ℤ) : ∃ n, g = 2 * n ∨ g = 2 * n + 1 := ⟨g / 2, by omega⟩

/-- The inner action, on the underlying maps. -/
theorem homVal_inner {𝓜 : ℤ → Submodule R L} {Q E : Bi 𝓜} (hM : IsInternal 𝓜) (w : L) (v : Lᵐᵒᵖ) (ψ : (homOuter Q E hM).X)
    (x : Q.X) : homVal (w • v • ψ) x = tmap (X' := E) (Y' := E) (Algebra.lsmul R R E.X v) (Algebra.lsmul R R E.X w) (homVal ψ x) :=
  LinearMap.congr_fun (ten_ext (f := Algebra.lsmul R R (SqX E) w ∘ₗ Algebra.lsmul R R (SqX E) v)
    (g := tmap (X' := E) (Y' := E) (Algebra.lsmul R R E.X v) (Algebra.lsmul R R E.X w)) fun _ _ => rfl) _

theorem homVal_inner' {𝓜 : Unit → Submodule R A} {Q E : Bi 𝓜} (hM : IsInternal 𝓜) (w : A) (v : Aᵐᵒᵖ) (ψ : (homOuter Q E hM).X)
    (x : Q.X) : homVal (w • v • ψ) x = tmap (X' := E) (Y' := E) (Algebra.lsmul R R E.X v) (Algebra.lsmul R R E.X w) (homVal ψ x) :=
  LinearMap.congr_fun (ten_ext (f := Algebra.lsmul R R (SqX E) w ∘ₗ Algebra.lsmul R R (SqX E) v)
    (g := tmap (X' := E) (Y' := E) (Algebra.lsmul R R E.X v) (Algebra.lsmul R R E.X w)) fun _ _ => rfl) _

variable {C : (homOuter P F hS.graded.internal).X →ₗ[R] (homOne hS P F).X}

theorem IsCmpMap.inner (hC : IsCmpMap hS P F η C) (n : ℕ) {v : Lᵐᵒᵖ} {w : L} (hv : v ∈ opGr 𝓛 n) (hw : w ∈ 𝓛 n)
    (ψ : (homOuter P F hS.graded.internal).X) : C (w • v • ψ) = π w • (AlgHom.op π v) • C ψ := by
  let Y := homOuter P F hS.graded.internal
  let Z := homOne hS P F
  have hA := (triv_graded (R := R) (A := A)).internal
  refine LinearMap.congr_fun (hom_ext Y.internal (f := C ∘ₗ Algebra.lsmul R R Y.X w ∘ₗ Algebra.lsmul R R Y.X v)
    (g := Algebra.lsmul R R Z.X (π w) ∘ₗ Algebra.lsmul R R Z.X (AlgHom.op π v) ∘ₗ C) fun i ψ hψ => ?_) ψ
  change C (w • v • ψ) = π w • (AlgHom.op π v) • C ψ
  obtain ⟨m, g⟩ := i
  have h1 : w • v • ψ ∈ Y.gr (m, g + 2 * n) := by
    have := Y.left_mem hw (Y.right_mem hv hψ)
    rwa [show (n : ℤ) + (n + g) = g + 2 * n by ring] at this
  obtain ⟨j, rfl | rfl⟩ := even_or_odd g
  · rw [← mul_add] at h1
    refine homOne_ext hS fun k x => ((hC.even _ _ _ h1).2 k x).trans ?_
    rw [homVal_inner' hA, (hC.even _ _ _ hψ).2 k x, homVal_inner hS.graded.internal, map_smul]
    refine congrArg ((eps m : R) • ·) ?_
    refine (congrArg (shJ (atOne hS F)) (normT_inner (kL_isNormal hS F) (kR_isNormal hS F) j 0 n hv hw _)).trans ?_
    exact shJ_inner (atOne hS F) (opGr_internal hA) _ _ _
  · rw [show 2 * j + 1 + 2 * (n : ℤ) = 2 * (j + n) + 1 by ring] at h1
    rw [hC.odd _ _ _ h1, hC.odd _ _ _ hψ, smul_zero, smul_zero]

/-- The family of maps attached to an element of the complex at `z = 1`. -/
def famOf (w : (homOne hS P F).X) (k : ℤ) : P.X →ₗ[R] TenX (atOne hS F) (atOne hS F) :=
  (shK (atOne hS F) ∘ₗ homVal w) ∘ₗ kL hS P k

theorem famOf_fam {p : ℤ} {w : (homOne hS P F).X} (hw : w ∈ (homOne hS P F).gr (p, ())) :
    IsFam (M := ten (atOne hS F) (atOne hS F) triv_graded.internal) π (AlgHom.op π) (famOf hS w) ∧
      FamDeg (M := ten (atOne hS F) (atOne hS F) triv_graded.internal) (famOf hS w) (p - 2) := by
  have hA := (triv_graded (R := R) (A := A)).internal
  obtain ⟨a, b⟩ := (mem_homGr hA).1 hw
  refine ⟨isFam_kp hS hS.op ⟨fun a' x => ?_, fun a' x => ?_⟩, famDeg_kp hS hS.op fun q x hx => ?_⟩
  · exact (congrArg (shK (atOne hS F)) (a.left a' x)).trans (shK_left _ hA _ _)
  · exact (congrArg (shK (atOne hS F)) (a.right a' x)).trans (shK_right _ _ _)
  · have := shK_mem (atOne hS F) (b q () x hx)
    rwa [show q + p - 2 = q + (p - 2) by ring] at this

theorem famOf_d {p : ℤ} {w : (homOne hS P F).X} (hw : w ∈ (homOne hS P F).gr (p, ())) (k : ℤ) (x : P.X) :
    famD (M := ten (atOne hS F) (atOne hS F) triv_graded.internal) (p - 2) (famOf hS w) k x =
      shK (atOne hS F) (homVal ((homOne hS P F).d w) (kL hS P k x)) := by
  have hA := (triv_graded (R := R) (A := A)).internal
  have hP := isDehom_dehom (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op P
  have a := hom_d_eq hA hw (kL hS P k x)
  refine Eq.trans ?_ (congrArg (shK (atOne hS F)) a).symm
  rw [map_sub, map_smul, ← shK_d, ← hP.kap_d]
  have e2 : (eps (p - 2) : R) = eps p := by rw [show p - 2 = p - 1 - 1 by ring, eps_pred, eps_pred, neg_neg]
  rw [famD_apply, e2]; rfl

include hS in
theorem map_z : π z = 1 := IsPointOne.map_one (hS := hS)
include hS in
theorem map_z' : AlgHom.op π (op z) = 1 := IsPointOne.map_one (hS := hS.op)

theorem nrm_diff (n : ℤ) (w : TenX F F) : nrm hS F n (z • w - op z • w) = 0 := by
  have a := normT_left (kL_isNormal hS F) (κ' := kR hS F) (fun _ => (1 : R)) n 0 z w
  have b := normT_right (kR_isNormal hS F) (κ := kL hS F) (fun _ => (1 : R)) n 0 1 hS.op.mem w
  rw [map_z hS, one_smul] at a
  rw [map_z' hS, one_smul, normT_one n (0 - 1) 0] at b
  change shJ (atOne hS F) (normT _ _ _ _ _ _) = 0
  rw [map_sub, a, b, sub_self, map_zero]

theorem nrm_d (n : ℤ) (w : TenX F F) : nrm hS F n (tenD F F w) = tenD (shOne hS F) (shOne hS F) (nrm hS F n w) :=
  (congrArg (shJ (atOne hS F)) (normT_tenD (kL_isNormal hS F) (kR_isNormal hS F) _ n 0 _)).trans (shJ_d _ _).symm

theorem IsCmpMap.d (hC : IsCmpMap hS P F η C) (hh : ∀ x, diff P z (op z) x = P.d (η x) + η (P.d x))
    (ψ : (homOuter P F hS.graded.internal).X) :
    C ((homOuter P F hS.graded.internal).d ψ) = (eps (-1) : R) • (homOne hS P F).d (C ψ) := by
  let Y := homOuter P F hS.graded.internal
  let Z := homOne hS P F
  have hL := hS.graded.internal
  have hA := (triv_graded (R := R) (A := A)).internal
  have hP := isDehom_dehom (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op P
  refine LinearMap.congr_fun (hom_ext Y.internal (f := C ∘ₗ Y.d) (g := (eps (-1) : R) • Z.d ∘ₗ C) fun i ψ hψ => ?_) ψ
  change C (Y.d ψ) = (eps (-1) : R) • Z.d (C ψ)
  obtain ⟨m, g⟩ := i
  obtain ⟨n, rfl | rfl⟩ := even_or_odd g
  · obtain ⟨a1, a2⟩ := hC.even _ _ _ hψ
    obtain ⟨b1, b2⟩ := hC.even _ _ _ (Y.d_mem hψ)
    obtain ⟨c1, c2⟩ := (mem_homGr hL).1 hψ
    refine homOne_ext hS fun k x => (b2 k x).trans ?_
    rw [eps_neg_one, neg_one_smul]
    refine Eq.trans ?_ (congrArg Neg.neg (hom_d_eq hA a1 (kL hS P k x))).symm
    have e1 : homVal (Y.d ψ) (η x) = tenD F F (homVal ψ (η x)) + (eps m : R) • homVal ψ (η (P.d x)) -
        (eps m : R) • (z • homVal ψ x - op z • homVal ψ x) := by
      refine (hom_d_eq hL hψ (η x)).trans ?_
      have : P.d (η x) = diff P z (op z) x - η (P.d x) := by rw [hh]; abel
      have d1 : homVal ψ (z • x) = z • homVal ψ x := c1.left z x
      have d2 : homVal ψ (op z • x) = op z • homVal ψ x := c1.right (op z) x
      rw [this, map_sub, diff_apply, map_sub, d1, d2, smul_sub]; abel
    have e5 := a2 k (P.d x)
    rw [show kL hS P k (P.d x) = (atOne hS P).d (kL hS P k x) from hP.kap_d _ x] at e5
    rw [e1, map_sub, map_smul, nrm_diff, smul_zero, sub_zero, map_add, map_smul, nrm_d, a2, e5, eps_succ, map_smul]
    rw [smul_add, neg_smul, neg_smul, sub_neg_eq_add, neg_add]
  · have := hC.odd _ _ _ (Y.d_mem hψ)
    rw [this, hC.odd _ _ _ hψ, map_zero, smul_zero]

/-- Every cocycle at `z = 1` is the image of a cocycle, up to a coboundary. -/
theorem IsCmpMap.surj (hC : IsCmpMap hS P F η C)
    (H : CompareData (X := F) (Y := F) (X₁ := atOne hS F) (Y₁ := atOne hS F) hS hS.op hS hS.op
      triv_graded.internal (kL hS F) (kR hS F) e c γ ρ σ ρ' σ' η)
    {p : ℤ} {w : (homOne hS P F).X} (hw : w ∈ (homOne hS P F).gr (p, ())) (hd : (homOne hS P F).d w = 0) :
    ∃ ψ, (homOuter P F hS.graded.internal).d ψ = 0 ∧ ∃ v, w = C ψ + (homOne hS P F).d v := by
  have hL := hS.graded.internal
  have hA := (triv_graded (R := R) (A := A)).internal
  have hP := isDehom_dehom (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op P
  obtain ⟨f1, f2⟩ := famOf_fam hS hw
  have f3 : famD (M := ten (atOne hS F) (atOne hS F) hA) (p - 2) (famOf hS w) = 0 := by
    funext k; refine LinearMap.ext fun x => (famOf_d hS hw k x).trans ?_
    rw [hd]; exact map_zero _
  obtain ⟨n, ψ, Θ, b1, b2, b3, b4, b5, b6⟩ := H.exists_of_fam (m' := p - 3) (m'' := p - 1) (by ring) (by ring) f1 f2 f3
  have hψ : ψ ∈ homGr P F (p - 1, 2 * n) := (mem_homGr hL).2 ⟨b1, b2⟩
  obtain ⟨θ, hθ⟩ := exists_of_isFam (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op b4
  have c1 := ofFam_bilin hS hS.op b4 hθ
  have c2 := ofFam_deg hS hS.op b5 hθ
  have c3 : shJ (atOne hS F) ∘ₗ θ ∈ homGr (atOne hS P) (shOne hS F) (p - 1, ()) := by
    refine (mem_homGr hA).2 ⟨⟨fun a x => ?_, fun a x => ?_⟩, fun q _ x hx => ?_⟩
    · exact (congrArg (shJ (atOne hS F)) (c1.left a x)).trans (shJ_left (atOne hS F) hA a _)
    · exact (congrArg (shJ (atOne hS F)) (c1.right a x)).trans (shJ_right (atOne hS F) a _)
    · have := shJ_mem (atOne hS F) (c2 q x hx)
      rwa [show q + (p - 3) + 2 = q + (p - 1) by ring] at this
  refine ⟨homMk hL ψ hψ, (hom_cocycle hL (homMk_mem hL hψ)).2 fun x => ?_, homMk hA _ c3, ?_⟩
  · have := LinearMap.congr_fun b3 x
    exact sub_eq_zero.1 this
  · refine homOne_ext hS fun k x => ?_
    have a1 := (hC.even _ _ _ (homMk_mem hL hψ)).2 k x
    have a2 := hom_d_eq hA (homMk_mem hA c3) (kL hS P k x)
    refine Eq.trans ?_ (congrArg₂ (· + ·) a1 a2).symm
    have a3 : homVal w (kL hS P k x) = shJ (atOne hS F) (shK (atOne hS F) (homVal w (kL hS P k x))) := (shJ_shK _ _).symm
    rw [a3]
    refine (congrArg (shJ (atOne hS F)) (b6 k x)).trans ?_
    have a4 : homVal (homMk hA _ c3) (kL hS P k x) = shJ (atOne hS F) (Θ k x) := congrArg _ (hθ k x)
    have a5 : homVal (homMk hA _ c3) ((atOne hS P).d (kL hS P k x)) = shJ (atOne hS F) (Θ k (P.d x)) :=
      (congrArg _ (hP.kap_d _ x).symm).trans (congrArg _ (hθ k (P.d x)))
    rw [a4, a5, shJ_d, famD_apply, map_sub, map_sub, map_smul, map_smul]
    have e2 : (eps (p - 3) : R) = eps (p - 1) := by
      rw [show p - 3 = p - 1 - 1 - 1 by ring, eps_pred, eps_pred, neg_neg]
    have e3 : (eps (p - 2) : R) = -eps (p - 1) := by rw [show p - 2 = p - 1 - 1 by ring, eps_pred]
    rw [e2, e3, neg_smul, sub_neg_eq_add, add_comm]
    refine congrArg (· + _) (congrArg ((eps (p - 1) : R) • ·) (nrm_apply hS F n (k + n) _).symm)

/-- A cocycle whose image is a coboundary is a coboundary after multiplication by a power of the inner elements. -/
theorem IsCmpMap.inj (hC : IsCmpMap hS P F η C)
    (H : CompareData (X := F) (Y := F) (X₁ := atOne hS F) (Y₁ := atOne hS F) hS hS.op hS hS.op
      triv_graded.internal (kL hS F) (kR hS F) e c γ ρ σ ρ' σ' η)
    {m n : ℤ} {ψ : (homOuter P F hS.graded.internal).X} (hψ : ψ ∈ (homOuter P F hS.graded.internal).gr (m, 2 * n))
    (hd : (homOuter P F hS.graded.internal).d ψ = 0) (hw : ∃ w, C ψ = (homOne hS P F).d w) :
    ∃ l : ℕ, ∃ w, (Dehom.st (homOuter P F hS.graded.internal) z (op z) ^ l) ψ = (homOuter P F hS.graded.internal).d w := by
  have hL := hS.graded.internal
  have hA := (triv_graded (R := R) (A := A)).internal
  obtain ⟨a1, a2⟩ := hC.even _ _ _ hψ
  obtain ⟨w, hw, hw'⟩ := BiCpx.exists_homogeneous a1 hw
  rw [add_sub_cancel_right] at hw
  obtain ⟨f1, f2⟩ := famOf_fam hS hw
  obtain ⟨c1, c2⟩ := (mem_homGr hL).1 hψ
  have f3 : mapD m (homVal ψ) = 0 := LinearMap.ext fun x => sub_eq_zero.2 ((hom_cocycle hL hψ).1 hd x)
  obtain ⟨l, χ, b1, b2, b3⟩ := H.exists_pow_coboundary (m := m) (m' := m - 1) (m'' := m - 2) (by ring) (by ring) c1 c2 f3
    (f1.smul (eps m : R)) (f2.smul (eps m : R)) fun k x => by
      rw [famD_smul]
      refine Eq.trans ?_ (congrArg ((eps m : R) • ·) (famOf_d hS hw k x)).symm
      rw [← hw', a2, map_smul, eps_sq, nrm_apply hS F n (k + n), shK_shJ]; rfl
  have hχ : χ ∈ homGr P F (m - 1, 2 * n + 2 * l) := (mem_homGr hL).2 ⟨b1, b2⟩
  refine ⟨l, homMk hL χ hχ, Subtype.ext (LinearMap.ext fun x => ?_)⟩
  refine (st_pow_val hS l ψ x).trans ((LinearMap.congr_fun b3 x).trans ?_)
  exact (hom_d_eq hL (homMk_mem hL hχ) x).symm

/-- **The complex of maps at `z = 1`.** -/
theorem homOuter_one (H : CompareData (X := F) (Y := F) (X₁ := atOne hS F) (Y₁ := atOne hS F) hS hS.op hS hS.op
      triv_graded.internal (kL hS F) (kR hS F) e c γ ρ σ ρ' σ' η) :
    BiCpx.QIso ((dehom (𝒜 := triv R A) (ℬ := opGr (triv R A)) (homOuter P F hS.graded.internal) hS hS.op).shift (-1))
      (homOne hS P F) := by
  obtain ⟨C, C1, C2⟩ := exists_cmpMap hS F H.bilin H.deg
  have hC : IsCmpMap hS P F η C := ⟨C1, C2⟩
  refine qiso_of_map hS hS.op (-1) C (fun n u hu ψ => ?_) (fun n u hu ψ => ?_) (fun p n ψ hψ => C2 p n ψ hψ)
    (hC.d hS H.homotopy) (fun p g ψ hψ => ?_) (fun p w hw hd => hC.surj hS H hw hd) fun m n ψ hψ hd hw => hC.inj hS H hψ hd hw
  · rw [hC.inner hS n (hS.op.pow_mem n) hu, map_pow, map_z' hS, one_pow, one_smul]
  · refine (congrArg C (smul_comm (z ^ n) u ψ).symm).trans ?_
    rw [hC.inner hS n hu (hS.pow_mem n), map_pow, map_z hS, one_pow, one_smul]
  · obtain ⟨n, rfl | rfl⟩ := even_or_odd g
    · have := (C1 _ _ _ hψ).1
      rwa [show p + -1 + 1 = p by ring] at this
    · rw [C2 _ _ _ hψ]; exact zero_mem _

end Main

end MathlibExt.DGBimodule
