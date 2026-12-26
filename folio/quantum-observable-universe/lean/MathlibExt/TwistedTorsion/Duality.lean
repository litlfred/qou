import MathlibExt.TwistedTorsion.BlockDuality
import MathlibExt.TwistedTorsion.BraidPairing

/-!
# Duality for the reduced determinant of a closed braid

Let `X` be a tuple of automorphisms of `A` that is fixed by a braid word `w`, and `X'` the tuple dual to `X` for a
nondegenerate form. All maps `1 - Xₖ` are invertible. Then the reduced determinants `N = det (1 - B)₀₀` of `X` and `X'`
satisfy

  `N' · det (1 - X'₀ ⋯ X'ₙ) · det (1 - X₀) · det B = (-1) ^ (n d) · N · det (1 - X₀ ⋯ Xₙ) · det (1 - X'₀)`

over every commutative ring. Here `B` is the twisted Burau map and `d` the rank of `A`.

* `det_eq_of_adjoint`: adjoint maps have the same determinant.
* `reducedDet_dual`: the identity above.
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] {n m : ℕ}

theorem bdry_add (X : Fin m → (Module.End R A)ˣ) (z z' : Fin m → A) : bdry X (z + z') = bdry X z + bdry X z' := by
  induction m with
  | zero => simp [bdry]
  | succ m ih =>
    have h := ih (fun k => X k.succ) (fun k => z k.succ) fun k => z' k.succ
    simp only [bdry, Pi.add_apply]
    rw [show (fun k : Fin m => z k.succ + z' k.succ) = (fun k => z k.succ) + fun k => z' k.succ from rfl, h, smul_add]
    abel

theorem bdry_smul (X : Fin m → (Module.End R A)ˣ) (c : R) (z : Fin m → A) : bdry X (c • z) = c • bdry X z := by
  induction m with
  | zero => simp [bdry]
  | succ m ih =>
    have h := ih (fun k => X k.succ) fun k => z k.succ
    simp only [bdry, Pi.smul_apply]
    rw [show (fun k : Fin m => c • z k.succ) = c • fun k => z k.succ from rfl, h, smul_add]
    congr 1
    exact map_smul (X 0 : Module.End R A) c _

/-- The boundary map as a linear map. -/
def bdryLin (X : Fin m → (Module.End R A)ˣ) : (Fin m → A) →ₗ[R] A where
  toFun := bdry X
  map_add' := bdry_add X
  map_smul' := bdry_smul X

/-- The coboundary map `c ↦ ((1 - Xₖ) c)ₖ`. -/
def cobLin (X : Fin m → (Module.End R A)ˣ) : A →ₗ[R] Fin m → A :=
  LinearMap.pi fun k => LinearMap.id - (X k : Module.End R A)

theorem cobLin_apply (X : Fin m → (Module.End R A)ˣ) (c : A) : cobLin X c = fun k => c - X k • c := rfl

variable (B : A →ₗ[R] A →ₗ[R] R)

theorem pairing_add_right (X X' : Fin m → (Module.End R A)ˣ) (a z z' : Fin m → A) :
    pairing B X X' a (z + z') = pairing B X X' a z + pairing B X X' a z' := by
  induction m with
  | zero => simp [pairing]
  | succ m ih =>
    have h := ih (fun k => X k.succ) (fun k => X' k.succ) (fun k => a k.succ) (fun k => z k.succ) fun k => z' k.succ
    have h2 := bdry_add (fun k => X k.succ) (fun k => z k.succ) fun k => z' k.succ
    simp only [pairing, Pi.add_apply]
    rw [show (fun k : Fin m => z k.succ + z' k.succ) = (fun k => z k.succ) + fun k => z' k.succ from rfl, h, h2]
    simp only [smul_add, map_add]
    ring

theorem pairing_smul_right (X X' : Fin m → (Module.End R A)ˣ) (c : R) (a z : Fin m → A) :
    pairing B X X' a (c • z) = c * pairing B X X' a z := by
  induction m with
  | zero => simp [pairing]
  | succ m ih =>
    have h := ih (fun k => X k.succ) (fun k => X' k.succ) (fun k => a k.succ) fun k => z k.succ
    have h2 := bdry_smul (fun k => X k.succ) c fun k => z k.succ
    have h3 : ∀ v, X 0 • c • v = c • X 0 • v := fun v => map_smul (X 0 : Module.End R A) c v
    simp only [pairing, Pi.smul_apply]
    rw [show (fun k : Fin m => c • z k.succ) = c • fun k => z k.succ from rfl, h, h2]
    simp only [h3, map_smul, smul_eq_mul]
    ring

theorem pairing_add_left (X X' : Fin m → (Module.End R A)ˣ) (a a' z : Fin m → A) :
    pairing B X X' (a + a') z = pairing B X X' a z + pairing B X X' a' z := by
  induction m with
  | zero => simp [pairing]
  | succ m ih =>
    have h := ih (fun k => X k.succ) (fun k => X' k.succ) (fun k => a k.succ) (fun k => a' k.succ) fun k => z k.succ
    simp only [pairing, Pi.add_apply]
    rw [show (fun k : Fin m => a k.succ + a' k.succ) = (fun k => a k.succ) + fun k => a' k.succ from rfl, h]
    simp only [smul_add, map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply]
    ring

theorem pairing_smul_left (X X' : Fin m → (Module.End R A)ˣ) (c : R) (a z : Fin m → A) :
    pairing B X X' (c • a) z = c * pairing B X X' a z := by
  induction m with
  | zero => simp [pairing]
  | succ m ih =>
    have h := ih (fun k => X k.succ) (fun k => X' k.succ) (fun k => a k.succ) fun k => z k.succ
    have h3 : ∀ v, X' 0 • c • v = c • X' 0 • v := fun v => map_smul (X' 0 : Module.End R A) c v
    simp only [pairing, Pi.smul_apply]
    rw [show (fun k : Fin m => c • a k.succ) = c • fun k => a k.succ from rfl, h]
    simp only [h3, map_smul, map_sub, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]
    ring

variable {B}

section Det

variable [Module.Free R A] [Module.Finite R A]

/-- **Adjoint maps have the same determinant.** -/
theorem det_eq_of_adjoint (hB : Function.Surjective B.flip) {g h : A →ₗ[R] A} (H : ∀ a b, B (g a) b = B a (h b)) :
    LinearMap.det g = LinearMap.det h := by
  let e : A ≃ₗ[R] Module.Dual R A := LinearEquiv.ofBijective B.flip
    ⟨OrzechProperty.injective_of_surjective_of_injective (Module.Free.chooseBasis R A).toDualEquiv.toLinearMap B.flip
      (Module.Free.chooseBasis R A).toDualEquiv.injective hB, hB⟩
  have h1 : (e : A →ₗ[R] Module.Dual R A) ∘ₗ h ∘ₗ (e.symm : Module.Dual R A →ₗ[R] A) = g.dualMap := by
    refine LinearMap.ext fun l => ?_
    obtain ⟨b, rfl⟩ := e.surjective l
    refine LinearMap.ext fun a => ?_
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, LinearMap.dualMap_apply]
    exact (H a b).symm
  rw [← MathlibExt.TraceDeterminant.det_dualMap g, ← h1, LinearMap.det_conj]

/-- `det (1 - X') · det X = (-1) ^ d · det (1 - X)` for dual automorphisms. -/
theorem det_one_sub_dual (hB : Function.Surjective B.flip) {X X' : (Module.End R A)ˣ}
    (h : ∀ a b, B (X' • a) (X • b) = B a b) :
    LinearMap.det (1 - (X' : Module.End R A)) * LinearMap.det (X : Module.End R A) =
      (-1) ^ Module.finrank R A * LinearMap.det (1 - (X : Module.End R A)) := by
  have h1 : LinearMap.det (1 - (X' : Module.End R A)) =
      LinearMap.det (1 - ((X⁻¹ : (Module.End R A)ˣ) : Module.End R A)) :=
    det_eq_of_adjoint hB fun a b => by
      have : B (X' • a) b = B a (X⁻¹ • b) := by rw [← h a, smul_inv_smul]
      simp only [LinearMap.sub_apply, Module.End.one_apply, map_sub]
      exact congrArg _ this
  rw [h1, ← map_mul, sub_mul, one_mul, Units.inv_mul, ← LinearMap.det_smul]
  congr 1
  rw [neg_one_smul, neg_sub]

/-- **Duality for the reduced determinant of a closed braid.** -/
theorem reducedDet_dual (hB : Function.Surjective B.flip) {w : Word n} {X X' : Fin (n + 1) → (Module.End R A)ˣ}
    (h : IsDualTuple B X X') (hw : acts w X = X) (hw' : acts w X' = X')
    (hu : ∀ k, IsUnit (LinearMap.det (1 - (X k : Module.End R A)))) :
    reducedDet w X' * LinearMap.det (1 - ((total X' : (Module.End R A)ˣ) : Module.End R A)) *
        LinearMap.det (1 - (X 0 : Module.End R A)) * LinearMap.det (twistedBurau w X) =
      (-1) ^ (n * Module.finrank R A) *
        (reducedDet w X * LinearMap.det (1 - ((total X : (Module.End R A)ˣ) : Module.End R A))) *
        LinearMap.det (1 - (X' 0 : Module.End R A)) := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  have hu' : ∀ k, IsUnit (LinearMap.det (1 - (X' k : Module.End R A))) := fun k => by
    have h1 := det_one_sub_dual hB (h k)
    exact isUnit_of_mul_isUnit_left (h1 ▸ ((isUnit_one.neg.pow _).mul (hu k)))
  have hun : ∀ Y : (Module.End R A)ˣ, IsUnit (LinearMap.det (1 - (Y : Module.End R A))) →
      ∃ d : A ≃ₗ[R] A, (d : A →ₗ[R] A) = LinearMap.id - (Y : Module.End R A) := fun Y hY => by
    obtain ⟨v, hv⟩ := (LinearMap.isUnit_iff_isUnit_det _).2 hY
    exact ⟨LinearMap.GeneralLinearGroup.toLinearEquiv v, hv⟩
  obtain ⟨d, hd⟩ := hun _ (hu 0)
  choose d' hd' using fun k => hun _ (hu' k)
  have hd'v : ∀ k a, d' k a = a - X' k • a := fun k a => LinearMap.congr_fun (hd' k) a
  let e := Fin.consLinearEquiv R fun _ : Fin (n + 1) => A
  let W := Fin n → A
  let conj : ((Fin (n + 1) → A) →ₗ[R] Fin (n + 1) → A) → (A × W →ₗ[R] A × W) := fun g =>
    (e.symm : (Fin (n + 1) → A) →ₗ[R] A × W) ∘ₗ g ∘ₗ (e : A × W →ₗ[R] Fin (n + 1) → A)
  have hdet : ∀ g, LinearMap.det (conj g) = LinearMap.det g := fun g => LinearMap.det_conj g e.symm
  have hblock : ∀ Y : Fin (n + 1) → (Module.End R A)ˣ, blockDet (conj (twistedBurau w Y)) =
      reducedDet w Y := fun Y => by
    refine congrArg LinearMap.det (LinearMap.ext fun y => funext fun k => ?_)
    have hy : (LinearMap.pi (Fin.cons 0 fun i => LinearMap.proj i) : W →ₗ[R] Fin (n + 1) → A) y = Fin.cons 0 y :=
      funext fun j => Fin.cases rfl (fun _ => rfl) j
    refine Eq.trans ?_ (congrArg (fun v : Fin (n + 1) → A => v k.succ - twistedBurau w Y v k.succ) hy.symm)
    rfl
  let δ : (Fin (n + 1) → (Module.End R A)ˣ) → (A →ₗ[R] A × W) := fun Y =>
    (e.symm : (Fin (n + 1) → A) →ₗ[R] A × W) ∘ₗ cobLin Y
  let b : (Fin (n + 1) → (Module.End R A)ˣ) → (A × W →ₗ[R] A) := fun Y =>
    bdryLin Y ∘ₗ (e : A × W →ₗ[R] Fin (n + 1) → A)
  have hb : ∀ Y c, b Y (c, 0) = c := fun Y c => by
    show bdry Y (Fin.cons c 0) = c
    rw [bdry]
    simp only [Fin.cons_zero, Fin.cons_succ]
    rw [show bdry (fun k => Y k.succ) (fun k => (0 : W) k) = 0 from (bdryLin fun k => Y k.succ).map_zero, smul_zero,
      add_zero]
  have hbδ : ∀ Y, b Y ∘ₗ δ Y = 1 - ((total Y : (Module.End R A)ˣ) : Module.End R A) := fun Y =>
    LinearMap.ext fun c => by
      show bdry Y (e (e.symm (cobLin Y c))) = _
      rw [LinearEquiv.apply_symm_apply, cobLin_apply, bdry_coboundary]; rfl
  have hbf : ∀ Y, acts w Y = Y → b Y ∘ₗ conj (twistedBurau w Y) = b Y := fun Y hY => LinearMap.ext fun z => by
    show bdry Y (e (e.symm (twistedBurau w Y (e z)))) = bdry Y (e z)
    rw [LinearEquiv.apply_symm_apply]
    conv_lhs => rw [← hY]
    rw [hY, ← bdry_twistedBurau w Y (e z), hY]
  have hfδ : ∀ Y, acts w Y = Y → conj (twistedBurau w Y) ∘ₗ δ Y = δ Y := fun Y hY => LinearMap.ext fun c => by
    show e.symm (twistedBurau w Y (e (e.symm (cobLin Y c)))) = e.symm (cobLin Y c)
    rw [LinearEquiv.apply_symm_apply, cobLin_apply, twistedBurau_coboundary, hY]
  let lift : (Fin (n + 1) → A) → Fin (n + 1) → A := fun z k => (d' k).symm (z k)
  have hlift : ∀ z k, lift z k - X' k • lift z k = z k := fun z k => by
    rw [← hd'v]; exact (d' k).apply_symm_apply _
  have hla : ∀ z z', lift (z + z') = lift z + lift z' := fun z z' => funext fun k => map_add (d' k).symm _ _
  have hls : ∀ (c : R) z, lift (c • z) = c • lift z := fun c z => funext fun k => map_smul (d' k).symm _ _
  let T : (A × W) →ₗ[R] Module.Dual R (A × W) := LinearMap.mk₂ R (fun z z' => pairing B X X' (lift (e z')) (e z))
    (fun x y z => by
      show pairing B X X' (lift (e z)) (e (x + y)) = _
      rw [map_add, pairing_add_right])
    (fun c x y => by
      show pairing B X X' (lift (e y)) (e (c • x)) = _
      rw [map_smul, pairing_smul_right]; rfl)
    (fun x y z => by
      show pairing B X X' (lift (e (y + z))) (e x) = _
      rw [map_add, hla, pairing_add_left])
    (fun c x y => by
      show pairing B X X' (lift (e (c • y))) (e x) = _
      rw [map_smul, hls, pairing_smul_left]; rfl)
  have hT : ∀ z z', T z z' = pairing B X X' (lift (e z')) (e z) := fun _ _ => rfl
  have hTf : ∀ z z', T (conj (twistedBurau w X) z) (conj (twistedBurau w X') z') = T z z' := fun z z' => by
    have h1 : lift (twistedBurau w X' (e z')) = quandleFun w X' (lift (e z')) := funext fun k => by
      have h2 := congrFun (twistedBurau_sub w X' (lift (e z'))) k
      rw [show (fun k => lift (e z') k - X' k • lift (e z') k) = e z' from funext (hlift _), hw', ← hd'v] at h2
      show (d' k).symm _ = _
      rw [h2, LinearEquiv.symm_apply_apply]
    have h2 := pairing_braid h w (lift (e z')) (e z)
    rw [hw, hw', ← h1] at h2
    rw [hT, hT, ← h2]
    show pairing B X X' (lift (e (e.symm _))) (e (e.symm _)) = _
    rw [LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]; rfl
  have hTδ : ∀ c z', b X' z' = 0 → T (δ X c) z' = 0 := fun c z' hz => by
    rw [hT]
    show pairing B X X' _ (e (e.symm (cobLin X c))) = 0
    rw [LinearEquiv.apply_symm_apply, cobLin_apply, pairing_coboundary h,
      show (fun k => lift (e z') k - X' k • lift (e z') k) = e z' from funext (hlift _),
      show bdry X' (e z') = 0 from hz, map_zero, LinearMap.zero_apply, neg_zero]
  have hTs : Function.Surjective T := fun l => by
    have h1 : ∀ k, ∃ y, ∀ a, B a y = l (e.symm (Pi.single k (a - X' k • a))) := fun k => by
      obtain ⟨y, hy⟩ := hB (l ∘ₗ (e.symm : (Fin (n + 1) → A) →ₗ[R] A × W) ∘ₗ LinearMap.single R (fun _ => A) k ∘ₗ
        (LinearMap.id - (X' k : Module.End R A)))
      exact ⟨y, fun a => LinearMap.congr_fun hy a⟩
    choose y hy using h1
    obtain ⟨z, hz⟩ := exists_pairing_eq h y
    refine ⟨e.symm z, LinearMap.ext fun z' => ?_⟩
    rw [hT, LinearEquiv.apply_symm_apply, hz]
    simp only [hy, hlift]
    rw [← map_sum, ← map_sum, Finset.univ_sum_single, LinearEquiv.symm_apply_apply]
  have key := reducedDet_duality (f := conj (twistedBurau w X)) (f' := conj (twistedBurau w X')) (δ := δ X)
    (δ' := δ X') (b := b X) (b' := b X') (d := d) (d' := d' 0) (fun c => (LinearMap.congr_fun hd c).symm)
    (fun c => (LinearMap.congr_fun (hd' 0) c).symm) (hb X) (hb X') (hbf X hw) (hbf X' hw') (hfδ X hw) (hfδ X' hw')
    T hTs hTf hTδ
  rw [hblock, hblock, hbδ, hbδ, hdet, hd, hd' 0, Module.finrank_pi_fintype] at key
  (have hsf := key; simp at hsf ⊢; exact hsf)

end Det

end TwistedTorsion
