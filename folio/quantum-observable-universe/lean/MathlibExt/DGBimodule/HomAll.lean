import MathlibExt.DGBimodule.BalTensor
import MathlibExt.DGBimodule.Cone

/-!
# The complex of all linear maps, and maps out of a tensor product over the algebra

* `homAll N Y`: the complex `Hom_R (N, Y)` with the bimodule structure `(a ψ b) n = a ψ (b n)`.
* `cur`, `unc`: left linear maps `P ⊗ N → Y`, with the tensor product over `L`, are the bimodule maps `P → Hom_R (N, Y)`.
* `bal_surj`, `bal_inj`: let `P` be a bounded above complex with projective terms and `θ : K → Hom_R (N, Y)` a
  quasi-isomorphism. Then the cocycles of `Hom_L (P ⊗ N, Y)` come from bimodule maps `P → K`, and similarly for
  coboundaries.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L}

/-- The module of `R`-linear maps from `N` to `Y`. -/
def HAX (N Y : Bi 𝓛) : Type u := N.X →ₗ[R] Y.X

variable (N Y : Bi 𝓛)

instance : AddCommGroup (HAX N Y) := inferInstanceAs (AddCommGroup (N.X →ₗ[R] Y.X))
instance : Module R (HAX N Y) := inferInstanceAs (Module R (N.X →ₗ[R] Y.X))

/-- Left multiplication on the source. -/
def haR : Lᵐᵒᵖ →ₐ[R] Module.End R (N.X →ₗ[R] Y.X) where
  toFun b := LinearMap.lcomp R Y.X (Algebra.lsmul R R N.X (unop b))
  map_one' := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (one_smul L c)
  map_mul' a b := LinearMap.ext fun ψ => LinearMap.ext fun c => congrArg ψ (mul_smul (unop b) (unop a) c)
  map_zero' := LinearMap.ext fun ψ => LinearMap.ext fun c => (congrArg ψ (zero_smul L c)).trans (map_zero ψ)
  map_add' a b := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (add_smul (unop a) (unop b) c)).trans (map_add ψ _ _)
  commutes' r := LinearMap.ext fun ψ => LinearMap.ext fun c =>
    (congrArg ψ (algebraMap_smul L r c)).trans (map_smul ψ r c)

instance : Module L (HAX N Y) := inferInstanceAs (Module L (N.X →ₗ[R] Y.X))
instance : Module Lᵐᵒᵖ (HAX N Y) := Module.compHom (N.X →ₗ[R] Y.X) (haR N Y).toRingHom
instance : IsScalarTower R L (HAX N Y) := inferInstanceAs (IsScalarTower R L (N.X →ₗ[R] Y.X))
instance : IsScalarTower R Lᵐᵒᵖ (HAX N Y) := ⟨fun r a ψ => by
  change haR N Y (r • a) ψ = r • haR N Y a ψ; rw [map_smul]; rfl⟩
instance : SMulCommClass L Lᵐᵒᵖ (HAX N Y) := ⟨fun _ _ _ => rfl⟩

/-- The linear maps of degree `i`. -/
def haGr (i : ℤ × G) : Submodule R (HAX N Y) where
  carrier := {ψ | Bideg (X := N) (Y := Y) ψ i.1 i.2}
  add_mem' hφ hψ := Bideg.add hφ hψ
  zero_mem' := Bideg.zero _ _
  smul_mem' r _ hφ := Bideg.smul r hφ

theorem hlD_bideg {N Y : Bi 𝓛} {p : ℤ} {g : G} {φ : N.X →ₗ[R] Y.X} (hφ : Bideg (X := N) (Y := Y) φ p g) :
    Bideg (X := N) (Y := Y) (hlD N Y φ) (p + 1) g := fun q l x hx => by
  rw [hlD_deg hφ]
  have h1 := Y.d_mem (hφ _ _ _ hx)
  have h2 := hφ _ _ _ (N.d_mem hx)
  rw [show q + p + 1 = q + (p + 1) by ring] at h1
  rw [show q + 1 + p = q + (p + 1) by ring] at h2
  exact sub_mem h1 (Submodule.smul_mem _ _ h2)

/-- **The complex `Hom_R (N, Y)`**, with `(a ψ b) n = a ψ (b n)`. -/
def homAll (hL : IsInternal 𝓛) : Bi 𝓛 :=
  ofFamily (V := HAX N Y) hL (opGr_internal hL) (haGr N Y) (homPart N.internal Y.internal)
    (fun _ _ hφ => homPart_same _ _ fun j x hx => hφ j.1 j.2 x hx)
    (fun _ _ hij _ hφ => homPart_ne _ _ hij fun j x hx => hφ j.1 j.2 x hx)
    (fun {p g h a φ} ha hφ => fun q l x hx => by
        have := Y.left_mem ha (hφ _ _ _ hx)
        rwa [show g + (l + h) = l + (g + h) by abel] at this)
    (fun {p g h a φ} ha hφ => fun q l x hx => by
        have := hφ _ _ _ (N.left_mem (a := unop a) ha hx)
        rwa [show g + l + h = l + (g + h) by abel] at this)
    (hlD N Y)
    (fun a φ => LinearMap.ext fun x => by
      change Y.d (a • (show N.X →ₗ[R] Y.X from φ) x) - Y.sgn (a • (show N.X →ₗ[R] Y.X from φ) (N.sgn (N.d x))) =
        a • (Y.d ((show N.X →ₗ[R] Y.X from φ) x) - Y.sgn ((show N.X →ₗ[R] Y.X from φ) (N.sgn (N.d x))))
      rw [Y.d_left, Y.sgn_left hL, smul_sub])
    (fun a φ => LinearMap.ext fun x => by
      change Y.d ((show N.X →ₗ[R] Y.X from φ) (unop a • x)) - Y.sgn ((show N.X →ₗ[R] Y.X from φ) (unop a • N.sgn (N.d x))) =
        Y.d ((show N.X →ₗ[R] Y.X from φ) (unop a • x)) - Y.sgn ((show N.X →ₗ[R] Y.X from φ) (N.sgn (N.d (unop a • x))))
      rw [N.d_left, N.sgn_left hL])
    (fun {p g φ} hφ => hlD_bideg hφ)
    fun φ => hlD_hlD _

variable {N Y} (hL : IsInternal 𝓛)

/-- The element of the complex given by a homogeneous map. -/
def haMk {i : ℤ × G} (φ : N.X →ₗ[R] Y.X) (h : Bideg (X := N) (Y := Y) φ i.1 i.2) : (homAll N Y hL).X :=
  ⟨φ, Submodule.mem_iSup_of_mem (p := haGr N Y) i h⟩

theorem haMk_mem {i : ℤ × G} {φ : N.X →ₗ[R] Y.X} (h : Bideg (X := N) (Y := Y) φ i.1 i.2) :
    haMk hL φ h ∈ (homAll N Y hL).gr i := h

variable {hL} in
/-- The map underlying an element of the complex. -/
def haVal : (homAll N Y hL).X →ₗ[R] N.X →ₗ[R] Y.X :=
  (show (⨆ i, haGr N Y i : Submodule R (HAX N Y)) →ₗ[R] HAX N Y from Submodule.subtype _)

theorem haVal_injective : Function.Injective (haVal (N := N) (Y := Y) (hL := hL)) := Subtype.val_injective
theorem haVal_left (a : L) (φ : (homAll N Y hL).X) (n : N.X) : haVal (a • φ) n = a • haVal φ n := rfl
theorem haVal_right (a : Lᵐᵒᵖ) (φ : (homAll N Y hL).X) (n : N.X) : haVal (a • φ) n = haVal φ (unop a • n) := rfl
theorem haVal_d (φ : (homAll N Y hL).X) : haVal ((homAll N Y hL).d φ) = hlD N Y (haVal φ) := rfl
theorem haVal_bideg {i : ℤ × G} {φ : (homAll N Y hL).X} (h : φ ∈ (homAll N Y hL).gr i) :
    Bideg (X := N) (Y := Y) (haVal φ) i.1 i.2 := h

/-! ### Maps out of `P ⊗ N` -/

variable {P : Bi 𝓛}

theorem cur_bideg {ψ : (balTen P N hL).X →ₗ[R] Y.X} {m : ℤ} {g : G} (h : IsMap (balTen P N hL) Y ψ m g) {i : ℤ × G} {p : P.X}
    (hp : p ∈ P.gr i) :
    Bideg (X := N) (Y := Y) (ψ ∘ₗ (LinearMap.mk₂ R (fun p n => bt hL p n) add_bt smul_bt bt_add bt_smul p)) (i.1 + m) (i.2 + g) :=
  fun q l n hn => by
    have := h.deg (i.1 + q) (i.2 + l) _ (bt_mem (hL := hL) (i := i) (j := (q, l)) rfl hp hn)
    rwa [show i.1 + q + m = q + (i.1 + m) by ring, show i.2 + l + g = l + (i.2 + g) by abel] at this

/-- The bimodule map `P → Hom_R (N, Y)` given by a left linear map `P ⊗ N → Y`. -/
theorem exists_cur {ψ : (balTen P N hL).X →ₗ[R] Y.X} {m : ℤ} {g : G} (h : IsMap (balTen P N hL) Y ψ m g) :
    ∃ φ : P.X →ₗ[R] (homAll N Y hL).X, Bilin (X := P) (Y := homAll N Y hL) φ ∧ Bideg (X := P) (Y := homAll N Y hL) φ m g ∧
      ∀ p n, haVal (φ p) n = ψ (bt hL p n) := by
  let f : P.X →ₗ[R] HAX N Y := LinearMap.llcomp R N.X _ Y.X ψ ∘ₗ LinearMap.mk₂ R (fun p n => bt hL p n) add_bt smul_bt bt_add bt_smul
  have hf : ∀ p, f p ∈ ⨆ i, haGr N Y i := fun p => by
    refine induction P.internal (p := fun p => f p ∈ ⨆ i, haGr N Y i) ?_ ?_ (fun i p hp => ?_) p
    · simp only [map_zero]; exact zero_mem _
    · intro x y hx hy; simp only [map_add]; exact add_mem hx hy
    · exact Submodule.mem_iSup_of_mem (i.1 + m, i.2 + g) (cur_bideg hL h hp)
  refine ⟨f.codRestrict _ hf, ⟨fun a p => haVal_injective hL (LinearMap.ext fun n => ?_), fun a p => haVal_injective hL
    (LinearMap.ext fun n => ?_)⟩, fun p l x hx => cur_bideg hL h hx, fun p n => rfl⟩
  · exact (congrArg ψ (bt_left a p n).symm).trans (h.left a _)
  · exact congrArg ψ (bt_bal (unop a) p n)

/-- The left linear map `P ⊗ N → Y` given by a bimodule map `P → Hom_R (N, Y)`. -/
theorem exists_unc {φ : P.X →ₗ[R] (homAll N Y hL).X} (h1 : Bilin (X := P) (Y := homAll N Y hL) φ) {m : ℤ} {g : G}
    (h2 : Bideg (X := P) (Y := homAll N Y hL) φ m g) :
    ∃ ψ : (balTen P N hL).X →ₗ[R] Y.X, IsMap (balTen P N hL) Y ψ m g ∧ ∀ p n, ψ (bt hL p n) = haVal (φ p) n := by
  have h0 : ∀ (b : L) p n, (haVal ∘ₗ φ) (op b • p) n = (haVal ∘ₗ φ) p (b • n) := fun b p n => by
    rw [LinearMap.comp_apply, h1.right, haVal_right]; rfl
  refine ⟨btLift hL (haVal ∘ₗ φ) h0, ⟨fun a x => ?_, fun q l x hx => ?_⟩, fun p n => rfl⟩
  · refine LinearMap.congr_fun (bt_ext (f := btLift hL (haVal ∘ₗ φ) h0 ∘ₗ Algebra.lsmul R R (balTen P N hL).X a)
      (g := Algebra.lsmul R R Y.X a ∘ₗ btLift hL (haVal ∘ₗ φ) h0) fun p n => ?_) x
    change haVal (φ (a • p)) n = a • haVal (φ p) n
    rw [h1.left, haVal_left]
  · refine balTen_induction (K := Y.gr (q + m, l + g)) (fun i j hij p hp n hn => ?_) hx
    rw [btLift_bt]
    have := haVal_bideg hL (h2 _ _ _ hp) _ _ _ hn
    rw [Prod.ext_iff] at hij
    have e1 : i.1 + j.1 = q := hij.1
    have e2 : i.2 + j.2 = l := hij.2
    rwa [show j.1 + (i.1 + m, i.2 + g).1 = q + m by change j.1 + (i.1 + m) = _; rw [← e1]; ring,
      show j.2 + (i.1 + m, i.2 + g).2 = l + g by change j.2 + (i.2 + g) = _; rw [← e2]; abel] at this

/-- The differential of `Hom_R (N, Y)` on the values of a bimodule map. -/
theorem cur_d {φ : P.X →ₗ[R] (homAll N Y hL).X} {m : ℤ} {g : G} (h2 : Bideg (X := P) (Y := homAll N Y hL) φ m g)
    (p : P.X) (n : N.X) :
    haVal ((homAll N Y hL).d (φ p)) n = Y.d (haVal (φ p) n) - (eps m : R) • haVal (φ (P.sgn p)) (N.d n) := by
  refine LinearMap.congr_fun (hom_ext P.internal (f := LinearMap.applyₗ n ∘ₗ haVal ∘ₗ (homAll N Y hL).d ∘ₗ φ)
    (g := Y.d ∘ₗ LinearMap.applyₗ n ∘ₗ haVal ∘ₗ φ - (eps m : R) • LinearMap.applyₗ (N.d n) ∘ₗ haVal ∘ₗ φ ∘ₗ P.sgn)
    fun i p hp => ?_) p
  change haVal ((homAll N Y hL).d (φ p)) n = Y.d (haVal (φ p) n) - (eps m : R) • haVal (φ (P.sgn p)) (N.d n)
  have h3 : hlD N Y (haVal (φ p)) n = Y.d (haVal (φ p) n) - (eps (i.1 + m) : R) • haVal (φ p) (N.d n) :=
    hlD_deg (haVal_bideg hL (h2 _ _ _ hp)) n
  rw [haVal_d, h3, P.sgn_apply hp, map_smul, map_smul, LinearMap.smul_apply, smul_smul, eps_add, mul_comm]

/-- Cocycles correspond to each other. -/
theorem cur_cocycle {φ : P.X →ₗ[R] (homAll N Y hL).X} {m : ℤ} {g : G} (h2 : Bideg (X := P) (Y := homAll N Y hL) φ m g)
    {ψ : (balTen P N hL).X →ₗ[R] Y.X} (h : ∀ p n, haVal (φ p) n = ψ (bt hL p n)) :
    (∀ x, (homAll N Y hL).d (φ x) = (eps m : R) • φ (P.d x)) ↔ ∀ x, Y.d (ψ x) = (eps m : R) • ψ ((balTen P N hL).d x) := by
  have key : ∀ p n, haVal ((homAll N Y hL).d (φ p)) n = haVal ((eps m : R) • φ (P.d p)) n ↔
      Y.d (ψ (bt hL p n)) = (eps m : R) • ψ ((balTen P N hL).d (bt hL p n)) := fun p n => by
    rw [cur_d hL h2, map_smul, LinearMap.smul_apply, h, h, h, bt_d, map_add, smul_add, sub_eq_iff_eq_add]
  constructor
  · intro hc x
    exact LinearMap.congr_fun (bt_ext (f := Y.d ∘ₗ ψ) (g := (eps m : R) • ψ ∘ₗ (balTen P N hL).d) fun p n =>
      (key p n).1 (by rw [hc])) x
  · intro hc p
    exact haVal_injective hL (LinearMap.ext fun n => (key p n).2 (hc _))

/-- Coboundaries correspond to each other. -/
theorem cur_coboundary {χ' : P.X →ₗ[R] (homAll N Y hL).X} {m : ℤ} {g : G}
    (h2 : Bideg (X := P) (Y := homAll N Y hL) χ' (m - 1) g) {χ : (balTen P N hL).X →ₗ[R] Y.X}
    (h : ∀ p n, haVal (χ' p) n = χ (bt hL p n)) (p : P.X) (n : N.X) :
    haVal ((homAll N Y hL).d (χ' p) + (eps m : R) • χ' (P.d p)) n =
      Y.d (χ (bt hL p n)) + (eps m : R) • χ ((balTen P N hL).d (bt hL p n)) := by
  rw [map_add, LinearMap.add_apply, cur_d hL h2, map_smul, LinearMap.smul_apply, h, h, h, bt_d, map_add, eps_pred,
    neg_smul, sub_neg_eq_add, smul_add, add_assoc]
  exact congrArg _ (add_comm _ _)

variable {K : Bi 𝓛}

/-- **Cocycles of `Hom_L (P ⊗ N, Y)` come from bimodule maps `P → K`**, up to a coboundary. -/
theorem bal_surj (hP : Projective P) (hb : P.BoundedAbove) {θ : BiCpx.Hom K (homAll N Y hL)} (hθ : θ.IsQuasiIso) {m : ℤ} {g : G}
    {ψ : (balTen P N hL).X →ₗ[R] Y.X} (h : IsMap (balTen P N hL) Y ψ m g)
    (hd : ∀ x, Y.d (ψ x) = (eps m : R) • ψ ((balTen P N hL).d x)) :
    ∃ φ : P.X →ₗ[R] K.X, Bilin (X := P) (Y := K) φ ∧ Bideg (X := P) (Y := K) φ m g ∧
      (∀ x, K.d (φ x) = (eps m : R) • φ (P.d x)) ∧ ∃ χ : (balTen P N hL).X →ₗ[R] Y.X, IsMap (balTen P N hL) Y χ (m - 1) g ∧
        ∀ p n, ψ (bt hL p n) = haVal (θ.f (φ p)) n +
          (Y.d (χ (bt hL p n)) + (eps m : R) • χ ((balTen P N hL).d (bt hL p n))) := by
  obtain ⟨ψ', a1, a2, a3⟩ := exists_cur hL h
  obtain ⟨φ, b1, b2, b3, χ', c1, c2, c3⟩ := hom_surj (P := P) (Y := K) (Y' := homAll N Y hL)
    hL (opGr_internal hL) hP hb hθ a1 a2 ((cur_cocycle hL a2 a3).2 hd)
  obtain ⟨χ, d1, d2⟩ := exists_unc hL c1 c2
  refine ⟨φ, b1, b2, b3, χ, d1, fun p n => ?_⟩
  rw [← a3, c3, ← cur_coboundary hL c2 (fun p n => (d2 p n).symm)]
  exact LinearMap.congr_fun (map_add (haVal (N := N) (Y := Y) (hL := hL)) _ _) n

/-- **A bimodule map `P → K` that becomes a coboundary of `Hom_L (P ⊗ N, Y)` is a coboundary.** -/
theorem bal_inj (hP : Projective P) (hb : P.BoundedAbove) {θ : BiCpx.Hom K (homAll N Y hL)} (hθ : θ.IsQuasiIso) {m : ℤ} {g : G}
    {φ : P.X →ₗ[R] K.X} (h1 : Bilin (X := P) (Y := K) φ) (h2 : Bideg (X := P) (Y := K) φ m g)
    (hd : ∀ x, K.d (φ x) = (eps m : R) • φ (P.d x)) {χ : (balTen P N hL).X →ₗ[R] Y.X}
    (h3 : IsMap (balTen P N hL) Y χ (m - 1) g)
    (h4 : ∀ p n, haVal (θ.f (φ p)) n = Y.d (χ (bt hL p n)) + (eps m : R) • χ ((balTen P N hL).d (bt hL p n))) :
    ∃ ψ : P.X →ₗ[R] K.X, Bilin (X := P) (Y := K) ψ ∧ Bideg (X := P) (Y := K) ψ (m - 1) g ∧
      ∀ x, φ x = K.d (ψ x) + (eps m : R) • ψ (P.d x) := by
  obtain ⟨χ', a1, a2, a3⟩ := exists_cur hL h3
  refine hom_inj (P := P) (Y := K) (Y' := homAll N Y hL) hL (opGr_internal hL) hP hb hθ h1 h2 hd
     ⟨χ', a1, a2, fun p => haVal_injective hL (LinearMap.ext fun n => ?_)⟩
  rw [h4, cur_coboundary hL a2 a3]

end MathlibExt.DGBimodule
