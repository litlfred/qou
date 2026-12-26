import MathlibExt.QuantumCasimir.TensorAssoc
import MathlibExt.QuantumCasimir.Simplicity

/-!
# Drinfeld's formula for the double braiding

Let `Ω` be the quantum Casimir element of `Casimir.lean`, and `θ(μ) = κ(μ, μ + 2ρ)`, where `2ρ` is the weight with all
coordinates `2`. The *twist* of a weight module is `C P_μ = θ(μ) Ω P_μ`; it commutes with the action
(`twist_comm`) and acts on a highest-weight module of weight `λ` by `θ(λ)` (`twist_highest`).

**Theorem A** (`rmat_prim`). If `x ∈ M ⊗ N` is killed by all `Δ(E_i)`, then `R x = (Ω ⊗ 1) κ⁻¹ x`.

**Theorem B** (`double_prim`, `double_highest`). If moreover `x` has weight `ν`, then `R₂₁ R x = θ(ν)⁻¹ (C ⊗ C) x`. So
`R₂₁ R` acts on the vectors of highest weight `ν` in `L(λ) ⊗ L(λ')` by `θ(λ) θ(λ') θ(ν)⁻¹`.

*Proof.* `Δ(E_i) x = 0` says `(1 ⊗ E_i) x = −(E_i ⊗ K_i) x`. Applied again and again, this moves the words in the `E_i`
in `R` from the second factor to the first, in reverse order. There they stand to the right of the words in the `F_i`, and the
sum is the one that defines `Ω`; the powers of `q` agree by `coeff_eq`. This is Theorem A. The vector `R x` is killed
by all `Δ^op(E_i)`, so Theorem A applies to it with the factors exchanged. ∎

-- Ref: [kassel1995] Kassel, "Quantum Groups", §XIV.6, §XVII.3
-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §6.1, §32.1
-/

open TensorProduct

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ}

namespace WeightPairing

variable (κ : WeightPairing q a d)

/-- `θ(μ) = κ(μ, μ + 2ρ)`. -/
def th (μ : I → ℤ) : Aˣ := κ.κ μ (μ + fun _ => 2)

omit [Fintype I] [DecidableEq I] in
lemma th_add (μ ν : I → ℤ) : κ.th (μ + ν) = κ.th μ * κ.th ν * (κ.κ μ ν * κ.κ ν μ) := by
  simp only [th, κ.add_left, κ.add_right]
  ext; push_cast; ring

omit [Fintype I] [DecidableEq I] in
lemma th_root (ha : ∀ i, a i i = 2) (μ : I → ℤ) (i : I) :
    ((κ.th (μ + root a i) : Aˣ) : A) = (κ.th μ : A) * qi q d i (2 * μ i + 4) := by
  have h0 : κ.th (root a i) = (q ^ d i) ^ (4 : ℤ) := (κ.root_left i _).trans (by
    rw [Pi.add_apply, show root a i i = 2 from ha i]; norm_num)
  rw [th_add, κ.root_left, κ.root_right, h0, qi, ← Units.val_mul, mul_assoc, ← zpow_add, ← zpow_add]
  congr 3; ring

end WeightPairing

/-! ### The powers of `q` -/

variable (q d) in
/-- The coefficient in `1 ⊗ E'_u = s_μ(u) E_u ⊗ 1` on vectors of weight `ν` killed by all `Δ(E_i)`. -/
def mvc (a : I → I → ℤ) (ν : I → ℤ) : List I → (I → ℤ) → A
  | [], _ => 1
  | j :: u, μ => -qi q d j ((ν - μ) j) * mvc a ν u (μ + root a j)

omit [Fintype I] [DecidableEq I] in
lemma mvc_perm (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ν : I → ℤ) {u w : List I} (h : u.Perm w)
    (μ : I → ℤ) : mvc q d a ν u μ = mvc q d a ν w μ := by
  induction h generalizing μ with
  | nil => rfl
  | cons j h ih => rw [mvc, mvc, ih]
  | swap i j w =>
    simp only [mvc]
    rw [add_right_comm μ (root a j), ← mul_assoc, ← mul_assoc, neg_mul_neg, neg_mul_neg]
    refine congrArg (· * _) ?_
    have h1 : ∀ i j, (ν - (μ + root a j)) i = (ν - μ) i + -a i j := fun i j => by
      simp only [Pi.sub_apply, Pi.add_apply, root]; ring
    have h2 : qi q d j (-a j i) = (qi q d i (-a i j) : A) := by
      rw [qi, qi, zpow_neg, zpow_neg, ← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul, hs]
    rw [h1, h1, qi_add, qi_add, h2]; ring
  | trans _ _ h1 h2 => rw [h1, h2]

omit [Fintype I] [DecidableEq I] in
lemma coeff_eq (κ : WeightPairing q a d) (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2)
    (ν : I → ℤ) (w : List I) (μ : I → ℤ) :
    tw q d w * (((κ.κ (μ + rt a w) (ν - (μ + rt a w)))⁻¹ : Aˣ) : A) * mvc q d a ν w μ =
      (((κ.κ μ (ν - μ))⁻¹ : Aˣ) : A) * cw q a d μ w := by
  induction w generalizing μ with
  | nil => simp [tw, mvc, cw]
  | cons j u ih =>
    have h := ih (μ + root a j)
    rw [show μ + root a j + rt a u = μ + rt a (j :: u) by rw [rt_cons]; abel, cw_add_root q hs] at h
    have e : (((κ.κ (μ + root a j) (ν - (μ + root a j)))⁻¹ : Aˣ) : A) * qi q d j ((ν - μ) j) =
        (((κ.κ μ (ν - μ))⁻¹ : Aˣ) : A) * qi q d j (μ j + 2) := by
      rw [show ν - (μ + root a j) = (ν - μ) - root a j by abel, κ.sub_right, κ.add_left, κ.root_left, Pi.add_apply,
        show root a j j = 2 from ha j, qi, qi, ← Units.val_mul, ← Units.val_mul]
      refine congrArg Units.val ?_
      rw [mul_inv_rev, mul_inv_rev, inv_inv, mul_comm (_ ^ (ν - μ) j)⁻¹, mul_assoc, inv_mul_cancel_right, mul_comm]
    rw [tw, mvc, cw]
    calc _ = dl q d j * qi q d j ((ν - μ) j) * (tw q d u *
          (((κ.κ (μ + rt a (j :: u)) (ν - (μ + rt a (j :: u))))⁻¹ : Aˣ) : A) * mvc q d a ν u (μ + root a j)) := by ring
      _ = dl q d j * ((((κ.κ (μ + root a j) (ν - (μ + root a j)))⁻¹ : Aˣ) : A) * qi q d j ((ν - μ) j)) *
          (cw q a d μ u * qi q d j (rt a u j)) := by rw [h]; ring
      _ = _ := by rw [e, show μ j + rt a u j + 2 = (μ j + 2) + rt a u j by ring, qi_add q d j (μ j + 2)]; ring

namespace QWt

variable {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂]
  {ρ : QWt q a d 𝓔₁} {σ : QWt q a d 𝓔₂} (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d)
  {V : Type*} [AddCommGroup V] [Module A V] (Φ : 𝓔₁ ⊗[A] 𝓔₂ →ₐ[A] Module.End A V)

/-- A vector of weight `ν` killed by all `Δ(E_i)`. -/
structure IsPrim (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) (Φ : 𝓔₁ ⊗[A] 𝓔₂ →ₐ[A] Module.End A V)
    (ν : I → ℤ) (x : V) : Prop where
  E : ∀ i, Φ (tE ρ σ i) x = 0
  P : Φ (tP ρ σ ν) x = x

variable {Φ} {ν : I → ℤ} {x : V} (hx : IsPrim ρ σ Φ ν x)
include hx

lemma IsPrim.left (X : 𝓔₁ ⊗[A] 𝓔₂) (μ : I → ℤ) :
    Φ (X * (ρ.P μ ⊗ₜ 1)) x = Φ (X * (ρ.P μ ⊗ₜ σ.P (ν - μ))) x := by
  have h' : (ρ.P μ ⊗ₜ[A] (1 : 𝓔₂)) * tP ρ σ ν = ρ.P μ ⊗ₜ σ.P (ν - μ) := ext_tP ρ σ fun α β => by
    rw [mul_assoc, tP_mul', Algebra.TensorProduct.tmul_mul_tmul, mul_ite, mul_zero,
      Algebra.TensorProduct.tmul_mul_tmul, one_mul, ρ.P_mul, σ.P_mul]
    by_cases h1 : μ = α
    · subst h1
      by_cases h2 : ν = μ + β
      · have h3 : ν - μ = β := by rw [h2]; abel
        rw [if_pos h2, if_pos h3, h3]
      · have h3 : ν - μ ≠ β := fun h3 => h2 (by rw [← h3]; abel)
        rw [if_neg h2, if_neg h3, tmul_zero]
    · rw [if_neg h1, zero_tmul, zero_tmul, ite_self]
  conv_lhs => rw [← hx.P]
  rw [← Module.End.mul_apply, ← map_mul, mul_assoc, h']

/-- `Δ(E_j) x = 0`, on the weight spaces. -/
lemma IsPrim.step (j : I) (μ : I → ℤ) :
    Φ (ρ.P (μ + root a j) ⊗ₜ (σ.E j * σ.P (ν - (μ + root a j)))) x =
      (-qi q d j ((ν - μ) j)) • Φ ((ρ.E j * ρ.P μ) ⊗ₜ σ.P (ν - μ)) x := by
  have h1 := hx.left (1 ⊗ₜ σ.E j) (μ + root a j)
  have h2 := hx.left (ρ.E j ⊗ₜ σ.Kz j 1) μ
  rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one] at h1
  rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, Kz_P, one_mul,
    tmul_smul, map_smul, LinearMap.smul_apply] at h2
  have h3 : (ρ.P (μ + root a j) ⊗ₜ[A] (1 : 𝓔₂)) * tE ρ σ j =
      (ρ.E j * ρ.P μ) ⊗ₜ σ.Kz j 1 + ρ.P (μ + root a j) ⊗ₜ σ.E j := by
    rw [tE, mul_add, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, one_mul,
      mul_one, ρ.E_P]
  have h4 : Φ _ x = Φ _ x := congrArg (Φ · x) h3
  rw [map_mul, Module.End.mul_apply, hx.E, map_zero, map_add, LinearMap.add_apply, h1, h2] at h4
  rw [neg_smul]
  exact eq_neg_of_add_eq_zero_right h4.symm

/-- `1 ⊗ E'_y = s_μ(w) E_y ⊗ 1` on `x`, for `y` of the class of `w`. -/
lemma IsPrim.move (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (w : List I) (μ : I → ℤ) {y : List I →₀ A}
    (hy : y ∈ G A w) :
    Φ (ρ.P (μ + rt a w) ⊗ₜ (σ.eu y * σ.P (ν - (μ + rt a w)))) x =
      mvc q d a ν w μ • Φ ((ρ.toPre.ew y * ρ.P μ) ⊗ₜ σ.P (ν - μ)) x := by
  have key : ∀ (u : List I) (μ : I → ℤ), Φ (ρ.P (μ + rt a u) ⊗ₜ (σ.eu (wd A u) * σ.P (ν - (μ + rt a u)))) x =
      mvc q d a ν u μ • Φ ((ρ.toPre.ew (wd A u) * ρ.P μ) ⊗ₜ σ.P (ν - μ)) x := by
    intro u
    induction u with
    | nil => intro μ; simp [mvc, eu, QPre.fw_wd, QPre.ew_wd]
    | cons j u ih =>
      intro μ
      have h1 := congrArg (Φ (1 ⊗ₜ σ.E j)) (ih (μ + root a j))
      rw [map_smul, ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul,
        Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, one_mul,
        show μ + root a j + rt a u = μ + rt a (j :: u) by rw [rt_cons]; abel, ← mul_assoc] at h1
      have h2 : σ.eu (wd A (j :: u)) = σ.E j * σ.eu (wd A u) := by
        rw [← cons_wd]; exact σ.toPre.flip.fw_cons j _
      have h3 : ρ.toPre.ew (wd A (j :: u)) = ρ.toPre.ew (wd A u) * ρ.E j := by
        rw [← cons_wd]; exact ρ.toPre.ew_cons j _
      rw [h2, h1, h3, mvc]
      have h4 := congrArg (Φ (ρ.toPre.ew (wd A u) ⊗ₜ 1)) (hx.step j μ)
      rw [map_smul, ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul,
        Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, one_mul, ← mul_assoc] at h4
      rw [h4, smul_smul, mul_comm]
  let f : (List I →₀ A) →ₗ[A] V := LinearMap.applyₗ x ∘ₗ Φ.toLinearMap ∘ₗ
    TensorProduct.mk A 𝓔₁ 𝓔₂ (ρ.P (μ + rt a w)) ∘ₗ LinearMap.mulRight A (σ.P (ν - (μ + rt a w))) ∘ₗ σ.toPre.flip.fw
  let g : (List I →₀ A) →ₗ[A] V := mvc q d a ν w μ • (LinearMap.applyₗ x ∘ₗ Φ.toLinearMap ∘ₗ
    (TensorProduct.mk A 𝓔₁ 𝓔₂).flip (σ.P (ν - μ)) ∘ₗ LinearMap.mulRight A (ρ.P μ) ∘ₗ ρ.toPre.ew)
  refine eq_of_words (f := f) (g := g) (fun u hu => ?_) hy
  have h := key u μ
  rw [rt_perm a hu, mvc_perm hs ν hu] at h
  exact h

omit hx in
lemma kap_P_left (μ : I → ℤ) : (ρ.P μ ⊗ₜ 1) * kap ρ σ κ = kap ρ σ κ * (ρ.P μ ⊗ₜ 1) := ext_tP ρ σ fun α β => by
  rw [mul_assoc, mul_assoc, kap_P, mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, one_mul, ρ.P_mul]
  split_ifs with h
  · rw [h, kap_P]
  · rw [zero_tmul, mul_zero, smul_zero]

/-- **Theorem A**: `R x = (Ω ⊗ 1) κ⁻¹ x`. -/
theorem rmat_prim (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2) (N : ℕ) :
    Φ (rmat ρ σ D κ N) x = Φ ((ρ.toPre.omega D N ⊗ₜ 1) * kap ρ σ κ) x := by
  have hr : Φ ((ρ.toPre.omega D N ⊗ₜ 1) * kap ρ σ κ) x = ∑ μ ∈ ρ.S, ∑ n ∈ Finset.range N, ∑ w ∈ words I n,
      ((((κ.κ μ (ν - μ))⁻¹ : Aˣ) : A) * cw q a d μ w) •
        Φ ((ρ.fw (wd A w) * ρ.toPre.ew (D.b w) * ρ.P μ) ⊗ₜ σ.P (ν - μ)) x := by
    conv_lhs => rw [← hx.P]
    rw [← Module.End.mul_apply, ← map_mul, tP, Finset.mul_sum, map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun μ _ => ?_
    rw [mul_assoc, kap_P, mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, one_mul,
      show ρ.toPre.omega D N * ρ.P μ = _ from ρ.toPre.omega_P D N μ, sum_tmul, map_smul, map_sum,
      LinearMap.smul_apply, LinearMap.sum_apply, Finset.smul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [QPre.layer, sum_tmul, map_sum, LinearMap.sum_apply, Finset.smul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [← smul_tmul', map_smul, LinearMap.smul_apply, smul_smul]; rfl
  have hl : ∀ μ, Φ ((ρ.P μ ⊗ₜ 1) * rmat ρ σ D κ N) x = ∑ n ∈ Finset.range N, ∑ w ∈ words I n,
      ((((κ.κ μ (ν - μ))⁻¹ : Aˣ) : A) * cw q a d μ w) •
        Φ ((ρ.fw (wd A w) * ρ.toPre.ew (D.b w) * ρ.P μ) ⊗ₜ σ.P (ν - μ)) x := fun μ => by
    rw [rmat, theta, Finset.sum_mul, Finset.mul_sum, map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [thetaL, Finset.sum_mul, Finset.mul_sum, map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun w _ => ?_
    have h1 : ρ.P μ * ρ.fw (wd A w) = ρ.fw (wd A w) * ρ.P (μ + rt a w) := by
      have h := ρ.toPre.fw_P (wd_mem (A := A) (.refl w)) (μ + rt a w)
      rw [add_sub_cancel_right] at h
      exact h.symm
    have h2 : (ρ.P μ ⊗ₜ[A] (1 : 𝓔₂)) * (tw q d w • (ρ.fw (wd A w) ⊗ₜ[A] σ.eu (D.b w)) * kap ρ σ κ) =
        tw q d w • ((ρ.fw (wd A w) ⊗ₜ σ.eu (D.b w)) * kap ρ σ κ * (ρ.P (μ + rt a w) ⊗ₜ 1)) := by
      rw [smul_mul_assoc, mul_smul_comm, mul_assoc _ (kap ρ σ κ), ← kap_P_left, ← mul_assoc, ← mul_assoc,
        Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, h1]
    have h3 := congrArg (Φ (ρ.fw (wd A w) ⊗ₜ 1)) (hx.move hs w μ (D.mem w))
    rw [map_smul, ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul,
      Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, one_mul, ← mul_assoc] at h3
    rw [h2, map_smul, LinearMap.smul_apply, hx.left, mul_assoc, kap_P, mul_smul_comm,
      Algebra.TensorProduct.tmul_mul_tmul, map_smul, LinearMap.smul_apply, h3, smul_smul, smul_smul,
      coeff_eq κ hs ha]
  rw [hr, ← Finset.sum_congr rfl fun μ _ => hl μ, ← LinearMap.sum_apply, ← map_sum, ← Finset.sum_mul, ← sum_tmul,
    ρ.P_sum]
  exact congrArg (Φ · x) (one_mul _).symm

/-- `R x` is a vector of weight `ν` killed by all `Δ^op(E_i)`. -/
lemma IsPrim.rmat {N : ℕ} (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2)
    (hδ : ∀ i, IsUnit (dl (A := A) q d i)) (hρ : ρ.toPre.Kills N) (hσ : σ.toPre.flip.Kills N) :
    IsPrim σ ρ (Φ.comp (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁).toAlgHom) ν (Φ (rmat ρ σ D κ N) x) where
  E i := by
    change Φ (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (tE σ ρ i)) _ = 0
    rw [← Module.End.mul_apply, ← map_mul, ← rmat_E D κ hρ hσ hs ha hδ, map_mul, Module.End.mul_apply, hx.E, map_zero]
  P := by
    change Φ (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (tP σ ρ ν)) _ = _
    rw [comm_tP, ← Module.End.mul_apply, ← map_mul, (rmat_P D κ N ν).eq, map_mul, Module.End.mul_apply, hx.P]

/-! ### The twist -/

omit hx

/-- **The twist** `C`: `C P_μ = θ(μ) Ω P_μ`. -/
noncomputable def twist (ρ : QWt q a d 𝓔₁) (N : ℕ) : 𝓔₁ :=
  ∑ μ ∈ ρ.S, ((κ.th μ : Aˣ) : A) • (ρ.toPre.omega D N * ρ.P μ)

lemma twist_P (N : ℕ) (μ : I → ℤ) : twist D κ ρ N * ρ.P μ = ((κ.th μ : Aˣ) : A) • (ρ.toPre.omega D N * ρ.P μ) := by
  have h : twist D κ ρ N * ρ.P μ = ρ.toPre.omega D N * ((∑ ν ∈ ρ.S, ((κ.th ν : Aˣ) : A) • ρ.P ν) * ρ.P μ) := by
    rw [twist, ← mul_assoc, Finset.mul_sum]
    simp only [mul_smul_comm]
  have h2 : (∑ ν ∈ ρ.S, ((κ.th ν : Aˣ) : A) • ρ.P ν) * ρ.P μ = ((κ.th μ : Aˣ) : A) • ρ.P μ := by
    have h3 : ∀ ν, ((κ.th ν : Aˣ) : A) • ρ.P ν * ρ.P μ = ((κ.th μ : Aˣ) : A) • (ρ.P ν * ρ.P μ) := fun ν => by
      rw [smul_mul_assoc, ρ.P_mul]
      split_ifs with h
      · rw [h]
      · rw [smul_zero, smul_zero]
    rw [Finset.sum_mul, Finset.sum_congr rfl fun ν _ => h3 ν, ← Finset.smul_sum, ← Finset.sum_mul, ρ.P_sum, one_mul]
  rw [h, h2, mul_smul_comm]

/-- **The twist commutes with the quantum group.** -/
theorem twist_comm {N : ℕ} (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2)
    (hδ : ∀ i, IsUnit (dl (A := A) q d i)) (hF : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.toPre.fw x = 0)
    (hE : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.toPre.ew x = 0)
    (hN : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.toPre.fw x = 0 ∧ ρ.toPre.ew x = 0) : ρ.Comm (twist D κ ρ N) where
  E i := ρ.ext_right fun μ => by
    have h := ρ.toPre.E_omega hs D hF hE ha (fun n hn x hx => (hN n hn x hx).2) hδ i μ
    change ρ.E i * (ρ.toPre.omega D N * ρ.P μ) = _ • (ρ.toPre.omega D N * (ρ.E i * ρ.P μ)) at h
    rw [mul_assoc, mul_assoc, twist_P, mul_smul_comm, h, ρ.E_P, ← mul_assoc, twist_P, κ.th_root ha, smul_smul,
      smul_mul_assoc, mul_assoc]
  F i := ρ.ext_right fun μ => by
    have h := ρ.toPre.omega_F hs D hF hE ha (fun n hn x hx => (hN n hn x hx).1) hδ i μ
    change ρ.toPre.omega D N * (ρ.F i * ρ.P μ) = _ • (ρ.F i * (ρ.toPre.omega D N * ρ.P μ)) at h
    have h1 : ((κ.th μ : Aˣ) : A) = (κ.th (μ - root a i) : A) * qi q d i (2 * μ i) := by
      have h2 := κ.th_root ha (μ - root a i) i
      rw [sub_add_cancel, Pi.sub_apply, show root a i i = 2 from ha i] at h2
      rw [h2, show 2 * (μ i - 2) + 4 = 2 * μ i by ring]
    rw [mul_assoc, mul_assoc, twist_P, mul_smul_comm, ρ.F_P, ← mul_assoc, twist_P, smul_mul_assoc, mul_assoc,
      ← ρ.F_P, h, smul_smul, h1]
  P μ := ρ.ext_right fun ν => by
    have h := ρ.toPre.P_omega hs D hF hE (N := N) μ
    change ρ.P μ * ρ.toPre.omega D N = ρ.toPre.omega D N * ρ.P μ at h
    rw [mul_assoc, mul_assoc, twist_P, mul_smul_comm, ← mul_assoc (ρ.P μ), h, mul_assoc, ρ.P_mul]
    split_ifs with h1
    · rw [twist_P, h1]
    · rw [mul_zero, mul_zero, smul_zero]

/-- **Theorem B**: `R₂₁ R x = θ(ν)⁻¹ (C ⊗ C) x`. -/
theorem double_prim {N : ℕ} (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2)
    (hδ : ∀ i, IsUnit (dl (A := A) q d i)) (hρ : ρ.toPre.Kills N) (hσ : σ.toPre.flip.Kills N)
    (hE : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.toPre.ew x = 0) (hx : IsPrim ρ σ Φ ν x) :
    Φ (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (QWt.rmat σ ρ D κ N) * QWt.rmat ρ σ D κ N) x =
      (((κ.th ν)⁻¹ : Aˣ) : A) • Φ (twist D κ ρ N ⊗ₜ twist D κ σ N) x := by
  have h1 := rmat_prim D κ (hx.rmat D κ hs ha hδ hρ hσ) hs ha N
  change Φ (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (QWt.rmat σ ρ D κ N)) _ =
    Φ (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ ((σ.toPre.omega D N ⊗ₜ 1) * kap σ ρ κ)) _ at h1
  rw [map_mul, Module.End.mul_apply, h1, rmat_prim D κ hx hs ha, ← Module.End.mul_apply, ← map_mul, ← LinearMap.smul_apply,
    ← map_smul]
  conv_lhs => rw [← hx.P]
  conv_rhs => rw [← hx.P]
  rw [← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul]
  refine congrArg (Φ · x) ?_
  rw [tP, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun μ _ => ?_
  have h2 : Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (kap σ ρ κ) * (ρ.P μ ⊗ₜ σ.P (ν - μ)) =
      (((κ.κ (ν - μ) μ)⁻¹ : Aˣ) : A) • (ρ.P μ ⊗ₜ σ.P (ν - μ)) := by
    have h := congrArg (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁) (kap_P σ ρ κ (ν - μ) μ)
    rwa [map_mul, map_smul, Algebra.TensorProduct.comm_tmul] at h
  have h3 : ρ.P μ * ρ.toPre.omega D N = ρ.toPre.omega D N * ρ.P μ := ρ.toPre.P_omega hs D hρ.rad hE μ
  have h4 : (ρ.toPre.omega D N * ρ.P μ) ⊗ₜ[A] σ.P (ν - μ) = (ρ.P μ ⊗ₜ σ.P (ν - μ)) * (ρ.toPre.omega D N ⊗ₜ 1) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, h3]
  have h5 : κ.th ν = κ.th μ * κ.th (ν - μ) * (κ.κ μ (ν - μ) * κ.κ (ν - μ) μ) := by
    rw [← κ.th_add, add_sub_cancel]
  rw [map_mul, Algebra.TensorProduct.comm_tmul, mul_assoc, mul_assoc (ρ.toPre.omega D N ⊗ₜ[A] (1 : 𝓔₂)), kap_P, mul_smul_comm,
    Algebra.TensorProduct.tmul_mul_tmul, one_mul, h4, mul_smul_comm, mul_assoc, ← mul_assoc _ (ρ.P μ ⊗ₜ[A] _), h2,
    smul_mul_assoc, ← h4, mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, one_mul, smul_mul_assoc,
    Algebra.TensorProduct.tmul_mul_tmul, twist_P, twist_P, smul_tmul_smul, smul_smul, smul_smul, h5]
  refine congrArg (· • _) ?_
  rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul]
  refine congrArg Units.val ?_
  rw [mul_inv_rev (κ.th μ * κ.th (ν - μ)), inv_mul_cancel_right, mul_inv]

/-! ### Highest-weight modules -/

section Modules

variable {M M' : Type*} [AddCommGroup M] [Module A M] [AddCommGroup M'] [Module A M']
  {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A M')}

/-- What acts by `0` on a weight module, for words of length `≥ N`. -/
structure Bounded (ρ : QWt q a d 𝓔₁) (N : ℕ) : Prop where
  kills : ρ.toPre.Kills N
  kills_flip : ρ.toPre.flip.Kills N
  rad : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.toPre.ew x = 0
  nil : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.toPre.ew x = 0

lemma Good.exists_bounded (h : Good A q a d) (ρ : QWt q a d 𝓔₁) : ∃ N, ∀ n, N ≤ n → ρ.Bounded n := by
  obtain ⟨ht, hht⟩ := h.fin.exists_ht
  obtain ⟨N, hN⟩ := ρ.toPre.exists_bound hht
  obtain ⟨N', hN'⟩ := h.exists_kills ρ
  refine ⟨max N N', fun n hn => ⟨(hN' n (by omega)).1, (hN' n (by omega)).2, ?_, fun m hm x hx =>
    (hN m (by omega) x hx).2⟩⟩
  exact ρ.toPre.ew_eq_zero h.fin.symm h.fin.diag h.int h.del h.fin.exists_pos (N := N)
    (fun n hn x hx => (hN n hn x hx).2) fun n hn x hx => (hN n hn x hx).1

/-- **The twist of a highest-weight module of weight `λ` is `θ(λ)`.** -/
theorem twist_highest (h : Good A q a d) {N : ℕ} (hN : ρ.Bounded (N + 1)) {lam : I → ℤ} {v : M}
    (hv : ρ.IsHighest lam v) : twist D κ ρ (N + 1) = ((κ.th lam : Aˣ) : A) • (1 : Module.End A M) := by
  have hc := twist_comm (ρ := ρ) D κ h.fin.symm h.fin.diag h.del hN.kills.rad hN.rad
    fun n hn x hx => ⟨hN.kills.nil n hn x hx, hN.nil n hn x hx⟩
  refine LinearMap.ext_on_range hv.span fun l => ?_
  induction l with
  | nil =>
    change twist D κ ρ (N + 1) v = ((κ.th lam : Aˣ) : A) • v
    conv_lhs => rw [← hv.P_v]
    rw [← Module.End.mul_apply, twist_P, LinearMap.smul_apply, Module.End.mul_apply, hv.P_v,
      show ρ.toPre.omega D (N + 1) v = v from ρ.omega_prim D N hv.P_v hv.E_v]
  | cons i l ih =>
    change twist D κ ρ (N + 1) (ρ.F i (ρ.word v l)) = ((κ.th lam : Aˣ) : A) • ρ.F i (ρ.word v l)
    rw [← Module.End.mul_apply, (hc.F i).eq, Module.End.mul_apply, ih, LinearMap.smul_apply, map_smul]; rfl

/-- **Drinfeld's formula**: on the vectors of highest weight `ν` in `M ⊗ M'`, where `M` and `M'` have highest weights `λ`
and `λ'`, the double braiding is `θ(λ) θ(λ') θ(ν)⁻¹`. -/
theorem double_highest (h : Good A q a d) {N : ℕ} (hρ : ρ.Bounded (N + 1)) (hσ : σ.Bounded (N + 1))
    {lam lam' ν : I → ℤ} {v : M} {v' : M'} (hv : ρ.IsHighest lam v) (hv' : σ.IsHighest lam' v') {x : M ⊗[A] M'}
    (hx : x ∈ (ρ.tensorOf σ h.fin.symm (h.serre ρ σ)).prim ν) :
    QWt.eT M M' (Algebra.TensorProduct.comm A _ _ (QWt.rmat σ ρ D κ (N + 1)) * QWt.rmat ρ σ D κ (N + 1)) x =
      ((κ.th lam * κ.th lam' * (κ.th ν)⁻¹ : Aˣ) : A) • x := by
  rw [mem_prim] at hx
  have h1 := double_prim (Φ := QWt.eT M M') D κ h.fin.symm h.fin.diag h.del hρ.kills hσ.kills_flip hρ.rad
    (ν := ν) (x := x) ⟨hx.2, hx.1⟩
  rw [h1, twist_highest D κ h hρ hv, twist_highest D κ h hσ hv', smul_tmul_smul, map_smul, LinearMap.smul_apply,
    smul_smul, ← Units.val_mul, ← Units.val_mul, mul_comm (κ.th ν)⁻¹]
  exact congrArg _ (LinearMap.congr_fun (TensorProduct.map_id (R := A) (M := M) (N := M')) x)

end Modules

end QWt

end QuantumWeight
