import MathlibExt.PBWCrystal.Tools
import MathlibExt.UqMinusA2PBW
import MathlibExt.QuantumWeightReducibility

/-!
# The anti-automorphism `σ` of `U_q^-`

For every symmetrizable Cartan matrix there is one anti-automorphism `σ` of `U_q^-` that fixes every `F_i`.
It exists because the quantum binomials are symmetric, so the Serre element read backwards is `±` itself.
It is an involution (`sig_sig`) and keeps divided powers (`sig_dp`).

-- Ref: Lusztig, *Introduction to quantum groups*, 1.2.12
-/

namespace QuantumWeight.PBWCrystal

open UqMinus

variable {I : Type*} (C : SymmCartan I) {K : Type*} [CommRing K] (q : Kˣ)

/-- The Serre element read backwards. -/
theorem serre_op {A : Type*} [Ring A] [Algebra K A] (p : Kˣ) (n : ℕ) (x y : A) :
    (serre p n (MulOpposite.op x) (MulOpposite.op y)).unop = (-1 : K) ^ n • serre p n x y := by
  simp only [serre, Finset.smul_sum]
  rw [Finset.unop_sum, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun r hr => ?_
  have hr' : r ≤ n := by rw [Finset.mem_range] at hr; omega
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hr'
  have e1 : r + m + 1 - 1 - r = m := by omega
  have e2 : r + m - m = r := by omega
  have e3 : r + m - r = m := by omega
  rw [e1, e2, e3, qBinom_symm p (r + m) m r (by omega), smul_smul]
  simp only [MulOpposite.unop_smul, MulOpposite.unop_mul,
    MulOpposite.unop_pow, MulOpposite.unop_op, ← mul_assoc]
  congr 2
  have : (-1 : K) ^ r * (-1) ^ r = 1 := by rw [← mul_pow]; simp
  rw [pow_add]; linear_combination (-(-1 : K) ^ m) * this

/-- `σ`, as a map to the opposite algebra. -/
noncomputable def sigOp : UqMinus C q →ₐ[K] (UqMinus C q)ᵐᵒᵖ :=
  UqMinus.lift C q (fun i => MulOpposite.op (F C q i)) fun i j h => by
    apply MulOpposite.unop_injective
    have := UqMinus.serre C q h
    rw [serreElt] at this
    rw [serreElt, serre_op, this, smul_zero, MulOpposite.unop_zero]

/-- **The anti-automorphism `σ`** of `U_q^-` with `σ(F_i) = F_i`, as a linear map. -/
noncomputable def sig : UqMinus C q →ₗ[K] UqMinus C q :=
  (MulOpposite.opLinearEquiv K).symm.toLinearMap ∘ₗ (sigOp C q).toLinearMap

theorem sig_apply (x : UqMinus C q) : sig C q x = (sigOp C q x).unop := rfl
theorem sig_mul (x y : UqMinus C q) : sig C q (x * y) = sig C q y * sig C q x := by
  simp [sig_apply]
@[simp] theorem sig_one : sig C q 1 = 1 := by simp [sig_apply]
@[simp] theorem sig_F (i : I) : sig C q (F C q i) = F C q i := by simp [sig_apply, sigOp]
theorem sig_dp (p : Kˣ) (x : UqMinus C q) (n : ℕ) : sig C q (dp p x n) = dp p (sig C q x) n := by
  rw [sig_apply, dp_op]; rfl

@[simp] theorem sig_sig (x : UqMinus C q) : sig C q (sig C q x) = x := by
  have : sig C q ∘ₗ sig C q = LinearMap.id := by
    refine linear_ext C q (by simp) fun i x hx => ?_
    simp only [LinearMap.comp_apply, LinearMap.id_apply] at hx ⊢
    rw [sig_mul, sig_mul, hx, sig_F, sig_F]
  exact LinearMap.congr_fun this x

/-- If `B` is a basis with coordinates `co`, then `σ ∘ B` is a basis with coordinates `co ∘ σ`. -/
theorem Coords.sig {ι : Type*} [DecidableEq ι] {B B' : ι → UqMinus C q}
    {co : UqMinus C q →ₗ[K] ι → K} (h : Coords B co) (hB : ∀ c, PBWCrystal.sig C q (B c) = B' c) :
    Coords B' (co ∘ₗ PBWCrystal.sig C q) where
  co_B c := by rw [LinearMap.comp_apply, ← hB, sig_sig, h.co_B]
  spans := by
    have h1 : Set.range B' = PBWCrystal.sig C q '' Set.range B := by
      rw [← Set.range_comp]; exact congrArg _ (funext fun c => (hB c).symm)
    rw [h1, ← Submodule.map_span, h.spans, Submodule.map_top, LinearMap.range_eq_top]
    exact fun x => ⟨PBWCrystal.sig C q x, sig_sig C q x⟩

/-- A leading term of `σ(θ)` for `B` is a leading term of `θ` for `B' = σ ∘ B`. -/
theorem Lead.sig {ι W : Type*} {B B' : ι → UqMinus C q} {wt : ι → W} {S : Subring K}
    (hB : ∀ c, PBWCrystal.sig C q (B c) = B' c) {θ : UqMinus C q} {c : ι}
    (h : Lead S q B wt (PBWCrystal.sig C q θ) c) : Lead S q B' wt θ c := by
  obtain ⟨z, hz, h⟩ := h
  refine ⟨PBWCrystal.sig C q z, ?_, ?_⟩
  · refine map_span (PBWCrystal.sig C q) ?_ z hz
    rintro _ ⟨d, hd, rfl⟩
    rw [hB]; exact Submodule.subset_span ⟨d, hd, rfl⟩
  · rw [← sig_sig C q θ, h, map_add, map_smul, hB]

/-! ### The Serre elements on `U × U`

`X = bos χ δ x` is the operator `(a, b) ↦ (χ x a + δ b, x b)`. The four lemmas check the Serre relations of length
two and three for these operators, with the `δ` at the first or at the second letter. -/

section Bos

variable {U : Type*} [Ring U] [Algebra K U] {q} {x y : U}

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

theorem serre_three {A : Type*} [Ring A] [Algebra K A] (p : Kˣ) (x y : A) :
    serre p 3 x y = x * x * x * y - ((p : K) ^ 2 + 1 + ((p⁻¹ : Kˣ) : K) ^ 2) • (x * x * y * x)
      + ((p : K) ^ 2 + 1 + ((p⁻¹ : Kˣ) : K) ^ 2) • (x * y * (x * x)) - y * (x * x * x) := by
  have h := qp p
  have h0 : qBinom p 3 0 = 1 := rfl
  have h3 : qBinom p 3 3 = 1 := by simp [qBinom]
  have h1 : qBinom p 3 1 = (p : K) ^ 2 + 1 + ((p⁻¹ : Kˣ) : K) ^ 2 := by
    simp [qBinom]; linear_combination h
  have h2 : qBinom p 3 2 = (p : K) ^ 2 + 1 + ((p⁻¹ : Kˣ) : K) ^ 2 := by
    simp [qBinom]; linear_combination h
  simp only [serre, Finset.sum_range_succ, Finset.sum_range_zero, h0, h1, h2, h3, pow_succ, pow_zero,
    mul_assoc, one_mul, mul_one, zero_add, Nat.sub_zero, Nat.sub_self, Nat.reduceSub]
  module

theorem serre_two_bos_left (h : serre q 2 x y = 0) :
    serre q 2 (bos (𝐩 ^ 2) 1 x) (bos 𝐪 0 y) = 0 := by
  rw [serre_two] at h ⊢
  have hq := qp q
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hu := congrArg (· * u) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hu
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      bos_apply, LinearMap.zero_apply, Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero,
      mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
    linear_combination (norm := module) (𝐩 ^ 4 * 𝐪) • hu
      - (1 + 𝐩 * 𝐪 + 𝐩 ^ 2) • (hq • (x * (y * v))) + 𝐩 • (hq • (y * (x * v)))
  · have hv := congrArg (· * v) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hv
    simpa only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.mul_apply, bos_apply, LinearMap.zero_apply, Prod.snd_add, Prod.snd_sub,
      Prod.smul_snd, Prod.snd_zero] using hv

theorem serre_two_bos_right (h : serre q 2 x y = 0) (c : K) :
    serre q 2 (bos 𝐪 0 x) (bos c 1 y) = 0 := by
  rw [serre_two] at h ⊢
  have hq := qp q
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hu := congrArg (· * u) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hu
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      bos_apply, LinearMap.zero_apply, Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero,
      mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
    linear_combination (norm := module) (c * 𝐪 ^ 2) • hu - hq • (x * (x * v))
  · have hv := congrArg (· * v) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hv
    simpa only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.mul_apply, bos_apply, LinearMap.zero_apply, Prod.snd_add, Prod.snd_sub,
      Prod.smul_snd, Prod.snd_zero] using hv

theorem serre_three_bos_left (h : serre q 3 x y = 0) :
    serre q 3 (bos (𝐩 ^ 2) 1 x) (bos (𝐪 ^ 2) 0 y) = 0 := by
  rw [serre_three] at h ⊢
  have hq := qp q
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hu := congrArg (· * u) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hu
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      bos_apply, LinearMap.zero_apply, Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero,
      mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
    have h2 : 𝐪 ^ 2 * 𝐩 ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    linear_combination (norm := module) (𝐩 ^ 6 * 𝐪 ^ 2) • hu
      - ((𝐪 ^ 2 + 1 + 𝐩 ^ 2) * 𝐩 ^ 2 + 1) • (h2 • (x * (x * (y * v))))
      + ((𝐪 ^ 2 + 1 + 𝐩 ^ 2) * (1 + 𝐩 ^ 2)) • (h2 • (x * (y * (x * v))))
      - (1 + 𝐩 ^ 2) • (h2 • (y * (x * (x * v))))
  · have hv := congrArg (· * v) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hv
    simpa only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.mul_apply, bos_apply, LinearMap.zero_apply, Prod.snd_add, Prod.snd_sub,
      Prod.smul_snd, Prod.snd_zero] using hv

theorem serre_three_bos_right (h : serre q 3 x y = 0) (c : K) :
    serre q 3 (bos (𝐪 ^ 2) 0 x) (bos c 1 y) = 0 := by
  rw [serre_three] at h ⊢
  have hq := qp q
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hu := congrArg (· * u) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hu
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      bos_apply, LinearMap.zero_apply, Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero,
      mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
    have h2 : 𝐪 ^ 2 * 𝐩 ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    linear_combination (norm := module) (c * 𝐪 ^ 6) • hu
      + (1 - 𝐪 ^ 2) • (h2 • (x * (x * (x * v))))
  · have hv := congrArg (· * v) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hv
    simpa only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.mul_apply, bos_apply, LinearMap.zero_apply, Prod.snd_add, Prod.snd_sub,
      Prod.smul_snd, Prod.snd_zero] using hv

end Bos

end QuantumWeight.PBWCrystal
