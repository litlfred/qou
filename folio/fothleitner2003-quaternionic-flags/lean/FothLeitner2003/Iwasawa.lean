import FothLeitner2003.QuaternionicMatrices
import FothLeitner2003.Bruhat
import Mathlib.Data.Real.Sqrt

/-!
# Iwasawa decomposition `GL_n(ℍ) = ℛ 𝒰 Sp(n)` by quaternionic Gram–Schmidt

Gram–Schmidt on the rows from the bottom row up, with the quaternionic inner product
`⟨x, y⟩ = ∑ x_c * star (y_c)`, which is left-ℍ-linear in `x`.
-/

namespace FothLeitner2003

open Matrix Quaternion

section GS

variable {N : Type*} [Fintype N]

/-- The quaternionic inner product `⟨x, y⟩ = ∑ x_c · conj y_c` (left-linear in `x`). -/
def ip (x y : N → ℍ[ℝ]) : ℍ[ℝ] := ∑ c, x c * star (y c)

lemma ip_star (x y : N → ℍ[ℝ]) : star (ip x y) = ip y x := by
  simp [ip, star_sum, StarMul.star_mul]

lemma ip_sub_left (x x' y : N → ℍ[ℝ]) : ip (fun c => x c - x' c) y = ip x y - ip x' y := by
  simp [ip, sub_mul, Finset.sum_sub_distrib]

lemma ip_smul_left (a : ℍ[ℝ]) (x y : N → ℍ[ℝ]) : ip (fun c => a * x c) y = a * ip x y := by
  simp [ip, mul_assoc, Finset.mul_sum]

lemma ip_zero_left (y : N → ℍ[ℝ]) : ip (fun _ => 0) y = 0 := by simp [ip]

/-- Gram–Schmidt from the bottom row, on `m` independent rows. -/
theorem gs_fin : ∀ (m : ℕ) (g : Matrix (Fin m) N ℍ[ℝ]), (∀ x : Fin m → ℍ[ℝ], x ᵥ* g = 0 → x = 0) →
    ∃ (r : Fin m → ℝ) (U : Matrix (Fin m) (Fin m) ℍ[ℝ]) (k : Matrix (Fin m) N ℍ[ℝ]),
      (∀ i, 0 < r i) ∧ U ∈ (UU : Set (Matrix (Fin m) (Fin m) ℍ[ℝ])) ∧
      (∀ i j, ip (k i) (k j) = if i = j then 1 else 0) ∧
      (∀ z : N → ℍ[ℝ], (∀ i, ip (g i) z = 0) → ∀ i, ip (k i) z = 0) ∧
      ∀ i c, g i c = (r i : ℍ[ℝ]) * ∑ j, U i j * k j c := by
  intro m
  induction m with
  | zero =>
    intro g _
    exact ⟨fun i => i.elim0, 1, fun i => i.elim0, fun i => i.elim0, one_mem_UU,
      fun i => i.elim0, fun z _ i => i.elim0, fun i => i.elim0⟩
  | succ m ih =>
    intro g hg
    classical
    set gl : N → ℍ[ℝ] := g (Fin.last m) with hgl
    set ν : ℝ := ∑ c, Quaternion.normSq (gl c) with hν
    have hν0 : 0 < ν := by
      rcases (Finset.sum_nonneg (fun c _ => Quaternion.normSq_nonneg (a := gl c))).lt_or_eq with h | h
      · exact h
      · exfalso
        have hz : ∀ c, gl c = 0 := by
          intro c
          have := (Finset.sum_eq_zero_iff_of_nonneg (fun c _ => Quaternion.normSq_nonneg (a := gl c))).mp
            h.symm c (Finset.mem_univ c)
          exact Quaternion.normSq_eq_zero.mp this
        have := hg (Pi.single (Fin.last m) 1) (by
          funext c
          simp [Matrix.vecMul, dotProduct, Pi.single_apply]
          exact hz c)
        have h1 := congrFun this (Fin.last m)
        simp at h1
    set r : ℝ := Real.sqrt ν with hr
    have hr0 : 0 < r := Real.sqrt_pos.mpr hν0
    have hrr : r * r = ν := Real.mul_self_sqrt hν0.le
    set kl : N → ℍ[ℝ] := fun c => ((r⁻¹ : ℝ) : ℍ[ℝ]) * gl c with hkl
    have hrne : (r : ℝ) ≠ 0 := hr0.ne'
    have hkl_norm : ip kl kl = 1 := by
      have h1 : ∀ c, kl c * star (kl c) = ((r⁻¹ * Quaternion.normSq (gl c) * r⁻¹ : ℝ) : ℍ[ℝ]) := by
        intro c
        simp only [hkl, StarMul.star_mul, Quaternion.star_coe]
        rw [mul_assoc, ← mul_assoc (gl c), Quaternion.self_mul_star, ← mul_assoc]
        push_cast
        rfl
      have h2 : ip kl kl = ((∑ c, r⁻¹ * Quaternion.normSq (gl c) * r⁻¹ : ℝ) : ℍ[ℝ]) := by
        simp only [ip, h1]
        exact (map_sum (algebraMap ℝ ℍ[ℝ]) _ _).symm
      rw [h2, ← Finset.sum_mul, ← Finset.mul_sum, ← hν]
      have : r⁻¹ * ν * r⁻¹ = 1 := by
        rw [← hrr]; field_simp
      rw [this]; simp
    set cvec : Fin m → ℍ[ℝ] := fun i => ip (g (Fin.castSucc i)) kl with hcvec
    set g' : Matrix (Fin m) N ℍ[ℝ] := Matrix.of fun i c => g (Fin.castSucc i) c - cvec i * kl c
      with hg'
    have hg'kl : ∀ i, ip (g' i) kl = 0 := by
      intro i
      have : g' i = fun c => g (Fin.castSucc i) c - cvec i * kl c := rfl
      rw [this, ip_sub_left, ip_smul_left, hkl_norm, mul_one]
      exact sub_self _
    have hg'ind : ∀ x : Fin m → ℍ[ℝ], x ᵥ* g' = 0 → x = 0 := by
      intro x hx
      set y : Fin (m + 1) → ℍ[ℝ] :=
        Fin.snoc (α := fun _ => ℍ[ℝ]) x (-(∑ i, x i * cvec i) * ((r⁻¹ : ℝ) : ℍ[ℝ])) with hy
      have : y = 0 := by
        apply hg
        funext c
        have hxc := congrFun hx c
        simp only [Matrix.vecMul, dotProduct, hg', of_apply, Pi.zero_apply] at hxc ⊢
        rw [Fin.sum_univ_castSucc]
        simp only [hy, Fin.snoc_castSucc, Fin.snoc_last]
        have : ∑ i, x i * g (Fin.castSucc i) c =
            ∑ i, x i * (g (Fin.castSucc i) c - cvec i * kl c) + (∑ i, x i * cvec i) * kl c := by
          rw [Finset.sum_mul, ← Finset.sum_add_distrib]
          apply Finset.sum_congr rfl
          intro i _
          rw [mul_sub, mul_assoc, sub_add_cancel]
        rw [this, hxc, zero_add]
        simp only [hkl, hgl]
        rw [mul_assoc (-(∑ i, x i * cvec i)), ← add_mul, add_neg_cancel, zero_mul]
      funext i
      have := congrFun this (Fin.castSucc i)
      simpa [hy] using this
    obtain ⟨r', U', k', hr', hU', hk'n, hk'span, hdec'⟩ := ih g' hg'ind
    have hk'kl : ∀ i, ip (k' i) kl = 0 := hk'span kl hg'kl
    -- assemble
    set k0 : Matrix (Fin (m + 1)) N ℍ[ℝ] := Matrix.of fun i c =>
      Fin.lastCases (motive := fun _ => ℍ[ℝ]) (kl c) (fun i' => k' i' c) i with hk0
    set U0 : Matrix (Fin (m + 1)) (Fin (m + 1)) ℍ[ℝ] := Matrix.of fun i j =>
      Fin.lastCases (motive := fun _ => ℍ[ℝ]) (if j = Fin.last m then 1 else 0)
        (fun i' => Fin.lastCases (motive := fun _ => ℍ[ℝ])
          ((((r' i')⁻¹ : ℝ) : ℍ[ℝ]) * cvec i') (fun j' => U' i' j') j) i with hU0
    set r0 : Fin (m + 1) → ℝ := Fin.lastCases (motive := fun _ => ℝ) r r' with hr0'
    have hk0_last : ∀ c, k0 (Fin.last m) c = kl c := by intro c; simp [hk0]
    have hk0_cs : ∀ i c, k0 (Fin.castSucc i) c = k' i c := by intro i c; simp [hk0]
    refine ⟨r0, U0, k0, ?_, ?_, ?_, ?_, ?_⟩
    · intro i
      induction i using Fin.lastCases with
      | last => simpa [hr0'] using hr0
      | cast i' => simpa [hr0'] using hr' i'
    · refine ⟨fun i => ?_, fun i j hji => ?_⟩
      · induction i using Fin.lastCases with
        | last => simp [hU0]
        | cast i' => simp [hU0, hU'.1]
      · induction i using Fin.lastCases with
        | last =>
          induction j using Fin.lastCases with
          | last => exact absurd hji (lt_irrefl _)
          | cast j' => simp [hU0, Fin.castSucc_ne_last]
        | cast i' =>
          induction j using Fin.lastCases with
          | last => exact absurd hji (not_lt.mpr (Fin.le_last _))
          | cast j' =>
            simp only [hU0, of_apply, Fin.lastCases_castSucc]
            exact hU'.2 _ _ (by simpa using hji)
    · intro i j
      have e1 : ∀ i, ip (k0 (Fin.castSucc i)) (k0 (Fin.last m)) = 0 := by
        intro i; simpa [ip, hk0_cs, hk0_last] using hk'kl i
      have e2 : ∀ i, ip (k0 (Fin.last m)) (k0 (Fin.castSucc i)) = 0 := by
        intro i
        have := congrArg star (e1 i)
        rwa [ip_star, star_zero] at this
      induction i using Fin.lastCases with
      | last =>
        induction j using Fin.lastCases with
        | last => simpa [ip, hk0_last] using hkl_norm
        | cast j' => rw [e2]; simp [(Fin.castSucc_lt_last j').ne']
      | cast i' =>
        induction j using Fin.lastCases with
        | last => rw [e1]; simp [(Fin.castSucc_lt_last i').ne]
        | cast j' =>
          have := hk'n i' j'
          simpa [ip, hk0_cs] using this
    · intro z hz i
      have hzl : ip kl z = 0 := by
        have := hz (Fin.last m)
        show ip (fun c => ((r⁻¹ : ℝ) : ℍ[ℝ]) * g (Fin.last m) c) z = 0
        rw [ip_smul_left]
        (try simp only [hgl] at this)
        rw [show ip (fun c => g (Fin.last m) c) z = ip (g (Fin.last m)) z from rfl, this, mul_zero]
      induction i using Fin.lastCases with
      | last => simpa [ip, hk0_last] using hzl
      | cast i' =>
        have hz' : ∀ j, ip (g' j) z = 0 := by
          intro j
          have : g' j = fun c => g (Fin.castSucc j) c - cvec j * kl c := rfl
          rw [this, ip_sub_left, ip_smul_left, hzl, mul_zero, hz, sub_zero]
        simpa [ip, hk0_cs] using hk'span z hz' i'
    · intro i c
      have key : ((r : ℝ) : ℍ[ℝ]) * kl c = g (Fin.last m) c := by
        simp only [hkl, hgl]
        rw [← mul_assoc, ← Quaternion.coe_mul, mul_inv_cancel₀ hrne]; simp
      induction i using Fin.lastCases with
      | last =>
        rw [Fin.sum_univ_castSucc]
        simp [hU0, hr0', hk0_last, hk0_cs, key]
      | cast i' =>
        rw [Fin.sum_univ_castSucc]
        simp only [hU0, hr0', hk0_last, hk0_cs, of_apply, Fin.lastCases_castSucc,
          Fin.lastCases_last]
        have hc : ((r' i' : ℝ) : ℍ[ℝ]) * (((r' i')⁻¹ : ℝ) : ℍ[ℝ]) = 1 := by
          rw [← Quaternion.coe_mul, mul_inv_cancel₀ (hr' i').ne']; simp
        have hd := hdec' i' c
        have hc' : ((r' i' : ℝ) : ℍ[ℝ]) * ((((r' i')⁻¹ : ℝ) : ℍ[ℝ]) * cvec i') = cvec i' := by
          rw [← mul_assoc, hc, one_mul]
        rw [mul_add, ← hd, ← mul_assoc ((r' i' : ℝ) : ℍ[ℝ]) _ (kl c), hc']
        simp only [hg', of_apply, hkl, mul_assoc, sub_add_cancel]

end GS

section Reindex

variable {n : Type*} [Fintype n] [DecidableEq n] [LinearOrder n]

/-- Gram–Schmidt for independent rows indexed by a finite linear order. -/
theorem gs_aux (G : Matrix n n ℍ[ℝ]) (hG : RowInd G) :
    ∃ (r : n → ℝ) (U k : Matrix n n ℍ[ℝ]), (∀ i, 0 < r i) ∧ U ∈ (UU : Set (Matrix n n ℍ[ℝ])) ∧
      (∀ i j, ip (k i) (k j) = if i = j then 1 else 0) ∧
      G = diagonal (fun i => (r i : ℍ[ℝ])) * U * k := by
  classical
  let e : n ≃o Fin (Fintype.card n) := (Fintype.orderIsoFinOfCardEq n rfl).symm
  let gF : Matrix (Fin (Fintype.card n)) n ℍ[ℝ] := Matrix.of fun t j => G (e.symm t) j
  have hind : ∀ x : Fin (Fintype.card n) → ℍ[ℝ], x ᵥ* gF = 0 → x = 0 := by
    intro x hx
    have : (fun i => x (e i)) = 0 := by
      apply hG
      funext j
      have := congrFun hx j
      simp only [Matrix.vecMul, dotProduct, gF, of_apply, Pi.zero_apply] at this ⊢
      rw [← this]
      exact Fintype.sum_equiv e.toEquiv _ _ (fun i => by simp)
    funext t
    have := congrFun this (e.symm t)
    simpa using this
  obtain ⟨r, U, k, hr, hU, hk, -, hdec⟩ := gs_fin _ gF hind
  refine ⟨fun i => r (e i), Matrix.of fun i j => U (e i) (e j), Matrix.of fun i c => k (e i) c,
    fun i => hr _, ⟨fun i => by simpa using hU.1 (e i), fun i j hji => ?_⟩, fun i j => ?_, ?_⟩
  · simpa using hU.2 (e i) (e j) (e.lt_iff_lt.mpr hji)
  · have := hk (e i) (e j)
    simpa [ip, e.injective.eq_iff] using this
  · refine Matrix.ext fun i c => ?_
    have h := hdec (e i) c
    simp only [gF, of_apply, OrderIso.symm_apply_apply] at h
    rw [Matrix.mul_assoc, Matrix.diagonal_mul, Matrix.mul_apply, h]
    simp only [of_apply]
    refine congrArg (fun z => ((r (e i) : ℝ) : ℍ[ℝ]) * z) ?_
    exact (Equiv.sum_comp e.toEquiv (fun j => U (e i) j * k j c)).symm

/-- `k kᴴ = 1` forces `kᴴ k = 1` over `ℍ` (finite-dimensional linear algebra over a division ring). -/
theorem star_mul_self_of_mul_star (k : Matrix n n ℍ[ℝ]) (h : k * star k = 1) :
    star k * k = 1 := by
  classical
  let f : (n → ℍ[ℝ]) →ₗ[ℍ[ℝ]] (n → ℍ[ℝ]) :=
    { toFun := fun x => x ᵥ* k
      map_add' := fun x y => by simp [Matrix.add_vecMul]
      map_smul' := fun a x => by
        funext j
        simp [Matrix.vecMul, dotProduct, Finset.mul_sum, mul_assoc] }
  have hinj : Function.Injective f := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have h1 : x = (x ᵥ* k) ᵥ* star k := by
      rw [Matrix.vecMul_vecMul, h, Matrix.vecMul_one]
    have hx' : x ᵥ* k = 0 := hx
    rw [hx', Matrix.zero_vecMul] at h1
    exact h1
  have hsurj : Function.Surjective f := LinearMap.injective_iff_surjective.mp hinj
  choose y hy using fun i => hsurj (Pi.single i 1)
  let Y : Matrix n n ℍ[ℝ] := Matrix.of y
  have hYk : Y * k = 1 := by
    refine Matrix.ext fun i j => ?_
    have h2 := congrFun (hy i) j
    change (y i ᵥ* k) j = _ at h2
    rw [Pi.single_apply] at h2
    simp only [Matrix.vecMul, dotProduct] at h2
    rw [Matrix.mul_apply, Matrix.one_apply]
    change (∑ x, y i x * k x j) = _
    rw [h2]
    rcases eq_or_ne i j with rfl | hij
    · simp
    · rw [if_neg hij, if_neg (Ne.symm hij)]
  have : Y = star k := by
    calc Y = Y * (k * star k) := by rw [h, Matrix.mul_one]
      _ = (Y * k) * star k := by rw [Matrix.mul_assoc]
      _ = star k := by rw [hYk, Matrix.one_mul]
  rw [← this]; exact hYk

end Reindex

end FothLeitner2003
