import MathlibExt.DGBimodule.HomLeft
import MathlibExt.DGBimodule.Tensor

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The tensor product over the algebra

* `quotCpx`: the quotient of a complex of bimodules by a graded subcomplex of bimodules.
* `balTen P N`: the complex `P ⊗ N` over `L`, a quotient of the tensor product over `R`.
* `balTen_isQuasiIso`: if `ε : P → C` has a right linear inverse up to a right linear homotopy, then
  `ε ⊗ 1 : P ⊗ N → C ⊗ N` is a quasi-isomorphism. It is stated for `C = L`, where `L ⊗ N = N`.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section Quot

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- The action of `S` on the quotient by a submodule that it preserves. -/
@[reducible] def quotModule {S : Type u} [Ring S] {V : Type u} [AddCommGroup V] [Module R V] [Module S V]
    [SMulCommClass S R V] (K : Submodule R V) (h : ∀ (a : S), ∀ x ∈ K, a • x ∈ K) : Module S (V ⧸ K) :=
  letI : SMul S (V ⧸ K) := ⟨fun a => K.mapQ K (DistribSMul.toLinearMap R V a) (h a)⟩
  Function.Surjective.module S K.mkQ.toAddMonoidHom K.mkQ_surjective fun _ _ => rfl

/-- The quotient of a complex by a graded subcomplex. -/
def quotCpx (X : BiCpx 𝒮 𝒯) (K : Submodule R X.X) (hl : ∀ (a : S), ∀ x ∈ K, a • x ∈ K) (hr : ∀ (a : T), ∀ x ∈ K, a • x ∈ K)
    (hd : ∀ x ∈ K, X.d x ∈ K) (hp : ∀ i, ∀ x ∈ K, proj X.internal i x ∈ K) : BiCpx 𝒮 𝒯 :=
  letI : Module S (X.X ⧸ K) := quotModule K hl
  letI : Module T (X.X ⧸ K) := quotModule K hr
  haveI : IsScalarTower R S (X.X ⧸ K) := ⟨fun r a x => by
    obtain ⟨x, rfl⟩ := K.mkQ_surjective x; exact congrArg K.mkQ (smul_assoc r a x)⟩
  haveI : IsScalarTower R T (X.X ⧸ K) := ⟨fun r a x => by
    obtain ⟨x, rfl⟩ := K.mkQ_surjective x; exact congrArg K.mkQ (smul_assoc r a x)⟩
  haveI : SMulCommClass S T (X.X ⧸ K) := ⟨fun a b x => by
    obtain ⟨x, rfl⟩ := K.mkQ_surjective x; exact congrArg K.mkQ (smul_comm a b x)⟩
  { X := X.X ⧸ K
    gr := fun i => (X.gr i).map K.mkQ
    internal := by
      refine isInternal_of_proj ?_ (fun g => K.mapQ K (proj X.internal g) (hp g)) ?_ ?_
      · rw [← Submodule.map_iSup, X.internal.submodule_iSup_eq_top, Submodule.map_top, LinearMap.range_eq_top]
        exact K.mkQ_surjective
      · rintro g _ ⟨x, hx, rfl⟩
        exact congrArg K.mkQ (proj_same _ hx)
      · rintro g g' hg _ ⟨x, hx, rfl⟩
        exact (congrArg K.mkQ (proj_ne _ hg hx)).trans (map_zero _)
    left_mem := by
      rintro p g h a _ ha ⟨x, hx, rfl⟩
      exact ⟨a • x, X.left_mem ha hx, rfl⟩
    right_mem := by
      rintro p g h a _ ha ⟨x, hx, rfl⟩
      exact ⟨a • x, X.right_mem ha hx, rfl⟩
    d := K.mapQ K X.d hd
    d_left := fun a x => by
      obtain ⟨x, rfl⟩ := K.mkQ_surjective x; exact congrArg K.mkQ (X.d_left a x)
    d_right := fun a x => by
      obtain ⟨x, rfl⟩ := K.mkQ_surjective x; exact congrArg K.mkQ (X.d_right a x)
    d_mem := by
      rintro p g _ ⟨x, hx, rfl⟩
      exact ⟨X.d x, X.d_mem hx, rfl⟩
    d_d := fun x => by
      obtain ⟨x, rfl⟩ := K.mkQ_surjective x
      exact (congrArg K.mkQ (X.d_d x)).trans (map_zero _) }

end Quot

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L}

variable (P N : Bi 𝓛)

/-- The relations `p b ⊗ n = p ⊗ b n`. -/
def balRel : Submodule R (TenX P N) :=
  Submodule.span R {z | ∃ (b : L) (p : P.X) (n : N.X), z = tn (op b • p) n - tn p (b • n)}

variable {P N}

theorem balRel_map {M : Type*} [AddCommGroup M] [Module R M] {f : TenX P N →ₗ[R] M} {K : Submodule R M}
    (h : ∀ (b : L) p n, f (tn (op b • p) n) - f (tn p (b • n)) ∈ K) : ∀ x ∈ balRel P N, f x ∈ K := by
  have : balRel P N ≤ K.comap f := Submodule.span_le.2 (by
    rintro _ ⟨b, p, n, rfl⟩
    change f (_ - _) ∈ K
    rw [map_sub]; exact h b p n)
  exact this

theorem mem_balRel (b : L) (p : P.X) (n : N.X) : (tn (op b • p) n - tn p (b • n) : TenX P N) ∈ balRel P N :=
  Submodule.subset_span ⟨b, p, n, rfl⟩

variable (hL : IsInternal 𝓛)

include hL in
theorem balRel_d (x : TenX P N) (hx : x ∈ balRel P N) : tenD P N x ∈ balRel P N := by
  refine balRel_map (f := tenD P N) (fun b p n => ?_) x hx
  rw [tenD_tn, tenD_tn, P.d_right, P.sgn_right (opGr_internal hL), N.d_left]
  have := add_mem (mem_balRel b (P.d p) n) (mem_balRel b (P.sgn p) (N.d n))
  convert this using 1; abel

theorem balRel_proj (i : ℤ × G) (x : TenX P N) (hx : x ∈ balRel P N) : proj (ten P N hL).internal i x ∈ balRel P N := by
  refine balRel_map (f := proj (ten P N hL).internal i) (fun b p n => ?_) x hx
  refine induction hL (p := fun b => proj (ten P N hL).internal i (tn (op b • p) n) -
    proj (ten P N hL).internal i (tn p (b • n)) ∈ balRel P N) ?_ ?_ (fun g b hb => ?_) b
  · simp only [op_zero, zero_smul, zero_tn, tn_zero, map_zero, sub_zero, sub_self]; exact zero_mem _
  · intro a b ha hb
    simp only [op_add, add_smul, add_tn, tn_add]
    have := add_mem ha hb
    exact (congrArg (· ∈ balRel P N) (by rw [map_add, map_add]; abel)).mp this
  refine induction P.internal (p := fun p => proj (ten P N hL).internal i (tn (op b • p) n) -
    proj (ten P N hL).internal i (tn p (b • n)) ∈ balRel P N) ?_ ?_ (fun j p hp => ?_) p
  · simp only [smul_zero, zero_tn, map_zero, sub_zero, sub_self]; exact zero_mem _
  · intro a b ha hb
    simp only [smul_add, add_tn]
    have := add_mem ha hb
    exact (congrArg (· ∈ balRel P N) (by rw [map_add, map_add]; abel)).mp this
  refine induction N.internal (p := fun n => proj (ten P N hL).internal i (tn (op b • p) n) -
    proj (ten P N hL).internal i (tn p (b • n)) ∈ balRel P N) ?_ ?_ (fun k n hn => ?_) n
  · simp only [smul_zero, tn_zero, map_zero, sub_zero, sub_self]; exact zero_mem _
  · intro a b ha hb
    simp only [smul_add, tn_add]
    have := add_mem ha hb
    exact (congrArg (· ∈ balRel P N) (by rw [map_add, map_add]; abel)).mp this
  have h1 : (tn (op b • p) n : TenX P N) ∈ (ten P N hL).gr (j.1 + k.1, g + j.2 + k.2) :=
    tn_mem (i := (j.1, g + j.2)) (j := k) rfl (P.right_mem (b := op b) hb hp) hn
  have h2 : (tn p (b • n) : TenX P N) ∈ (ten P N hL).gr (j.1 + k.1, g + j.2 + k.2) :=
    tn_mem (i := j) (j := (k.1, g + k.2)) (k := (j.1 + k.1, g + j.2 + k.2))
      (Prod.ext rfl (by change j.2 + (g + k.2) = g + j.2 + k.2; abel)) hp (N.left_mem hb hn)
  beta_reduce
  by_cases h : (j.1 + k.1, g + j.2 + k.2) = i
  · subst h
    exact (congrArg (· ∈ balRel P N) (congrArg₂ (fun x y : TenX P N => x - y) (proj_same (ten P N hL).internal h1)
      (proj_same (ten P N hL).internal h2))).mpr (mem_balRel b p n)
  · refine (congrArg (· ∈ balRel P N) ((congrArg₂ (fun x y : TenX P N => x - y) (proj_ne (ten P N hL).internal h h1)
      (proj_ne (ten P N hL).internal h h2)).trans (sub_zero _))).mpr (zero_mem _)

variable (P N)

/-- **The tensor product over `L`** of two complexes of bimodules. -/
def balTen : Bi 𝓛 :=
  quotCpx (ten P N hL) (balRel P N)
    (fun a x hx => balRel_map (f := Algebra.lsmul R R (TenX P N) a) (fun b p n => by
      change tn (a • op b • p) n - tn (a • p) (b • n) ∈ _
      rw [smul_comm]; exact mem_balRel b _ n) x hx)
    (fun a x hx => balRel_map (f := Algebra.lsmul R R (TenX P N) a) (fun b p n => by
      change tn (op b • p) (a • n) - tn p (a • b • n) ∈ _
      rw [← smul_comm]; exact mem_balRel b p _) x hx)
    (balRel_d hL) (balRel_proj hL)

variable {P N}

/-- The element `p ⊗ n`. -/
def bt (p : P.X) (n : N.X) : (balTen P N hL).X := (balRel P N).mkQ (tn p n)

variable {hL}

theorem bt_bal (b : L) (p : P.X) (n : N.X) : bt hL (op b • p) n = bt hL p (b • n) :=
  (Submodule.Quotient.eq _).2 (mem_balRel b p n)
theorem bt_left (a : L) (p : P.X) (n : N.X) : a • bt hL p n = bt hL (a • p) n := rfl
theorem bt_right (a : Lᵐᵒᵖ) (p : P.X) (n : N.X) : a • bt hL p n = bt hL p (a • n) := rfl
theorem bt_d (p : P.X) (n : N.X) : (balTen P N hL).d (bt hL p n) = bt hL (P.d p) n + bt hL (P.sgn p) (N.d n) := rfl
theorem add_bt (p p' : P.X) (n : N.X) : bt hL (p + p') n = bt hL p n + bt hL p' n := by
  rw [bt, add_tn, map_add]; rfl
theorem bt_add (p : P.X) (n n' : N.X) : bt hL p (n + n') = bt hL p n + bt hL p n' := by
  rw [bt, tn_add, map_add]; rfl
theorem smul_bt (r : R) (p : P.X) (n : N.X) : bt hL (r • p) n = r • bt hL p n := by
  rw [bt, smul_tn, map_smul]; rfl
theorem bt_smul (r : R) (p : P.X) (n : N.X) : bt hL p (r • n) = r • bt hL p n := by
  rw [bt, tn_smul, map_smul]; rfl

theorem bt_mem {i j k : ℤ × G} (h : i + j = k) {p : P.X} (hp : p ∈ P.gr i) {n : N.X} (hn : n ∈ N.gr j) :
    bt hL p n ∈ (balTen P N hL).gr k := ⟨tn p n, tn_mem h hp hn, rfl⟩

theorem bt_ext {M : Type*} [AddCommGroup M] [Module R M] {f g : (balTen P N hL).X →ₗ[R] M}
    (h : ∀ p n, f (bt hL p n) = g (bt hL p n)) : f = g :=
  Submodule.linearMap_qext _ (ten_ext h)

/-- A property of the products of homogeneous elements passes to a homogeneous element. -/
theorem balTen_induction {k : ℤ × G} {M : Type*} [AddCommGroup M] [Module R M] {f : (balTen P N hL).X →ₗ[R] M}
    {K : Submodule R M} (h : ∀ i j, i + j = k → ∀ x ∈ P.gr i, ∀ y ∈ N.gr j, f (bt hL x y) ∈ K) {z : (balTen P N hL).X}
    (hz : z ∈ (balTen P N hL).gr k) : f z ∈ K := by
  obtain ⟨z, hz, rfl⟩ := hz
  exact tenGr_induction (f := f ∘ₗ (balRel P N).mkQ) h hz

variable (hL) in
/-- The map given by a balanced bilinear map. -/
def btLift {M : Type*} [AddCommGroup M] [Module R M] (f : P.X →ₗ[R] N.X →ₗ[R] M)
    (h : ∀ (b : L) p n, f (op b • p) n = f p (b • n)) : (balTen P N hL).X →ₗ[R] M :=
  (balRel P N).liftQ (TensorProduct.lift f) fun x hx => by
    refine balRel_map (f := (show TenX P N →ₗ[R] M from TensorProduct.lift f)) (K := ⊥) (fun b p n => ?_) x hx
    exact (Submodule.mem_bot R).2 (sub_eq_zero.2 (h b p n))

theorem btLift_bt {M : Type*} [AddCommGroup M] [Module R M] (f : P.X →ₗ[R] N.X →ₗ[R] M)
    (h : ∀ (b : L) p n, f (op b • p) n = f p (b • n)) (p : P.X) (n : N.X) : btLift hL f h (bt hL p n) = f p n := rfl

/-- The linear map `p ⊗ n ↦ ε(p) n`. -/
def augFun (hg : IsGradedAlg 𝓛) (ε : BiCpx.Hom P (reg hg)) : (balTen P N hg.internal).X →ₗ[R] N.X :=
  btLift hg.internal ((Algebra.lsmul R R N.X (A := L)).toLinearMap ∘ₗ (show P.X →ₗ[R] L from ε.f)) fun b p n => by
    change (show L from ε.f (op b • p)) • n = (show L from ε.f p) • b • n
    rw [ε.right, smul_smul]; rfl

theorem augFun_bt (hg : IsGradedAlg 𝓛) (ε : BiCpx.Hom P (reg hg)) (p : P.X) (n : N.X) :
    augFun hg ε (bt hg.internal p n) = (show L from ε.f p) • n := rfl

theorem aug_sgn (hg : IsGradedAlg 𝓛) (ε : BiCpx.Hom P (reg hg)) (p : P.X) : ε.f (P.sgn p) = ε.f p :=
  LinearMap.congr_fun (hom_ext P.internal (f := ε.f ∘ₗ P.sgn) (g := ε.f) fun i x hx => by
    rw [LinearMap.comp_apply, P.sgn_apply hx, map_smul]
    obtain ⟨h0, -⟩ | h1 := mem_inZero (p := i.1) (g := i.2) (ε.mem hx)
    · rw [h0]; exact (congrArg (· • _) (by simp [eps])).trans (one_smul R _)
    · exact (congrArg _ h1).trans ((smul_zero _).trans h1.symm)) p

/-- The map `P ⊗ N → N` given by a map `P → L`. -/
def balAug (hg : IsGradedAlg 𝓛) (ε : BiCpx.Hom P (reg hg)) : BiCpx.Hom (balTen P N hg.internal) N where
  f := augFun hg ε
  left a x := LinearMap.congr_fun (bt_ext (f := augFun hg ε ∘ₗ Algebra.lsmul R R (balTen P N hg.internal).X a)
    (g := Algebra.lsmul R R N.X a ∘ₗ augFun hg ε) fun p n => by
      change (show L from ε.f (a • p)) • n = a • (show L from ε.f p) • n
      rw [ε.left, smul_smul]; rfl) x
  right a x := LinearMap.congr_fun (bt_ext (f := augFun hg ε ∘ₗ Algebra.lsmul R R (balTen P N hg.internal).X a)
    (g := Algebra.lsmul R R N.X a ∘ₗ augFun hg ε) fun p n => smul_comm (show L from ε.f p) a n) x
  mem {i x} hx := balTen_induction (K := N.gr i) (fun j k hjk p hp n hn => by
    rw [augFun_bt]
    obtain ⟨h0, h1⟩ | h1 := mem_inZero (p := j.1) (g := j.2) (ε.mem hp)
    · have := N.left_mem (p := k.1) (h := k.2) h1 hn
      have e : (k.1, j.2 + k.2) = i := by
        rw [← hjk]; exact Prod.ext (by change k.1 = j.1 + k.1; omega) rfl
      rwa [e] at this
    · have h1 : (show L from ε.f p) = 0 := h1
      rw [h1, zero_smul]; exact zero_mem _) hx
  comm x := LinearMap.congr_fun (bt_ext (f := augFun hg ε ∘ₗ (balTen P N hg.internal).d)
    (g := N.d ∘ₗ augFun hg ε) fun p n => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, bt_d, map_add, augFun_bt, augFun_bt, augFun_bt, N.d_left, aug_sgn]
      have h1 : (show L from ε.f (P.d p)) = 0 := ε.comm p
      rw [h1, zero_smul, zero_add]) x

theorem balAug_bt (hg : IsGradedAlg 𝓛) (ε : BiCpx.Hom P (reg hg)) (p : P.X) (n : N.X) :
    (balAug hg ε).f (bt hg.internal p n) = (show L from ε.f p) • n := rfl

/-- **`ε ⊗ 1 : P ⊗ N → N` has a homotopy inverse over the base ring** if there are `e ∈ P` with `ε e = 1` and a right linear map
`η` with `p - e (ε p) = d η p + η d p`. The inverse is `n ↦ e ⊗ n`, and the homotopy is `η ⊗ 1`. -/
theorem balAug_homotopy (hg : IsGradedAlg 𝓛) (ε : BiCpx.Hom P (reg hg)) {e : P.X} (he : e ∈ P.gr (0, 0)) (hed : P.d e = 0)
    (he1 : ε.f e = (1 : L)) {η : P.X →ₗ[R] P.X} (h1 : ∀ (b : Lᵐᵒᵖ) p, η (b • p) = b • η p)
    (h2 : ∀ (p : ℤ) (g : G), ∀ x ∈ P.gr (p, g), η x ∈ P.gr (p - 1, g))
    (h : ∀ p, p - op (show L from ε.f p) • e = P.d (η p) + η (P.d p)) :
    ∃ (σ : N.X →ₗ[R] (balTen P N hg.internal).X) (H : (balTen P N hg.internal).X →ₗ[R] (balTen P N hg.internal).X),
      (∀ i, ∀ n ∈ N.gr i, σ n ∈ (balTen P N hg.internal).gr i) ∧ (∀ n, (balTen P N hg.internal).d (σ n) = σ (N.d n)) ∧
      (∀ n, (balAug (N := N) hg ε).f (σ n) = n) ∧
      (∀ p g, ∀ x ∈ (balTen P N hg.internal).gr (p, g), H x ∈ (balTen P N hg.internal).gr (p - 1, g)) ∧
      ∀ z, z = σ ((balAug (N := N) hg ε).f z) + (balTen P N hg.internal).d (H z) + H ((balTen P N hg.internal).d z) := by
  have hL := hg.internal
  let Q := balTen P N hL
  let H : Q.X →ₗ[R] Q.X := btLift hL (LinearMap.mk₂ R (fun p n => bt hL (η p) n) (fun _ _ _ => by beta_reduce; rw [map_add, add_bt])
    (fun _ _ _ => by beta_reduce; rw [map_smul, smul_bt]) (fun _ _ _ => bt_add _ _ _) (fun _ _ _ => bt_smul _ _ _)) fun b p n => by
      change bt hL (η (op b • p)) n = bt hL (η p) (b • n)
      rw [h1, bt_bal]
  let s : N.X →ₗ[R] Q.X := (LinearMap.mk₂ R (fun (p : P.X) (n : N.X) => bt hL p n) (fun _ _ _ => add_bt _ _ _)
    (fun _ _ _ => smul_bt _ _ _) (fun _ _ _ => bt_add _ _ _) (fun _ _ _ => bt_smul _ _ _)) e
  have hs : ∀ n, s n = bt hL e n := fun _ => rfl
  have hes : P.sgn e = e := by rw [P.sgn_apply he]; exact (congrArg (· • e) (by simp [eps])).trans (one_smul R _)
  have hsd : ∀ n, Q.d (s n) = s (N.d n) := fun n => by
    rw [hs, bt_d, hed, hes, hs]
    have : bt hL (0 : P.X) n = 0 := by rw [bt, zero_tn, map_zero]
    rw [this, zero_add]
  have hηs : ∀ p, η (P.sgn p) = -P.sgn (η p) := fun p => LinearMap.congr_fun (hom_ext P.internal (f := η ∘ₗ P.sgn)
    (g := -(P.sgn ∘ₗ η)) fun i x hx => by
      have := h2 i.1 i.2 x hx
      rw [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.comp_apply, P.sgn_apply hx, map_smul, P.sgn_apply this,
        eps_pred, neg_smul, neg_neg]) p
  have key : ∀ z, z = s ((balAug (N := N) hg ε).f z) + Q.d (H z) + H (Q.d z) := fun z => LinearMap.congr_fun (bt_ext
    (f := LinearMap.id) (g := s ∘ₗ (balAug (N := N) hg ε).f + Q.d ∘ₗ H + H ∘ₗ Q.d) fun p n => by
      change bt hL p n = s ((show L from ε.f p) • n) + (bt hL (P.d (η p)) n + bt hL (P.sgn (η p)) (N.d n)) +
        H (bt hL (P.d p) n + bt hL (P.sgn p) (N.d n))
      rw [map_add]
      change _ = _ + _ + (bt hL (η (P.d p)) n + bt hL (η (P.sgn p)) (N.d n))
      rw [hs, ← bt_bal, hηs]
      have h3 := congrArg (fun q => bt (N := N) hL q n) (sub_eq_iff_eq_add'.1 (h p))
      have h4 : bt hL (-P.sgn (η p)) (N.d n) = -bt hL (P.sgn (η p)) (N.d n) := by rw [bt, neg_tn, map_neg]; rfl
      refine h3.trans ?_
      beta_reduce
      rw [add_bt, add_bt, h4]; abel) z
  refine ⟨s, H, fun i n hn => ?_, hsd, fun n => ?_, fun p g x hx => ?_, key⟩
  · have := bt_mem (hL := hL) (i := (0, 0)) (j := i) rfl he hn
    rwa [show ((0, 0) : ℤ × G) + i = i from zero_add i] at this
  · rw [hs, balAug_bt, he1]; exact one_smul L n
  · refine balTen_induction (K := Q.gr (p - 1, g)) (f := H) (fun a b hab x hx n hn => ?_) hx
    have := bt_mem (hL := hL) rfl (h2 a.1 a.2 x hx) hn
    rwa [show ((a.1 - 1, a.2) : ℤ × G) + b = (p - 1, g) from by
      rw [Prod.ext_iff] at hab ⊢
      have e1 : a.1 + b.1 = p := hab.1
      exact ⟨by change a.1 - 1 + b.1 = p - 1; omega, hab.2⟩] at this

/-- **`ε ⊗ 1 : P ⊗ N → N` is a quasi-isomorphism**, under the same conditions. -/
theorem balAug_isQuasiIso (hg : IsGradedAlg 𝓛) (ε : BiCpx.Hom P (reg hg)) {e : P.X} (he : e ∈ P.gr (0, 0)) (hed : P.d e = 0)
    (he1 : ε.f e = (1 : L)) {η : P.X →ₗ[R] P.X} (h1 : ∀ (b : Lᵐᵒᵖ) p, η (b • p) = b • η p)
    (h2 : ∀ (p : ℤ) (g : G), ∀ x ∈ P.gr (p, g), η x ∈ P.gr (p - 1, g))
    (h : ∀ p, p - op (show L from ε.f p) • e = P.d (η p) + η (P.d p)) :
    (balAug (N := N) hg ε).IsQuasiIso := by
  obtain ⟨s, H, -, hsd, hs1, -, key⟩ := balAug_homotopy (N := N) hg ε he hed he1 h1 h2 h
  refine ⟨fun n hn => ⟨s n, by rw [hsd, hn, map_zero], 0, by rw [map_zero, add_zero, hs1]⟩, fun z hz ⟨w, hw⟩ =>
    ⟨s w + H z, ?_⟩⟩
  have := key z
  rw [hw, hz, map_zero, add_zero, ← hsd, ← map_add] at this
  exact this

end MathlibExt.DGBimodule
