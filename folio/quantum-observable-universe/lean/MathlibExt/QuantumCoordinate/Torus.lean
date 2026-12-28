import MathlibExt.QuantumCoordinate.BraidOperators
import MathlibExt.PBWCrystal.WeightMoves
import MathlibExt.QuantumCoordinate.PBWBasis

/-!
# The torus of a quantum group, and weights

* `Kt`: the product `K_ν = ∏ K_i^{ν_i}` for `ν ∈ ℤ^I`; `T_KU`: `T_i(K_ν) = K_{s_i ν}`;
* `mon_wt`, `PP_wt`: the PBW monomial with the data `n₁, n₂, …` of the word `i₁ i₂ …` has the weight `−∑ n_k s_{i₁} ⋯ s_{i_{k−1}}(α_{i_k})`;
* `coord_wt`: a vector of weight `−β` has non-zero coordinates only at the PBW monomials of weight `−β`. This uses that the form of `C` is
  definite and that `q^m − q^n` is a unit for `m ≠ n`.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 3.1.1, 37.1.3
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq Laced Good Wt tw UqG)
open QuantumWeight.PBWCrystal.Weyl (PosDef s form)
open scoped QuantumWeight.PBWCrystal.Weyl

variable {I : Type*} [Fintype I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ}

section Tor
variable {A : Type*} [Monoid A]

/-- `ν ↦ ∏ K_i^{ν_i}`. -/
def tor (g : Gens I A) (h : ∀ i j, Commute (g.k i) (g.k j)) : (I → Multiplicative ℤ) →* Aˣ :=
  MonoidHom.noncommPiCoprod (fun i => zpowersHom Aˣ (g.k i)) fun i j _ _ _ => ((h i j).zpow_right _).zpow_left _

/-- `K_ν`. -/
def Kt (g : Gens I A) (h : ∀ i j, Commute (g.k i) (g.k j)) (ν : I → ℤ) : Aˣ := tor g h fun i => Multiplicative.ofAdd (ν i)

variable {g : Gens I A} {h : ∀ i j, Commute (g.k i) (g.k j)}

theorem Kt_zero : Kt g h 0 = 1 := map_one (tor g h)
theorem Kt_add (μ ν : I → ℤ) : Kt g h (μ + ν) = Kt g h μ * Kt g h ν := map_mul (tor g h) _ _
theorem Kt_neg (ν : I → ℤ) : Kt g h (-ν) = (Kt g h ν)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one, ← Kt_add, neg_add_cancel, Kt_zero]
theorem Kt_e [DecidableEq I] (i : I) : Kt g h (Weyl.e i) = g.k i := by
  have : (fun j => Multiplicative.ofAdd (Weyl.e i j)) = Pi.mulSingle (M := fun _ : I => Multiplicative ℤ) i (Multiplicative.ofAdd 1) := by
    funext j
    by_cases hj : j = i
    · subst hj; simp [Weyl.e]
    · simp [Weyl.e, hj]
  rw [Kt, this, tor, MonoidHom.noncommPiCoprod_mulSingle]; simp

theorem Kt_nsmul (n : ℕ) (ν : I → ℤ) : Kt g h ((n : ℤ) • ν) = Kt g h ν ^ n := by
  induction n with
  | zero => rw [Nat.cast_zero, zero_smul, Kt_zero, pow_zero]
  | succ n ih => rw [Nat.cast_succ, add_smul, one_smul, Kt_add, ih, pow_succ]

/-- Induction on `ℤ^I`. -/
theorem lat_ind [DecidableEq I] {P : (I → ℤ) → Prop} (h0 : P 0) (ha : ∀ x y, P x → P y → P (x + y)) (hn : ∀ x, P x → P (-x))
    (he : ∀ i, P (Weyl.e i)) (ν : I → ℤ) : P ν := by
  have h1 : ν = ∑ i, ν i • Weyl.e i := by
    funext j; simp [Weyl.e, Finset.sum_apply, Pi.single_apply]
  rw [h1]
  refine Finset.sum_induction _ P ha h0 fun i _ => ?_
  generalize ν i = n
  induction n with
  | zero => simpa using h0
  | succ n ih => rw [add_smul, one_smul]; exact ha _ _ ih (he i)
  | pred n ih => rw [sub_smul, one_smul, sub_eq_add_neg]; exact ha _ _ ih (hn _ (he i))

end Tor

variable [DecidableEq I]

section
variable {A : Type*} [Ring A] [Algebra K A] {g : Gens I A}

theorem Kt_wt {h : ∀ i j, Commute (g.k i) (g.k j)} {x : A} (f : (I → ℤ) →ₗ[ℤ] ℤ) (hx : ∀ i, Wt (g.k i) (q ^ f (Weyl.e i)) x) (ν : I → ℤ) :
    Wt (Kt g h ν) (q ^ f ν) x := by
  induction ν using lat_ind with
  | h0 => rw [Kt_zero, map_zero, zpow_zero]; exact Wt.one
  | ha μ ν h1 h2 => rw [Kt_add, map_add, zpow_add]; exact h1.gmul h2
  | hn ν h1 => rw [Kt_neg, map_neg]; exact h1.inv'
  | he i => rw [Kt_e]; exact hx i

variable {r : I → K} (H : IsUq C q r g)
include H

theorem Kt_f (ν : I → ℤ) (j : I) : Wt (Kt g H.kk ν) (q ^ (-(ν ⬝[C] Weyl.e j))) (g.f j) := by
  have := Kt_wt (q := q) (h := H.kk) (x := g.f j) (-((Weyl.form C).flip (Weyl.e j))) (fun i => by
    have h := H.kf i j
    simpa [PosDef.e_dot, PosDef.mul_e] using h) ν
  simpa using this

theorem Kt_e' (ν : I → ℤ) (j : I) : Wt (Kt g H.kk ν) (q ^ (ν ⬝[C] Weyl.e j)) (g.e j) := by
  have := Kt_wt (q := q) (h := H.kk) (x := g.e j) ((Weyl.form C).flip (Weyl.e j)) (fun i => by
    have h := H.ke i j
    simpa [PosDef.e_dot, PosDef.mul_e] using h) ν
  simpa using this
end

theorem Kt_map {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B] {g : Gens I A} (φ : A →ₐ[K] B)
    (h : ∀ i j, Commute (g.k i) (g.k j)) (h' : ∀ i j, Commute ((g.map φ).k i) ((g.map φ).k j)) (ν : I → ℤ) :
    Units.map (φ : A →* B) (Kt g h ν) = Kt (g.map φ) h' ν := by
  induction ν using lat_ind with
  | h0 => rw [Kt_zero, Kt_zero, map_one]
  | ha μ ν h1 h2 => rw [Kt_add, Kt_add, map_mul, h1, h2]
  | hn ν h1 => rw [Kt_neg, Kt_neg, map_inv, h1]
  | he i => rw [Kt_e, Kt_e]; rfl

section UqG
variable (r : I → K)

/-- `K_ν` in the quantum group. -/
noncomputable def KU (C : SymmCartan I) (q : Kˣ) (r : I → K) (ν : I → ℤ) : (UqG C q r)ˣ := Kt (UqG.gen C q r) (UqG.isUq C q r).kk ν

variable {r}

theorem T_KU (hC : Laced C) (G : Good C q r) (i : I) (ν : I → ℤ) :
    Lusztig.T hC G i (KU C q r ν) = KU C q r (s C i ν) := by
  have h : ∀ ν, Units.map (Lusztig.T hC G i : UqG C q r →* UqG C q r) (KU C q r ν) = KU C q r (s C i ν) := by
    intro ν
    unfold KU
    induction ν using lat_ind with
    | h0 => rw [Kt_zero, map_zero, Kt_zero, map_one]
    | ha μ ν h1 h2 => rw [Kt_add, map_add, Kt_add, map_mul, h1, h2]
    | hn ν h1 => rw [Kt_neg, map_neg, Kt_neg, map_inv, h1]
    | he j =>
      have h1 := congrFun (congrArg Gens.k (Lusztig.map_T hC G i)) j
      rw [Kt_e, PosDef.s_ne, sub_eq_add_neg, Kt_add, Kt_neg, Kt_e]
      refine h1.trans ?_
      change (UqG.gen C q r).k j * (UqG.gen C q r).k i ^ (-C.A i j) = _
      congr 1
      have h2 : ∀ n : ℤ, Kt (UqG.gen C q r) (UqG.isUq C q r).kk (n • Weyl.e i) = (UqG.gen C q r).k i ^ n := fun n => by
        induction n with
        | zero => rw [zero_smul, Kt_zero, zpow_zero]
        | succ n ih => rw [add_smul, one_smul, Kt_add, ih, Kt_e, zpow_add_one]
        | pred n ih => rw [sub_smul, one_smul, sub_eq_add_neg, Kt_add, ih, Kt_neg, Kt_e, zpow_sub_one]
      rw [h2, zpow_neg]
  exact congrArg Units.val (h ν)

/-- **The weight of a PBW monomial.** -/
theorem mon_wt (hC : Laced C) (G : Good C q r) (x : List (I × ℕ)) (ν : I → ℤ) :
    Wt (KU C q r ν) (q ^ (-(ν ⬝[C] Lusztig.wtl C x))) ((Lusztig.braidData hC G).mon x) := by
  induction x generalizing ν with
  | nil =>
    change Wt _ (q ^ (-(ν ⬝[C] (0 : I → ℤ)))) (1 : UqG C q r)
    simp [Wt]
  | cons p x ih =>
    obtain ⟨i, n⟩ := p
    have h1 : Wt (KU C q r ν) ((q ^ (-(ν ⬝[C] Weyl.e i))) ^ n) (dp (q ^ C.d i) ((UqG.gen C q r).f i) n) := by
      refine Wt.smul _ ?_
      induction n with
      | zero => simp [Wt]
      | succ n ihn => rw [pow_succ, pow_succ]; exact ihn.mul (Kt_f (UqG.isUq C q r) ν i)
    have h2 : Wt (KU C q r ν) (q ^ (-(ν ⬝[C] s C i (Lusztig.wtl C x)))) (Lusztig.T hC G i ((Lusztig.braidData hC G).mon x)) := by
      have h3 := congrArg (Lusztig.T hC G i) (ih (s C i ν))
      rw [map_mul, map_smul, map_mul, T_KU, show s C i (s C i ν) = ν from LinearMap.congr_fun (PosDef.s_s i) ν] at h3
      have h4 : s C i ν ⬝[C] Lusztig.wtl C x = ν ⬝[C] s C i (Lusztig.wtl C x) := by
        rw [← PosDef.s_form i, show s C i (s C i ν) = ν from LinearMap.congr_fun (PosDef.s_s i) ν]
      rw [h4] at h3; exact h3
    have h5 := h1.mul h2
    rw [← zpow_natCast, ← zpow_mul, ← zpow_add] at h5
    have h6 : -(ν ⬝[C] Lusztig.wtl C ((i, n) :: x)) = -(ν ⬝[C] Weyl.e i) * n + -(ν ⬝[C] s C i (Lusztig.wtl C x)) := by
      rw [Lusztig.wtl, map_add, map_zsmul, smul_eq_mul]; ring
    rw [h6]; exact h5
end UqG

/-! ### Weights of `U_q^-` -/

local notation "U" => UqMinus C q
local notation "𝐅" => UqMinus.F C q

/-- Conjugation by `K_ν` on `U_q^-`. -/
noncomputable def wop (C : SymmCartan I) (q : Kˣ) (ν : I → ℤ) : UqMinus C q →ₐ[K] UqMinus C q := Lusztig.scal fun j => q ^ (-(ν ⬝[C] Weyl.e j))

theorem wop_F (ν : I → ℤ) (j : I) : wop C q ν (𝐅 j) = ((q ^ (-(ν ⬝[C] Weyl.e j)) : Kˣ) : K) • 𝐅 j := by simp [wop, Lusztig.scal]

theorem KU_ι (r : I → K) (ν : I → ℤ) (x : U) :
    (KU C q r ν : UqG C q r) * Lusztig.ι C q r x = Lusztig.ι C q r (wop C q ν x) * KU C q r ν := by
  refine LinearMap.congr_fun (UqMinus.linear_ext C q
    (f := (LinearMap.mulLeft K (KU C q r ν : UqG C q r)) ∘ₗ (Lusztig.ι C q r).toLinearMap)
    (g := (LinearMap.mulRight K (KU C q r ν : UqG C q r)) ∘ₗ (Lusztig.ι C q r).toLinearMap ∘ₗ (wop C q ν).toLinearMap) (by simp) fun j x hx => ?_) x
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.mulLeft_apply, LinearMap.mulRight_apply] at hx ⊢
  have h := Kt_f (UqG.isUq C q r) ν j
  unfold Wt at h
  rw [map_mul, map_mul, map_mul, wop_F, Lusztig.ι_F, ← mul_assoc]
  unfold KU at hx ⊢
  rw [h, smul_mul_assoc, mul_assoc, hx, map_smul, Lusztig.ι_F, smul_mul_assoc, smul_mul_assoc, mul_assoc]

/-- `x` has weight `−μ`. -/
def HasWt (C : SymmCartan I) (q : Kˣ) (μ : I → ℤ) (x : UqMinus C q) : Prop := ∀ ν, wop C q ν x = ((q ^ (-(ν ⬝[C] μ)) : Kˣ) : K) • x

theorem HasWt.one : HasWt C q 0 1 := fun ν => by simp
theorem HasWt.mul {μ ν : I → ℤ} {x y : U} (h : HasWt C q μ x) (h' : HasWt C q ν y) : HasWt C q (μ + ν) (x * y) := fun κ => by
  rw [map_mul, h, h', smul_mul_smul_comm, ← Units.val_mul, ← zpow_add, map_add, neg_add]
theorem HasWt.F (j : I) : HasWt C q (Weyl.e j) (𝐅 j) := fun ν => wop_F ν j
theorem HasWt.smul {μ : I → ℤ} {x : U} (h : HasWt C q μ x) (a : K) : HasWt C q μ (a • x) := fun ν => by rw [map_smul, h, smul_comm]
theorem HasWt.pow {μ : I → ℤ} {x : U} (h : HasWt C q μ x) (n : ℕ) : HasWt C q (n • μ) (x ^ n) := by
  induction n with
  | zero => rw [zero_smul, pow_zero]; exact .one
  | succ n ih => rw [succ_nsmul, pow_succ]; exact ih.mul h

variable (hC : Laced C) (G : Gen q) (H : PosDef C)
include H

theorem PP_wt {x : List (I × ℕ)} (h : Weyl.Red C (x.map Prod.fst)) : HasWt C q (Lusztig.wtl C x) (Lusztig.PP hC G.good x) := fun ν => by
  refine Lusztig.ι_injective (rr C q) hC ?_
  have h1 := KU_ι (rr C q) ν (Lusztig.PP hC G.good x)
  have h2 : (KU C q (rr C q) ν : UqG C q (rr C q)) * _ = _ := mon_wt hC G.good x ν
  rw [Lusztig.ι_PP hC G.good H h, h2, ← smul_mul_assoc] at h1
  rw [map_smul, Lusztig.ι_PP hC G.good H h]
  exact ((Units.mul_left_inj _).1 h1).symm

/-- A vector of weight `β` has coordinates only at the PBW monomials of weight `β`. -/
theorem coord_wt {w : List I} (hw : Weyl.Long C w) {β : I → ℤ} {x : U} (hx : HasWt C q β x) (a : Lusztig.Lab w) (ha : Lusztig.wtl C a.1 ≠ β) :
    (ppBasis hC G H hw).repr x a = 0 := by
  set b := ppBasis hC G H hw
  set ν := Lusztig.wtl C a.1 - β with hν
  have h1 : ∀ y, b.repr (wop C q ν y) a = ((q ^ (-(ν ⬝[C] Lusztig.wtl C a.1)) : Kˣ) : K) * b.repr y a := by
    refine LinearMap.congr_fun (b.ext (f₁ := (Finsupp.lapply a) ∘ₗ b.repr.toLinearMap ∘ₗ (wop C q ν).toLinearMap)
      (f₂ := ((q ^ (-(ν ⬝[C] Lusztig.wtl C a.1)) : Kˣ) : K) • ((Finsupp.lapply a) ∘ₗ b.repr.toLinearMap)) fun c => ?_)
    have h2 := PP_wt hC G H (x := c.1) (by rw [c.2]; exact hw.1) ν
    rw [← ppBasis_apply hC G H hw c] at h2
    change b.repr (wop C q ν (b c)) a = _ * b.repr (b c) a
    rw [h2, map_smul, Module.Basis.repr_self, Finsupp.smul_apply, smul_eq_mul]
    by_cases hc : c = a
    · rw [hc]
    · rw [Finsupp.single_apply, if_neg hc, mul_zero, mul_zero]
  have h2 := h1 x
  rw [hx ν, map_smul, Finsupp.smul_apply, smul_eq_mul, ← sub_eq_zero, ← sub_mul] at h2
  have h3 : 0 < ν ⬝[C] ν := H ν (sub_ne_zero.2 ha)
  have h4 : ν ⬝[C] ν = ν ⬝[C] Lusztig.wtl C a.1 - ν ⬝[C] β := by rw [← map_sub]
  exact (IsUnit.mul_right_eq_zero (G.sub_pz (by omega))).1 h2

end MathlibExt.QuantumCoordinate
