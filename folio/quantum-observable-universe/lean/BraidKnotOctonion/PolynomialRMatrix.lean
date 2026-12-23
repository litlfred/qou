import BraidKnotOctonion.QuantumSymmetricWords

/-!
# The R-matrix on polynomials of bounded degree

Let `P_N` be the polynomials of degree at most `N` in `x₀, …, x_n`, with its monomials numbered by `Fin D`, so that
`P_N = R^D`. The generators of `U_q(𝔤𝔩_{n+1})` preserve the degree, so they act on `P_N` (`polyOp`).

* `polyR`: the R-matrix of `U_q(𝔤𝔩_{n+1})` on `P_N ⊗ P_N`, in its product form over the positive roots,
  `q^{Σ D_l ⊗ D_l} ∏_j ∏_{i<j} Σ_k c_k (E_{ij} ⊗ E_{ji})^k`;
* `polyR_trunc`: it is `columnR` of all polynomials;
* `polyR_E`, `polyR_F`: `R Δ(X) = Δᵒᵖ(X) R` for the generators;
* `polyR_top`: `R (x₀^r ⊗ x_n^t) = q^{Σ_l D_l D_l} x₀^r ⊗ x_n^t`;
* **`cyclic`**: the vectors `x₀^r ⊗ x_n^t` generate `P ⊗ P` under the generators `Δ(E_p)`, `Δ(F_p)`, if the quantum
  integers are units. So a map of modules out of `P ⊗ P` is determined by its values on them.

Base ring: any commutative ring with `s` a unit, `q = s²`.

-- Ref: [toledanolaredo2002] §5–6.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.PolyR

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SymWords QOU.Mass.QuantumSl2
  QOU.Mass.QuantumSl2.Alg
open scoped TensorProduct

universe w

variable {R : Type w} [CommRing R] {n N D : ℕ}

/-- A numbering of the monomials of degree at most `N`. -/
abbrev Num (n N D : ℕ) : Type := Fin D ≃ {a : Fin (n + 1) → ℕ // ∑ l, a l ≤ N}

/-! ### Polynomials of bounded degree -/

section Trunc

variable (mon : Num n N D)

variable (R) in
/-- The polynomials of degree at most `N` in all polynomials. -/
noncomputable def incl : Tensor R D 1 →ₗ[R] Fock R n where
  toFun ψ := ∑ i, ψ (fun _ => i) • Finsupp.single (mon i : Fin (n + 1) → ℕ) 1
  map_add' ψ φ := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' c ψ := by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, Finset.smul_sum, RingHom.id_apply]

variable (R) in
/-- The part of degree at most `N`. -/
noncomputable def trunc : Fock R n →ₗ[R] Tensor R D 1 := LinearMap.pi fun w => Finsupp.lapply (mon (w 0) : Fin (n + 1) → ℕ)

theorem trunc_apply (φ : Fock R n) (w : Fin 1 → Fin D) : trunc R mon φ w = φ (mon (w 0)) := rfl

theorem trunc_incl (ψ : Tensor R D 1) : trunc R mon (incl R mon ψ) = ψ := funext fun w => by
  rw [trunc_apply]
  change (∑ i, ψ (fun _ => i) • Finsupp.single (mon i : Fin (n + 1) → ℕ) (1 : R)) (mon (w 0)) = _
  rw [Finsupp.finset_sum_apply, Finset.sum_eq_single (w 0)]
  · rw [Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one]
    exact congrArg ψ (funext fun x => by rw [Subsingleton.elim x 0])
  · intro i _ hi
    rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne fun e => hi (mon.injective (Subtype.ext e)).symm, smul_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem trunc_of_gt {a : Fin (n + 1) → ℕ} (h : N < ∑ l, a l) : trunc R mon (Finsupp.single a 1) = 0 := funext fun w =>
  Finsupp.single_eq_of_ne fun e => by have := (mon (w 0)).2; rw [e] at this; omega

theorem incl_trunc {a : Fin (n + 1) → ℕ} (h : ∑ l, a l ≤ N) :
    incl R mon (trunc R mon (Finsupp.single a 1)) = Finsupp.single a 1 := by
  change ∑ i, (Finsupp.single a (1 : R)) (mon i : Fin (n + 1) → ℕ) • Finsupp.single (mon i : Fin (n + 1) → ℕ) (1 : R) = _
  rw [Finset.sum_eq_single (mon.symm ⟨a, h⟩)]
  · rw [Equiv.apply_symm_apply, Finsupp.single_eq_same, one_smul]
  · intro i _ hi
    rw [Finsupp.single_eq_of_ne fun e => hi (by rw [Equiv.eq_symm_apply]; exact Subtype.ext e), zero_smul]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- Two maps out of the polynomials of bounded degree agree if they agree on the monomials. -/
theorem ext_trunc {M : Type*} [AddCommGroup M] [Module R M] {f g : Tensor R D 1 →ₗ[R] M}
    (h : ∀ a : Fin (n + 1) → ℕ, ∑ l, a l ≤ N → f (trunc R mon (Finsupp.single a 1)) = g (trunc R mon (Finsupp.single a 1))) :
    f = g := by
  have : f ∘ₗ trunc R mon = g ∘ₗ trunc R mon := ext_mon fun a => by
    by_cases ha : ∑ l, a l ≤ N
    · exact h a ha
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, trunc_of_gt mon (by omega), map_zero, map_zero]
  exact LinearMap.ext fun ψ => by
    have := LinearMap.congr_fun this (incl R mon ψ)
    rwa [LinearMap.comp_apply, LinearMap.comp_apply, trunc_incl] at this

/-- An operator on polynomials, cut to degree at most `N`. -/
noncomputable def polyOp (X : Module.End R (Fock R n)) : Module.End R (Tensor R D 1) := trunc R mon ∘ₗ X ∘ₗ incl R mon

/-- `x^a ↦ c x^b` with `b` of the same degree. -/
def Homog (X : Module.End R (Fock R n)) : Prop :=
  ∀ a, ∃ (c : R) (b : Fin (n + 1) → ℕ), X (Finsupp.single a 1) = c • Finsupp.single b 1 ∧ (c ≠ 0 → ∑ l, b l = ∑ l, a l)

theorem polyOp_trunc {X : Module.End R (Fock R n)} (hX : Homog X) : polyOp mon X ∘ₗ trunc R mon = trunc R mon ∘ₗ X := by
  refine ext_mon fun a => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, polyOp, LinearMap.comp_apply, LinearMap.comp_apply]
  by_cases h : ∑ l, a l ≤ N
  · rw [incl_trunc mon h]
  · obtain ⟨c, b, e, hc⟩ := hX a
    rw [trunc_of_gt mon (by omega), map_zero, map_zero, map_zero, e, map_smul]
    by_cases h0 : c = 0
    · rw [h0, zero_smul]
    · rw [trunc_of_gt mon (by have := hc h0; omega), smul_zero]

theorem homog_rootVec (q qi u : R) {i j : ℕ} (hi : i < n + 1) (hj : j < n + 1) : Homog (rootVec q qi u n i j) := fun a =>
  ⟨_, _, monOp_single _ _ _, fun h => by
    rw [sum_up i hi, sum_dn j hj a fun e => h (by rw [e, qintOf_zero, zero_mul])]⟩

theorem homog_colK (x y : R) (p : ℕ) : Homog (colK x y n p) := fun a => ⟨_, _, colK_mon p a, fun _ => rfl⟩

end Trunc

/-! ### The R-matrix -/

/-- A map that intertwines the factors intertwines the ordered products. -/
theorem comp_rootProd {A B : Type*} [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B] (L : A →ₗ[R] B) (s si : R)
    (K : ℕ) {x : ℕ → ℕ → Module.End R A} {y : ℕ → ℕ → Module.End R B} (m : ℕ)
    (h : ∀ i j, i < j → j ≤ m → L ∘ₗ x i j = y i j ∘ₗ L) :
    L ∘ₗ rootProd s si K x m = rootProd s si K y m ∘ₗ L := by
  have hpow : ∀ {x : Module.End R A} {y : Module.End R B}, L ∘ₗ x = y ∘ₗ L → L ∘ₗ psumW s si x K = psumW s si y K ∘ₗ L := by
    intro x y h
    refine LinearMap.ext fun w => ?_
    have hk : ∀ (k : ℕ) w, L ((x ^ k) w) = (y ^ k) (L w) := fun k => by
      induction k with
      | zero => exact fun _ => rfl
      | succ k ih => intro w; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih]
                     exact congrArg _ (LinearMap.congr_fun h w)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, psumW, psumW, LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
    exact Finset.sum_congr rfl fun k _ => by rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, hk]
  have hm : ∀ {x x' : Module.End R A} {y y' : Module.End R B}, L ∘ₗ x = y ∘ₗ L → L ∘ₗ x' = y' ∘ₗ L →
      L ∘ₗ (x * x') = (y * y') ∘ₗ L := fun {x x' y y'} h h' => by
    change (L ∘ₗ x) ∘ₗ x' = y ∘ₗ (y' ∘ₗ L); rw [h, ← h']; rfl
  have h1 : ∀ (x : ℕ → Module.End R A) (y : ℕ → Module.End R B) k, (∀ i ≤ k, L ∘ₗ x i = y i ∘ₗ L) →
      L ∘ₗ psumProd s si K x k = psumProd s si K y k ∘ₗ L := by
    intro x y k
    induction k with
    | zero => exact fun h => hpow (h 0 le_rfl)
    | succ k ih => exact fun h => hm (ih fun i hi => h i (by omega)) (hpow (h _ le_rfl))
  induction m with
  | zero => rfl
  | succ m ih => exact hm (ih fun i j hij hj => h i j hij (by omega)) (h1 _ _ m fun i hi => h i (m + 1) (by omega) le_rfl)

/-- `comp_rootProd` with the second factors in the image of an algebra. -/
theorem comp_rootProd_map {A B E : Type*} [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B] [Ring E] [Algebra R E]
    (L : A →ₗ[R] B) (f : E →ₐ[R] Module.End R B) (s si : R) (K : ℕ) {x : ℕ → ℕ → Module.End R A} {y : ℕ → ℕ → E} (m : ℕ)
    (h : ∀ i j, i < j → j ≤ m → L ∘ₗ x i j = f (y i j) ∘ₗ L) :
    L ∘ₗ rootProd s si K x m = f (rootProd s si K y m) ∘ₗ L := by
  rw [map_rootProd f]
  exact comp_rootProd L s si K m h

section RMatrix

variable (mon : Num n N D) (s si : R) (K : ℕ)

/-- The projection to the monomial with number `i`. -/
def pm (R : Type*) [CommRing R] (i : Fin D) : Module.End R (Tensor R D 1) := dg 0 fun c => if c = i then 1 else 0

/-- `q^{Σ_l D_l ⊗ D_l}`. -/
noncomputable def polyTheta (q : R) : Module.End R (Tensor R D 1) ⊗[R] Module.End R (Tensor R D 1) :=
  ∑ i, ∑ j, q ^ (∑ l, (mon i).1 l * (mon j).1 l) • (pm R i ⊗ₜ[R] pm R j)

/-- **The R-matrix of `U_q(𝔤𝔩_{n+1})` on the polynomials of degree at most `N`.** -/
noncomputable def polyR : Module.End R (Tensor R D 1) ⊗[R] Module.End R (Tensor R D 1) :=
  polyTheta mon (s ^ 2) * rootProd s si K (fun i j => polyOp mon (rootVec (s ^ 2) (si ^ 2) (s ^ 2) n i j) ⊗ₜ[R]
    polyOp mon (rootVec (s ^ 2) (si ^ 2) (si ^ 2) n j i)) n

variable (R) in
/-- The part of degrees at most `N` in both rows. -/
noncomputable abbrev trunc2 : Fock R n ⊗[R] Fock R n →ₗ[R] Tensor R D 1 ⊗[R] Tensor R D 1 :=
  TensorProduct.map (trunc R mon) (trunc R mon)

theorem trunc2_mon (a b : Fin (n + 1) → ℕ) : trunc2 R mon (rowMon R a b) =
    trunc R mon (Finsupp.single a 1) ⊗ₜ[R] trunc R mon (Finsupp.single b 1) := TensorProduct.map_tmul _ _ _ _

theorem ext_trunc2 {M : Type*} [AddCommGroup M] [Module R M] {f g : Tensor R D 1 ⊗[R] Tensor R D 1 →ₗ[R] M}
    (h : ∀ a b : Fin (n + 1) → ℕ, ∑ l, a l ≤ N → ∑ l, b l ≤ N →
      f (trunc2 R mon (rowMon R a b)) = g (trunc2 R mon (rowMon R a b))) : f = g := by
  refine TensorProduct.ext (ext_trunc mon fun a ha => ext_trunc mon fun b hb => ?_)
  have := h a b ha hb
  rwa [trunc2_mon] at this

theorem trunc2_opT {X Y : Module.End R (Fock R n)} (hX : Homog X) (hY : Homog Y) :
    trunc2 R mon ∘ₗ opT _ _ (X ⊗ₜ[R] Y) = opT _ _ (polyOp mon X ⊗ₜ[R] polyOp mon Y) ∘ₗ trunc2 R mon := by
  refine TensorProduct.ext' fun x y => ?_
  change trunc R mon (X x) ⊗ₜ[R] trunc R mon (Y y) = polyOp mon X (trunc R mon x) ⊗ₜ[R] polyOp mon Y (trunc R mon y)
  rw [← LinearMap.comp_apply (polyOp mon X), ← LinearMap.comp_apply (polyOp mon Y), polyOp_trunc mon hX, polyOp_trunc mon hY]
  rfl

theorem pm_trunc (i : Fin D) (a : Fin (n + 1) → ℕ) : pm R i (trunc R mon (Finsupp.single a 1)) =
    if a = (mon i).1 then trunc R mon (Finsupp.single a 1) else 0 := funext fun w => by
  rw [pm, dg_apply, trunc_apply]
  by_cases h : a = (mon (w 0)).1
  · by_cases h' : w 0 = i
    · rw [if_pos h', if_pos (by rw [h, h']), one_mul]; rfl
    · rw [if_neg h', if_neg fun e => h' (mon.injective (Subtype.ext (h.symm.trans e))), zero_mul]; rfl
  · rw [Finsupp.single_eq_of_ne fun e => h e.symm, mul_zero]
    split_ifs
    · exact (Finsupp.single_eq_of_ne fun e => h e.symm).symm
    · rfl

theorem polyTheta_mon (q : R) {a b : Fin (n + 1) → ℕ} (ha : ∑ l, a l ≤ N) (hb : ∑ l, b l ≤ N) :
    opT _ _ (polyTheta mon q) (trunc2 R mon (rowMon R a b)) = q ^ (∑ l, a l * b l) • trunc2 R mon (rowMon R a b) := by
  rw [polyTheta, trunc2_mon, map_sum, LinearMap.sum_apply, Finset.sum_eq_single (mon.symm ⟨a, ha⟩)]
  · rw [map_sum, LinearMap.sum_apply, Finset.sum_eq_single (mon.symm ⟨b, hb⟩)]
    · rw [map_smul, LinearMap.smul_apply, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
      change _ • (pm R _ _ ⊗ₜ[R] pm R _ _) = _
      rw [pm_trunc, pm_trunc, Equiv.apply_symm_apply, Equiv.apply_symm_apply, if_pos rfl, if_pos rfl]
    · intro j _ hj
      rw [map_smul, LinearMap.smul_apply]
      change _ • (pm R _ _ ⊗ₜ[R] pm R _ _) = _
      rw [pm_trunc mon j, if_neg fun e => hj (by rw [Equiv.eq_symm_apply]; exact Subtype.ext e.symm), TensorProduct.tmul_zero, smul_zero]
    · intro h; exact absurd (Finset.mem_univ _) h
  · intro i _ hi
    rw [map_sum, LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [map_smul, LinearMap.smul_apply]
    change _ • (pm R _ _ ⊗ₜ[R] pm R _ _) = _
    rw [pm_trunc mon i, if_neg fun e => hi (by rw [Equiv.eq_symm_apply]; exact Subtype.ext e.symm), TensorProduct.zero_tmul, smul_zero]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem trunc2_rootPair {i j : ℕ} (hij : i < j) (hj : j ≤ n) : trunc2 R mon ∘ₗ rootPair (s ^ 2) (si ^ 2) n i j =
    opT _ _ (polyOp mon (rootVec (s ^ 2) (si ^ 2) (s ^ 2) n i j) ⊗ₜ[R]
      polyOp mon (rootVec (s ^ 2) (si ^ 2) (si ^ 2) n j i)) ∘ₗ trunc2 R mon :=
  trunc2_opT mon (homog_rootVec _ _ _ (by omega) (by omega)) (homog_rootVec _ _ _ (by omega) (by omega))

theorem trunc2_theta : trunc2 R mon ∘ₗ diagOp (fun a b => (s ^ 2) ^ ∑ l, a l * b l) =
    opT _ _ (polyTheta mon (s ^ 2)) ∘ₗ trunc2 R mon := ext_rowMon fun a b => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, diagOp_rowMon, map_smul]
  by_cases ha : ∑ l, a l ≤ N
  · by_cases hb : ∑ l, b l ≤ N
    · rw [polyTheta_mon mon _ ha hb]
    · rw [trunc2_mon, trunc_of_gt mon (a := b) (by omega), TensorProduct.tmul_zero, map_zero, smul_zero]
  · rw [trunc2_mon, trunc_of_gt mon (a := a) (by omega), TensorProduct.zero_tmul, map_zero, smul_zero]

theorem polyR_root : trunc2 R mon ∘ₗ rootProd s si K (rootPair (s ^ 2) (si ^ 2) n) n =
    opT _ _ (rootProd s si K (fun i j => polyOp mon (rootVec (s ^ 2) (si ^ 2) (s ^ 2) n i j) ⊗ₜ[R]
      polyOp mon (rootVec (s ^ 2) (si ^ 2) (si ^ 2) n j i)) n) ∘ₗ trunc2 R mon := by
  refine comp_rootProd_map (E := Module.End R (Tensor R D 1) ⊗[R] Module.End R (Tensor R D 1))
    (B := Tensor R D 1 ⊗[R] Tensor R D 1) (trunc2 R mon) (opT (Tensor R D 1) (Tensor R D 1)) s si K n ?_
  exact fun _ _ => trunc2_rootPair mon s si

/-- **`polyR` is the R-matrix of all polynomials, cut to bounded degree.** -/
theorem polyR_trunc : trunc2 R mon ∘ₗ columnR s si K n = opT _ _ (polyR mon s si K) ∘ₗ trunc2 R mon := by
  have h1 := polyR_root mon s si K
  have h2 := trunc2_theta mon s
  rw [columnR, polyR, map_mul]
  generalize opT (R := R) (Tensor R D 1) (Tensor R D 1) (rootProd s si K (fun i j => polyOp mon (rootVec (s ^ 2) (si ^ 2) (s ^ 2) n i j) ⊗ₜ[R]
    polyOp mon (rootVec (s ^ 2) (si ^ 2) (si ^ 2) n j i)) n) = Y at h1 ⊢
  generalize opT (R := R) (Tensor R D 1) (Tensor R D 1) (polyTheta mon (s ^ 2)) = Z at h2 ⊢
  generalize rootProd s si K (rootPair (s ^ 2) (si ^ 2) n) n = Y' at h1 ⊢
  generalize diagOp (fun (a b : Fin (n + 1) → ℕ) => (s ^ 2) ^ ∑ l, a l * b l) = Z' at h2 ⊢
  refine LinearMap.ext fun x => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, Module.End.mul_apply, Module.End.mul_apply]
  exact (LinearMap.congr_fun h2 _).trans (congrArg Z (LinearMap.congr_fun h1 x))

/-! ### The generators -/

/-- `Δ(E_p)` on the polynomials of bounded degree. -/
noncomputable def polyE (q qi : R) (p : ℕ) : Module.End R (Tensor R D 1 ⊗[R] Tensor R D 1) :=
  opT _ _ (polyOp mon (eOp q qi n p) ⊗ₜ[R] polyOp mon (colK q qi n p)) + opT _ _ (1 ⊗ₜ[R] polyOp mon (eOp q qi n p))

/-- `Δ(F_p)` on the polynomials of bounded degree. -/
noncomputable def polyF (q qi : R) (p : ℕ) : Module.End R (Tensor R D 1 ⊗[R] Tensor R D 1) :=
  opT _ _ (polyOp mon (fOp q qi n p) ⊗ₜ[R] 1) + opT _ _ (polyOp mon (colK qi q n p) ⊗ₜ[R] polyOp mon (fOp q qi n p))

variable (q qi : R)

theorem monOp_id : (monOp id fun _ => 1 : Module.End R (Fock R n)) = 1 :=
  ext_mon fun a => by rw [monOp_single, one_smul]; rfl

theorem homog_one : Homog (1 : Module.End R (Fock R n)) := fun a => ⟨1, a, (one_smul _ _).symm, fun _ => rfl⟩

theorem polyOp_one : polyOp mon (1 : Module.End R (Fock R n)) = 1 := LinearMap.ext fun ψ => trunc_incl mon ψ

theorem trunc2_E {p : ℕ} (hp : p + 1 < n + 1) : trunc2 R mon ∘ₗ colActE q qi n p = polyE mon q qi p ∘ₗ trunc2 R mon := by
  rw [colActE, polyE, monOp_id, LinearMap.comp_add, LinearMap.add_comp,
    trunc2_opT mon (homog_rootVec _ _ _ (by omega) hp) (homog_colK _ _ _),
    trunc2_opT mon homog_one (homog_rootVec _ _ _ (by omega) hp), polyOp_one]

theorem trunc2_F {p : ℕ} (hp : p + 1 < n + 1) : trunc2 R mon ∘ₗ colActF q qi n p = polyF mon q qi p ∘ₗ trunc2 R mon := by
  rw [colActF, polyF, monOp_id, LinearMap.comp_add, LinearMap.add_comp,
    trunc2_opT mon (homog_rootVec _ _ _ hp (by omega)) homog_one,
    trunc2_opT mon (homog_colK _ _ _) (homog_rootVec _ _ _ hp (by omega)), polyOp_one]

/-- The flip of the two factors. -/
noncomputable abbrev flp (R : Type*) [CommRing R] (D : ℕ) :
    Tensor R D 1 ⊗[R] Tensor R D 1 →ₗ[R] Tensor R D 1 ⊗[R] Tensor R D 1 := (TensorProduct.comm R _ _).toLinearMap

theorem flp_trunc2 : flp R D ∘ₗ trunc2 R mon = trunc2 R mon ∘ₗ (QOU.Mass.QuantumSl2.Alg.flip R n).toLinearMap :=
  TensorProduct.ext' fun _ _ => rfl

section Intertwine

variable {s si K} (hsi : s * si = 1) (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
  (hK : 2 * N < K)

include hsi hu' hu hK

/-- **`τ R` commutes with `Δ(E_p)`.** -/
theorem polyR_E {p : ℕ} (hp : p + 1 < n + 1) : Commute (flp R D ∘ₗ opT _ _ (polyR mon s si K) :
    Module.End R (Tensor R D 1 ⊗[R] Tensor R D 1)) (polyE mon (s ^ 2) (si ^ 2) p) := by
  refine ext_trunc2 mon fun a b ha hb => ?_
  have h1 := fun x => LinearMap.congr_fun (polyR_trunc mon s si K) x
  have h2 := fun x => LinearMap.congr_fun (trunc2_E mon (s ^ 2) (si ^ 2) hp) x
  have h3 := fun x => LinearMap.congr_fun (flp_trunc2 (R := R) mon) x
  simp only [LinearMap.comp_apply] at h1 h2 h3
  rw [Module.End.mul_apply, Module.End.mul_apply, LinearMap.comp_apply, LinearMap.comp_apply, ← h2, ← h1, ← h1, h3, h3, ← h2,
    columnR_colActE hsi hu' hu hp a b (by omega)]
  exact congrArg _ (flip_colActE p _)

/-- **`τ R` commutes with `Δ(F_p)`.** -/
theorem polyR_F {p : ℕ} (hp : p + 1 < n + 1) : Commute (flp R D ∘ₗ opT _ _ (polyR mon s si K) :
    Module.End R (Tensor R D 1 ⊗[R] Tensor R D 1)) (polyF mon (s ^ 2) (si ^ 2) p) := by
  refine ext_trunc2 mon fun a b ha hb => ?_
  have h1 := fun x => LinearMap.congr_fun (polyR_trunc mon s si K) x
  have h2 := fun x => LinearMap.congr_fun (trunc2_F mon (s ^ 2) (si ^ 2) hp) x
  have h3 := fun x => LinearMap.congr_fun (flp_trunc2 (R := R) mon) x
  simp only [LinearMap.comp_apply] at h1 h2 h3
  rw [Module.End.mul_apply, Module.End.mul_apply, LinearMap.comp_apply, LinearMap.comp_apply, ← h2, ← h1, ← h1, h3, h3, ← h2,
    columnR_colActF hsi hu' hu hp a b (by omega)]
  exact congrArg _ (flip_colActF p _)

end Intertwine

/-! ### The vectors `x₀^r ⊗ x_n^t` -/

/-- The exponent of `x_i^r`. -/
def pwr (n i r : ℕ) : Fin (n + 1) → ℕ := fun l => if (l : ℕ) = i then r else 0

theorem ev_pwr {i : ℕ} (hi : i < n + 1) (r l : ℕ) : ev l (pwr n i r) = if l = i then r else 0 := by
  rw [ev]
  by_cases h : l = i
  · subst h
    rw [if_pos rfl, sum_ite_val _ hi]; exact if_pos rfl
  · rw [if_neg h]
    exact Finset.sum_eq_zero fun x _ => by rw [pwr]; split_ifs <;> omega

/-- The raising part of `R` does not act on `x₀^r ⊗ y`. -/
theorem columnR_top (r : ℕ) (b : Fin (n + 1) → ℕ) : columnR s si K n (rowMon R (pwr n 0 r) b) =
    (s ^ 2) ^ (∑ l, pwr n 0 r l * b l) • rowMon R (pwr n 0 r) b := by
  have h0 : ∀ i j, i < j → rootPair (s ^ 2) (si ^ 2) n i j (rowMon R (pwr n 0 r) b) = 0 := fun i j hij => by
    rw [rootPair_rowMon, ev_pwr (Nat.succ_pos n), if_neg (by omega), qintOf_zero, zero_mul, zero_mul, zero_smul]
  have h1 : ∀ {x : Module.End R (Fock R n ⊗[R] Fock R n)} {v}, x v = 0 → psumW s si x K v = v := fun {x v} h => by
    rw [psumW, LinearMap.sum_apply, Finset.sum_eq_single 0]
    · rw [LinearMap.smul_apply, pow_zero, Module.End.one_apply]; simp [rcoefOf, qfactOf]
    · intro k _ hk
      obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk
      rw [LinearMap.smul_apply, pow_succ, Module.End.mul_apply, h, map_zero, smul_zero]
    · intro h; exact absurd (Finset.mem_range.2 (Nat.succ_pos K)) h
  have h2 : ∀ (y : ℕ → Module.End R (Fock R n ⊗[R] Fock R n)) v k, (∀ i ≤ k, y i v = 0) → psumProd s si K y k v = v := by
    intro y v k
    induction k with
    | zero => exact fun h => h1 (h 0 le_rfl)
    | succ k ih => intro h; rw [psumProd, Module.End.mul_apply, h1 (h _ le_rfl), ih fun i hi => h i (by omega)]
  have h3 : ∀ m, rootProd s si K (rootPair (s ^ 2) (si ^ 2) n) m (rowMon R (pwr n 0 r) b) = rowMon R (pwr n 0 r) b := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => rw [rootProd, Module.End.mul_apply, h2 _ _ _ fun i hi => h0 i _ (by omega), ih]
  rw [columnR, Module.End.mul_apply, h3, diagOp_rowMon]

end RMatrix

/-! ### Cyclic vectors -/

section Cyclic

theorem wsum_up (f : Fin (n + 1) → ℕ) {i : ℕ} (hi : i < n + 1) (a : Fin (n + 1) → ℕ) :
    ∑ l, f l * up i a l = ∑ l, f l * a l + f ⟨i, hi⟩ := by
  rw [← sum_ite_val f hi, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun l _ => by rw [up]; split_ifs <;> ring

theorem wsum_dn (f : Fin (n + 1) → ℕ) {i : ℕ} (hi : i < n + 1) {a : Fin (n + 1) → ℕ} (h : ev i a ≠ 0) :
    ∑ l, f l * dn i a l + f ⟨i, hi⟩ = ∑ l, f l * a l := by
  rw [← wsum_up f hi, up_dn_self _ hi h]

variable {q qi : R} (hu : ∀ n, IsUnit (qintOf q qi (n + 1)))

include hu

/-- **The vectors `x₀^r ⊗ x_n^t` generate `P ⊗ P`** under `Δ(E_p)` and `Δ(F_p)`. -/
theorem cyclic (S : Submodule R (Fock R n ⊗[R] Fock R n)) (hE : ∀ p, p + 1 < n + 1 → ∀ x ∈ S, colActE q qi n p x ∈ S)
    (hF : ∀ p, p + 1 < n + 1 → ∀ x ∈ S, colActF q qi n p x ∈ S) (h0 : ∀ r t, rowMon R (pwr n 0 r) (pwr n n t) ∈ S) :
    S = ⊤ := by
  have hun : ∀ {m : ℕ} {x}, m ≠ 0 → qintOf q qi m • x ∈ S → x ∈ S := fun {m x} hm hx => by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm
    obtain ⟨u, hu⟩ := hu m
    rw [Nat.succ_eq_add_one, ← hu] at hx
    exact (S.smul_mem_iff' u).1 hx
  have h1 : ∀ (M : ℕ) (a : Fin (n + 1) → ℕ) t, ∑ l : Fin (n + 1), (l : ℕ) * a l = M → rowMon R a (pwr n n t) ∈ S := by
    intro M
    induction M using Nat.strong_induction_on with
    | _ M ih =>
      intro a t hM
      by_cases h : ∀ p, p + 1 < n + 1 → ev (p + 1) a = 0
      · have : a = pwr n 0 (a 0) := funext fun l => by
          rw [pwr]
          split_ifs with e
          · exact congrArg a (Fin.ext e)
          · have := h (l - 1) (by omega)
            rwa [ev_eq a (show (l : ℕ) - 1 + 1 < n + 1 by omega), show (⟨(l : ℕ) - 1 + 1, _⟩ : Fin (n + 1)) = l from
              Fin.ext (by simp; omega)] at this
        rw [this]; exact h0 (a 0) t
      · push_neg at h
        obtain ⟨p, hp, hpa⟩ := h
        have e1 : up (p + 1) (dn p (up p (dn (p + 1) a))) = a := by rw [dn_up_self, up_dn_self _ hp hpa]
        have hs : ∑ l : Fin (n + 1), (l : ℕ) * up p (dn (p + 1) a) l < M := by
          have w1 := wsum_up (fun l : Fin (n + 1) => (l : ℕ)) (show p < n + 1 by omega) (dn (p + 1) a)
          have w2 := wsum_dn (fun l : Fin (n + 1) => (l : ℕ)) hp hpa
          simp only at w1 w2
          omega
        have := hF p hp _ (ih _ hs _ t rfl)
        rw [colActF_rowMon, e1, ev_pwr (Nat.lt_succ_self n), if_neg (by omega), qintOf_zero, mul_zero, zero_smul, add_zero,
          ev_left _ hp, if_pos rfl] at this
        exact hun (Nat.succ_ne_zero _) this
  have h2 : ∀ (M : ℕ) (b : Fin (n + 1) → ℕ) a, ∑ l : Fin (n + 1), (n - l) * b l = M → rowMon R a b ∈ S := by
    intro M
    induction M using Nat.strong_induction_on with
    | _ M ih =>
      intro b a hM
      by_cases h : ∀ p, p + 1 < n + 1 → ev p b = 0
      · have : b = pwr n n (b (Fin.last n)) := funext fun l => by
          rw [pwr]
          split_ifs with e
          · exact congrArg b (Fin.ext e)
          · have := h l (by omega)
            rwa [ev_eq b l.2] at this
        rw [this]; exact h1 _ a (b (Fin.last n)) rfl
      · push_neg at h
        obtain ⟨p, hp, hpa⟩ := h
        have e1 : up p (dn (p + 1) (up (p + 1) (dn p b))) = b := by rw [dn_up_self, up_dn_self _ (by omega) hpa]
        have hs : ∑ l : Fin (n + 1), (n - l) * up (p + 1) (dn p b) l < M := by
          have w1 := wsum_up (fun l : Fin (n + 1) => n - (l : ℕ)) hp (dn p b)
          have w2 := wsum_dn (fun l : Fin (n + 1) => n - (l : ℕ)) (show p < n + 1 by omega) hpa
          simp only at w1 w2
          omega
        have := hE p hp _ (ih _ hs _ a rfl)
        rw [colActE_rowMon, e1, ev_right _ hp (p + 1), if_pos rfl] at this
        have h3 := S.smul_mem (qintOf q qi (ev (p + 1) a) * (q ^ ev p (up (p + 1) (dn p b)) * qi ^ (ev (p + 1) b + 1)))
          (ih _ hs _ (up p (dn (p + 1) a)) rfl)
        exact hun (Nat.succ_ne_zero _) ((S.add_mem_iff_right h3).1 this)
  rw [eq_top_iff, ← (rowBasis R n).span_eq, Submodule.span_le]
  rintro _ ⟨⟨a, b⟩, rfl⟩
  rw [rowBasis_apply]
  exact h2 _ _ _ rfl

end Cyclic

end QOU.SchurWeyl.PolyR
