import MathlibExt.QuantumCoordinate.Torus
import MathlibExt.QuantumCoordinate.SerreRelations
import MathlibExt.QuantumCasimir.SlTwo

/-!
# Integrable highest weight modules

For `n_i ≥ 0` the module `V(λ) = U_q^- / ∑_i U_q^- F_i^{n_i+1}` with highest weight `λ_i = n_i`.

* `LowOps`: the operators `E_i` of the Verma module `U_q^-`, that is `E_i 1 = 0` and `E_i F_j x = F_j E_i x + δ_{ij} [K_i; 0] x`. `LowOps.laced` gives them for the types `A` to
  `F`, and `LowOps.of` in `LoweringOperators` from Kashiwara's operators;
* `highest`: if they exist, then `V(λ)` is an integrable module of the quantum group;
* `coord_NN`, `exists_coord`: a given coordinate of a PBW basis is well defined on `V(λ)` if every `n_i` is at least the height of the weight of its
  monomial. So the modules `V(λ)` separate the PBW monomials.

*Idea.* `V(λ)` is a quotient of the Verma module (for the types `A` to `F` see `MathlibExt/PBWCrystal/VermaModule.lean`), since `E_i F_i^{n_i+1} · 1 = 0`. The operators `F_i` are
locally nilpotent because the Serre relations carry this property from `x` to `F_j x`. An element of the ideal has only components of height above
the given one, and coordinates respect weights (`coord_basis`).

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 3.5.6, 6.3.4
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq Laced Good Wt UqG kO lO hV eV gV)

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ}

/-! ### Local nilpotency -/

omit [DecidableEq I] in
/-- An algebra map keeps the quantum Serre relations. -/
theorem serre_map {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B] (φ : A →ₐ[K] B) {i j : I} {x y : A}
    (h : serreElt C q i j x y = 0) : serreElt C q i j (φ x) (φ y) = 0 := by
  have := congrArg φ h
  simpa only [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow, map_zero] using this

section Nil
variable {V : Type*} [AddCommGroup V] [Module K V]

/-- The vectors that a power of `f` kills. -/
def nilS (f : Module.End K V) : Submodule K V where
  carrier := {x | ∃ N, (f ^ N) x = 0}
  zero_mem' := ⟨0, by simp⟩
  smul_mem' := fun c x ⟨N, h⟩ => ⟨N, by rw [map_smul, h, smul_zero]⟩
  add_mem' := by
    rintro x y ⟨N, h⟩ ⟨M, h'⟩
    refine ⟨N + M, ?_⟩
    rw [map_add, add_comm N M, pow_add, Module.End.mul_apply, h, map_zero, ← pow_add, add_comm M N, pow_add, Module.End.mul_apply, h', map_zero, add_zero]

theorem mem_nilS {f : Module.End K V} {x : V} : x ∈ nilS f ↔ ∃ N, (f ^ N) x = 0 := Iff.rfl

variable {g : Gens I (Module.End K V)}

theorem nilF_F (H : ∀ i j, i ≠ j → serreElt C q i j (g.f i) (g.f j) = 0) (i j : I) {x : V} (hx : x ∈ nilS (g.f i)) : g.f j x ∈ nilS (g.f i) := by
  obtain ⟨s, h⟩ := hx
  by_cases hij : i = j
  · subst hij
    exact ⟨s, by rw [← Module.End.mul_apply, ← pow_succ, pow_succ', Module.End.mul_apply, h, map_zero]⟩
  · obtain ⟨m, hm⟩ : ∃ m, C.serreLen i j = m + 1 := ⟨(-C.A i j).toNat, by have := C.offDiag i j hij; unfold SymmCartan.serreLen; omega⟩
    have h2 := H i j hij
    rw [serreElt, hm] at h2
    exact ⟨m + s, serre_nilpotent h2 h⟩

theorem nilE_F (G : Gen q) (ke : ∀ i j, Wt (g.k i) (q ^ ((C.d i : ℤ) * C.A i j)) (g.e j))
    (ef : ∀ i j, g.e i * g.f j - g.f j * g.e i = if i = j then rr C q i • ((g.k i : Module.End K V) - ((g.k i)⁻¹ : (Module.End K V)ˣ)) else 0) (i j : I) {x : V} (hx : x ∈ nilS (g.e i)) : g.f j x ∈ nilS (g.e i) := by
  obtain ⟨s, h⟩ := hx
  have h0 := ef i j
  by_cases hij : i = j
  · subst hij
    rw [if_pos rfl] at h0
    have h1 : ((q ^ C.d i : Kˣ) : K) * rr C q i - (((q ^ C.d i)⁻¹ : Kˣ) : K) * rr C q i = 1 := by
      rw [← sub_mul]; exact Ring.mul_inverse_cancel _ (G.i i).sub
    have h2 := comm_pow (q ^ C.d i) (x := g.e i) (y := g.f i) (k := g.k i) (l := ((g.k i)⁻¹ : (Module.End K V)ˣ))
      (δ := ((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) (by rw [h0, smul_smul, sub_mul, h1, one_smul])
      (by have := ke i i; rw [C.diag] at this; rw [IntMod.pz_pow]; exact this)
      (by have := (ke i i).inv'; rw [C.diag] at this; rw [IntMod.pz_pow, mul_neg]; exact this)
    have h3 : (g.e i ^ s) (((g.k i)⁻¹ : (Module.End K V)ˣ).1 x) = 0 := by
      have h4 := (((ke i i).inv').symm)
      have h5 : ∀ n : ℕ, ∃ c : Kˣ, Wt ((g.k i)⁻¹) c (g.e i ^ n) := fun n => by
        induction n with
        | zero => exact ⟨1, by simp [Wt]⟩
        | succ n ih => obtain ⟨c, hc⟩ := ih; exact ⟨_, by rw [pow_succ]; exact hc.mul (ke i i).inv'⟩
      obtain ⟨c, hc⟩ := h5 s
      have h6 := LinearMap.congr_fun hc x
      simp only [Module.End.mul_apply, LinearMap.smul_apply, h, map_zero] at h6
      exact (Units.isUnit c).smul_eq_zero.1 h6.symm
    refine ⟨s + 1, (G.i (C := C) i).sub.smul_eq_zero.1 ?_⟩
    have h7 := LinearMap.congr_fun (h2 s) x
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply, h, h3, map_zero, sub_zero, smul_zero] at h7
    rw [pow_succ' (g.e i) s, Module.End.mul_apply (g.e i) _ x, h, map_zero, map_zero, sub_zero] at h7
    rw [pow_succ']; exact h7
  · rw [if_neg hij, sub_eq_zero] at h0
    exact ⟨s, by rw [← Module.End.mul_apply, (show Commute _ _ from h0).pow_left s, Module.End.mul_apply, h, map_zero]⟩
end Nil

/-! ### The integrable highest weight module -/

local notation "U" => UqMinus C q
local notation "𝐅" => UqMinus.F C q

variable (C q) in
/-- `K_i ↦ q_i^{n_i}`. -/
def hw (n : I → ℕ) (i : I) : Kˣ := (q ^ C.d i) ^ (n i : ℤ)

variable (C q) in
/-- The left ideal generated by the `F_i^{n_i+1}`. -/
noncomputable def NN (n : I → ℕ) : Submodule K (UqMinus C q) := ⨆ i, LinearMap.range (LinearMap.mulRight K (𝐅 i ^ (n i + 1)))

variable (n : I → ℕ)

omit [DecidableEq I] in
theorem NN_ind {P : U → Prop} (h0 : P 0) (ha : ∀ x y, P x → P y → P (x + y)) (h : ∀ i x, P (x * 𝐅 i ^ (n i + 1))) {x : U} (hx : x ∈ NN C q n) : P x := by
  refine Submodule.iSup_induction _ (motive := P) hx ?_ h0 ha
  rintro i _ ⟨y, rfl⟩; exact h i y

omit [DecidableEq I] in
theorem mem_NN (i : I) (x : U) : x * 𝐅 i ^ (n i + 1) ∈ NN C q n := Submodule.mem_iSup_of_mem i ⟨x, rfl⟩

omit [DecidableEq I] in
theorem NN_mul (y : U) {x : U} (hx : x ∈ NN C q n) : y * x ∈ NN C q n := by
  refine NN_ind n (P := fun x => y * x ∈ NN C q n) (by simp) (fun a b ha hb => by beta_reduce at *; rw [mul_add]; exact add_mem ha hb) (fun i x => ?_) hx
  beta_reduce
  rw [← mul_assoc]; exact mem_NN n i _

omit [DecidableEq I] in
theorem NN_scal (c : I → Kˣ) {x : U} (hx : x ∈ NN C q n) : Lusztig.scal c x ∈ NN C q n := by
  refine NN_ind n (P := fun x => Lusztig.scal c x ∈ NN C q n) (by simp) (fun a b ha hb => by beta_reduce at *; rw [map_add]; exact add_mem ha hb) (fun i x => ?_) hx
  beta_reduce
  rw [map_mul, map_pow, show Lusztig.scal c (𝐅 i) = (c i : K) • 𝐅 i by simp [Lusztig.scal], smul_pow, mul_smul_comm]
  exact Submodule.smul_mem _ _ (mem_NN n i _)

omit [DecidableEq I] in
theorem NN_k (i : I) {x : U} (hx : x ∈ NN C q n) : kO C q (hw C q n) i x ∈ NN C q n := Submodule.smul_mem _ _ (NN_scal n _ hx)
omit [DecidableEq I] in
theorem NN_l (i : I) {x : U} (hx : x ∈ NN C q n) : lO C q (hw C q n) i x ∈ NN C q n := Submodule.smul_mem _ _ (NN_scal n _ hx)

omit [DecidableEq I] in
theorem kO_pow (i : I) (m : ℕ) : kO C q (hw C q n) i (𝐅 i ^ m) = pz (q ^ C.d i) (n i - 2 * m) • 𝐅 i ^ m := by
  induction m with
  | zero => simp [Lusztig.kO_one, hw, pz]
  | succ m ih =>
    rw [pow_succ', Lusztig.kO_F, ih, mul_smul_comm, smul_smul]
    congr 1
    rw [Lusztig.chiU, C.diag, show ((n i : ℤ) - 2 * ((m + 1 : ℕ) : ℤ)) = -2 + (n i - 2 * m) by push_cast; ring, pz_add]
    congr 1
    rw [IntMod.pz_pow, pz]; congr 2

omit [DecidableEq I] in
theorem lO_pow (i : I) (m : ℕ) : lO C q (hw C q n) i (𝐅 i ^ m) = pz (q ^ C.d i) (-(n i - 2 * m)) • 𝐅 i ^ m := by
  have h : lO C q (hw C q n) i (kO C q (hw C q n) i (𝐅 i ^ m)) = 𝐅 i ^ m := LinearMap.congr_fun (Lusztig.kV C q (hw C q n) i).inv_mul _
  rw [kO_pow, map_smul] at h
  rw [← h, smul_smul, pz_neg_mul, one_smul, h]

omit [DecidableEq I] in
theorem hV_pow (G : Gen q) (i : I) (m : ℕ) : hV C q (rr C q) (hw C q n) i (𝐅 i ^ m) = qIntZ (q ^ C.d i) (n i - 2 * m) • 𝐅 i ^ m := by
  rw [hV, LinearMap.smul_apply, LinearMap.sub_apply, kO_pow, lO_pow]
  have hscalar : rr C q i * (pz (q ^ C.d i) (n i - 2 * m) - pz (q ^ C.d i) (-(n i - 2 * m))) =
      qIntZ (q ^ C.d i) (n i - 2 * m) := by
    have h1 := sub_mul_qIntZ (q ^ C.d i) (n i - 2 * m)
    rw [pz, pz, ← h1, ← mul_assoc, rr, Ring.inverse_mul_cancel _ (G.i i).sub, one_mul]
  rw [← hscalar, mul_smul, sub_smul]

variable (C q) in
/-- The operators `E_i` on the Verma module `U_q^-` of highest weight `n`. -/
structure LowOps where
  e : I → Module.End K (UqMinus C q)
  one : ∀ i, e i 1 = 0
  F_mul : ∀ i j x, e i (𝐅 j * x) = 𝐅 j * e i x + if i = j then hV C q (rr C q) (hw C q n) i x else 0

/-- They exist for the types `A` to `F`. -/
noncomputable def LowOps.laced (hC : Laced C) : LowOps C q n := ⟨eV q (rr C q) (hw C q n) hC, Lusztig.eV_one _ hC, Lusztig.eV_F _ hC⟩

variable (O : LowOps C q n)

theorem eV_pow_ne {i j : I} (h : i ≠ j) (m : ℕ) : O.e i (𝐅 j ^ m) = 0 := by
  induction m with
  | zero => rw [pow_zero, O.one]
  | succ m ih => rw [pow_succ', O.F_mul, ih, if_neg h, mul_zero, add_zero]

theorem eV_pow (G : Gen q) (i : I) (m : ℕ) :
    O.e i (𝐅 i ^ (m + 1)) = cc (q ^ C.d i) (n i) (m + 1) • 𝐅 i ^ m := by
  induction m with
  | zero => rw [pow_one, ← mul_one (𝐅 i), O.F_mul, O.one, mul_zero, zero_add, if_pos rfl, cc_succ (G.i i), cc_zero, zero_add]
            simpa using hV_pow n G i 0
  | succ m ih =>
    rw [pow_succ', O.F_mul, ih, if_pos rfl, hV_pow n G, cc_succ (G.i i) _ (m + 1), add_smul, mul_smul_comm, ← pow_succ']

theorem NN_e (G : Gen q) (i : I) {x : U} (hx : x ∈ NN C q n) : O.e i x ∈ NN C q n := by
  refine NN_ind n (P := fun x => O.e i x ∈ NN C q n) (by simp) (fun a b ha hb => by beta_reduce at *; rw [map_add]; exact add_mem ha hb)
    (fun j x => ?_) hx
  have h1 : (⊤ : Submodule K U) ≤ (NN C q n).comap ((O.e i) ∘ₗ LinearMap.mulRight K (𝐅 j ^ (n j + 1))) := by
    refine (UqMinus.top_of_stable C q _ ?_ fun k y hy => ?_).ge
    · change O.e i (1 * 𝐅 j ^ (n j + 1)) ∈ NN C q n
      rw [one_mul]
      by_cases h : i = j
      · subst h; rw [eV_pow n O G, cc_top, zero_smul]; exact zero_mem _
      · rw [eV_pow_ne n O h]; exact zero_mem _
    · change O.e i (𝐅 k * y * 𝐅 j ^ (n j + 1)) ∈ NN C q n
      rw [mul_assoc, O.F_mul]
      refine add_mem (NN_mul n _ hy) ?_
      split_ifs
      · exact Submodule.smul_mem _ _ (sub_mem (NN_k n i (mem_NN n j y)) (NN_l n i (mem_NN n j y)))
      · exact zero_mem _
  exact h1 (Submodule.mem_top (x := x))

/-- `V(λ)`. -/
abbrev VL (C : SymmCartan I) (q : Kˣ) (n : I → ℕ) : Type _ := UqMinus C q ⧸ NN C q n

/-- The class of `x`, that is `x v_λ`. -/
noncomputable abbrev mkL : U →ₗ[K] VL C q n := (NN C q n).mkQ

/-- The generators on `V(λ)`. -/
noncomputable def gL (G : Gen q) : Gens I (Module.End K (VL C q n)) where
  e i := (NN C q n).mapQ _ (O.e i) fun _ h => NN_e n O G i h
  f i := (NN C q n).mapQ _ (LinearMap.mulLeft K (𝐅 i)) fun _ h => NN_mul n _ h
  k i :=
    { val := (NN C q n).mapQ _ (kO C q (hw C q n) i) fun _ h => NN_k n i h
      inv := (NN C q n).mapQ _ (lO C q (hw C q n) i) fun _ h => NN_l n i h
      val_inv := Submodule.linearMap_qext _ (LinearMap.ext fun x =>
        congrArg (mkL n) (LinearMap.congr_fun (Lusztig.kV C q (hw C q n) i).mul_inv x))
      inv_val := Submodule.linearMap_qext _ (LinearMap.ext fun x =>
        congrArg (mkL n) (LinearMap.congr_fun (Lusztig.kV C q (hw C q n) i).inv_mul x)) }

variable (G : Gen q)

theorem gL_kk (i j : I) : Commute ((gL n O G).k i) ((gL n O G).k j) :=
  Units.ext (Submodule.linearMap_qext _ (LinearMap.ext fun x =>
    congrArg (mkL n) (LinearMap.congr_fun (congrArg Units.val (Lusztig.kV_comm (C := C) (q := q) (c := hw C q n) i j)) x)))

theorem gL_ke (i j : I) : Wt ((gL n O G).k i) (q ^ ((C.d i : ℤ) * C.A i j)) ((gL n O G).e j) := by
  have h : ∀ x, kO C q (hw C q n) i (O.e j x) = ((q ^ ((C.d i : ℤ) * C.A i j) : Kˣ) : K) • O.e j (kO C q (hw C q n) i x) := by
    refine LinearMap.congr_fun (UqMinus.linear_ext C q (f := kO C q (hw C q n) i * O.e j)
      (g := ((q ^ ((C.d i : ℤ) * C.A i j) : Kˣ) : K) • (O.e j * kO C q (hw C q n) i)) ?_ fun m x hx => ?_)
    · simp only [Module.End.mul_apply, LinearMap.smul_apply, O.one, map_zero, Lusztig.kO_one, map_smul, smul_zero]
    · simp only [Module.End.mul_apply, LinearMap.smul_apply] at hx ⊢
      have h1 : kO C q (hw C q n) i (hV C q (rr C q) (hw C q n) j x) = hV C q (rr C q) (hw C q n) j (kO C q (hw C q n) i x) :=
        LinearMap.congr_fun (Lusztig.kO_hV (C := C) (q := q) (c := hw C q n) (rr C q) i j) x
      have h2 : ((q ^ ((C.d i : ℤ) * C.A i j) : Kˣ) : K) * (Lusztig.chiU C q i j : K) = 1 := by
        rw [Lusztig.chiU, zpow_neg]; exact Units.mul_inv _
      rw [O.F_mul, map_add, Lusztig.kO_F, hx, Lusztig.kO_F, map_smul, O.F_mul]
      split_ifs with hm
      · subst hm
        rw [h1, mul_smul_comm]
        linear_combination (norm := module) (-h2) • hV C q (rr C q) (hw C q n) j (kO C q (hw C q n) i x)
      · rw [map_zero, add_zero, add_zero, mul_smul_comm, smul_comm]
  exact Submodule.linearMap_qext _ (LinearMap.ext fun x => (congrArg (mkL n) (h x)).trans (map_smul _ _ _))

theorem gL_kf (i j : I) : Wt ((gL n O G).k i) (q ^ (-((C.d i : ℤ) * C.A i j))) ((gL n O G).f j) :=
  Submodule.linearMap_qext _ (LinearMap.ext fun x => (congrArg (mkL n) (Lusztig.kO_F i j x)).trans (map_smul _ _ _))

theorem gL_ef (i j : I) : (gL n O G).e i * (gL n O G).f j - (gL n O G).f j * (gL n O G).e i =
    if i = j then rr C q i • (((gL n O G).k i : Module.End K (VL C q n)) - (((gL n O G).k i)⁻¹ : (Module.End K (VL C q n))ˣ)) else 0 := by
  refine Submodule.linearMap_qext _ (LinearMap.ext fun x => ?_)
  have h : O.e i (𝐅 j * x) - 𝐅 j * O.e i x = if i = j then hV C q (rr C q) (hw C q n) i x else 0 := by rw [O.F_mul, add_sub_cancel_left]
  refine ((map_sub (mkL n) _ _).symm.trans (congrArg (mkL n) h)).trans ?_
  split_ifs with hij
  · rfl
  · exact map_zero _

/-- Induction on `V(λ)`. -/
theorem VL_top (L : Submodule K (VL C q n)) (h1 : mkL n 1 ∈ L) (hF : ∀ i, ∀ x ∈ L, (gL n O G).f i x ∈ L) (x : VL C q n) : x ∈ L := by
  obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective _ x
  have : L.comap (mkL n) = ⊤ := UqMinus.top_of_stable C q _ h1 fun i x hx => hF i _ hx
  exact (this ▸ Submodule.mem_top : y ∈ L.comap (mkL n))

/-- The Serre relations of the `F_i` hold because they hold in `U_q^-`. -/
theorem fL_serre (i j : I) (h : i ≠ j) : serreElt C q i j ((gL n O G).f i) ((gL n O G).f j) = 0 := by
  let φ : U →ₐ[K] Module.End K (VL C q n) :=
    { toFun := fun y => (NN C q n).mapQ _ (LinearMap.mulLeft K y) fun _ h => NN_mul n _ h
      map_one' := Submodule.linearMap_qext _ (LinearMap.ext fun x => congrArg (mkL n) (one_mul x))
      map_mul' := fun a b => Submodule.linearMap_qext _ (LinearMap.ext fun x => congrArg (mkL n) (mul_assoc a b x))
      map_zero' := Submodule.linearMap_qext _ (LinearMap.ext fun x => (congrArg (mkL n) (zero_mul x)).trans (map_zero _))
      map_add' := fun a b => Submodule.linearMap_qext _ (LinearMap.ext fun x => (congrArg (mkL n) (add_mul a b x)).trans (map_add _ _ _))
      commutes' := fun c => Submodule.linearMap_qext _ (LinearMap.ext fun x =>
        (congrArg (mkL n) (Algebra.smul_def c x).symm).trans (map_smul _ _ _)) }
  exact serre_map φ (UqMinus.serre C q h)

/-- `V(λ)` as an integrable module of the quantum `sl₂` of the vertex `i`. -/
noncomputable def slL (i : I) : IntSl2 (q ^ C.d i) (VL C q n) where
  E := (gL n O G).e i
  F := (gL n O G).f i
  k := (gL n O G).k i
  l := (((gL n O G).k i)⁻¹ : (Module.End K (VL C q n))ˣ)
  kl := Units.mul_inv _
  lk := Units.inv_mul _
  kE := by have := gL_ke n O G i i; rw [C.diag] at this; rw [IntMod.pz_pow]; exact this
  kF := by have := gL_kf n O G i i; rw [C.diag] at this; rw [IntMod.pz_pow, mul_neg]; exact this
  EF := by rw [gL_ef n O G i i, if_pos rfl, smul_smul, rr, Ring.mul_inverse_cancel _ (G.i i).sub, one_smul]
  span x := by
    refine VL_top n O G _ ?_ (fun j x hx => ?_) x
    · refine Submodule.mem_iSup_of_mem (n i : ℤ) (Module.End.mem_eigenspace_iff.2 ?_)
      change mkL n (kO C q (hw C q n) i 1) = _
      rw [Lusztig.kO_one, map_smul]; rfl
    · refine Submodule.iSup_induction _ (motive := fun x => (gL n O G).f j x ∈ ⨆ m : ℤ, Module.End.eigenspace ((gL n O G).k i : Module.End K (VL C q n)) (pz (q ^ C.d i) m))
        hx (fun m y hy => ?_) (by simp) fun a b ha hb => by beta_reduce at *; rw [map_add]; exact add_mem ha hb
      refine Submodule.mem_iSup_of_mem (-C.A i j + m) (Module.End.mem_eigenspace_iff.2 ?_)
      have h1 := LinearMap.congr_fun (gL_kf n O G i j) y
      simp only [Module.End.mul_apply, LinearMap.smul_apply] at h1
      rw [h1, Module.End.mem_eigenspace_iff.1 hy, map_smul, smul_smul, pz_add]
      congr 2
      rw [IntMod.pz_pow, mul_neg]; rfl
  nilE x := VL_top n O G (nilS ((gL n O G).e i)) ⟨1, by
    rw [pow_one]; change mkL n (O.e i 1) = 0; rw [O.one, map_zero]⟩ (fun j _ hx => nilE_F G (gL_ke n O G) (gL_ef n O G) i j hx) x
  nilF x := VL_top n O G (nilS ((gL n O G).f i)) ⟨n i + 1, by
    have h : ∀ m, (((gL n O G).f i) ^ m) (mkL n 1) = mkL n (𝐅 i ^ m) := fun m => by
      induction m with
      | zero => rw [pow_zero, pow_zero]; rfl
      | succ m ih => rw [pow_succ', Module.End.mul_apply, ih, pow_succ']; rfl
    rw [h]
    refine (Submodule.Quotient.mk_eq_zero _).2 ?_
    have := mem_NN (C := C) (q := q) n i 1; rwa [one_mul] at this⟩ (fun j _ hx => nilF_F (fL_serre n O G) i j hx) x

/-- **The integrable module `V(λ)`**, `λ_i = n_i ≥ 0`. -/
noncomputable def highest : IntMod C q (VL C q n) :=
  .of G (gL n O G) (gL_kk n O G) (gL_ke n O G) (gL_kf n O G) (gL_ef n O G) (slL n O G) (fun _ => rfl) (fun _ => rfl) fun _ => rfl

theorem highest_e (i : I) : (highest n O G).g.e i (mkL n 1) = 0 := by
  change mkL n (O.e i 1) = 0; rw [O.one, map_zero]

theorem highest_ι (x y : U) : (highest n O G).ρ (Lusztig.ι C q (rr C q) x) (mkL n y) = mkL n (x * y) := by
  have h : ((highest n O G).ρ.comp (Lusztig.ι C q (rr C q))).toLinearMap.flip (mkL n y) = (mkL n) ∘ₗ LinearMap.mulRight K y := by
    refine UqMinus.linear_ext C q ?_ fun i x hx => ?_
    · change (highest n O G).ρ (Lusztig.ι C q (rr C q) 1) (mkL n y) = mkL n (1 * y); rw [map_one, map_one, one_mul]; rfl
    · change (highest n O G).ρ (Lusztig.ι C q (rr C q) x) (mkL n y) = mkL n (x * y) at hx
      change (highest n O G).ρ (Lusztig.ι C q (rr C q) (𝐅 i * x)) (mkL n y) = mkL n (𝐅 i * x * y)
      rw [map_mul, map_mul, Module.End.mul_apply, hx, Lusztig.ι_F, IntMod.ρ_f, mul_assoc]; rfl
  exact LinearMap.congr_fun h x

/-! ### PBW coordinates on `V(λ)` -/

section Sep
variable [Fintype I] (G : Gen q) (H : Weyl.PosDef C)

theorem wt_span : Submodule.span K {x : U | ∃ β : I → ℤ, 0 ≤ Lusztig.ht β ∧ HasWt C q β x} = ⊤ := by
  refine UqMinus.top_of_stable C q _ (Submodule.subset_span ⟨0, by simp [Lusztig.ht], .one⟩) fun i x hx => ?_
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨β, h1, h2⟩ := hx
    refine Submodule.subset_span ⟨Weyl.e i + β, ?_, (HasWt.F i).mul h2⟩
    have : Lusztig.ht (Weyl.e i + β) = 1 + Lusztig.ht β := by simp [Lusztig.ht, Finset.sum_add_distrib, Weyl.e]
    omega
  | zero => simp
  | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
  | smul c x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ hx

include G H in
/-- **A coordinate of the PBW basis is well defined on `V(λ)` when `λ` is large.** -/
theorem coord_NN {w : List I} (b : Module.Basis (Lusztig.Lab w) K U) (hb : ∀ a, HasWt C q (Lusztig.wtl C a.1) (b a))
    (a : Lusztig.Lab w) {N : ℕ} (hN : Lusztig.ht (Lusztig.wtl C a.1) ≤ N) {x : U}
    (hx : x ∈ NN C q fun _ => N) : b.repr x a = 0 := by
  refine NN_ind _ (P := fun x => b.repr x a = 0) (by simp) (fun x y hx hy => by beta_reduce at *; rw [map_add, Finsupp.add_apply, hx, hy, add_zero])
    (fun i x => ?_) hx
  have hx : x ∈ Submodule.span K {x : U | ∃ β : I → ℤ, 0 ≤ Lusztig.ht β ∧ HasWt C q β x} := wt_span (C := C) (q := q) ▸ Submodule.mem_top
  beta_reduce
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨β, h1, h2⟩ := hx
    refine coord_basis G H b hb (h2.mul ((HasWt.F i).pow (N + 1))) a fun h => ?_
    have : Lusztig.ht (β + (N + 1) • Weyl.e i) = Lusztig.ht β + (N + 1) := by
      simp [Lusztig.ht, Finset.sum_add_distrib, Weyl.e, ← Finset.mul_sum]
    rw [h, this] at hN; omega
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul, map_add, Finsupp.add_apply, hx, hy, add_zero]
  | smul c x _ hx => rw [smul_mul_assoc, map_smul, Finsupp.smul_apply, hx, smul_zero]

include G H in
/-- The coordinate at `a` as a functional on `V(λ)`. -/
theorem exists_coord {w : List I} (b : Module.Basis (Lusztig.Lab w) K U) (hb : ∀ a, HasWt C q (Lusztig.wtl C a.1) (b a))
    (a : Lusztig.Lab w) {N : ℕ} (hN : Lusztig.ht (Lusztig.wtl C a.1) ≤ N) :
    ∃ φ : VL C q (fun _ => N) →ₗ[K] K, ∀ x : U, φ (mkL _ x) = b.repr x a :=
  ⟨(NN C q fun _ => N).liftQ (Finsupp.lapply a ∘ₗ b.repr.toLinearMap) fun _ hx => coord_NN G H b hb a hN hx, fun _ => rfl⟩
end Sep

end MathlibExt.QuantumCoordinate
