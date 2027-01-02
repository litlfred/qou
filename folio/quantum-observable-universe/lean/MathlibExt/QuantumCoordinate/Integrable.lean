import MathlibExt.QuantumCoordinate.SlTwoAdjoint
import MathlibExt.PBWCrystal.LusztigAction

/-!
# Integrable modules of a quantum group and Lusztig's operators

An integrable module (`IntMod C q V`) of the quantum group of a Cartan matrix `C` is a `K`-module with operators `E_i`, `F_i`, `K_i` that satisfy the
relations, with `E_i`, `F_i` locally nilpotent and `K_i` diagonal with eigenvalues `q_i^n`.

* `IntMod.T`: Lusztig's operator `T_i`, from the quantum `sl₂` of the vertex `i`;
* `IntMod.T_e`, `IntMod.T_f`: `T_i E_j = T_i(E_j) T_i` and `T_i F_j = T_i(F_j) T_i`, with the images `tE`, `tF` of the generators under Lusztig's
  automorphism (`MathlibExt/PBWCrystal/LusztigTwist.lean`);
* `IntMod.T_ρ`: **`T_i (u v) = T_i(u) T_i(v)`** for every `u` in the quantum group.

`C` is of type `A` to `F` or a sum of these (`Laced C`); definiteness is not used here.

*Idea.* `E_j` is the lowest vector of an adjoint string of the vertex `i` (`T_adE`), and the end of the string is the Serre relation.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 37.1.2, 37.2
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq Laced Good pp half tE tF tw UqG)

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ}

/-! ### The scalars -/

/-- `r_i = 1/(q_i − q_i⁻¹)`. -/
noncomputable def rr (C : SymmCartan I) (q : Kˣ) (i : I) : K := Ring.inverse (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K))

/-- The conditions hold for `q^d`, `d ≥ 1`. -/
theorem Gen.pow {q : Kˣ} (G : Gen q) {d : ℕ} (hd : 0 < d) : Gen (q ^ d) := by
  have e : ∀ n : ℕ, (((q ^ d : Kˣ) : K) - (((q ^ d)⁻¹ : Kˣ) : K)) * qInt (q ^ d) n = pz q (d * n) - pz q (-(d * n)) := by
    intro n
    rw [← qIntZ_natCast, sub_mul_qIntZ]
    congr 1 <;> simp only [pz, ← zpow_natCast, ← zpow_mul, mul_neg]
  have u : ∀ n : ℕ, 0 < n → IsUnit (pz q n - pz q (-n)) := fun n hn => G.sub_pz (by omega)
  have h1 : IsUnit (((q ^ d : Kˣ) : K) - (((q ^ d)⁻¹ : Kˣ) : K)) := by
    have := u d hd
    rwa [pz_nat, pz_neg_nat, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, inv_pow] at this
  refine ⟨h1, fun n => isUnit_of_mul_isUnit_right (x := ((q ^ d : Kˣ) : K) - (((q ^ d)⁻¹ : Kˣ) : K)) ?_⟩
  rw [e, ← Nat.cast_mul]; exact u _ (by positivity)

omit [DecidableEq I] in
theorem Gen.i {q : Kˣ} (G : Gen q) (i : I) : Gen (q ^ C.d i) := G.pow (C.d_pos i)

omit [DecidableEq I] in
/-- The scalars used by Lusztig's automorphisms. -/
theorem Gen.good {q : Kˣ} (G : Gen q) : Good C q (rr C q) := by
  have h2 : ∀ i, qInt (q ^ C.d i) 2 = ((q ^ C.d i : Kˣ) : K) + (((q ^ C.d i)⁻¹ : Kˣ) : K) := fun i => by simp [qInt_succ]
  have hm : ∀ i, ((q ^ C.d i : Kˣ) : K) * (((q ^ C.d i)⁻¹ : Kˣ) : K) = 1 := fun i => Units.mul_inv _
  refine ⟨fun i => Ring.inverse_mul_cancel _ (G.i i).sub, fun i => ?_, fun i => ?_, fun i => ?_⟩
  · have := (Units.isUnit (q ^ C.d i)).mul ((G.i (C := C) i).int 1)
    rw [h2] at this; convert this using 1; linear_combination -hm i
  · have := ((Units.isUnit (q ^ C.d i)).mul (Units.isUnit (q ^ C.d i))).mul ((G.i (C := C) i).int 2)
    rw [qInt_succ, h2] at this; convert this using 1
    linear_combination (-1 - ((q ^ C.d i : Kˣ) : K) * (((q ^ C.d i)⁻¹ : Kˣ) : K) - ((q ^ C.d i : Kˣ) : K) ^ 2) * hm i
  · have := ((Units.isUnit (q ^ C.d i)).mul ((Units.isUnit (q ^ C.d i)).mul (Units.isUnit (q ^ C.d i)))).mul ((G.i (C := C) i).int 3)
    rw [qInt_succ, qInt_succ, h2] at this
    refine isUnit_of_mul_isUnit_right (x := 1 + ((q ^ C.d i : Kˣ) : K) ^ 2) ?_
    convert this using 1
    have hxy := hm i
    clear hm h2 this
    generalize ((q ^ C.d i : Kˣ) : K) = x at *
    generalize (((q ^ C.d i)⁻¹ : Kˣ) : K) = y at *
    linear_combination (-(x ^ 4 + x ^ 2 * (x * y + 1) + (x ^ 2 * y ^ 2 + x * y + 1))) * hxy

/-! ### Short adjoint strings -/

namespace IntSl2

variable {V : Type*} [AddCommGroup V] [Module K V] (S : IntSl2 q V) (X : Module.End K V)

theorem adE_one : S.adE 1 X 1 = Lusztig.br (pz q (-1)) S.E X := by simp [adE, Lusztig.br]

theorem adE_two : S.adE 2 X 2 = Lusztig.Y (pz q (-1)) S.E X := by
  have h : pz q (-1) ^ 2 = pz q (-2) := by rw [pow_two, ← pz_add]; rfl
  simp only [adE, Lusztig.Y, Lusztig.br, h]; simp

theorem adE_one_top : pz q (-1) • S.adE 1 X 2 = Lusztig.S (pz q (-1)) S.E X := by
  have h : pz q (-1) * pz q 1 = 1 := pz_neg_mul q 1
  have e : S.adE 1 X 2 = S.E * S.adE 1 X 1 - pz q 1 • (S.adE 1 X 1 * S.E) := by
    rw [adE]; congr 3
  rw [e, adE_one]
  simp only [Lusztig.br, Lusztig.S, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
  linear_combination (norm := module) (-h) • (S.E * (X * S.E)) + (pz q (-1) * h) • (X * (S.E * S.E))

theorem adE_two_top : pz q (-1) ^ 2 • S.adE 2 X 3 = Lusztig.S4 (pz q (-1)) S.E X := by
  have h : pz q (-1) ^ 2 * pz q 2 = 1 := by rw [pow_two, ← pz_add, ← pz_add]; simp
  have e : S.adE 2 X 3 = S.E * S.adE 2 X 2 - pz q 2 • (S.adE 2 X 2 * S.E) := by
    rw [adE]; congr 3
  rw [e, adE_two]
  simp only [Lusztig.br, Lusztig.S4, Lusztig.Y, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
  linear_combination (norm := module) (-h) • (S.E * (S.E * (X * S.E))) + ((1 + pz q (-1) ^ 2) * h) • (S.E * (X * (S.E * S.E))) -
    (pz q (-1) ^ 2 * h) • (X * (S.E * (S.E * S.E)))

end IntSl2

/-! ### Integrable modules -/

variable {V : Type*} [AddCommGroup V] [Module K V]

/-- **An integrable module** of the quantum group of `C`: operators `E_i`, `F_i`, `K_i` with the relations, `E_i` and `F_i` locally
nilpotent, and `K_i` diagonal with eigenvalues `q_i^n`. -/
structure IntMod (C : SymmCartan I) (q : Kˣ) (V : Type*) [AddCommGroup V] [Module K V] where
  g : Gens I (Module.End K V)
  rel : IsUq C q (rr C q) g
  span : ∀ (i : I) (x : V), x ∈ ⨆ n : ℤ, Module.End.eigenspace (g.k i : Module.End K V) (pz (q ^ C.d i) n)
  nilE : ∀ (i : I) (x : V), ∃ N, (g.e i ^ N) x = 0
  nilF : ∀ (i : I) (x : V), ∃ N, (g.f i ^ N) x = 0

namespace IntMod

variable (M : IntMod C q V)

theorem pz_pow (q : Kˣ) (d : ℕ) (n : ℤ) : pz (q ^ d) n = pz q (d * n) := by simp only [pz, ← zpow_natCast, ← zpow_mul]

variable (G : Gen q)

/-- The quantum `sl₂` of the vertex `i`. -/
def sl (i : I) : IntSl2 (q ^ C.d i) V where
  E := M.g.e i
  F := M.g.f i
  k := M.g.k i
  l := ((M.g.k i)⁻¹ : (Module.End K V)ˣ)
  kl := Units.mul_inv _
  lk := Units.inv_mul _
  kE := by have := M.rel.ke i i; rw [C.diag] at this; rw [pz_pow]; exact this
  kF := by have := M.rel.kf i i; rw [C.diag] at this; rw [pz_pow, mul_neg]; exact this
  EF := by
    rw [M.rel.ef i i, if_pos rfl, smul_smul, rr, Ring.mul_inverse_cancel _ (G.i i).sub, one_smul]
  span := M.span i
  nilE := M.nilE i
  nilF := M.nilF i

/-- Lusztig's operator `T_i` on an integrable module. -/
noncomputable def T (i : I) : Module.End K V := (M.sl G i).T (G.i i)

theorem k_e (i j : I) : (M.g.k i : Module.End K V) * M.g.e j = pz (q ^ C.d i) (C.A i j) • (M.g.e j * M.g.k i) := by
  rw [pz_pow]; exact M.rel.ke i j
theorem k_f (i j : I) : (M.g.k i : Module.End K V) * M.g.f j = pz (q ^ C.d i) (-C.A i j) • (M.g.f j * M.g.k i) := by
  rw [pz_pow, mul_neg]; exact M.rel.kf i j

/-- **`T_i E_j = T_i(E_j) T_i`**. -/
theorem T_e (hC : Laced C) (i j : I) (v : V) : M.T G i (M.g.e j v) = tE C q M.g i j (M.T G i v) := by
  by_cases hij : j = i
  · subst hij
    rw [Lusztig.tE_self]; exact (M.sl G j).T_E (G.i j) v
  have hF : (M.sl G i).F * M.g.e j = M.g.e j * (M.sl G i).F := by
    have := M.rel.ef j i; rw [if_neg hij, sub_eq_zero] at this; exact this.symm
  have hs := M.rel.se i j (Ne.symm hij)
  have hk := M.k_e i j
  rcases hC.entry i j (Ne.symm hij) with h | h | ⟨h, -⟩
  · rw [h] at hk
    rw [Lusztig.tE_zero h]
    refine ((M.sl G i).T_adE (G.i i) (a := 0) (by simpa [sl] using hk) hF ?_ v).trans (by simp [IntSl2.adE, qFac]; rfl)
    have := (Lusztig.ser_zero h _ _).1 hs
    simp only [IntSl2.adE]
    simpa [sl, sub_eq_zero] using this
  · rw [h] at hk
    rw [Lusztig.tE_one h]
    refine ((M.sl G i).T_adE (G.i i) (a := 1) (by simpa [sl] using hk) hF ?_ v).trans ?_
    · have := (Lusztig.ser_one h _ _).1 hs
      refine (Units.isUnit ((q ^ C.d i) ^ (-1 : ℤ))).smul_eq_zero.1 (((M.sl G i).adE_one_top _).trans ?_)
      rw [pz_neg_one]; exact this
    · rw [IntSl2.adE_one, pz_neg_one]; simp [qFac]; rfl
  · rw [h] at hk
    rw [Lusztig.tE_two h]
    refine ((M.sl G i).T_adE (G.i i) (a := 2) (by simpa [sl] using hk) hF ?_ v).trans ?_
    · have := (Lusztig.ser_two h _ _).1 hs
      refine ((Units.isUnit ((q ^ C.d i) ^ (-1 : ℤ))).pow 2).smul_eq_zero.1 (((M.sl G i).adE_two_top _).trans ?_)
      rw [pz_neg_one]; exact this
    · rw [IntSl2.adE_two, pz_neg_one, half]; simp [qFac, qInt_succ]; rfl

/-- **`T_i F_j = T_i(F_j) T_i`**. -/
theorem T_f (hC : Laced C) (i j : I) (v : V) : M.T G i (M.g.f j v) = tF C q M.g i j (M.T G i v) := by
  by_cases hij : j = i
  · subst hij
    rw [Lusztig.tF_self]; exact (M.sl G j).T_F (G.i j) v
  have hE : (M.sl G i).E * M.g.f j = M.g.f j * (M.sl G i).E := by
    have := M.rel.ef i j; rwa [if_neg (Ne.symm hij), sub_eq_zero] at this
  have hs := M.rel.sf i j (Ne.symm hij)
  have hk := M.k_f i j
  have hq : ((q ^ C.d i : Kˣ) : K) * (((q ^ C.d i)⁻¹ : Kˣ) : K) = 1 := Units.mul_inv _
  rcases hC.entry i j (Ne.symm hij) with h | h | ⟨h, -⟩
  · rw [h] at hk
    rw [Lusztig.tF_zero h]
    refine ((M.sl G i).T_adF (G.i i) (a := 0) (by simpa [sl] using hk) hE ?_ v).trans (by simp [IntSl2.adF, IntSl2.adE, qFac]; rfl)
    have := (Lusztig.ser_zero h _ _).1 hs
    simp only [IntSl2.adF, IntSl2.adE]
    simpa [sl, IntSl2.swap, sub_eq_zero] using this
  · rw [h] at hk
    refine ((M.sl G i).T_adF (G.i i) (a := 1) (by simpa [sl] using hk) hE ?_ v).trans ?_
    · have := (Lusztig.ser_one h _ _).1 hs
      refine (Units.isUnit ((q ^ C.d i) ^ (-1 : ℤ))).smul_eq_zero.1 (((M.sl G i).swap.adE_one_top _).trans ?_)
      rw [pz_neg_one]; exact this
    · rw [IntSl2.adF, IntSl2.adE_one, pz_neg_one, ← LinearMap.smul_apply]
      refine LinearMap.congr_fun (?_ : _ = tF C q M.g i j) _
      rw [Lusztig.tF_one h, Lusztig.br]
      change _ • (M.g.f i * _ - _ • (_ * M.g.f i)) = _
      have h1 : Ring.inverse (qFac (q ^ C.d i) 1) = 1 := by simp [qFac]
      rw [h1]
      linear_combination (norm := module) hq • (M.g.f j * M.g.f i)
  · rw [h] at hk
    refine ((M.sl G i).T_adF (G.i i) (a := 2) (by simpa [sl] using hk) hE ?_ v).trans ?_
    · have := (Lusztig.ser_two h _ _).1 hs
      refine ((Units.isUnit ((q ^ C.d i) ^ (-1 : ℤ))).pow 2).smul_eq_zero.1 (((M.sl G i).swap.adE_two_top _).trans ?_)
      rw [pz_neg_one]; exact this
    · rw [IntSl2.adF, IntSl2.adE_two, pz_neg_one, ← LinearMap.smul_apply]
      refine LinearMap.congr_fun (?_ : _ = tF C q M.g i j) _
      rw [Lusztig.tF_two h, Lusztig.Y, Lusztig.br]
      change _ • (M.g.f i * (M.g.f i * _ - _ • (_ * M.g.f i)) - (M.g.f i * _ - _ • (_ * M.g.f i)) * M.g.f i) = _
      have h1 : Ring.inverse (qFac (q ^ C.d i) 2) = half C q i := by rw [half]; simp [qFac, qInt_succ]
      have hq2 : ((q ^ C.d i : Kˣ) : K) ^ 2 * (((q ^ C.d i)⁻¹ : Kˣ) : K) ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
      rw [h1]
      simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
      linear_combination (norm := module) (half C q i * hq2) • (M.g.f j * (M.g.f i * M.g.f i) - M.g.f i * (M.g.f j * M.g.f i))

theorem k_comm (i j : I) : (M.g.k i : Module.End K V) * M.g.k j = M.g.k j * M.g.k i := congrArg Units.val (M.rel.kk i j).eq

/-- `T_i K_j = T_i(K_j) T_i`. -/
theorem T_k (i j : I) (v : V) : M.T G i ((M.g.k j : Module.End K V) v) = ((M.g.k j * M.g.k i ^ (-C.A i j) : (Module.End K V)ˣ) : Module.End K V) (M.T G i v) := by
  refine IntSl2.ind (S := M.sl G i) v (by simp) (fun x y hx hy => by simp only [map_add, hx, hy]) fun n v hv => ?_
  have h1 := (M.sl G i).T_twist (G.i i) (φ := M.g.k j) (c := (q ^ C.d j) ^ C.A j i) (fun x => LinearMap.congr_fun (M.k_e j i) x)
    (fun x => (LinearMap.congr_fun (M.k_f j i) x).trans (by rw [pz, zpow_neg]; rfl)) (fun x => LinearMap.congr_fun (M.k_comm j i) x) hv
  have hz : ∀ (z : ℤ) (w : V), w ∈ (M.sl G i).W (-n) → ((M.g.k i ^ z : (Module.End K V)ˣ) : Module.End K V) w = pz (q ^ C.d i) (-n * z) • w := by
    have hn : ∀ (m : ℕ) (w : V), w ∈ (M.sl G i).W (-n) → ((M.g.k i ^ m : (Module.End K V)ˣ) : Module.End K V) w = pz (q ^ C.d i) (-n * m) • w := by
      intro m w hw
      induction m with
      | zero => simp
      | succ m ih =>
        rw [pow_succ', Units.val_mul, Module.End.mul_apply, ih, map_smul]
        rw [show (M.g.k i : Module.End K V) w = _ from (M.sl G i).k_apply hw, smul_smul, ← pz_add]
        congr 2; push_cast; ring
    intro z w hw
    cases z with
    | ofNat m => simpa using hn m w hw
    | negSucc m =>
      have h2 := hn (m + 1) w hw
      have h3 : ((M.g.k i ^ (m + 1))⁻¹ : (Module.End K V)ˣ).1 (((M.g.k i ^ (m + 1) : (Module.End K V)ˣ) : Module.End K V) w) = w := by
        rw [← Module.End.mul_apply, Units.inv_mul]; rfl
      rw [h2, map_smul] at h3
      rw [zpow_negSucc]
      conv_rhs => rw [← h3]
      rw [smul_smul, Int.negSucc_eq, ← pz_add, show -n * -((m : ℤ) + 1) + -n * ((m + 1 : ℕ) : ℤ) = 0 by push_cast; ring, pz_zero, one_smul]
  have h4 := (M.sl G i).T_mem (G.i i) hv
  rw [Units.val_mul, Module.End.mul_apply]
  change _ = (M.g.k j : Module.End K V) (((M.g.k i ^ (-C.A i j) : (Module.End K V)ˣ) : Module.End K V) ((M.sl G i).T (G.i i) v))
  rw [hz _ _ h4, map_smul, h1, smul_smul]
  have h5 : pz (q ^ C.d i) (-n * -C.A i j) * pz ((q ^ C.d j) ^ C.A j i) (-n) = 1 := by
    have h6 : pz ((q ^ C.d j) ^ C.A j i) (-n) = pz (q ^ C.d i) (C.A i j * -n) := by
      rw [pz_pow, pz, pz, ← zpow_natCast, ← zpow_mul, ← zpow_mul, ← mul_assoc, ← mul_assoc, C.symm i j]
    rw [h6, ← pz_add]; ring_nf; simp
  rw [h5, one_smul]; rfl

/-- The action of the quantum group. -/
noncomputable def ρ : UqG C q (rr C q) →ₐ[K] Module.End K V := UqG.lift M.rel

theorem ρ_gen : (UqG.gen C q (rr C q)).map M.ρ = M.g := UqG.map_lift _

/-- **`T_i (u v) = T_i(u) T_i(v)`** for `u` in the quantum group. -/
theorem T_ρ (hC : Laced C) (i : I) (u : UqG C q (rr C q)) (v : V) :
    M.T G i (M.ρ u v) = M.ρ (Lusztig.T hC G.good i u) (M.T G i v) := by
  -- the elements for which this holds form a subalgebra that contains the generators
  let A : Subalgebra K (UqG C q (rr C q)) :=
    { carrier := {u | ∀ v, M.T G i (M.ρ u v) = M.ρ (Lusztig.T hC G.good i u) (M.T G i v)}
      mul_mem' := fun {a b} ha hb v => by simp only [Set.mem_setOf_eq] at *; rw [map_mul, Module.End.mul_apply, ha, hb]; simp
      add_mem' := fun {a b} ha hb v => by simp only [Set.mem_setOf_eq] at *; simp [ha, hb]
      algebraMap_mem' := fun c v => by simp }
  have hg : (UqG.gen C q (rr C q)).map (M.ρ.comp (Lusztig.T hC G.good i)) = tw C q i M.g := by
    rw [Lusztig.map_comp, Lusztig.map_T, ← Lusztig.tw_map, ρ_gen]
  have hK : ∀ j v, M.T G i (M.ρ (UqG.mk C q (rr C q) (FreeAlgebra.ι K (Lusztig.Gen.K j))) v) =
      M.ρ (Lusztig.T hC G.good i (UqG.mk C q (rr C q) (FreeAlgebra.ι K (Lusztig.Gen.K j)))) (M.T G i v) := fun j v =>
    (congrArg (fun f : (Module.End K V)ˣ => M.T G i ((f : Module.End K V) v)) (congrFun (congrArg Gens.k M.ρ_gen) j)).trans
      ((M.T_k G i j v).trans
        (congrArg (fun f : (Module.End K V)ˣ => (f : Module.End K V) (M.T G i v)) (congrFun (congrArg Gens.k hg) j)).symm)
  have hA : ∀ x : FreeAlgebra K (Lusztig.Gen I), UqG.mk C q (rr C q) x ∈ A := by
    intro x
    induction x using FreeAlgebra.induction with
    | grade0 c => rw [AlgHom.commutes]; exact A.algebraMap_mem c
    | grade1 x =>
      intro v
      cases x with
      | E j =>
        exact (congrArg (fun f => M.T G i (f v)) (congrFun (congrArg Gens.e M.ρ_gen) j)).trans ((M.T_e G hC i j v).trans
          (congrArg (fun f : Module.End K V => f (M.T G i v)) (congrFun (congrArg Gens.e hg) j)).symm)
      | F j =>
        exact (congrArg (fun f => M.T G i (f v)) (congrFun (congrArg Gens.f M.ρ_gen) j)).trans ((M.T_f G hC i j v).trans
          (congrArg (fun f : Module.End K V => f (M.T G i v)) (congrFun (congrArg Gens.f hg) j)).symm)
      | K j => exact hK j v
      | L j =>
        have h1 := hK j (M.ρ (UqG.mk C q (rr C q) (FreeAlgebra.ι K (Lusztig.Gen.L j))) v)
        have h2 : (UqG.mk C q (rr C q) (FreeAlgebra.ι K (Lusztig.Gen.K j))) * (UqG.mk C q (rr C q) (FreeAlgebra.ι K (Lusztig.Gen.L j))) = 1 :=
          (UqG.k C q (rr C q) j).val_inv
        have h3 : (UqG.mk C q (rr C q) (FreeAlgebra.ι K (Lusztig.Gen.L j))) * (UqG.mk C q (rr C q) (FreeAlgebra.ι K (Lusztig.Gen.K j))) = 1 :=
          (UqG.k C q (rr C q) j).inv_val
        have hm : ∀ a b v, M.ρ a (M.ρ b v) = M.ρ (a * b) v := fun a b v => by rw [map_mul]; rfl
        rw [hm, h2, map_one, Module.End.one_apply] at h1
        rw [h1, hm, ← map_mul, h3, map_one, map_one, Module.End.one_apply]
    | mul a b ha hb => rw [map_mul]; exact A.mul_mem ha hb
    | add a b ha hb => rw [map_add]; exact A.add_mem ha hb
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective K (Lusztig.URel C q (rr C q)) u
  exact hA x v

end IntMod

end MathlibExt.QuantumCoordinate
