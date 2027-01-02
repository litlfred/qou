import BraidKnotOctonion.QuantumWeylCoproduct

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The quantum Weyl element on a product of several modules

**Theorem** (`weyl_cols`). Let `R` be a commutative ring with a unit `s`, `q = s²`, such that `q − q⁻¹`
and all `[n]`, `n ≥ 1`, are units. On the tensor product `M₀ ⊗ M₁ ⊗ ⋯ ⊗ M_n` of weight modules of
`U_q(sl₂)`, Lusztig's quantum Weyl element is

  `T = (T₀ ⊗ T₁ ⊗ ⋯ ⊗ T_n) · ∏_{j=1}^{n} ∏_{i=0}^{j−1} Σ_k c_k X_{ij}^k`,

with `X_{ij}` equal to `E` on `M_i`, to `K` on the modules strictly between, and to `F` on `M_j`; the
factors are ordered by `j` and then by `i`, from left to right.

The pairs `i < j` are the positive roots of `gl_{n+1}`. When `M_j` is the `j`-th column of a quantum
matrix with two rows, `X_{ij}` is the product of a root vector of `U_q(gl_{n+1})` on the first row and
the opposite root vector on the second row, so the product is the product formula for the R-matrix.

**Proof.** Induction on `n`. The coproduct formula (`weyl_coproduct`) splits off the last module and
leaves the factor `Σ_k c_k E^k ⊗ F^k`, with `E` acting on `M₀ ⊗ ⋯ ⊗ M_{n−1}`. That `E` is the sum over
`i` of the operators `e_i` equal to `E` on `M_i` and to `K` on the later modules. They `q`-commute, so
the `q`-exponential of the sum is the ordered product of the `q`-exponentials (`rSum_colE`). ∎

-- Ref: [lusztig1993] 5.3.4; [toledano-laredo2000] Theorem 6.5.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

universe u v

variable {R : Type u} [CommRing R] {s si : R}

/-- A weight module of `U_q(sl₂)`. -/
structure WMod (hsi : s * si = 1) where
  /-- The underlying module. -/
  M : Type v
  [grp : AddCommGroup M]
  [mod : Module R M]
  /-- The action. -/
  ρ : WtRep hsi (Module.End R M)

attribute [instance] WMod.grp WMod.mod

variable {hsi : s * si = 1}

/-- Operators on a tensor product. -/
noncomputable abbrev opT (M N : Type v) [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] :
    Module.End R M ⊗[R] Module.End R N →ₐ[R] Module.End R (M ⊗[R] N) :=
  Module.endTensorEndAlgHom (R := R) (S := R) (A := R)

/-- The tensor product of two weight modules. -/
noncomputable def WMod.tensor (X Y : WMod.{u, v} hsi) : WMod.{u, v} hsi where
  M := X.M ⊗[R] Y.M
  ρ := (X.ρ.tensor Y.ρ).map (opT X.M Y.M)

lemma WtRep.weyl_map {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (f : A →ₐ[R] B)
    (ρ : WtRep hsi A) (K : ℕ) : (ρ.map f).weyl K = f (ρ.weyl K) := by
  rw [WtRep.weyl, WtRep.weyl, map_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [map_mul, map_weylOp_alg]; rfl

variable (X : ℕ → WMod.{u, v} hsi)

/-- `M₀ ⊗ M₁ ⊗ ⋯ ⊗ M_n`, bracketed to the left. -/
noncomputable def WMod.cols : ℕ → WMod.{u, v} hsi
  | 0 => X 0
  | n + 1 => (WMod.cols n).tensor (X (n + 1))

/-- `E` on `M_i` and `K` on the later modules. -/
noncomputable def colE : (n i : ℕ) → Module.End R (WMod.cols X n).M
  | 0, _ => (X 0).ρ.E
  | n + 1, i => if i = n + 1 then opT _ _ (1 ⊗ₜ[R] (X (n + 1)).ρ.E)
      else opT _ _ (colE n i ⊗ₜ[R] (X (n + 1)).ρ.Kp)

/-- `X_{ij}`: `E` on `M_i`, `K` strictly between, `F` on `M_j` (for `i < j ≤ n`). -/
noncomputable def rootOp : (n i j : ℕ) → Module.End R (WMod.cols X n).M
  | 0, _, _ => 0
  | n + 1, i, j => if j = n + 1 then opT _ _ (colE X n i ⊗ₜ[R] (X (n + 1)).ρ.F)
      else opT _ _ (rootOp n i j ⊗ₜ[R] 1)

/-- The tensor product of the quantum Weyl elements of the modules `M_j`. -/
noncomputable def weylDiag (K : ℕ) : (n : ℕ) → Module.End R (WMod.cols X n).M
  | 0 => (X 0).ρ.weyl K
  | n + 1 => opT _ _ (weylDiag K n ⊗ₜ[R] (X (n + 1)).ρ.weyl K)

/-- The ordered product `∏_{i=0}^{m} Σ_k c_k (y i)^k`. -/
noncomputable def psumProd {D : Type*} [Ring D] [Algebra R D] (s si : R) (K : ℕ) (y : ℕ → D) : ℕ → D
  | 0 => psumW s si (y 0) K
  | m + 1 => psumProd s si K y m * psumW s si (y (m + 1)) K

/-- The ordered product over all pairs `i < j ≤ m`, by `j` and then by `i`. -/
noncomputable def rootProd {D : Type*} [Ring D] [Algebra R D] (s si : R) (K : ℕ) (x : ℕ → ℕ → D) : ℕ → D
  | 0 => 1
  | m + 1 => rootProd s si K x m * psumProd s si K (fun i => x i (m + 1)) m

section Generic

variable {D D' : Type*} [Ring D] [Algebra R D] [Ring D'] [Algebra R D']

lemma map_psumProd (f : D →ₐ[R] D') (K : ℕ) (y : ℕ → D) (m : ℕ) :
    f (psumProd s si K y m) = psumProd s si K (fun i => f (y i)) m := by
  induction m with
  | zero => exact map_psumW f _ _
  | succ m ih => rw [psumProd, map_mul, ih, map_psumW]; rfl

lemma psumProd_congr (K : ℕ) {y y' : ℕ → D} (m : ℕ) (h : ∀ i ≤ m, y i = y' i) :
    psumProd s si K y m = psumProd s si K y' m := by
  induction m with
  | zero => rw [psumProd, psumProd, h 0 le_rfl]
  | succ m ih => rw [psumProd, psumProd, ih fun i hi => h i (by omega), h _ le_rfl]

lemma map_rootProd (f : D →ₐ[R] D') (K : ℕ) (x : ℕ → ℕ → D) (m : ℕ) :
    f (rootProd s si K x m) = rootProd s si K (fun i j => f (x i j)) m := by
  induction m with
  | zero => exact map_one f
  | succ m ih => rw [rootProd, map_mul, ih, map_psumProd]; rfl

lemma rootProd_congr (K : ℕ) {x x' : ℕ → ℕ → D} (m : ℕ) (h : ∀ i j, j ≤ m → x i j = x' i j) :
    rootProd s si K x m = rootProd s si K x' m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [rootProd, rootProd, ih fun i j hj => h i j (by omega),
      psumProd_congr K m fun i _ => h i _ le_rfl]

/-- The cut-off of a `q`-exponential of a nilpotent element does not matter. -/
lemma psumW_eq_of_le {x : D} {K L : ℕ} (hKL : K ≤ L) (h : x ^ (K + 1) = 0) :
    psumW s si x L = psumW s si x K := by
  rw [psumW, psumW]
  refine (sum_subset (range_subset_range.2 (by omega)) fun k _ hk => ?_).symm
  rw [pow_eq_zero_of_le (by simpa using hk) h, smul_zero]

end Generic

/-- `E` on the tensor product, in terms of the last factor. -/
lemma cols_E_succ (n : ℕ) : (WMod.cols X (n + 1)).ρ.E =
    opT _ _ ((WMod.cols X n).ρ.E ⊗ₜ[R] (X (n + 1)).ρ.Kp + 1 ⊗ₜ[R] (X (n + 1)).ρ.E) := rfl

section Split

variable {A B C : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] [Ring C] [Algebra R C]

lemma tmul_nil (b : B) {f : C} {K : ℕ} (hf : f ^ (K + 1) = 0) : (b ⊗ₜ[R] f) ^ (K + 1) = 0 := by
  rw [Algebra.TensorProduct.tmul_pow, hf, TensorProduct.tmul_zero]

/-- `Σ_k c_k Δ(E)^k ⊗ f^k` splits into two factors, when `f` is nilpotent. -/
lemma psumW_split (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (σ : WtRep hsi B) (e : A)
    {f : C} {K : ℕ} (hf : f ^ (K + 1) = 0) :
    psumW s si ((e ⊗ₜ[R] σ.Kp + (1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] f) K =
      psumW s si ((e ⊗ₜ[R] σ.Kp) ⊗ₜ[R] f) K * psumW s si (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] f) K := by
  have hY : (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] f) * ((e ⊗ₜ[R] σ.Kp) ⊗ₜ[R] f) =
      (si ^ 2) ^ 2 • (((e ⊗ₜ[R] σ.Kp) ⊗ₜ[R] f) * (((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] f)) := by
    simp only [Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]
    rw [RepIn.E_Kp (sq_mul_sq hsi) σ.toRepIn, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
  have h0 : ((e ⊗ₜ[R] σ.Kp + (1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] f) ^ (K + 1) = 0 := tmul_pow_eq_zero hf
  rw [← psumW_eq_of_le (show K ≤ 2 * K by omega) h0, TensorProduct.add_tmul]
  exact (qexp_mul hsi hY K (tmul_pow_eq_zero hf) (tmul_pow_eq_zero hf)
    (isUnit_qfactOf hu _)).symm

/-- The inductive step of `rSum_colE`, in algebras. -/
lemma psumW_step (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (σ : WtRep hsi B) (e : A)
    {f : C} {K n : ℕ} (hf : f ^ (K + 1) = 0) {D : Type*} [Ring D] [Algebra R D] (g : A ⊗[R] B →ₐ[R] D)
    (y : ℕ → A) (ih : psumW s si (e ⊗ₜ[R] (σ.Kp ⊗ₜ[R] f)) K =
      psumProd s si K (fun i => y i ⊗ₜ[R] (σ.Kp ⊗ₜ[R] f)) n) :
    psumW s si (g (e ⊗ₜ[R] σ.Kp + (1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] f) K =
      psumProd s si K (fun i => g (y i ⊗ₜ[R] σ.Kp) ⊗ₜ[R] f) n *
        psumW s si (g ((1 : A) ⊗ₜ[R] σ.E) ⊗ₜ[R] f) K := by
  let g' := Algebra.TensorProduct.map g (AlgHom.id R C)
  have h1 := congrArg g' (psumW_split hu σ e hf)
  have h2 : psumW s si ((e ⊗ₜ[R] σ.Kp) ⊗ₜ[R] f) K =
      psumProd s si K (fun i => (y i ⊗ₜ[R] σ.Kp) ⊗ₜ[R] f) n := by
    have := congrArg (asc R A B C).symm.toAlgHom ih
    rw [map_psumW, map_psumProd] at this
    exact this
  rw [h2, map_mul, map_psumProd, map_psumW, map_psumW] at h1
  exact h1

end Split

lemma colE_last (n : ℕ) : colE X (n + 1) (n + 1) =
    opT (WMod.cols X n).M (X (n + 1)).M (1 ⊗ₜ[R] (X (n + 1)).ρ.E) := if_pos rfl

lemma colE_of_le {n i : ℕ} (h : i ≤ n) :
    colE X (n + 1) i = opT (WMod.cols X n).M (X (n + 1)).M (colE X n i ⊗ₜ[R] (X (n + 1)).ρ.Kp) := if_neg (by omega)

/-- `Σ_k c_k E^k ⊗ f^k`, with `E` acting on `M₀ ⊗ ⋯ ⊗ M_n`, is the ordered product over the modules. -/
theorem rSum_colE (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (K n : ℕ) :
    ∀ {C : Type v} [Ring C] [Algebra R C] (f : C), f ^ (K + 1) = 0 →
      rSum s si (WMod.cols X n).ρ.E f K = psumProd s si K (fun i => colE X n i ⊗ₜ[R] f) n := by
  induction n with
  | zero => intro C _ _ f _; exact rSum_eq_psumW _ _ _
  | succ n ih =>
    intro C _ _ f hf
    rw [rSum_eq_psumW, psumProd, colE_last]
    have h := ih ((X (n + 1)).ρ.Kp ⊗ₜ[R] f) (tmul_nil _ hf)
    rw [rSum_eq_psumW] at h
    refine (psumW_step hu (X (n + 1)).ρ _ hf (opT (WMod.cols X n).M (X (n + 1)).M) _ h).trans ?_
    congr 1
    exact psumProd_congr K n fun i hi => by rw [colE_of_le X hi]

/-- **The quantum Weyl element on `M₀ ⊗ ⋯ ⊗ M_n`**: `T = (T₀ ⊗ ⋯ ⊗ T_n) · ∏_{i<j} Σ_k c_k X_{ij}^k`. -/
theorem weyl_cols (hu' : IsUnit (s ^ 2 - si ^ 2))
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (B : ℕ → ℕ) (K n : ℕ)
    (hB : ∀ j ≤ n, ∀ a ∈ (X j).ρ.S, a ≤ B j) (hK : ∑ j ∈ range (n + 1), B j < K)
    (hF : ∀ j ≤ n, (X j).ρ.F ^ (K + 1) = 0) :
    (WMod.cols X n).ρ.weyl K = weylDiag X K n * rootProd s si K (rootOp X n) n := by
  have hS : ∀ n, (∀ j ≤ n, ∀ a ∈ (X j).ρ.S, a ≤ B j) → ∀ a ∈ (WMod.cols X n).ρ.S,
      a ≤ ∑ j ∈ range (n + 1), (B j : ℤ) := by
    intro n
    induction n with
    | zero => intro h a ha; simpa using h 0 le_rfl a ha
    | succ n ih =>
      intro h a ha
      obtain ⟨⟨b, c⟩, hbc, rfl⟩ := mem_image.1 (show a ∈
        ((WMod.cols X n).ρ.S ×ˢ (X (n + 1)).ρ.S).image fun x => x.1 + x.2 from ha)
      obtain ⟨hb, hc⟩ := mem_product.1 hbc
      rw [sum_range_succ]
      exact add_le_add (ih (fun j hj => h j (by omega)) b hb) (h _ le_rfl c hc)
  induction n with
  | zero => exact (mul_one _).symm
  | succ n ih =>
    have hK' : ∑ j ∈ range (n + 1), B j < K := by rw [sum_range_succ] at hK; omega
    have h0 := ih (fun j hj => hB j (by omega)) hK' (fun j hj => hF j (by omega))
    have h1 : (WMod.cols X (n + 1)).ρ.weyl K = opT _ _ (((WMod.cols X n).ρ.weyl K ⊗ₜ[R]
        (X (n + 1)).ρ.weyl K) * rSum s si (WMod.cols X n).ρ.E (X (n + 1)).ρ.F K) := by
      rw [← weyl_coproduct hu' hu]
      · exact WtRep.weyl_map _ _ _
      · intro a ha b hb
        have h2 := hS n (fun j hj => hB j (by omega)) a ha
        have h3 := hB _ le_rfl b hb
        rw [sum_range_succ] at hK
        have : ((∑ j ∈ range (n + 1), B j : ℕ) : ℤ) = ∑ j ∈ range (n + 1), (B j : ℤ) := by push_cast; rfl
        omega
    have h2 : opT (WMod.cols X n).M (X (n + 1)).M (rootProd s si K (rootOp X n) n ⊗ₜ[R] 1) =
        rootProd s si K (rootOp X (n + 1)) n := by
      have := map_rootProd (s := s) (si := si) ((opT (R := R) (WMod.cols X n).M (X (n + 1)).M).comp
        Algebra.TensorProduct.includeLeft) K (rootOp X n) n
      refine this.trans (rootProd_congr (R := R)
        (D := Module.End R ((WMod.cols X n).M ⊗[R] (X (n + 1)).M)) K n fun i j hj => ?_)
      exact (if_neg (by omega)).symm
    have h3 : opT (WMod.cols X n).M (X (n + 1)).M
        (rSum s si (WMod.cols X n).ρ.E (X (n + 1)).ρ.F K) =
        psumProd s si K (fun i => rootOp X (n + 1) i (n + 1)) n := by
      rw [rSum_colE X hu K n _ (hF _ le_rfl)]
      refine (map_psumProd (s := s) (si := si) (opT (WMod.cols X n).M (X (n + 1)).M) K
        (fun i => colE X n i ⊗ₜ[R] (X (n + 1)).ρ.F) n).trans ?_
      exact psumProd_congr (R := R) (D := Module.End R ((WMod.cols X n).M ⊗[R] (X (n + 1)).M))
        K n fun i _ => (if_pos rfl).symm
    rw [h1, h0, map_mul, h3, rootProd, ← h2, ← mul_assoc]
    congr 1
    refine Eq.trans (congrArg _ ?_) (map_mul (opT (WMod.cols X n).M (X (n + 1)).M) _ _)
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one]

end QOU.Mass.QuantumSl2.Alg
