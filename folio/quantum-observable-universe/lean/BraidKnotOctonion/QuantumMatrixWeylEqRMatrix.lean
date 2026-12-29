import BraidKnotOctonion.QuantumMatrixColumns

/-!
# The quantum Weyl element of the rows is the R-matrix of the columns

Let `R` be a commutative ring with a unit `s`, `q = s²`, such that `q − q⁻¹` and all `[m]`, `m ≥ 1`, are
units. Let `P` be the polynomials in `x₀, …, x_n` (`Fock`). On `P` the root vectors of `U_q(gl_{n+1})`
act by

  `E_{ij} x^a = [a_j] q^{Σ a_l} x^{a + ε_i − ε_j}`, the sum over `l` strictly between `i` and `j`,

for `i < j`, and with `q⁻¹` in place of `q` for `i > j` (`rootVec`). The quantum matrices with two rows
are `P ⊗ P`, one factor for each row; `U_q(gl_{n+1})` acts on the columns and `U_q(sl₂)` on the rows
(`rowRepn`).

**Theorem** (`weylOp_eq_columnR`; Toledano Laredo 2002, Theorem 6.5). For the R-matrix of
`U_q(gl_{n+1})` in its product form over the positive roots,

  `R = q^{Σ_l D_l ⊗ D_l} · ∏_{j} ∏_{i<j} Σ_k c_k (E_{ij} ⊗ E_{ji})^k`,

with `D_l` the degree in `x_l`, and the exchange `τ` of the two factors, Lusztig's quantum Weyl element
`T` of the rows satisfies

  `T = τ R · (−q)^{D}`, `D` the degree of the first row.

**Proof.** Project to columns of fixed degrees `d₀, …, d_n`, which are weight modules of `U_q(sl₂)`
(`proj`); these projections are jointly injective (`proj_injective`). There the formula is `weyl_cols`:
the factor `X_{ij}` of that theorem is `E_{ij} ⊗ E_{ji}`, and the product of the quantum Weyl elements
of the single columns is `τ q^{Σ D_l ⊗ D_l} (−q)^D`. ∎

-- Ref: [toledano-laredo2000] Theorem 6.5.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}

/-! ### Polynomials and their monomial operators -/

/-- Polynomials in `x₀, …, x_n`, with basis the exponents. -/
abbrev Fock (R : Type u) [CommRing R] (n : ℕ) : Type u := (Fin (n + 1) → ℕ) →₀ R

noncomputable instance (R : Type u) [CommRing R] (n : ℕ) : AddCommGroup (Fock R n) :=
  Finsupp.instAddCommGroup

variable {n : ℕ}

/-- The operator `x^a ↦ c(a) x^{f(a)}`. -/
noncomputable def monOp (f : (Fin (n + 1) → ℕ) → Fin (n + 1) → ℕ) (c : (Fin (n + 1) → ℕ) → R) :
    Module.End R (Fock R n) :=
  Finsupp.linearCombination R fun a => c a • Finsupp.single (f a) 1

lemma monOp_single (f : (Fin (n + 1) → ℕ) → Fin (n + 1) → ℕ) (c : (Fin (n + 1) → ℕ) → R)
    (a : Fin (n + 1) → ℕ) :
    monOp f c (Finsupp.single a 1) = c a • Finsupp.single (f a) 1 := by
  rw [monOp, Finsupp.linearCombination_single, one_smul]

/-- The monomial `x^a ⊗ x^b`: exponents `a` in the first row, `b` in the second. -/
noncomputable def rowMon (R : Type u) [CommRing R] {n : ℕ} (a b : Fin (n + 1) → ℕ) :
    Fock R n ⊗[R] Fock R n := Finsupp.single a 1 ⊗ₜ[R] Finsupp.single b 1

/-- The monomials `x^a ⊗ x^b` form a basis. -/
noncomputable def rowBasis (R : Type u) [CommRing R] (n : ℕ) :
    Module.Basis ((Fin (n + 1) → ℕ) × (Fin (n + 1) → ℕ)) R (Fock R n ⊗[R] Fock R n) :=
  Finsupp.basisSingleOne.tensorProduct Finsupp.basisSingleOne

lemma rowBasis_apply (a b : Fin (n + 1) → ℕ) : rowBasis R n (a, b) = rowMon R a b := by
  simp [rowBasis, rowMon]

lemma ext_rowMon {M : Type*} [AddCommGroup M] [Module R M] {f g : Fock R n ⊗[R] Fock R n →ₗ[R] M}
    (h : ∀ a b, f (rowMon R a b) = g (rowMon R a b)) : f = g :=
  (rowBasis R n).ext fun p => by rw [rowBasis_apply]; exact h _ _

lemma opT_rowMon (f g : (Fin (n + 1) → ℕ) → Fin (n + 1) → ℕ) (c e : (Fin (n + 1) → ℕ) → R)
    (a b : Fin (n + 1) → ℕ) :
    opT (Fock R n) (Fock R n) (monOp f c ⊗ₜ[R] monOp g e) (rowMon R a b) =
      (c a * e b) • rowMon R (f a) (g b) := by
  change monOp f c _ ⊗ₜ[R] monOp g e _ = _
  rw [monOp_single, monOp_single, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul,
    mul_comm, rowMon]

/-! ### The two actions -/

/-- **The root vector** `E_{ij}`: `x^a ↦ [a_j] u^{Σ a_l} x^{a + ε_i − ε_j}`, the sum over `l` strictly
between `i` and `j`; `u = q` for `i < j` and `u = q⁻¹` for `i > j`. -/
noncomputable def rootVec (q qi u : R) (n i j : ℕ) : Module.End R (Fock R n) :=
  monOp (fun a => up i (dn j a)) fun a => qintOf q qi (ev j a) * u ^ between i j a

/-- `E_{ij} ⊗ E_{ji}`. -/
noncomputable def rootPair (q qi : R) (n i j : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (rootVec q qi q n i j ⊗ₜ[R] rootVec q qi qi n j i)

lemma rootPair_rowMon (q qi : R) (i j : ℕ) (a b : Fin (n + 1) → ℕ) :
    rootPair q qi n i j (rowMon R a b) =
      ((qintOf q qi (ev j a) * q ^ between i j a) * (qintOf q qi (ev i b) * qi ^ between i j b)) •
        rowMon R (up i (dn j a)) (up j (dn i b)) := by
  rw [rootPair, rootVec, rootVec, opT_rowMon, between_comm j i]

/-- The diagonal operator `x^a ⊗ x^b ↦ c(a, b) x^a ⊗ x^b`. -/
noncomputable def diagOp (c : (Fin (n + 1) → ℕ) → (Fin (n + 1) → ℕ) → R) :
    Module.End R (Fock R n ⊗[R] Fock R n) :=
  (rowBasis R n).constr R fun p => c p.1 p.2 • rowMon R p.1 p.2

lemma diagOp_rowMon (c : (Fin (n + 1) → ℕ) → (Fin (n + 1) → ℕ) → R) (a b : Fin (n + 1) → ℕ) :
    diagOp c (rowMon R a b) = c a b • rowMon R a b := by
  rw [← rowBasis_apply, diagOp, Module.Basis.constr_basis, rowBasis_apply]

/-- **The R-matrix of `U_q(gl_{n+1})` on `P ⊗ P`**, in its product form over the positive roots:
`q^{Σ D_l ⊗ D_l} ∏_j ∏_{i<j} Σ_{k ≤ K} c_k (E_{ij} ⊗ E_{ji})^k`. -/
noncomputable def columnR (s si : R) (K n : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  diagOp (fun a b => (s ^ 2) ^ ∑ l, a l * b l) *
    rootProd s si K (rootPair (s ^ 2) (si ^ 2) n) n

/-- `E` of the rows. -/
noncomputable def rowE (q qi : R) (n : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  ∑ i ∈ range (n + 1), opT _ _ (monOp (up i) (fun a => q ^ above i a) ⊗ₜ[R]
    monOp (dn i) (fun b => qintOf q qi (ev i b) * qi ^ above i b))

/-- `F` of the rows. -/
noncomputable def rowF (q qi : R) (n : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  ∑ j ∈ range (n + 1), opT _ _ (monOp (dn j) (fun a => qintOf q qi (ev j a) * qi ^ below j a) ⊗ₜ[R]
    monOp (up j) (fun b => q ^ below j b))

/-- `K` of the rows; with `q` and `q⁻¹` exchanged, `K⁻¹`. -/
noncomputable def rowK (q qi : R) (n : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  diagOp fun a b => q ^ (∑ l, a l) * qi ^ (∑ l, b l)

/-! ### Projection to columns of fixed degrees -/

section Proj

variable (s si) in
/-- The projection to columns of degrees `d₀, …, d_n`. -/
noncomputable def proj (hsi : s * si = 1) (d : ℕ → ℕ) (n : ℕ) :
    Fock R n ⊗[R] Fock R n →ₗ[R] (WMod.cols (colMod s si hsi d) n).M :=
  (rowBasis R n).constr R fun p => mon s si hsi d n p.1 p.2

variable (d : ℕ → ℕ)

lemma proj_rowMon (a b : Fin (n + 1) → ℕ) :
    proj s si hsi d n (rowMon R a b) = mon s si hsi d n a b := by
  rw [← rowBasis_apply, proj, Module.Basis.constr_basis]

variable (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
include hu

/-- **The projections to columns of fixed degrees are jointly injective.** -/
theorem proj_injective {u v : Fock R n ⊗[R] Fock R n}
    (h : ∀ d, proj s si hsi d n u = proj s si hsi d n v) : u = v := by
  refine (rowBasis R n).repr.injective (Finsupp.ext fun ⟨a, b⟩ => ?_)
  let d : ℕ → ℕ := fun l => if h : l < n + 1 then a ⟨l, h⟩ + b ⟨l, h⟩ else 0
  have hd : ∀ l : Fin (n + 1), a l + b l = d l := fun l => by
    simp only [d, dif_pos l.isLt]
  obtain ⟨f, hf⟩ := exists_monCoord (hsi := hsi) d hu n a b hd
  have key : ∀ w, (rowBasis R n).repr w (a, b) = f (proj s si hsi d n w) := fun w =>
    LinearMap.congr_fun (f := Finsupp.lapply (a, b) ∘ₗ (rowBasis R n).repr.toLinearMap)
      (g := f ∘ₗ proj s si hsi d n) (ext_rowMon fun a' b' => by
        change (rowBasis R n).repr (rowMon R a' b') (a, b) = f (proj s si hsi d n (rowMon R a' b'))
        rw [proj_rowMon, ← rowBasis_apply, Module.Basis.repr_self, Finsupp.single_apply]
        by_cases h' : ∀ l, a' l + b' l = d l
        · rw [hf a' b' h']
          exact if_congr Prod.ext_iff rfl rfl
        · rw [mon_eq_zero d n a' b' (not_forall.1 h'), map_zero, if_neg]
          intro h1
          obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h1
          exact h' hd) w
  rw [key, key, h d]

include hu'

lemma proj_rowE : proj s si hsi d n ∘ₗ rowE (s ^ 2) (si ^ 2) n =
    (WMod.cols (colMod s si hsi d) n).ρ.E ∘ₗ proj s si hsi d n := ext_rowMon fun a b => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, proj_rowMon, sum_colE, rowE,
    LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine sum_congr rfl fun i hi => ?_
  rw [opT_rowMon, map_smul, proj_rowMon, colE_mon d hu' hu n i (mem_range.1 hi)]
  congr 1; ring

lemma proj_rowF : proj s si hsi d n ∘ₗ rowF (s ^ 2) (si ^ 2) n =
    (WMod.cols (colMod s si hsi d) n).ρ.F ∘ₗ proj s si hsi d n := ext_rowMon fun a b => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, proj_rowMon, sum_colF, rowF,
    LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine sum_congr rfl fun i hi => ?_
  rw [opT_rowMon, map_smul, proj_rowMon, colF_mon d hu' hu n i (mem_range.1 hi)]
  congr 1; ring

lemma proj_rowKp : proj s si hsi d n ∘ₗ rowK (s ^ 2) (si ^ 2) n =
    (WMod.cols (colMod s si hsi d) n).ρ.Kp ∘ₗ proj s si hsi d n := ext_rowMon fun a b => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, proj_rowMon, rowK, diagOp_rowMon, map_smul,
    proj_rowMon, Kp_mon d hu' hu]

lemma proj_rowKm : proj s si hsi d n ∘ₗ rowK (si ^ 2) (s ^ 2) n =
    (WMod.cols (colMod s si hsi d) n).ρ.Km ∘ₗ proj s si hsi d n := ext_rowMon fun a b => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, proj_rowMon, rowK, diagOp_rowMon, map_smul,
    proj_rowMon, Km_mon d hu' hu]

omit hu hu' in
/-- Products are compatible with the projection. -/
lemma proj_mul {x y : Module.End R (Fock R n ⊗[R] Fock R n)}
    {x' y' : Module.End R (WMod.cols (colMod s si hsi d) n).M}
    (hx : proj s si hsi d n ∘ₗ x = x' ∘ₗ proj s si hsi d n)
    (hy : proj s si hsi d n ∘ₗ y = y' ∘ₗ proj s si hsi d n) :
    proj s si hsi d n ∘ₗ (x * y) = (x' * y') ∘ₗ proj s si hsi d n := by
  rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, ← LinearMap.comp_assoc, hx,
    LinearMap.comp_assoc, hy, LinearMap.comp_assoc]

end Proj

lemma end_ext (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
    {x y : Module.End R (Fock R n ⊗[R] Fock R n)}
    (h : ∀ d, proj s si hsi d n ∘ₗ x = proj s si hsi d n ∘ₗ y) : x = y :=
  LinearMap.ext fun w => proj_injective (hsi := hsi) hu fun d => LinearMap.congr_fun (h d) w

/-- **`U_q(sl₂)` acting on the two rows** of a quantum matrix with `n + 1` columns. -/
noncomputable def rowRepn (hsi : s * si = 1) (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (n : ℕ) :
    RepIn (s ^ 2) (si ^ 2) (Module.End R (Fock R n ⊗[R] Fock R n)) where
  E := rowE (s ^ 2) (si ^ 2) n
  F := rowF (s ^ 2) (si ^ 2) n
  Kp := rowK (s ^ 2) (si ^ 2) n
  Km := rowK (si ^ 2) (s ^ 2) n
  Kp_Km := end_ext (hsi := hsi) hu fun d => by
    rw [proj_mul d (proj_rowKp d hu' hu) (proj_rowKm d hu' hu),
      (WMod.cols (colMod s si hsi d) n).ρ.Kp_Km]; rfl
  Km_Kp := end_ext (hsi := hsi) hu fun d => by
    rw [proj_mul d (proj_rowKm d hu' hu) (proj_rowKp d hu' hu),
      (WMod.cols (colMod s si hsi d) n).ρ.Km_Kp]; rfl
  KE := end_ext (hsi := hsi) hu fun d => by
    rw [proj_mul d (proj_mul d (proj_rowKp d hu' hu) (proj_rowE d hu' hu)) (proj_rowKm d hu' hu),
      (WMod.cols (colMod s si hsi d) n).ρ.KE, LinearMap.comp_smul, proj_rowE d hu' hu,
      LinearMap.smul_comp]
  KF := end_ext (hsi := hsi) hu fun d => by
    rw [proj_mul d (proj_mul d (proj_rowKp d hu' hu) (proj_rowF d hu' hu)) (proj_rowKm d hu' hu),
      (WMod.cols (colMod s si hsi d) n).ρ.KF, LinearMap.comp_smul, proj_rowF d hu' hu,
      LinearMap.smul_comp]
  EF := end_ext (hsi := hsi) hu fun d => by
    rw [LinearMap.comp_smul, LinearMap.comp_sub, LinearMap.comp_sub,
      proj_mul d (proj_rowE d hu' hu) (proj_rowF d hu' hu),
      proj_mul d (proj_rowF d hu' hu) (proj_rowE d hu' hu), proj_rowKp d hu' hu,
      proj_rowKm d hu' hu, ← LinearMap.sub_comp, ← LinearMap.sub_comp, ← LinearMap.smul_comp,
      (WMod.cols (colMod s si hsi d) n).ρ.EF]

/-! ### The theorem -/

section Main

lemma ev_eq_zero_or (j : ℕ) (hj : j < n + 1) (a : Fin (n + 1) → ℕ) :
    ev j a = a ⟨j, hj⟩ := by
  rw [ev, sum_eq_single_of_mem (⟨j, hj⟩ : Fin (n + 1)) (mem_univ _) fun l _ hl =>
    if_neg fun h => hl (Fin.ext h)]
  exact if_pos rfl

lemma sum_up (i : ℕ) (hi : i < n + 1) (a : Fin (n + 1) → ℕ) : ∑ l, up i a l = ∑ l, a l + 1 := by
  have h : ∀ l : Fin (n + 1), up i a l = a l + if l = ⟨i, hi⟩ then 1 else 0 := fun l => by
    rw [up]
    by_cases h : (l : ℕ) = i
    · rw [if_pos h, if_pos (Fin.ext h)]
    · rw [if_neg h, if_neg fun h' => h (congrArg Fin.val h'), add_zero]
  rw [sum_congr rfl fun l _ => h l, sum_add_distrib, sum_ite_eq' univ, if_pos (mem_univ _)]

lemma sum_dn (j : ℕ) (hj : j < n + 1) (a : Fin (n + 1) → ℕ) (h0 : ev j a ≠ 0) :
    ∑ l, dn j a l + 1 = ∑ l, a l := by
  rw [ev_eq_zero_or j hj] at h0
  rw [← sum_up j hj (dn j a)]
  refine sum_congr rfl fun l _ => ?_
  rw [up, dn]
  by_cases h : (l : ℕ) = j
  · obtain rfl : l = ⟨j, hj⟩ := Fin.ext h
    rw [if_pos h, if_pos h]; omega
  · rw [if_neg h, if_neg h]

/-- `u^D`, with `D` the degree of the first row. -/
noncomputable def rowDeg (u : R) (n : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  diagOp fun a _ => u ^ ∑ l, a l

lemma rootPair_rowDeg (q qi u : R) {i j : ℕ} (hi : i < n + 1) (hj : j < n + 1) :
    Commute (rowDeg u n) (rootPair q qi n i j) := by
  refine ext_rowMon fun a b => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, rowDeg, diagOp_rowMon, map_smul, rootPair_rowMon,
    map_smul, diagOp_rowMon]
  by_cases h : ev j a = 0
  · rw [h, qintOf_zero, zero_mul, zero_mul, zero_smul, zero_smul, smul_zero]
  · rw [sum_up i hi, sum_dn j hj a h, smul_comm]

/-- An operator commuting with all factors commutes with their ordered product. -/
lemma commute_rootProd {D : Type*} [Ring D] [Algebra R D] {t : D} {x : ℕ → ℕ → D} (K m : ℕ)
    (h : ∀ i j, i < j → j ≤ m → Commute t (x i j)) : Commute t (rootProd s si K x m) := by
  have hp : ∀ {z : D}, Commute t z → Commute t (psumW s si z K) := fun hz =>
    psumW_semiconj hz.eq K
  have h1 : ∀ (y : ℕ → D) k, (∀ i ≤ k, Commute t (y i)) → Commute t (psumProd s si K y k) := by
    intro y k
    induction k with
    | zero => exact fun h => hp (h 0 le_rfl)
    | succ k ih => exact fun h => (ih fun i hi => h i (by omega)).mul_right (hp (h _ le_rfl))
  induction m with
  | zero => exact Commute.one_right t
  | succ m ih =>
    exact (ih fun i j hij hj => h i j hij (by omega)).mul_right
      (h1 _ m fun i hi => h i (m + 1) (by omega) le_rfl)

variable (d : ℕ → ℕ)

/-- The projection carries the ordered product of the `E_{ij} ⊗ E_{ji}` to that of the `X_{ij}`. -/
lemma proj_rootProd (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (K m : ℕ) (hm : m < n + 1) :
    proj s si hsi d n ∘ₗ rootProd s si K (rootPair (s ^ 2) (si ^ 2) n) m =
      rootProd s si K (rootOp (colMod s si hsi d) n) m ∘ₗ proj s si hsi d n := by
  have hx : ∀ i j, i < j → j < n + 1 → proj s si hsi d n ∘ₗ rootPair (s ^ 2) (si ^ 2) n i j =
      rootOp (colMod s si hsi d) n i j ∘ₗ proj s si hsi d n := fun i j hij hj =>
    ext_rowMon fun a b => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, proj_rowMon, rootPair_rowMon, map_smul,
        proj_rowMon, rootOp_mon d hu' hu n i j hij hj]
  have hpow : ∀ {x : Module.End R (Fock R n ⊗[R] Fock R n)}
      {x' : Module.End R (WMod.cols (colMod s si hsi d) n).M},
      proj s si hsi d n ∘ₗ x = x' ∘ₗ proj s si hsi d n →
      proj s si hsi d n ∘ₗ psumW s si x K = psumW s si x' K ∘ₗ proj s si hsi d n := by
    intro x x' h
    refine LinearMap.ext fun w => ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, psumW, psumW, LinearMap.sum_apply,
      LinearMap.sum_apply, map_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul,
      map_pow_apply (fun u => LinearMap.congr_fun h u)]
  have h1 : ∀ (y : ℕ → Module.End R (Fock R n ⊗[R] Fock R n))
      (y' : ℕ → Module.End R (WMod.cols (colMod s si hsi d) n).M) k,
      (∀ i ≤ k, proj s si hsi d n ∘ₗ y i = y' i ∘ₗ proj s si hsi d n) →
      proj s si hsi d n ∘ₗ psumProd s si K y k = psumProd s si K y' k ∘ₗ proj s si hsi d n := by
    intro y y' k
    induction k with
    | zero => exact fun h => hpow (h 0 le_rfl)
    | succ k ih => exact fun h => proj_mul d (ih fun i hi => h i (by omega)) (hpow (h _ le_rfl))
  induction m with
  | zero => rfl
  | succ m ih =>
    exact proj_mul d (ih (by omega)) (h1 _ _ m fun i hi => hx i (m + 1) (by omega) hm)

/-- On columns of fixed degrees, the product of the quantum Weyl elements of the single columns is the
exchange of the rows times a diagonal operator. -/
lemma proj_weylDiag (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (K : ℕ)
    (hd : ∑ l : Fin (n + 1), d l < K) :
    weylDiag (colMod s si hsi d) K n ∘ₗ proj s si hsi d n =
      proj s si hsi d n ∘ₗ (TensorProduct.comm R (Fock R n) (Fock R n)).toLinearMap ∘ₗ
        (diagOp (fun a b => (s ^ 2) ^ ∑ l, a l * b l) * rowDeg (-s ^ 2) n) := by
  refine ext_rowMon fun a b => ?_
  have hR : (proj s si hsi d n ∘ₗ (TensorProduct.comm R (Fock R n) (Fock R n)).toLinearMap ∘ₗ
      (diagOp (fun a b => (s ^ 2) ^ ∑ l, a l * b l) * rowDeg (-s ^ 2) n)) (rowMon R a b) =
      ((-s ^ 2) ^ (∑ l, a l) * (s ^ 2) ^ (∑ l, a l * b l)) • mon s si hsi d n b a := by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, Module.End.mul_apply, rowDeg, diagOp_rowMon,
      map_smul, diagOp_rowMon, smul_smul, map_smul, map_smul]
    exact congrArg _ (proj_rowMon d b a)
  rw [hR, LinearMap.comp_apply, proj_rowMon]
  by_cases h : ∀ l, a l + b l = d l
  · refine weylDiag_mon d hu' hu n K a b ?_
    rwa [← sum_add_distrib, sum_congr rfl fun l _ => h l]
  · obtain ⟨l, hl⟩ := not_forall.1 h
    rw [mon_eq_zero d n a b ⟨l, hl⟩, mon_eq_zero d n b a ⟨l, by omega⟩, map_zero, smul_zero]

lemma columnR_mul_rowDeg (u : R) (K : ℕ) : columnR s si K n * rowDeg u n =
    (diagOp (fun a b => (s ^ 2) ^ ∑ l, a l * b l) * rowDeg u n) *
      rootProd s si K (rootPair (s ^ 2) (si ^ 2) n) n := by
  have hc := commute_rootProd (s := s) (si := si) (t := rowDeg u n)
    (x := rootPair (s ^ 2) (si ^ 2) n) K n
    fun i j hij hj => rootPair_rowDeg _ _ _ (by omega) (by omega)
  rw [columnR, mul_assoc, ← hc.eq, mul_assoc]

/-- The right side of the theorem, projected to columns of fixed degrees. -/
lemma proj_columnR (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (K L : ℕ)
    (hd : ∑ l : Fin (n + 1), d l < L) (a b : Fin (n + 1) → ℕ) :
    proj s si hsi d n (TensorProduct.comm R (Fock R n) (Fock R n)
        ((columnR s si K n * rowDeg (-s ^ 2) n) (rowMon R a b))) =
      weylDiag (colMod s si hsi d) L n
        (rootProd s si K (rootOp (colMod s si hsi d) n) n (mon s si hsi d n a b)) := by
  have h1 := LinearMap.congr_fun (proj_rootProd (hsi := hsi) d hu' hu K n (Nat.lt_succ_self n))
    (rowMon R a b)
  have h2 := LinearMap.congr_fun (proj_weylDiag (hsi := hsi) d hu' hu L hd)
    (rootProd s si K (rootPair (s ^ 2) (si ^ 2) n) n (rowMon R a b))
  rw [LinearMap.comp_apply, LinearMap.comp_apply, proj_rowMon] at h1
  rw [LinearMap.comp_apply, h1] at h2
  rw [h2, columnR_mul_rowDeg]; rfl

/-- The left side of the theorem, projected to columns of fixed degrees. -/
lemma proj_weylOp (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (K : ℕ) (m : ℤ) (a b : Fin (n + 1) → ℕ) :
    proj s si hsi d n (weylOp (rowRepn hsi hu' hu n) K m (rowMon R a b)) =
      weylOp (WMod.cols (colMod s si hsi d) n).ρ.toRepIn K m (mon s si hsi d n a b) := by
  have h := map_weylOp (rowRepn hsi hu' hu n) (WMod.cols (colMod s si hsi d) n).ρ.toRepIn
    (proj s si hsi d n) (fun x => LinearMap.congr_fun (proj_rowE d hu' hu) x)
    (fun x => LinearMap.congr_fun (proj_rowF d hu' hu) x) K m (rowMon R a b)
  rw [h, proj_rowMon]

/-- `weyl_cols` for the columns of a quantum matrix. -/
lemma weyl_colMod (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (K : ℕ)
    (hd : ∑ l : Fin (n + 1), d l < K) : (WMod.cols (colMod s si hsi d) n).ρ.weyl K =
      weylDiag (colMod s si hsi d) K n * rootProd s si K (rootOp (colMod s si hsi d) n) n := by
  rw [Fin.sum_univ_eq_sum_range] at hd
  refine weyl_cols (colMod s si hsi d) hu' hu d K n (fun j _ m hm => ?_) hd fun j hj => ?_
  · obtain ⟨i, -, rfl⟩ := mem_image.1 (show m ∈ univ.image fun i : Fin (d j + 1) => wt (d j) i from hm)
    simp only [wt]; omega
  · have := single_le_sum (f := d) (fun _ _ => Nat.zero_le _) (mem_range.2 (show j < n + 1 by omega))
    exact ((irrepWt_nil (R := R) hsi (d j)).mono (by omega : d j ≤ K)).2

/-- **Toledano Laredo's Theorem 6.5 for two rows and any number of columns.** On a monomial with
exponents `a`, `b` in the two rows, Lusztig's quantum Weyl element of the rows is
`τ R (−q)^D`, with `R` the R-matrix of `U_q(gl_{n+1})` on the columns, `τ` the exchange of the rows and
`D` the degree of the first row. -/
theorem weylOp_eq_columnR (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (K : ℕ) (a b : Fin (n + 1) → ℕ)
    (hK : ∑ l, a l + ∑ l, b l < K) :
    weylOp (rowRepn hsi hu' hu n) K (((∑ l, a l : ℕ) : ℤ) - (∑ l, b l : ℕ)) (rowMon R a b) =
      TensorProduct.comm R (Fock R n) (Fock R n)
        (columnR s si K n (rowDeg (-s ^ 2) n (rowMon R a b))) := by
  refine proj_injective (hsi := hsi) hu fun d => ?_
  rw [proj_weylOp d hu' hu, ← Module.End.mul_apply]
  by_cases h : ∀ l, a l + b l = d l
  · have hd : ∑ l : Fin (n + 1), d l < K := by
      rwa [← sum_congr rfl fun l _ => h l, sum_add_distrib]
    rw [proj_columnR d hu' hu K K hd, ← weyl_apply_id _ K (P_mon d hu n a b),
      weyl_colMod d hu' hu K hd, Module.End.mul_apply]
  · rw [proj_columnR d hu' hu K _ (Nat.lt_succ_self _), mon_eq_zero d n a b (not_forall.1 h),
      map_zero, map_zero, map_zero]

end Main

end QOU.Mass.QuantumSl2.Alg
