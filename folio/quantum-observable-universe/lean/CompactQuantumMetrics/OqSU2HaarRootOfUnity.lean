import CompactQuantumMetrics.OqSU2Hopf
import QOU.FluidDynamics.q_ns_haar_coproduct_invariance
import MathlibExt.CosemisimpleIntegral
import Mathlib.RingTheory.Finiteness.Subalgebra

/-!
# No Haar integral on `O_q(SU(2))` when a quantum integer vanishes

The base ring is an integral domain and `q` is a unit.

* `coideal_not_split`: if `[N+1]_{q²} = 0`, then no right coideal that contains `1, βγ, …, (βγ)^N` has a comodule
  projection onto the line of `1`.
* `power_isSubcoalgebra`: the span of all products of `n` generators, with `1` among the generators, is a finitely generated subcoalgebra.
* `not_integral`: if `[N+1]_{q²} = 0`, then no functional with `g(1) ≠ 0` is a left integral or a right integral.

A quantum integer vanishes when `q²` is a root of unity other than `1`, and also when `q² = 1` and the characteristic is positive.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.OqSU2.HaarRootOfUnity

open MathlibExt.CosemisimpleIntegral
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.FluidDynamics.HaarFieldInvariance
  QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

section Ring

variable {K : Type*} [CommRing K] (q : Kˣ)

theorem lo_eq (f : OqSU2 K q →ₗ[K] K) (x : OqSU2 K q) : lo f x = leftInvOp q f x := rfl

theorem ro_eq (f : OqSU2 K q →ₗ[K] K) (x : OqSU2 K q) : ro f x = leftConv q f x := rfl

/-! ### The subcoalgebras spanned by products of generators -/

/-- The span of `1, α, β, γ, δ`. -/
def gens : Submodule K (OqSU2 K q) := Submodule.span K {1, α q, β q, γ q, δ q}

theorem mem_gens : (1 : OqSU2 K q) ∈ gens q ∧ α q ∈ gens (K := K) q ∧ β q ∈ gens (K := K) q ∧ γ q ∈ gens (K := K) q ∧ δ q ∈ gens (K :=
    K) q :=
  ⟨Submodule.subset_span (by simp), Submodule.subset_span (by simp), Submodule.subset_span (by simp), Submodule.subset_span (by simp),
    Submodule.subset_span (by simp)⟩

variable {q} in
/-- The image of `C ⊗ C`. -/
theorem tmul_mem {C : Submodule K (OqSU2 K q)} {x y : OqSU2 K q} (hx : x ∈ C) (hy : y ∈ C) :
    x ⊗ₜ[K] y ∈ LinearMap.range (TensorProduct.map C.subtype C.subtype) := ⟨⟨x, hx⟩ ⊗ₜ ⟨y, hy⟩, rfl⟩

theorem gens_isSubcoalgebra : IsSubcoalgebra (gens (K := K) q) := by
  obtain ⟨h1, ha, hb, hc, hd⟩ := mem_gens (K := K) q
  intro x hx
  induction hx using Submodule.span_induction with
  | mem x hx =>
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · change coprod q 1 ∈ _
      rw [map_one, Algebra.TensorProduct.one_def]; exact tmul_mem h1 h1
    · change coprod q (α q) ∈ _
      rw [coprod_alpha]; exact add_mem (tmul_mem ha ha) (tmul_mem hb hc)
    · change coprod q (β q) ∈ _
      rw [coprod_beta]; exact add_mem (tmul_mem ha hb) (tmul_mem hb hd)
    · change coprod q (γ q) ∈ _
      rw [coprod_gamma]; exact add_mem (tmul_mem hc ha) (tmul_mem hd hc)
    · change coprod q (δ q) ∈ _
      rw [coprod_delta]; exact add_mem (tmul_mem hc hb) (tmul_mem hd hd)
  | zero => rw [map_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
  | smul r x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx

variable {q} in
theorem mul_isSubcoalgebra {C C' : Submodule K (OqSU2 K q)} (h : IsSubcoalgebra C)
    (h' : IsSubcoalgebra C') : IsSubcoalgebra (C * C') := by
  have key : ∀ (s : C ⊗[K] C) (t : C' ⊗[K] C'), TensorProduct.map C.subtype C.subtype s * TensorProduct.map C'.subtype C'.subtype t ∈
      LinearMap.range (TensorProduct.map (C * C').subtype (C * C').subtype) := fun s t => by
    induction s with
    | zero => rw [map_zero, zero_mul]; exact zero_mem _
    | add a b ha hb => rw [map_add, add_mul]; exact add_mem ha hb
    | tmul a b =>
      induction t with
      | zero => rw [map_zero, mul_zero]; exact zero_mem _
      | add c d hc hd => rw [map_add, mul_add]; exact add_mem hc hd
      | tmul c d =>
        rw [TensorProduct.map_tmul, TensorProduct.map_tmul, Algebra.TensorProduct.tmul_mul_tmul]
        exact tmul_mem (Submodule.mul_mem_mul a.2 c.2) (Submodule.mul_mem_mul b.2 d.2)
  intro x hx
  induction hx using Submodule.mul_induction_on' with
  | mem_mul_mem m hm n hn =>
    obtain ⟨s, hs⟩ := h m hm
    obtain ⟨t, ht⟩ := h' n hn
    rw [Bialgebra.comul_mul, ← hs, ← ht]
    exact key s t
  | add x _ y _ hx hy => rw [map_add]; exact add_mem hx hy

theorem power_isSubcoalgebra (n : ℕ) : IsSubcoalgebra (gens (K := K) q ^ n) := by
  induction n with
  | zero =>
    intro x hx
    rw [pow_zero, Submodule.mem_one] at hx
    obtain ⟨r, rfl⟩ := hx
    rw [Algebra.algebraMap_eq_smul_one, map_smul, Bialgebra.comul_one, Algebra.TensorProduct.one_def]
    exact Submodule.smul_mem _ _ (tmul_mem (by rw [pow_zero]; exact Submodule.one_le.1 le_rfl)
        (by rw [pow_zero]; exact Submodule.one_le.1 le_rfl))
  | succ n ih => rw [pow_succ]; exact mul_isSubcoalgebra ih (gens_isSubcoalgebra q)

theorem power_fg (n : ℕ) : (gens (K := K) q ^ n).FG := (Submodule.fg_span (by simp)).pow n

theorem zeta_mem {k N : ℕ} (h : k ≤ N) : zetaB (R := K) q ^ k ∈ gens (K := K) q ^ (2 * N) := by
  obtain ⟨h1, -, hb, hc, -⟩ := mem_gens (K := K) q
  have h2 : zetaB (R := K) q ∈ gens (K := K) q ^ 2 := by rw [pow_two]; exact Submodule.mul_mem_mul hb hc
  have h3 : zetaB (R := K) q ^ k ∈ gens (K := K) q ^ (2 * k) := by rw [pow_mul]; exact Submodule.pow_mem_pow _ h2 k
  exact pow_le_pow_right₀ (Submodule.one_le.2 h1) (Nat.mul_le_mul_left 2 h) h3

variable {q} in
theorem isRightCoideal {C : Submodule K (OqSU2 K q)} (h : IsSubcoalgebra C) : IsRightCoideal C := fun x hx => by
  obtain ⟨t, ht⟩ := h x hx
  refine ⟨C.subtype.lTensor C t, ?_⟩
  rw [← ht, ← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor]

/-- `p : D → K` is a map of right comodules onto the trivial comodule: `p(x₁) x₂ = p(x) 1`. -/
def IsInvariantOn {q : Kˣ} (D : Submodule K (OqSU2 K q)) (p : D →ₗ[K] K) : Prop :=
  ∀ (x : D) (t : D ⊗[K] OqSU2 K q), D.subtype.rTensor (OqSU2 K q) t = Coalgebra.comul (x : OqSU2 K q) →
    TensorProduct.lid K (OqSU2 K q) (p.rTensor (OqSU2 K q) t) = p x • 1

end Ring

section Domain

variable {K : Type*} [CommRing K] [IsDomain K] (q : Kˣ)

/-- **The trivial comodule is not a direct summand.** -/
theorem coideal_not_split {N : ℕ} (hN : qSqNum q N = 0) {D : Submodule K (OqSU2 K q)} (hD : IsRightCoideal D)
    (hz : ∀ k ≤ N, zetaB (R := K) q ^ k ∈ D) (h1 : (1 : OqSU2 K q) ∈ D) (p : D →ₗ[K] K) (hp : IsInvariantOn D p) : p ⟨1, h1⟩ = 0 := by
  by_contra h0
  -- a field `x₁ φ(x₂)` maps `D` to `D`, and `p` kills its values when `φ(1) = 0`
  have F : ∀ (φ : OqSU2 K q →ₗ[K] K), φ 1 = 0 → ∀ x ∈ D, ∃ y : D, (y : OqSU2 K q) = leftInvOp q φ x ∧ p y = 0 := fun φ hφ x hx => by
    obtain ⟨t, ht⟩ := hD x hx
    refine ⟨TensorProduct.rid K D (φ.lTensor D t), ?_, ?_⟩
    · rw [← lo_eq]
      change _ = TensorProduct.rid K _ (φ.lTensor _ (Coalgebra.comul x))
      rw [← ht]
      generalize t = s
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, Submodule.coe_add, ha, hb]
      | tmul a b => simp
    · have e : ∀ s : D ⊗[K] OqSU2 K q, p (TensorProduct.rid K D (φ.lTensor D s)) = φ (TensorProduct.lid K _ (p.rTensor _ s)) :=
        fun s => by
        induction s with
        | zero => simp
        | add a b ha hb => simp only [map_add, ha, hb]
        | tmul a b => simp [mul_comm]
      rw [e, hp ⟨x, hx⟩ t ht, map_smul, hφ, smul_zero]
  have key : ∀ n (hn : n ≤ N), qSqNum q n ≠ 0 ∧ p ⟨zetaB q ^ n, hz n hn⟩ ≠ 0 := by
    intro n
    induction n with
    | zero =>
      refine fun _ => ⟨by rw [qSqNum_eq_jk, jk_one]; exact one_ne_zero, ?_⟩
      have e : (⟨zetaB q ^ 0, hz 0 (Nat.zero_le _)⟩ : D) = ⟨1, h1⟩ := Subtype.ext (pow_zero _)
      rw [e]; exact h0
    | succ k ih =>
      intro hk
      obtain ⟨i1, i2⟩ := ih (Nat.le_of_succ_le hk)
      obtain ⟨y, hy, -⟩ := F (triFun q 0 0 1) (triFun_one q 0 0 1) _ (hz (k + 1) hk)
      obtain ⟨z, hz', pz⟩ := F (triFun q 0 1 0) (triFun_one q 0 1 0) _ y.2
      have e : z = (jk (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) (k + 1) * ((q : K) * qSqNum q k)) • ⟨zetaB q ^ k,
          hz k (Nat.le_of_succ_le hk)⟩ +
          (jk (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) (k + 1) * qSqNum q (k + 1)) • ⟨zetaB q ^ (k + 1), hz (k + 1) hk⟩ := by
        refine Subtype.ext ?_
        have h := lap_zeta_pow (R := K) q k
        rw [← qSqNum_eq_jk q k, ← qSqNum_eq_jk q (k + 1)] at h
        rw [hz', hy]
        exact h
      rw [e, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at pz
      have hA := mul_ne_zero (mul_ne_zero (jk_inv_ne_zero q k i1) (mul_ne_zero q.ne_zero i1)) i2
      have hB : (jk (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) (k + 1) * qSqNum q (k + 1)) * p ⟨zetaB q ^ (k + 1), hz (k + 1) hk⟩ ≠ 0 := by
        intro h; rw [h, add_zero] at pz; exact hA pz
      exact ⟨right_ne_zero_of_mul (left_ne_zero_of_mul hB), right_ne_zero_of_mul hB⟩
  exact (key N le_rfl).1 hN

/-- **If a quantum integer `[N+1]_{q²}` vanishes, there is no left integral and no right integral with `g(1) ≠ 0`.** -/
theorem not_integral {N : ℕ} (hN : qSqNum q N = 0) (g : OqSU2 K q →ₗ[K] K) (h1 : g 1 ≠ 0) :
    ¬ (∀ x, lo g x = g x • 1) ∧ ¬ ∀ x, ro g x = g x • 1 := by
  have R : ∀ g : OqSU2 K q →ₗ[K] K, g 1 ≠ 0 → ¬ ∀ x, ro g x = g x • 1 := fun g h1 H =>
    qSqNum_ne_zero_of_fieldPlus q g h1 (fun x => by
      show g (leftInvOp q (triFun q 0 1 0) x) = 0
      rw [pair_leftInvOp, ← ro_eq, H, map_smul, triFun_one, smul_zero]) N hN
  refine ⟨fun H => R (g ∘ₗ (transpose q).toLinearMap) (by simpa using h1) fun x => ?_, R g h1⟩
  have e : (g ∘ₗ (transpose q).toLinearMap) ∘ₗ (transpose q).toLinearMap = g := LinearMap.ext fun y => by
    change g (transpose q (transpose q y)) = g y
    rw [transpose_transpose]
  obtain ⟨y, rfl⟩ : ∃ y, transpose q y = x := ⟨transpose q x, transpose_transpose q x⟩
  rw [ro_eq, leftConv_transpose, e, ← lo_eq, H, map_smul, map_one]
  exact congrArg (· • (1 : OqSU2 K q)) (LinearMap.congr_fun e y).symm

end Domain

end QOU.AlgebraicSubstrate.OqSU2.HaarRootOfUnity
