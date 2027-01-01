import CompactQuantumMetrics.OqSU2BraidedPairing
import CompactQuantumMetrics.OqSU2FundamentalObject
import CompactQuantumMetrics.OqSU2QuantumUniverse
import QOU.Core.QuantumUniverseThreeAxioms

set_option backward.isDefEq.respectTransparency false

/-!
# The Haar pairing of `O_q(SU(2))` and the time operator

Let `T` be the balancing twist on `A = O_q(SU(2))` with its adjoint coaction, and let `h` be a normalised
bi-invariant functional. The pairing `a ⊗ b ↦ h(a ·̲ b)` satisfies

* `haar_time_selfAdjoint`: `h(T a ·̲ b) = h(a ·̲ T b)`;
* `haar_time_exchange`: exchanging the two factors by the braiding costs one turn of `T`.

So the comodules of `O_q(SU(2))` are a quantum universe with a chosen frame (`threeAxiomUniverse`); the frame is universal by
`OqSU2UniversalFrame.lean`.

Both rest on `twist_antipode`: the balancing functional is invariant under the antipode. The second also
uses `haar_exchange`, the rule `h(b a₁) r(a₃, S(a₂)) = r(a₁, S(a₂)) h(a₃ b)` for the unbraided product.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995, chapter 9
[majid1995].
-/

set_option autoImplicit false

open TensorProduct Coproduct DualQuasiBialgebra CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)
local notation "A" => SU2 s
local notation "r" => rF s
local notation "S" => aS s

theorem sum_ord₇' {α β γ δ₁ ε M : Type*} [AddCommMonoid M] [Fintype α] [Fintype β] [Fintype γ] [Fintype δ₁] [Fintype ε]
    (F : α → β → γ → δ₁ → ε → M) :
    ∑ c, ∑ d, ∑ x, ∑ l, ∑ y, F c d x l y = ∑ y, ∑ l, ∑ d, ∑ c, ∑ x, F c d x l y := by
  simp only [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv ⟨fun x => (x.2.2.2.2, x.2.2.2.1, x.2.1, x.1, x.2.2.1),
    fun x => (x.2.2.2.1, x.2.2.1, x.2.2.2.2, x.2.1, x.1), fun _ => rfl, fun _ => rfl⟩ _ _ fun _ => rfl

/-! ### The balancing functional and the antipode -/

/-- The balancing functional. -/
noncomputable def thetaF : Functional R A := (balancing s).θ.1

section Coefficients

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem thetaF_mul (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    thetaF s (C i j * D k l) = ∑ p, ∑ m, (thetaF s (C i p) * thetaF s (D k m)) *
      ∑ a, ∑ b, r (D m b) (C p a) * r (C a j) (D b l) := by
  have h := congrArg (fun f : Functional R (A ⊗[R] A) => f (C i j ⊗ₜ D k l)) (balancing s).mul
  refine h.trans ((conv_corep hC hD _ _ i j k l).trans ?_)
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
  exact congrArg₂ (· * ·) (drop_corep hC hD _ _ i p k m) (conv_corep hC hD _ _ p j m l)

theorem antipode_mul' (x y : A) : S (x * y) = S y * S x := antipode_mul (s ^ 2) x y

theorem r_antipode_antipode' (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    r (S (C i j)) (S (D k l)) = r (C i j) (D k l) := r_antipode_antipode hC hD i j k l

/-- The multiplication rule of the balancing functional holds for its composite with the antipode. -/
theorem thetaF_antipode_mul (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    thetaF s (S (C i j * D k l)) = ∑ p, ∑ m, (thetaF s (S (C p j)) * thetaF s (S (D m l))) *
      ∑ a, ∑ b, r (D k b) (C i a) * r (C a p) (D b m) := by
  rw [antipode_mul']
  refine (thetaF_mul (C := fun i j => S (D j i)) (D := fun i j => S (C j i)) (isCorep_antipode hD)
    (isCorep_antipode hC) l k j i).trans ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
  rw [mul_comm (thetaF s (S (D m l)))]
  refine congrArg _ ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [r_antipode_antipode' hC hD, r_antipode_antipode' hD hC, mul_comm]

end Coefficients

theorem thetaF_central (a : A) : actL (thetaF s) a = actR (thetaF s) a := (balancing s).central a

section Coefficients

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

/-- The balancing functional acts on a corepresentation by a map of corepresentations. -/
theorem thetaF_comm (hC : Corep C) (i j : ι) : ∑ x, thetaF s (C i x) • C x j = ∑ x, thetaF s (C x j) • C i x :=
  (actL_corep hC _ i j).symm.trans ((thetaF_central s (C i j)).trans (actR_corep hC _ i j))

/-- The double braiding, as a functional. -/
noncomputable def monF (s : Rˣ) : Functional R (SU2 s ⊗[R] SU2 s) :=
  pull (swap R (SU2 s) (SU2 s)) (rUnit s).1 * (rUnit s).1

theorem monF_corep (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    monF s (C i j ⊗ₜ D k l) = ∑ a, ∑ b, r (D k b) (C i a) * r (C a j) (D b l) := conv_corep hC hD _ _ i j k l

theorem dropR_theta_comm (v : Functional R (SU2 s ⊗[R] SU2 s)) :
    pull (dropR R (SU2 s) (SU2 s)) (thetaF s) * v = v * pull (dropR R (SU2 s) (SU2 s)) (thetaF s) :=
  Convolution.ext fun x => by
    rw [mul_eq_actL, mul_eq_actR, actL_dropR, actR_dropR, LinearMap.ext (thetaF_central s)]

theorem dropL_theta_comm (v : Functional R (SU2 s ⊗[R] SU2 s)) :
    pull (dropL R (SU2 s) (SU2 s)) (thetaF s) * v = v * pull (dropL R (SU2 s) (SU2 s)) (thetaF s) :=
  Convolution.ext fun x => by
    rw [mul_eq_actL, mul_eq_actR, actL_dropL, actR_dropL, LinearMap.ext (thetaF_central s)]

theorem thetaF_mul' (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    thetaF s (C i j * D k l) = ∑ p, ∑ m, (thetaF s (C p j) * thetaF s (D m l)) *
      ∑ a, ∑ b, r (D k b) (C i a) * r (C a p) (D b m) := by
  have h0 : pull (mulHom R (SU2 s)) (thetaF s) = pull (dropR R (SU2 s) (SU2 s)) (thetaF s) *
    pull (dropL R (SU2 s) (SU2 s)) (thetaF s) * monF s := (balancing s).mul
  have h1 : ∀ a b m : Functional R (SU2 s ⊗[R] SU2 s), b * m = m * b → a * m = m * a → a * b * m = m * (a * b) :=
    fun a b m h h' => by rw [mul_assoc, h, ← mul_assoc, h', mul_assoc]
  refine (congrArg (fun f : Functional R (SU2 s ⊗[R] SU2 s) => f (C i j ⊗ₜ D k l))
    (h0.trans (h1 _ _ _ (dropL_theta_comm _) (dropR_theta_comm _)))).trans ?_
  refine (conv_corep hC hD _ _ i j k l).trans ?_
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
  rw [drop_corep hC hD, monF_corep hC hD, mul_comm]

end Coefficients

theorem thetaF_antipode_fund (i j : Fin 2) :
    thetaF s (S (fund (s ^ 2) i j : OqSU2 R (s ^ 2))) = thetaF s (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) := by
  have h : ∀ i j, thetaF s (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) = if i = j then (s : R) ^ 3 else 0 := twist_fund s
  have ha : S (fund (s ^ 2) 0 0 : OqSU2 R (s ^ 2)) = (fund (s ^ 2) 1 1 : OqSU2 R (s ^ 2)) := antipode_alpha (s ^ 2)
  have hb : S (fund (s ^ 2) 0 1 : OqSU2 R (s ^ 2)) = (-(((s ^ 2)⁻¹ : Rˣ) : R)) • (fund (s ^ 2) 0 1 : OqSU2 R (s ^ 2)) :=
    antipode_beta (s ^ 2)
  have hg : S (fund (s ^ 2) 1 0 : OqSU2 R (s ^ 2)) = (-((s ^ 2 : Rˣ) : R)) • (fund (s ^ 2) 1 0 : OqSU2 R (s ^ 2)) :=
    antipode_gamma (s ^ 2)
  have hd : S (fund (s ^ 2) 1 1 : OqSU2 R (s ^ 2)) = (fund (s ^ 2) 0 0 : OqSU2 R (s ^ 2)) := antipode_delta (s ^ 2)
  have hsm : ∀ (c : R) (x : SU2 s), thetaF s (c • x) = c * thetaF s x := fun c x => map_smul (thetaF s).lin c x
  fin_cases i <;> fin_cases j
  · exact (congrArg (thetaF s) ha).trans ((h 1 1).trans (h 0 0).symm)
  · refine (congrArg (thetaF s) hb).trans ((hsm _ _).trans (Eq.trans ?_ (h 0 1).symm))
    exact (congrArg (_ * ·) (h 0 1)).trans (mul_zero _)
  · refine (congrArg (thetaF s) hg).trans ((hsm _ _).trans (Eq.trans ?_ (h 1 0).symm))
    exact (congrArg (_ * ·) (h 1 0)).trans (mul_zero _)
  · exact (congrArg (thetaF s) hd).trans ((h 0 0).trans (h 1 1).symm)

/-- **The balancing functional is invariant under the antipode.** -/
theorem thetaF_antipode (a : A) : thetaF s (S a) = thetaF s a := by
  have hw : ∀ (n : ℕ) (v w : Fin n → Fin 2), thetaF s (S (tpow (fund (s ^ 2)) n v w : OqSU2 R (s ^ 2))) =
      thetaF s (tpow (fund (s ^ 2)) n v w : OqSU2 R (s ^ 2)) := by
    intro n
    induction n with
    | zero => intro v w; simp only [tpow_zero]; exact congrArg (thetaF s) (antipode_one (s ^ 2))
    | succ n ih =>
      intro v w
      rw [tpow_succ]
      refine (thetaF_antipode_mul isCorep_fund (isCorep_tpow n) _ _ _ _).trans
        (Eq.trans ?_ (thetaF_mul' isCorep_fund (isCorep_tpow n) _ _ _ _).symm)
      refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
      rw [ih]
      exact congrArg (· * _ * _) (thetaF_antipode_fund s _ _)
  refine LinearMap.congr_fun (f := (thetaF s).lin ∘ₗ S) (g := (thetaF s).lin) ?_ a
  ext x
  refine Submodule.span_induction (p := fun x _ => (thetaF s).lin (S x) = (thetaF s).lin x) ?_ (by simp)
    (fun a b _ _ ha hb => by rw [map_add, map_add, map_add, ha, hb])
    (fun c a _ ha => by rw [map_smul, map_smul, map_smul, ha]) (mem_span_words (p := s ^ 2) x)
  rintro _ ⟨t, rfl⟩
  exact hw _ _ _

/-! ### The functional `u(a) = r(a₂, S(a₁))` -/

/-- The inverse of the balancing functional. -/
noncomputable def tauF : Functional R A := upsF' s * charF s (chi s)

theorem thetaF_mul_tauF : thetaF s * tauF s = 1 := (tUnit s).inv_val
theorem tauF_mul_thetaF : tauF s * thetaF s = 1 := (tUnit s).val_inv
theorem tauF_central (a : A) : actL (tauF s) a = actR (tauF s) a := central s a

/-- `u(a) = r(a₂, S(a₁))`. -/
noncomputable def drinF : Functional R A :=
  Convolution.of (TensorProduct.lift r ∘ₗ TensorProduct.map .id S ∘ₗ (TensorProduct.comm R A A).toLinearMap ∘ₗ Coalgebra.comul)

/-- The composite of a functional with the antipode. -/
noncomputable def compS (f : Functional R A) : Functional R A := Convolution.of (f.lin ∘ₗ S)

section Coefficients

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem drinF_corep (hC : Corep C) (i j : ι) : drinF s (C i j) = ∑ a, r (C a j) (S (C i a)) := by
  change TensorProduct.lift r (TensorProduct.map .id S (TensorProduct.comm R A A (Coalgebra.comul (R := R) (C i j)))) = _
  rw [comul_corep hC, map_sum, map_sum, map_sum]; rfl

theorem compS_apply (f : Functional R A) (x : A) : compS s f x = f (S x) := rfl

theorem compS_mul (f g : Functional R A) : compS s (f * g) = compS s g * compS s f :=
  functional_ext fun n C hC i j => by
    rw [conv_corep₁ hC, compS_apply]
    refine (conv_corep₁ (C := fun i j => S (C j i)) (isCorep_antipode hC) f g j i).trans ?_
    exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem compS_one : compS s (1 : Functional R A) = 1 :=
  functional_ext fun _ _ hC i j => (counit_antipode hC i j).trans (one_corep₁ hC i j).symm

theorem compS_thetaF : compS s (thetaF s) = thetaF s := Convolution.ext (thetaF_antipode s)

theorem compS_tauF : compS s (tauF s) = tauF s := by
  have h : compS s (tauF s) * thetaF s = 1 := by
    rw [← compS_thetaF, ← compS_mul, thetaF_mul_tauF, compS_one]
  calc _ = compS s (tauF s) * (thetaF s * tauF s) := by rw [thetaF_mul_tauF, _root_.mul_one]
    _ = _ := by rw [← mul_assoc, h, _root_.one_mul]

theorem compS_chi : compS s (charF s (chi s)) = charF s (chiInv s) := by
  have h : compS s (charF s (chi s)) * charF s (chi s) = 1 := functional_ext fun n C hC i j => by
    rw [conv_corep₁ hC, one_corep₁ hC]
    change ∑ p, chi s (S (C i p)) * chi s (C p j) = _
    simp only [← map_mul, ← map_sum, antipode_mul_corep hC]
    split_ifs <;> simp
  have h2 : charF s (chi s) * charF s (chiInv s) = 1 := (chiUnit s).val_inv
  calc _ = compS s (charF s (chi s)) * (charF s (chi s) * charF s (chiInv s)) := by rw [h2, _root_.mul_one]
    _ = _ := by rw [← mul_assoc, h, _root_.one_mul]

theorem compS_upsF' : compS s (upsF' s) = drinF s := functional_ext fun n C hC i j => by
  rw [drinF_corep hC, compS_apply]
  refine (upsF'_corep (C := fun i j => S (C j i)) (isCorep_antipode hC) j i).trans ?_
  exact Finset.sum_congr rfl fun a _ => r_antipode_antipode' hC (isCorep_antipode hC) a j a i

/-- `u = χ θ⁻¹`. -/
theorem drinF_eq : drinF s = charF s (chi s) * tauF s := by
  have h : tauF s = charF s (chiInv s) * drinF s := by
    rw [← compS_tauF, tauF, compS_mul, compS_chi, compS_upsF']
  have h2 : charF s (chi s) * charF s (chiInv s) = 1 := (chiUnit s).val_inv
  rw [h, ← mul_assoc, h2, _root_.one_mul]

end Coefficients

/-! ### Exchange rules for the Haar functional -/

section Haar

variable {s} {h : SU2 s →ₗ[R] R} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

/-- Right invariance for every corepresentation. -/
theorem haar_right_corep (hh : IsHaar s h) (hC : Corep C) (i j : ι) : ∑ k, h (C i k) • C k j = h (C i j) • (1 : SU2 s) :=
  (lid_corep hC h i j).symm.trans (haar_right_law hh (C i j))

/-- `h(a₁ b) a₂ = h(a b₁) S(b₂)`. -/
theorem haar_shift_right (hh : IsHaar s h) (hC : Corep C) (hD : Corep D) (i j : ι) (n l : κ) :
    ∑ p, h (C i p * D n l) • C p j = ∑ q, h (C i j * D n q) • S (D q l) := by
  have h1 : ∀ k, ∑ p, ∑ q, h (C i p * D n q) • (C p j * D q k : SU2 s) = h (C i j * D n k) • (1 : SU2 s) := fun k =>
    (Fintype.sum_prod_type _).symm.trans (haar_right_corep hh (isCorep_mul hC hD) (i, n) (j, k))
  calc _ = ∑ p, ∑ q, h (C i p * D n q) • (C p j * ∑ k, D q k * S (D k l) : SU2 s) := by
        simp [mul_antipode_corep hD, mul_ite]
    _ = ∑ k, (∑ p, ∑ q, h (C i p * D n q) • (C p j * D q k : SU2 s)) * S (D k l) := by
        simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, smul_mul_assoc, ← mul_assoc]
        exact sum_rot₃ _
    _ = _ := by simp only [h1, smul_mul_assoc, _root_.one_mul]

/-- **The exchange rule of the Haar functional**: `h(b a₁) u(a₂) = υ'(a₁) h(a₂ b)`. -/
theorem haar_exchange (hh : IsHaar s h) (a b : SU2 s) : h (b * actR (drinF s) a) = h (actL (upsF' s) a * b) := by
  refine LinearMap.congr_fun (f := h ∘ₗ LinearMap.mul' R A ∘ₗ (TensorProduct.comm R A A).toLinearMap ∘ₗ
    TensorProduct.map (actR (drinF s)) .id) (g := h ∘ₗ LinearMap.mul' R A ∘ₗ TensorProduct.map (actL (upsF' s)) .id)
    (linear_ext₂ fun n C hC n' D hD i j k l => ?_) (a ⊗ₜ b)
  change h (D k l * actR (drinF s) (C i j)) = h (actL (upsF' s) (C i j) * D k l)
  have hr := congrArg h (r_comm hC hD i j k l)
  simp only [map_sum, map_smul, smul_eq_mul] at hr
  have hL : ∑ p, ∑ m, r (C i p) (D k m) * h (C p j * D m l) = h (actL (upsF' s) (C i j) * D k l) := by
    have h2 : ∀ p, ∑ m, r (C i p) (D k m) * h (C p j * D m l) = ∑ a, h (C a j * D k l) * r (C i p) (S (C p a)) := fun p => by
      have h3 := congrArg (r (C i p)) (haar_shift hh hC hD p j k l)
      simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using h3
    simp only [h2, actL_corep hC, upsF'_corep hC, Finset.sum_mul, map_sum, smul_mul_assoc, map_smul, smul_eq_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [← Finset.mul_sum, mul_comm]; rfl
  have hR : ∑ p, ∑ m, r (C p j) (D m l) * h (D k m * C i p) = h (D k l * actR (drinF s) (C i j)) := by
    have h2 : ∀ p, ∑ m, r (C p j) (D m l) * h (D k m * C i p) = ∑ q, h (D k l * C i q) * r (C p j) (S (C q p)) := fun p => by
      have h3 := congrArg (r (C p j)) (haar_shift_right hh hD hC k l i p)
      simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using h3
    simp only [h2, actR_corep hC, drinF_corep hC, Finset.mul_sum, map_sum, mul_smul_comm, map_smul, smul_eq_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [← Finset.mul_sum, mul_comm]
  rw [← hL, ← hR]
  exact hr.symm

/-- `h(b ·̲ a) = h(b W'(a))` with `W'(a) = r(a₅, a₁) u(a₂) a₃`. -/
theorem haar_bmul_right (hh : IsHaar s h) (b a : SU2 s) :
    h (mulL s (b ⊗ₜ a)) = h (b * actL (drinF s) (mid s (rF s) a)) := by
  refine LinearMap.congr_fun (f := h ∘ₗ mulL s) (g := h ∘ₗ LinearMap.mul' R A ∘ₗ
    TensorProduct.map .id (actL (drinF s) ∘ₗ mid s (rF s)))
    (linear_ext₂ fun n C hC n' D hD i j k l => ?_) (b ⊗ₜ a)
  change h (mulL s (C i j ⊗ₜ D k l)) = h (C i j * actL (drinF s) (mid s (rF s) (D k l)))
  have h1 : ∀ p m, ∑ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) = ∑ n, drinF s (D m n) * h (C i p * D n l) := fun p m => by
    have h2 : ∀ b, ∑ a, r (C i a) (D m b) * h (C a p * D b l) = ∑ n, h (C i p * D n l) * r (D b n) (S (D m b)) := fun b => by
      have h3 := congrArg (fun x => r x (S (D m b))) (haar_shift hh hC hD i p b l)
      simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, r_antipode_antipode' hC hD] at h3
      refine Eq.trans ?_ h3.symm
      exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
    rw [Finset.sum_comm]
    simp only [h2, drinF_corep hD]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a' _ => ?_
    rw [← Finset.mul_sum, mul_comm]
  have h4 : ∀ m n, ∑ p, r (C p j) (S (D k m)) * h (C i p * D n l) = ∑ q, h (C i j * D n q) * r (D q l) (D k m) := fun m n => by
    have h3 := congrArg (fun x => r x (S (D k m))) (haar_shift_right hh hC hD i j n l)
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, r_antipode_antipode' hD hD] at h3
    refine Eq.trans ?_ h3
    exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
  have hL : h (mulL s (C i j ⊗ₜ D k l)) = ∑ p, ∑ m, r (C p j) (S (D k m)) * ∑ a, ∑ b, r (C i a) (D m b) * h (C a p * D b l) := by
    refine (congrArg h (bmul_tmul_corep hC hD i j k l)).trans ?_
    simp only [map_sum, map_smul, smul_eq_mul, Finset.mul_sum, mul_assoc]; rfl
  rw [hL, mid_corep hD]
  simp only [h1, map_sum, map_smul, actL_corep hD, Finset.mul_sum, mul_smul_comm, smul_eq_mul]
  calc _ = ∑ m, ∑ n, drinF s (D m n) * ∑ p, r (C p j) (S (D k m)) * h (C i p * D n l) := by
        simp only [Finset.mul_sum]
        refine Eq.trans ?_ (sum_rot₃ (fun m n p => _)).symm
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = _ := by
        simp only [h4, Finset.mul_sum]
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

end Haar

/-! ### The pairing `h(a ·̲ b)` -/

/-- The action `a ↦ a₀ f(a₁)` of a functional on the adjoint comodule. -/
noncomputable def adAct (f : Functional R A) : A →ₗ[R] A := (adC s).act f

section Pairing

variable {s} {h : SU2 s →ₗ[R] R} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem adAct_corep (hC : Corep C) (f : Functional R A) (i j : ι) :
    adAct s f (C i j) = ∑ a, ∑ b, f (S (C i a) * C b j : SU2 s) • C a b := by
  change TensorProduct.rid R A (TensorProduct.map .id f.lin (adL s (C i j))) = _
  rw [adL_corep hC]
  simp only [map_sum, TensorProduct.map_tmul, TensorProduct.rid_tmul]; rfl

omit [DecidableEq ι] in
/-- For an invariant pairing `B` of two comodules, `B(x₀, y) x₁ = B(x, y₀) S(y₁)`. -/
theorem invariant_shift {B : ι → κ → R} (hD : Corep D)
    (hB : ∀ i k, ∑ x, ∑ y, B x y • (C x i * D y k : SU2 s) = B i k • (1 : SU2 s)) (i : ι) (k : κ) :
    ∑ x, B x k • C x i = ∑ y, B i y • S (D y k) := by
  calc _ = ∑ x, ∑ y, B x y • (C x i * ∑ z, D y z * S (D z k) : SU2 s) := by
        simp [mul_antipode_corep hD, mul_ite]
    _ = ∑ z, (∑ x, ∑ y, B x y • (C x i * D y z : SU2 s)) * S (D z k) := by
        simp only [Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, smul_mul_assoc, ← mul_assoc]
        exact sum_rot₃ _
    _ = _ := by simp only [hB, smul_mul_assoc, _root_.one_mul]

/-- The adjoint coaction, on pairs of indices. -/
theorem isCorep_ad (hC : Corep C) : Corep (fun x y : ι × ι => (S (C y.1 x.1) * C x.2 y.2 : SU2 s)) :=
  isCorep_mul (isCorep_antipode hC) hC

/-- The pairing is invariant. -/
theorem pairing_invariant_corep (hh : IsHaar s h) (hC : Corep C) (hD : Corep D) (i : ι × ι) (k : κ × κ) :
    ∑ x : ι × ι, ∑ y : κ × κ, h (mulL s (C x.1 x.2 ⊗ₜ D y.1 y.2)) •
      ((S (C i.1 x.1) * C x.2 i.2) * (S (D k.1 y.1) * D y.2 k.2) : SU2 s) = h (mulL s (C i.1 i.2 ⊗ₜ D k.1 k.2)) • (1 : SU2 s) := by
  have h1 := haar_ad hh (mulL s (C i.1 i.2 ⊗ₜ D k.1 k.2))
  have h2 : ad s (mulL s (C i.1 i.2 ⊗ₜ D k.1 k.2)) = _ := ad_bmul (C i.1 i.2 ⊗ₜ D k.1 k.2)
  rw [h2, ad₂_corep hC hD] at h1
  simp only [map_sum, TensorProduct.map_tmul, TensorProduct.lid_tmul] at h1
  refine Eq.trans ?_ h1
  simp only [Fintype.sum_prod_type]
  rfl

/-- `h(a₀ ·̲ b) a₁ = h(a ·̲ b₀) S(b₁)` for the adjoint coactions. -/
theorem pairing_shift (hh : IsHaar s h) (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    ∑ a, ∑ b, h (mulL s (C a b ⊗ₜ D k l)) • (S (C i a) * C b j : SU2 s) =
      ∑ c, ∑ d, h (mulL s (C i j ⊗ₜ D c d)) • S (S (D k c) * D d l : SU2 s) := by
  have hB := pairing_invariant_corep hh hC hD
  have hE := isCorep_ad hD
  have h1 := invariant_shift hE hB (i, j) (k, l)
  rw [Fintype.sum_prod_type, Fintype.sum_prod_type] at h1
  exact h1

theorem pairing_selfAdjoint_corep (hh : IsHaar s h) (f : Functional R A) (hf : ∀ x, f (S x) = f x)
    (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    h (mulL s (adAct s f (C i j) ⊗ₜ D k l)) = h (mulL s (C i j ⊗ₜ adAct s f (D k l))) := by
  have h2 := congrArg f.lin (pairing_shift hh hC hD i j k l)
  have hf' : ∀ x, f.lin (S x) = f x := hf
  simp only [map_sum, map_smul, smul_eq_mul, hf'] at h2
  rw [adAct_corep hC, adAct_corep hD]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
    map_sum, map_smul, smul_eq_mul]
  refine Eq.trans ?_ (h2.trans ?_)
  · exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _
  · exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- A functional `f` with `f ∘ S = f` acts self-adjointly for the pairing. -/
theorem pairing_selfAdjoint (hh : IsHaar s h) (f : Functional R A) (hf : ∀ x, f (S x) = f x) (a b : SU2 s) :
    h (mulL s (adAct s f a ⊗ₜ b)) = h (mulL s (a ⊗ₜ adAct s f b)) :=
  LinearMap.congr_fun (f := h ∘ₗ mulL s ∘ₗ TensorProduct.map (adAct s f) .id) (g := h ∘ₗ mulL s ∘ₗ
    TensorProduct.map .id (adAct s f)) (linear_ext₂ fun _ _ hC _ _ hD i j k l =>
      pairing_selfAdjoint_corep hh f hf hC hD i j k l) (a ⊗ₜ b)

theorem drinF_ad (hC : Corep C) (i j c d : ι) : drinF s (S (C i c) * C d j : SU2 s) =
    ∑ a, ∑ b, r (S (C i a) * C b j : SU2 s) (S (S (C a c) * C d b : SU2 s)) :=
  (drinF_corep (isCorep_ad hC) (c, d) (i, j)).trans (Fintype.sum_prod_type _)

theorem pairing_braid_corep (hh : IsHaar s h) (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    h (mulL s (braidL s (C i j ⊗ₜ D k l))) = h (mulL s (D k l ⊗ₜ adAct s (drinF s) (C i j))) := by
  have h2 : braidL s (C i j ⊗ₜ D k l) = ∑ a, ∑ b, ∑ c, ∑ d,
      r (S (C i a) * C b j : SU2 s) (S (D k c) * D d l : SU2 s) • (D c d ⊗ₜ[R] C a b) := adBraid_corep hC hD i j k l
  have h3 : ∀ a b, ∑ c, ∑ d, r (S (C i a) * C b j : SU2 s) (S (D k c) * D d l : SU2 s) * h (mulL s (D c d ⊗ₜ[R] C a b)) =
      ∑ c, ∑ d, h (mulL s (D k l ⊗ₜ C c d)) *
        r (S (C i a) * C b j : SU2 s) (S (S (C a c) * C d b : SU2 s)) := fun a b => by
    have h4 := congrArg (r (S (C i a) * C b j : SU2 s)) (pairing_shift hh hD hC k l a b)
    simp only [map_sum, map_smul, smul_eq_mul] at h4
    refine Eq.trans ?_ h4
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _
  rw [h2, adAct_corep hC]
  simp only [map_sum, map_smul, smul_eq_mul, h3, TensorProduct.tmul_sum, TensorProduct.tmul_smul, drinF_ad hC,
    Finset.sum_mul]
  refine (sum_swap₂₂ _).trans ?_
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- Under the pairing, the braiding is the action of `u`. -/
theorem pairing_braid (hh : IsHaar s h) (a b : SU2 s) :
    h (mulL s (braidL s (a ⊗ₜ b))) = h (mulL s (b ⊗ₜ adAct s (drinF s) a)) :=
  LinearMap.congr_fun (f := h ∘ₗ mulL s ∘ₗ braidL s) (g := h ∘ₗ mulL s ∘ₗ
    TensorProduct.map .id (adAct s (drinF s)) ∘ₗ (TensorProduct.comm R A A).toLinearMap)
    (linear_ext₂ fun _ _ hC _ _ hD i j k l => pairing_braid_corep hh hC hD i j k l) (a ⊗ₜ b)

/-- `a ↦ χ⁻¹(a₁) a₂ χ(a₃)`. -/
noncomputable def chiConj (s : Rˣ) : SU2 s →ₗ[R] SU2 s := actL (charF s (chiInv s)) ∘ₗ actR (charF s (chi s))

theorem chiConj_corep (hC : Corep C) (i j : ι) :
    chiConj s (C i j) = ∑ c, ∑ d, (chiInv s (C i c) * chi s (C d j)) • C c d := by
  rw [chiConj, LinearMap.comp_apply, actR_corep hC]
  simp only [map_sum, map_smul, actL_corep hC, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => congrArg (· • _) (mul_comm _ _)

theorem adAct_mul (f g : Functional R A) (a : SU2 s) : adAct s (f * g) a = adAct s f (adAct s g a) :=
  (adC s).act_mul f g a

/-- The character `χ` acts on the adjoint comodule by `χ⁻¹(a₁) a₂ χ(a₃)`. -/
theorem adAct_chi (a : SU2 s) : adAct s (charF s (chi s)) a = chiConj s a := by
  refine LinearMap.congr_fun (f := adAct s _) (g := chiConj s) (ext_corep' fun n C hC i j => ?_) a
  rw [adAct_corep hC, chiConj_corep hC]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => congrArg (· • _) ?_
  refine (map_mul (chi s) _ _).trans (congrArg (· * _) ?_)
  exact congrArg (fun g : Functional R A => g (C i a)) compS_chi

theorem chiConj_antipode₂ (hC : Corep C) (i j : ι) : S (S (chiConj s (C i j))) = C i j := by
  have h2 : ∀ i j, ∑ c, chiInv s (C i c) * chi s (C c j) = if i = j then 1 else 0 := fun i j =>
    ((conv_corep₁ hC (charF s (chiInv s)) (charF s (chi s)) i j).symm.trans
      (congrArg (fun g : Functional R A => g (C i j)) (chiUnit s).inv_val)).trans (one_corep₁ hC i j)
  rw [chiConj_corep hC]
  simp only [map_sum, map_smul]
  calc _ = ∑ c, chiInv s (C i c) • ∑ d, chi s (C d j) • S (S (C c d)) := by
        simp only [Finset.smul_sum, smul_smul]
    _ = ∑ x, (∑ c, chiInv s (C i c) * chi s (C c x)) • C x j := by
        simp only [chi_corep hC, Finset.smul_sum, smul_smul, Finset.sum_smul]; exact Finset.sum_comm
    _ = _ := by simp [h2]

theorem mid_chiConj_corep (hrr : ∀ x y : SU2 s, r (S (S x)) (S (S y)) = r x y) (hC : Corep C) (i j : ι) :
    actL (charF s (chi s)) (mid s (rF s) (chiConj s (C i j))) = actR (charF s (chi s)) (mid s (rF s) (C i j)) := by
  have h1 : ∀ l y, ∑ d, chi s (C d j) * r (C l d) (chiConj s (C i y)) = ∑ l', chi s (C l l') * r (C l' j) (C i y) :=
    fun l y => by
      have h2 := congrArg (fun x => r x (C i y)) (chi_corep hC l j)
      simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul] at h2
      refine Eq.trans (Finset.sum_congr rfl fun d _ => ?_) h2
      rw [← hrr, chiConj_antipode₂ hC]
  have hL : actL (charF s (chi s)) (mid s (rF s) (chiConj s (C i j))) =
      ∑ y, ∑ l, (∑ d, chi s (C d j) * r (C l d) (chiConj s (C i y))) • C y l := by
    simp only [chiConj_corep hC, map_sum, map_smul, mid_corep hC, actL_corep hC, Finset.smul_sum, smul_smul,
      Finset.mul_sum, Finset.sum_smul, smul_eq_mul]
    refine (sum_ord₇' fun c d x l y => _).trans ?_
    refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
      Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => congrArg (· • _) ?_
    change _ * _ * _ * chi s _ = _
    ring
  have hR : actR (charF s (chi s)) (mid s (rF s) (C i j)) =
      ∑ y, ∑ l, (∑ l', chi s (C l l') * r (C l' j) (C i y)) • C y l := by
    simp only [map_sum, map_smul, mid_corep hC, actR_corep hC, Finset.smul_sum, smul_smul, Finset.sum_smul]
    refine Finset.sum_congr rfl fun _ _ => ?_
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => congrArg (· • _) (mul_comm _ _)
  rw [hL, hR]
  simp only [h1]

/-- `χ(a₁) r(a₄, a₂) a₃` of `χ⁻¹(a₁) a₂ χ(a₃)` is `r(a₃, a₁) a₂ χ(a₄)` with the legs in the other order. -/
theorem mid_chiConj (a : SU2 s) : actL (charF s (chi s)) (mid s (rF s) (chiConj s a)) =
    actR (charF s (chi s)) (mid s (rF s) a) := by
  have hrr : ∀ x y : SU2 s, r (S (S x)) (S (S y)) = r x y := fun x y =>
    LinearMap.congr_fun (f := TensorProduct.lift r ∘ₗ TensorProduct.map (S ∘ₗ S) (S ∘ₗ S)) (g := TensorProduct.lift r)
      (linear_ext₂ fun _ C hC _ D hD i j k l => (r_antipode_antipode' (C := fun i j => S (C j i))
        (D := fun i j => S (D j i)) (isCorep_antipode hC) (isCorep_antipode hD) j i l k).trans
          (r_antipode_antipode' hC hD i j k l)) (x ⊗ₜ y)
  refine LinearMap.congr_fun (f := actL (charF s (chi s)) ∘ₗ mid s (rF s) ∘ₗ chiConj s)
    (g := actR (charF s (chi s)) ∘ₗ mid s (rF s)) (ext_corep' fun n C hC i j => ?_) a
  exact mid_chiConj_corep hrr hC i j

/-- **The adjoint of the twisted product.** -/
theorem untw_adAct (a : SU2 s) : actL (drinF s) (mid s (rF s) (adAct s (drinF s) a)) =
    actR (drinF s) (mid s (rF s) (adAct s (tauF s) a)) := by
  have hu := drinF_eq (s := s)
  rw [hu, adAct_mul, adAct_chi, actL_mul, mid_chiConj, actR_mul, ← tauF_central, actL_actR]

/-- **Exchanging the two factors of the pairing costs one turn of `T`**, on elements. -/
theorem pairing_exchange (hh : IsHaar s h) (a b : SU2 s) :
    h (mulL s (braidL s (adAct s (thetaF s) a ⊗ₜ b))) = h (mulL s (a ⊗ₜ b)) := by
  have h1 : adAct s (tauF s) (adAct s (thetaF s) a) = a := by
    rw [← adAct_mul, tauF_mul_thetaF]; exact (adC s).act_one a
  rw [pairing_braid hh, haar_bmul_right hh, untw_adAct, h1, haar_exchange hh, haar_bmul hh]
  rfl

end Pairing

section Category

variable {s} {h : SU2 s →ₗ[R] R}

/-- The Haar pairing `a ⊗ b ↦ h(a ·̲ b)`, as a map of comodules. -/
noncomputable def haarPairing (hh : IsHaar s h) : aObj s ⊗ aObj s ⟶ 𝟙_ (Cat s) :=
  MonObj.mul (X := aObj s) ≫ haarC hh

/-- **The time operator is self-adjoint for the Haar pairing.** -/
theorem haar_time_selfAdjoint (hh : IsHaar s h) :
    MathlibExt.BalancedCategory.twist (aObj s) ▷ aObj s ≫ haarPairing hh =
      aObj s ◁ MathlibExt.BalancedCategory.twist (aObj s) ≫ haarPairing hh :=
  Comod.Hom.ext (TensorProduct.ext' fun a b => pairing_selfAdjoint hh (thetaF s) (thetaF_antipode s) a b)

/-- **Exchanging the two factors of the Haar pairing costs one turn of the time operator.** -/
theorem haar_time_exchange (hh : IsHaar s h) :
    MathlibExt.BalancedCategory.twist (aObj s) ▷ aObj s ≫ (β_ (aObj s) (aObj s)).hom ≫ haarPairing hh = haarPairing hh :=
  Comod.Hom.ext (TensorProduct.ext' fun a b => pairing_exchange hh a b)

/-- **The comodules of `O_q(SU(2))` are a quantum universe with a chosen frame**. -/
noncomputable def threeAxiomUniverse (hh : IsHaar s h) :
    QOU.Core.FunctorialModels.ThreeAxiomUniverse.{u + 1, u} where
  C := Cat s
  «A» := aObj s
  frame := frame s
  frame_coassoc := (ringFree hh).coaction_coassoc
  frame_counit := (ringFree hh).coaction_counit
  integral := haarC hh
  integral_left := haarC_left hh
  integral_unit := by rw [haarC_one hh]; infer_instance
  exchange := haar_time_exchange hh
  selfAdjoint := haar_time_selfAdjoint hh

/-- **The Haar pairing of `O_q(SU(2))` and time.** Exchanging the two factors costs one turn, `T` is self-adjoint,
and the comodules of `O_q(SU(2))` with the braided Hopf object satisfy the three axioms, on the pair `(C, A)` of
the model `quModel`. -/
theorem three_axioms (hh : IsHaar s h) :
    MathlibExt.TimeSymmetric.Exchange (haarPairing hh) ∧ MathlibExt.TimeSymmetric.SelfAdjoint (haarPairing hh) ∧
      ∃ U : QOU.Core.FunctorialModels.ThreeAxiomUniverse.{u + 1, u}, U.toRingFree = (quModel hh).base :=
  ⟨haar_time_exchange hh, haar_time_selfAdjoint hh, threeAxiomUniverse hh, rfl⟩

end Category

end QOU.AlgebraicSubstrate.OqSU2.Transmutation

