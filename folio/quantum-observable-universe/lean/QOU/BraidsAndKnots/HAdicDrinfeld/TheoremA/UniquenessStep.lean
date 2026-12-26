import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.Twist
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.LevelCalculus

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Two associators for the same `R` differ by a twist

Bean `qou-0klr`. Let `c` be nilpotent. For `Φ, Φ'` satisfying the conditions of Drinfeld's Theorem A for the same `R`,
with `Φ, Φ', R ≡ 1` modulo `c`:

* `step`: if `Φ' ≡ Φ` modulo `c^n`, then the symmetric invariant element
  `F = 1 − s(W⁻¹(Φ' − Φ))` satisfies `Φ' ≡ Φ^F` modulo `c^{n+1}`. Here `s` is the homotopy of
  `CobarHomotopy.lean` and `W⁻¹` the inverse of the total weight. The pentagon and the two hexagons, linearised at
  `1`, are exactly the hypotheses of `EulerData.total_weight_eq`;
* `twistSeq_spec`: hence `Φ' = Φ^F` for a symmetric invariant normalised `F ≡ 1` modulo `c`, the explicit product
  `twistSeq` of the step twists. Each factor carries its inverse, the geometric sum, so nothing is chosen.

The input is `WeightedData`: the maps `e`, `w`, `W⁻¹` and what they commute with. `WeightedEnvelope.lean` supplies it
for `U(L)`.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §3 (Theorem A, uniqueness); the homotopy is ours
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-- `id ⊗ id ⊗ ε : A^{⊗3} → A^{⊗2}`. -/
def rightCounit (ε : A →ₐ[k] k) : T3 k A →ₐ[k] A ⊗[k] A :=
  (Algebra.TensorProduct.rid k k (A ⊗[k] A)).toAlgHom.comp
    (Algebra.TensorProduct.map (AlgHom.id k (A ⊗[k] A)) ε)

@[simp] theorem rightCounit_tmul (ε : A →ₐ[k] k) (p : A ⊗[k] A) (z : A) :
    rightCounit ε (p ⊗ₜ[k] z) = ε z • p := by simp [rightCounit]

@[simp] theorem midCounit_tmul (ε : A →ₐ[k] k) (x y z : A) :
    midCounit ε ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = ε y • (x ⊗ₜ[k] z) := by
  simp [midCounit, TensorProduct.smul_tmul']

/-- The maps used in the uniqueness proof, with the properties it needs. -/
structure WeightedData (D : CasimirData k A) (ε : A →ₐ[k] k) extends EulerData D.Δ where
  /-- The inverse of the total weight. -/
  winv : T3 k A →ₗ[k] T3 k A
  counit_e : ∀ a, ε (e a) = 0
  wtot_winv : ∀ f, midCounit ε f = 0 → toEulerData.wtot (winv f) = f
  winv_tau12 : ∀ f, tau12 (winv f) = winv (tau12 f)
  winv_tau23 : ∀ f, tau23 (winv f) = winv (tau23 f)
  winv_face : ∀ f, ∃ Λ : T4 k A →ₗ[k] T4 k A, D.face0 (winv f) = Λ (D.face0 f) ∧
    D.face1 (winv f) = Λ (D.face1 f) ∧ D.face2 (winv f) = Λ (D.face2 f) ∧
    D.face3 (winv f) = Λ (D.face3 f) ∧ D.face4 (winv f) = Λ (D.face4 f)
  winv_right : ∀ f, rightCounit ε f = 0 → rightCounit ε (winv f) = 0
  invariant : ∀ f, (∀ a, Commute f (D.coprod3 a)) → ∀ a, Commute (toEulerData.s (winv f)) (D.Δ a)

/-- The units `≡ 1` modulo `c`. -/
def nearOne (c : k) (B : Type*) [Ring B] [Algebra k B] : Subgroup Bˣ where
  carrier := {u | (u : B) - 1 ∈ Lev c 1 B}
  one_mem' := by
    change ((1 : Bˣ) : B) - 1 ∈ Lev c 1 B
    rw [Units.val_one, sub_self]; exact Submodule.zero_mem _
  mul_mem' := fun {u v} hu hv => by
    have h : ((u * v : Bˣ) : B) - 1 = ((u : B) - 1) * v + ((v : B) - 1) := by
      rw [Units.val_mul]; noncomm_ring
    change ((u * v : Bˣ) : B) - 1 ∈ Lev c 1 B
    rw [h]; exact Submodule.add_mem _ (Lev.mul_right _ hu) hv
  inv_mem' := fun {u} hu => by
    have h : ((u⁻¹ : Bˣ) : B) - 1 = -(((u : B) - 1) * (u⁻¹ : Bˣ)) := by
      rw [sub_mul, Units.mul_inv, one_mul, neg_sub]
    change ((u⁻¹ : Bˣ) : B) - 1 ∈ Lev c 1 B
    rw [h]; exact Submodule.neg_mem _ (Lev.mul_right _ hu)

theorem mem_nearOne {c : k} {B : Type*} [Ring B] [Algebra k B] {u : Bˣ} :
    u ∈ nearOne c B ↔ (u : B) - 1 ∈ Lev c 1 B := Iff.rfl

theorem um_mem_nearOne {c : k} {B C : Type*} [Ring B] [Algebra k B] [Ring C] [Algebra k C]
    (f : B →ₐ[k] C) {u : Bˣ} (h : u ∈ nearOne c B) : um f u ∈ nearOne c C := by
  have := Lev.map f.toLinearMap h
  rw [AlgHom.toLinearMap_apply] at this
  rw [map_sub, map_one] at this
  exact this

/-- `1 − x` as a unit, with inverse `1 + x + ⋯ + x^{N−1}`, when `x ∈ c B` and `c^N = 0`. -/
def oneSub {c : k} {B : Type*} [Ring B] [Algebra k B] {N : ℕ} (hc : c ^ N = 0) {x : B} (hx : x ∈ Lev c 1 B) :
    nearOne c B :=
  have h0 : x ^ N = 0 := by
    obtain ⟨y, hy⟩ := mem_Lev.1 hx
    rw [← hy, pow_one, smul_pow, hc, zero_smul]
  ⟨⟨1 - x, ∑ i ∈ Finset.range N, x ^ i, by rw [mul_neg_geom_sum, h0, sub_zero],
    by rw [geom_sum_mul_neg, h0, sub_zero]⟩, by
      change 1 - x - 1 ∈ Lev c 1 B
      rw [sub_sub_cancel_left]; exact Submodule.neg_mem _ hx⟩

section Counit

variable (D : CasimirData k A) (ε : A →ₐ[k] k)

/-- `id ⊗ id ⊗ ε ⊗ id : A^{⊗4} → A^{⊗3}`. -/
def thirdCounit : T4 k A →ₐ[k] T3 k A := Algebra.TensorProduct.map (rightCounit ε) (AlgHom.id k A)

@[simp] theorem thirdCounit_tmul (p : A ⊗[k] A) (y z : A) :
    thirdCounit ε ((p ⊗ₜ[k] y) ⊗ₜ[k] z) = (ε y • p) ⊗ₜ[k] z := by simp [thirdCounit]

theorem thirdCounit_face3 (hl : ∀ a, Algebra.TensorProduct.lid k A
    (Algebra.TensorProduct.map ε (AlgHom.id k A) (D.Δ a)) = a) (f : T3 k A) :
    thirdCounit ε (D.face3 f) = f := by
  induction f using TensorProduct.induction_on with
  | zero => simp
  | tmul p z =>
    have h : ∀ T : A ⊗[k] A, thirdCounit ε
        ((Algebra.TensorProduct.assoc k k k (A ⊗[k] A) A A).symm (p ⊗ₜ[k] T)) =
          p ⊗ₜ[k] Algebra.TensorProduct.lid k A (Algebra.TensorProduct.map ε (AlgHom.id k A) T) := by
      intro T
      induction T using TensorProduct.induction_on with
      | zero => simp
      | tmul u v => simp [TensorProduct.smul_tmul']
      | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]
    have := h (D.Δ z)
    rw [hl] at this
    exact this
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem thirdCounit_face2 (hr : ∀ a, Algebra.TensorProduct.rid k k A
    (Algebra.TensorProduct.map (AlgHom.id k A) ε (D.Δ a)) = a) (f : T3 k A) :
    thirdCounit ε (D.face2 f) = f := by
  refine EulerData.ext3 (f := (thirdCounit ε).toLinearMap ∘ₗ (D.face2).toLinearMap)
    (g := LinearMap.id) (fun x y z => ?_) f
  have h : ∀ T : A ⊗[k] A, rightCounit ε ((Algebra.TensorProduct.assoc k k k A A A).symm (x ⊗ₜ[k] T)) =
      x ⊗ₜ[k] Algebra.TensorProduct.rid k k A (Algebra.TensorProduct.map (AlgHom.id k A) ε T) := by
    intro T
    induction T using TensorProduct.induction_on with
    | zero => simp
    | tmul u v => simp
    | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]
  have := h (D.Δ y)
  rw [hr] at this
  exact congrArg (· ⊗ₜ[k] z) this

theorem thirdCounit_face1 (f : T3 k A) :
    thirdCounit ε (D.face1 f) = cof1 D.Δ (midCounit ε f) := by
  refine EulerData.ext3 (f := (thirdCounit ε).toLinearMap ∘ₗ (D.face1).toLinearMap)
    (g := (cof1 D.Δ).toLinearMap ∘ₗ (midCounit ε).toLinearMap) (fun x y z => ?_) f
  simp [CasimirData.face1, cof1, TensorProduct.smul_tmul']

theorem thirdCounit_face0 (f : T3 k A) :
    thirdCounit ε (D.face0 f) = leg23 (midCounit ε f) := by
  refine EulerData.ext3 (f := (thirdCounit ε).toLinearMap ∘ₗ (D.face0).toLinearMap)
    (g := (leg23 : A ⊗[k] A →ₐ[k] T3 k A).toLinearMap ∘ₗ (midCounit ε).toLinearMap)
    (fun x y z => ?_) f
  simp [CasimirData.face0, omit1, leg23_tmul, TensorProduct.smul_tmul']

theorem thirdCounit_face4 (f : T3 k A) :
    thirdCounit ε (D.face4 f) = cof3 (rightCounit ε f) := by
  simp [CasimirData.face4, omit4, thirdCounit, cof3]

theorem rightCounit_cof3 (X : A ⊗[k] A) : rightCounit ε (cof3 X) = X := by
  simp [cof3]

variable {D ε}

/-- **`(id ⊗ id ⊗ ε)(Φ) = 1`** follows from the pentagon and `(id ⊗ ε ⊗ id)(Φ) = 1`. -/
theorem IsAssociator.rightCounit {R : (A ⊗[k] A)ˣ} {Φ : (T3 k A)ˣ} (h : IsAssociator D ε R Φ)
    (hl : ∀ a, Algebra.TensorProduct.lid k A
      (Algebra.TensorProduct.map ε (AlgHom.id k A) (D.Δ a)) = a) :
    rightCounit ε (Φ : T3 k A) = 1 := by
  have hr : ∀ a, Algebra.TensorProduct.rid k k A
      (Algebra.TensorProduct.map (AlgHom.id k A) ε (D.Δ a)) = a := fun a => by
    rw [counit_right_of_symm, D.cocomm, hl]
  have hp : D.face3 (Φ : T3 k A) * D.face1 (Φ : T3 k A) =
      D.face0 (Φ : T3 k A) * D.face2 (Φ : T3 k A) * D.face4 (Φ : T3 k A) := congrArg Units.val h.pentagon
  have := congrArg (thirdCounit ε) hp
  rw [map_mul, map_mul, map_mul, thirdCounit_face3 D ε hl, thirdCounit_face1, thirdCounit_face0,
    thirdCounit_face2 D ε hr, thirdCounit_face4, h.counit, map_one, map_one, one_mul, mul_one] at this
  have h1 : (cof3 (TheoremA.rightCounit ε (Φ : T3 k A)) : T3 k A) = 1 := by
    have h2 := congrArg (fun x => ((Φ⁻¹ : (T3 k A)ˣ) : T3 k A) * x) this
    simp only [Units.inv_mul, Units.inv_mul_cancel_left] at h2
    exact h2.symm
  rw [← rightCounit_cof3 ε (TheoremA.rightCounit ε (Φ : T3 k A)), h1, map_one]

end Counit

section Step

variable {D : CasimirData k A} {ε : A →ₐ[k] k} (W : WeightedData D ε)

theorem comm_s (f : T3 k A) : Algebra.TensorProduct.comm k A A (W.s f) = W.s f := by
  refine EulerData.ext3 (f := (Algebra.TensorProduct.comm k A A).toAlgHom.toLinearMap ∘ₗ W.s) (g := W.s)
    (fun x y z => ?_) f
  simp [add_comm]

theorem counit_s (f : T3 k A) : Algebra.TensorProduct.lid k A
    (Algebra.TensorProduct.map ε (AlgHom.id k A) (W.s f)) = W.θ (rightCounit ε f) := by
  refine EulerData.ext3 (f := ((Algebra.TensorProduct.lid k A).toAlgHom.comp
      (Algebra.TensorProduct.map ε (AlgHom.id k A))).toLinearMap ∘ₗ W.s)
    (g := W.θ ∘ₗ (rightCounit ε).toLinearMap) (fun x y z => ?_) f
  simp [W.counit_e]

variable {c : k}

/-- The linearised pentagon, for five maps to any algebra `B` and seen through a linear map `L`. -/
theorem near_pentagon_aux {B M : Type*} [Ring B] [Algebra k B] [AddCommGroup M] [Module k M]
    (f₀ f₁ f₂ f₃ f₄ : T3 k A →ₐ[k] B) {n : ℕ} {Φ Φ' : (T3 k A)ˣ} {δ : T3 k A} (hd : Near c n Φ Φ' δ)
    (h : f₃ (Φ : T3 k A) * f₁ (Φ : T3 k A) = f₀ (Φ : T3 k A) * f₂ (Φ : T3 k A) * f₄ (Φ : T3 k A))
    (h' : f₃ (Φ' : T3 k A) * f₁ (Φ' : T3 k A) = f₀ (Φ' : T3 k A) * f₂ (Φ' : T3 k A) * f₄ (Φ' : T3 k A))
    (L : B →ₗ[k] M) :
    L (f₃ δ) + L (f₁ δ) - (L (f₀ δ) + L (f₂ δ) + L (f₄ δ)) ∈ Lev c (n + 1) M := by
  have h1 := (hd.map f₃).mul (hd.map f₁)
  have h2 := ((hd.map f₀).mul (hd.map f₂)).mul (hd.map f₄)
  have e : Units.map (f₃ : T3 k A →* B) Φ * Units.map (f₁ : T3 k A →* B) Φ =
      Units.map (f₀ : T3 k A →* B) Φ * Units.map (f₂ : T3 k A →* B) Φ *
        Units.map (f₄ : T3 k A →* B) Φ := Units.ext h
  have e' : Units.map (f₃ : T3 k A →* B) Φ' * Units.map (f₁ : T3 k A →* B) Φ' =
      Units.map (f₀ : T3 k A →* B) Φ' * Units.map (f₂ : T3 k A →* B) Φ' *
        Units.map (f₄ : T3 k A →* B) Φ' := Units.ext h'
  rw [e, e'] at h1
  simpa only [map_sub, map_add] using Lev.map L (h1.unique h2)

-- The two ring structures on `A^{⊗4}` (from the tensor product and from the ring) are compared by unfolding.
set_option maxHeartbeats 4000000 in
/-- The linearised pentagon. -/
theorem near_pentagon {n : ℕ} {Φ Φ' : (T3 k A)ˣ} {R : (A ⊗[k] A)ˣ} (h : IsAssociator D ε R Φ)
    (h' : IsAssociator D ε R Φ') {δ : T3 k A} (hd : Near c n Φ Φ' δ) (L : T4 k A →ₗ[k] T3 k A) :
    L (D.face3 δ) + L (D.face1 δ) - (L (D.face0 δ) + L (D.face2 δ) + L (D.face4 δ)) ∈
      Lev c (n + 1) (T3 k A) :=
  near_pentagon_aux (B := T4 k A) D.face0 D.face1 D.face2 D.face3 D.face4 hd
    (congrArg Units.val h.pentagon) (congrArg Units.val h'.pentagon) L

/-- The linearised first hexagon. -/
theorem near_hexagon1 {n : ℕ} {Φ Φ' : (T3 k A)ˣ} {R : (A ⊗[k] A)ˣ} (h : IsAssociator D ε R Φ)
    (h' : IsAssociator D ε R Φ') (hR : (R : A ⊗[k] A) - 1 ∈ Lev c 1 (A ⊗[k] A)) {δ : T3 k A}
    (hd : Near c n Φ Φ' δ) : hexL1 δ ∈ Lev c (n + 1) (T3 k A) := by
  have hr := Near.const hR n
  have h1 := ((((hd.map rot312).mul (hr.map leg13)).mul (hd.map tau23).inv).mul (hr.map leg23)).mul hd
  have h2 := hr.map (cof1 D.Δ)
  have e := h.hexagon1
  have e' := h'.hexagon1
  simp only [um] at e e'
  rw [← e, ← e'] at h1
  have := h1.unique h2
  simp only [map_zero, sub_zero, add_zero] at this
  convert this using 1
  simp only [hexL1, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
    AlgHom.toLinearMap_apply]
  abel

/-- The linearised second hexagon. -/
theorem near_hexagon2 {n : ℕ} {Φ Φ' : (T3 k A)ˣ} {R : (A ⊗[k] A)ˣ} (h : IsAssociator D ε R Φ)
    (h' : IsAssociator D ε R Φ') (hR : (R : A ⊗[k] A) - 1 ∈ Lev c 1 (A ⊗[k] A)) {δ : T3 k A}
    (hd : Near c n Φ Φ' δ) : hexL2 δ ∈ Lev c (n + 1) (T3 k A) := by
  have hr := Near.const hR n
  have h1 := ((((hd.map rot231).inv.mul (hr.map leg13)).mul (hd.map tau12)).mul (hr.map cof3)).mul hd.inv
  have h2 := hr.map (cof2 D.Δ)
  have e := h.hexagon2
  have e' := h'.hexagon2
  simp only [um] at e e'
  rw [← e, ← e'] at h1
  have := Submodule.neg_mem _ (h1.unique h2)
  simp only [map_zero, sub_zero, add_zero] at this
  convert this using 1
  simp only [hexL2, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
    AlgHom.toLinearMap_apply]
  abel

/-- The defects of `W⁻¹ δ` are as small as those of `δ`. -/
theorem winv_defects {n : ℕ} {δ : T3 k A}
    (hp : ∀ L : T4 k A →ₗ[k] T3 k A, L (D.face3 δ) + L (D.face1 δ) -
      (L (D.face0 δ) + L (D.face2 δ) + L (D.face4 δ)) ∈ Lev c n (T3 k A))
    (h1 : hexL1 δ ∈ Lev c n (T3 k A)) (h2 : hexL2 δ ∈ Lev c n (T3 k A)) :
    W.pent (W.winv δ) ∈ Lev c n (T3 k A) ∧ hexL1 (W.winv δ) ∈ Lev c n (T3 k A) ∧
      hexL2 (W.winv δ) ∈ Lev c n (T3 k A) := by
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨Λ, e0, e1, e2, e3, e4⟩ := W.winv_face δ
    have := hp (W.contr4 ∘ₗ Λ)
    simp only [LinearMap.comp_apply, ← e0, ← e1, ← e2, ← e3, ← e4] at this
    convert this using 1
    simp only [EulerData.pent, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.comp_apply,
      AlgHom.toLinearMap_apply]
    abel
  · have := Lev.map W.winv h1
    convert this using 1
    simp only [hexL1, rot312, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.id_apply,
      AlgHom.toLinearMap_apply, AlgHom.comp_apply, W.winv_tau12, W.winv_tau23, map_sub, map_add]
  · have := Lev.map W.winv h2
    convert this using 1
    simp only [hexL2, rot231, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.id_apply,
      AlgHom.toLinearMap_apply, AlgHom.comp_apply, W.winv_tau12, W.winv_tau23, map_sub, map_add]

/-- The effect on `Φ` of a twist by `1 − u` with `u ∈ c^n (A ⊗ A)`. -/
theorem near_twist {n : ℕ} (hn : 1 ≤ n) {F : (A ⊗[k] A)ˣ} {Φ : (T3 k A)ˣ} {u : A ⊗[k] A}
    (hF : (F : A ⊗[k] A) = 1 - u) (hu : u ∈ Lev c n (A ⊗[k] A))
    (hΦ : (Φ : T3 k A) - 1 ∈ Lev c 1 (T3 k A)) :
    Near c n Φ (twist D.Δ F Φ) (-d2 D.Δ u) := by
  have h1 : Near c n 1 F (-u) :=
    ⟨by rw [Units.val_one, sub_self]; exact Submodule.zero_mem _,
      by rw [hF, sub_sub_cancel_left]; exact Submodule.neg_mem _ (Lev.mono hn hu),
      Submodule.neg_mem _ hu, by
        have : (F : A ⊗[k] A) - ((1 : (A ⊗[k] A)ˣ) : A ⊗[k] A) - -u = 0 := by
          rw [hF, Units.val_one]; abel
        rw [this]; exact Submodule.zero_mem _⟩
  have h2 := (((((h1.map leg23).mul (h1.map (cof2 D.Δ))).mul (Near.const hΦ n)).mul
    (h1.map (cof1 D.Δ)).inv).mul (h1.map cof3).inv)
  simp only [map_one, inv_one, one_mul, mul_one, map_neg, neg_neg, add_zero] at h2
  convert h2 using 1
  · rfl
  show -(((leg23 : A ⊗[k] A →ₐ[k] T3 k A).toLinearMap - (cof1 D.Δ).toLinearMap +
    (cof2 D.Δ).toLinearMap - (cof3 : A ⊗[k] A →ₐ[k] T3 k A).toLinearMap) u) = _
  simp only [LinearMap.sub_apply, LinearMap.add_apply, AlgHom.toLinearMap_apply]
  abel

/-- **One step**: if `Φ' ≡ Φ` modulo `c^n` then `Φ' ≡ Φ^F` modulo `c^{n+1}` for the twist
`F = 1 − s(W⁻¹(Φ' − Φ))`. -/
theorem step {N : ℕ} (hc : c ^ N = 0)
    (hl : ∀ a, Algebra.TensorProduct.lid k A
      (Algebra.TensorProduct.map ε (AlgHom.id k A) (D.Δ a)) = a)
    {R : (A ⊗[k] A)ˣ} (hR : (R : A ⊗[k] A) - 1 ∈ Lev c 1 (A ⊗[k] A)) {Φ Φ' : (T3 k A)ˣ}
    (h : IsAssociator D ε R Φ) (h' : IsAssociator D ε R Φ')
    (h1 : (Φ : T3 k A) - 1 ∈ Lev c 1 (T3 k A)) (h1' : (Φ' : T3 k A) - 1 ∈ Lev c 1 (T3 k A))
    {n : ℕ} (hn : 1 ≤ n) (hd : (Φ' : T3 k A) - Φ ∈ Lev c n (T3 k A)) :
    ∃ F : (A ⊗[k] A)ˣ, (F : A ⊗[k] A) = 1 - W.s (W.winv ((Φ' : T3 k A) - Φ)) ∧ IsTwist D ε F ∧
      (F : A ⊗[k] A) - 1 ∈ Lev c 1 (A ⊗[k] A) ∧
      ((twist D.Δ F Φ : (T3 k A)ˣ) : T3 k A) - 1 ∈ Lev c 1 (T3 k A) ∧
      (Φ' : T3 k A) - (twist D.Δ F Φ : (T3 k A)ˣ) ∈ Lev c (n + 1) (T3 k A) := by
  set δ : T3 k A := (Φ' : T3 k A) - Φ with hδ
  set u := W.s (W.winv δ) with hu
  have huL : u ∈ Lev c n (A ⊗[k] A) := Lev.map W.s (Lev.map W.winv hd)
  obtain ⟨F, hF⟩ := (Lev.isNilpotent hc hn huL).isUnit_one_sub
  have hN : Near c n Φ Φ' δ := ⟨h1, h1', hd, by rw [← hδ, sub_self]; exact Submodule.zero_mem _⟩
  have hT := near_twist (D := D) hn hF huL h1
  have hinv : ∀ a, Commute δ (D.coprod3 a) := fun a => (h'.invariant a).sub_left (h.invariant a)
  have hmid : midCounit ε δ = 0 := by rw [hδ, map_sub, h.counit, h'.counit, sub_self]
  have hright : rightCounit ε δ = 0 := by
    rw [hδ, map_sub, h.rightCounit hl, h'.rightCounit hl, sub_self]
  refine ⟨F, hF, ⟨fun a => ?_, ?_, ?_⟩, ?_, hT.right, ?_⟩
  · rw [hF]; exact (Commute.one_left _).sub_left (W.invariant δ hinv a)
  · rw [hF, map_sub, map_one, comm_s]
  · rw [hF, map_sub, map_sub, map_one, map_one, counit_s, W.winv_right δ hright, map_zero, sub_zero]
  · rw [hF, sub_sub_cancel_left]; exact Submodule.neg_mem _ (Lev.mono hn huL)
  · obtain ⟨hp, hx1, hx2⟩ := winv_defects W (near_pentagon h h' hN) (near_hexagon1 h h' hR hN)
      (near_hexagon2 h h' hR hN)
    have key := W.total_weight_eq (W.winv δ)
    rw [W.wtot_winv δ hmid] at key
    have hm : δ + d2 D.Δ u ∈ Lev c (n + 1) (T3 k A) := by
      rw [key]
      refine Submodule.add_mem _ (Submodule.add_mem _ (Lev.map _ hp) (Lev.map _ hx2)) ?_
      exact Lev.map (rot231 : T3 k A →ₐ[k] T3 k A).toLinearMap (Lev.map
        (tau12 : T3 k A →ₐ[k] T3 k A).toLinearMap (Lev.map _ (Submodule.add_mem _
          (Lev.map (tau12 : T3 k A →ₐ[k] T3 k A).toLinearMap hx1) hx2)))
    have e : (Φ' : T3 k A) - (twist D.Δ F Φ : (T3 k A)ˣ) = (δ + d2 D.Δ u) -
        (((twist D.Δ F Φ : (T3 k A)ˣ) : T3 k A) - Φ - -d2 D.Δ u) := by rw [hδ]; abel
    rw [e]
    exact Submodule.sub_mem _ hm hT.eq

/-! ## The iteration -/

theorem twist_one (Φ : (T3 k A)ˣ) : twist D.Δ 1 Φ = Φ := by simp [twist]

theorem isTwist_one : IsTwist D ε 1 :=
  ⟨fun a => Commute.one_left _, by simp, by simp⟩

theorem IsTwist.mul {F G : (A ⊗[k] A)ˣ} (hF : IsTwist D ε F) (hG : IsTwist D ε G) :
    IsTwist D ε (F * G) :=
  ⟨fun a => by rw [Units.val_mul]; exact (hF.invariant a).mul_left (hG.invariant a),
    by rw [Units.val_mul, map_mul, hF.symm, hG.symm],
    by rw [Units.val_mul, map_mul, map_mul, hF.counit, hG.counit, one_mul]⟩

theorem twist_mem_nearOne {F : (A ⊗[k] A)ˣ} {Φ : (T3 k A)ˣ} (hF : F ∈ nearOne c (A ⊗[k] A))
    (hΦ : Φ ∈ nearOne c (T3 k A)) : twist D.Δ F Φ ∈ nearOne c (T3 k A) := by
  have h1 := um_mem_nearOne (k := k) (B := A ⊗[k] A) (C := T3 k A) leg23 hF
  have h2 := um_mem_nearOne (k := k) (B := A ⊗[k] A) (C := T3 k A) (cof2 D.Δ) hF
  have h3 := um_mem_nearOne (k := k) (B := A ⊗[k] A) (C := T3 k A) (cof1 D.Δ) hF
  have h4 := um_mem_nearOne (k := k) (B := A ⊗[k] A) (C := T3 k A) cof3 hF
  exact mul_mem (mul_mem (mul_mem (mul_mem h1 h2) hΦ) (inv_mem h3)) (inv_mem h4)

theorem step_mem {Φ Φ' : (T3 k A)ˣ} (h : Φ ∈ nearOne c (T3 k A)) (h' : Φ' ∈ nearOne c (T3 k A)) :
    W.s (W.winv ((Φ' : T3 k A) - Φ)) ∈ Lev c 1 (A ⊗[k] A) := by
  have hd : (Φ' : T3 k A) - Φ ∈ Lev c 1 (T3 k A) := by
    rw [← sub_sub_sub_cancel_right _ _ (1 : T3 k A)]; exact Submodule.sub_mem _ h' h
  exact Lev.map W.s (Lev.map W.winv hd)

/-- The twist `1 − s(W⁻¹(Φ' − Φ))` of one step, with its inverse given by the geometric sum. -/
noncomputable def stepTwist {N : ℕ} (hc : c ^ N = 0) (Φ Φ' : nearOne c (T3 k A)) : nearOne c (A ⊗[k] A) :=
  oneSub hc (step_mem W Φ.2 Φ'.2)

theorem stepTwist_val {N : ℕ} (hc : c ^ N = 0) (Φ Φ' : nearOne c (T3 k A)) :
    ((stepTwist W hc Φ Φ' : (A ⊗[k] A)ˣ) : A ⊗[k] A) =
      1 - W.s (W.winv (((Φ' : (T3 k A)ˣ) : T3 k A) - (Φ : (T3 k A)ˣ))) := rfl

/-- The product of the first `n` step twists. -/
noncomputable def twistSeq {N : ℕ} (hc : c ^ N = 0) (Φ Φ' : nearOne c (T3 k A)) : ℕ → nearOne c (A ⊗[k] A)
  | 0 => 1
  | n + 1 => stepTwist W hc ⟨twist D.Δ (twistSeq hc Φ Φ' n) Φ, twist_mem_nearOne (twistSeq hc Φ Φ' n).2 Φ.2⟩ Φ' *
      twistSeq hc Φ Φ' n

/-- **Uniqueness up to twist, with an explicit twist.** Let `c^N = 0`. If `Φ, Φ'` satisfy the conditions of Theorem A
for the same `R` and `Φ, Φ', R ≡ 1` modulo `c`, then `Φ' = Φ^F` for the product `F` of the first `N` step twists. -/
theorem twistSeq_spec {N : ℕ} (hc : c ^ N = 0) (hco : ∀ a, D.coprod3' a = D.coprod3 a)
    (hl : ∀ a, Algebra.TensorProduct.lid k A
      (Algebra.TensorProduct.map ε (AlgHom.id k A) (D.Δ a)) = a)
    {R : (A ⊗[k] A)ˣ} (hR : (R : A ⊗[k] A) - 1 ∈ Lev c 1 (A ⊗[k] A))
    (hRΔ : ∀ a, Commute (R : A ⊗[k] A) (D.Δ a))
    (hRF : ∀ X : A ⊗[k] A, (∀ a, Commute X (D.Δ a)) → Commute (R : A ⊗[k] A) X)
    {Φ Φ' : (T3 k A)ˣ} (h : IsAssociator D ε R Φ) (h' : IsAssociator D ε R Φ')
    (h1 : (Φ : T3 k A) - 1 ∈ Lev c 1 (T3 k A)) (h1' : (Φ' : T3 k A) - 1 ∈ Lev c 1 (T3 k A)) :
    IsTwist D ε ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ N : (A ⊗[k] A)ˣ)) ∧
      (((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ N : (A ⊗[k] A)ˣ) : (A ⊗[k] A)ˣ) : A ⊗[k] A) - 1 ∈ Lev c 1 (A ⊗[k] A) ∧
      twist D.Δ ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ N : (A ⊗[k] A)ˣ)) Φ = Φ' := by
  have key : ∀ n : ℕ, IsTwist D ε ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ)) ∧
      (((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ) : (A ⊗[k] A)ˣ) : A ⊗[k] A) - 1 ∈ Lev c 1 (A ⊗[k] A) ∧
      ((twist D.Δ ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ)) Φ : (T3 k A)ˣ) : T3 k A) - 1 ∈ Lev c 1 (T3 k A) ∧
      (Φ' : T3 k A) - (twist D.Δ ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ)) Φ : (T3 k A)ˣ) ∈ Lev c (n + 1) (T3 k A) := by
    intro n
    induction n with
    | zero =>
      refine ⟨isTwist_one, ?_, ?_, ?_⟩
      · exact (twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ 0).2
      · rw [twistSeq, Subgroup.coe_one, twist_one]; exact h1
      · rw [twistSeq, Subgroup.coe_one, twist_one, ← sub_sub_sub_cancel_right _ _ (1 : T3 k A)]
        exact Submodule.sub_mem _ h1' h1
    | succ n ih =>
      obtain ⟨hF, hF1, hT1, hd⟩ := ih
      have hA := isAssociator_twist h hF hco hl hRΔ (hRF _ hF.invariant)
      obtain ⟨G, hG, hGt, hG1, hGT, hGd⟩ := step W hc hl hR hA h' hT1 h1' (Nat.succ_pos n) hd
      have e : (twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ (n + 1) : (A ⊗[k] A)ˣ) = G * (twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ) := by
        
        refine Units.ext ?_
        change (((stepTwist W hc _ _ : (A ⊗[k] A)ˣ) * _ : (A ⊗[k] A)ˣ) : A ⊗[k] A) = _
        rw [Units.val_mul, Units.val_mul, stepTwist_val, hG]
      have e' : twist D.Δ ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ (n + 1) : (A ⊗[k] A)ˣ)) Φ =
          twist D.Δ G (twist D.Δ ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ)) Φ) := by
        rw [e, twist_twist hF.invariant]
      refine ⟨e ▸ hGt.mul hF, ?_, e' ▸ hGT, e' ▸ hGd⟩
      have : ((G * (twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ) : (A ⊗[k] A)ˣ) : A ⊗[k] A) - 1 =
          ((G : A ⊗[k] A) - 1) * ((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ) : (A ⊗[k] A)ˣ) +
            ((((twistSeq W hc ⟨Φ, h1⟩ ⟨Φ', h1'⟩ n : (A ⊗[k] A)ˣ) : (A ⊗[k] A)ˣ) : A ⊗[k] A) - 1) := by
        rw [Units.val_mul]; noncomm_ring
      rw [e, this]
      exact Submodule.add_mem _ (Lev.mul_right _ hG1) hF1
  obtain ⟨hF, hF1, -, hd⟩ := key N
  exact ⟨hF, hF1, (Units.ext (sub_eq_zero.1 (Lev.eq_zero hc (Lev.mono (Nat.le_succ N) hd)))).symm⟩

end Step

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
