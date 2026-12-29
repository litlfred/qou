import MathlibExt.SL2SymPowerSpinOne
import MathlibExt.SL2BinaryForms
import Mathlib.Data.Complex.Basic

/-!
# The symmetric powers of the spin-one representation of `SL₂(ℂ)`

`sub g` is the substitution on `ℂ[X₀, X₁, X₂]` that extends the representation `V(2)` on the linear forms.
`group_decomposition`: the isomorphism
of `SL2SymPowerSpinOne.decomposition` commutes with the group, so `Sym^d(V(2)) = V(2d) ⊕ V(2d − 4) ⊕ ⋯` as representations of the group.

The forms of degree `d` integrate the `sl₂`-module structure: this holds for `V(2)`, for tensor products, and for
quotients, and the forms of
degree `d + 1` are a quotient of the tensor product of those of degree `1` and `d`.
-/

set_option autoImplicit false

open MvPolynomial Sl2Mod
open scoped TensorProduct

namespace MathlibExt.SL2SymPowerSpinOne

/-- The substitution that extends `V(2)`. -/
noncomputable def sub {R : Type*} [CommRing R] (g : SL2 R) : MvPolynomial (Fin 3) R →ₐ[R] MvPolynomial (Fin 3) R :=
  aeval ![C (g.a ^ 2) * X 0 + C (g.a * g.c) * X 1 + C (g.c ^ 2) * X 2,
    C (2 * g.a * g.b) * X 0 + C (g.a * g.d + g.b * g.c) * X 1 + C (2 * g.c * g.d) * X 2,
    C (g.b ^ 2) * X 0 + C (g.b * g.d) * X 1 + C (g.d ^ 2) * X 2]

theorem sub_X {R : Type*} [CommRing R] (g : SL2 R) :
    sub g (X 0) = C (g.a ^ 2) * X 0 + C (g.a * g.c) * X 1 + C (g.c ^ 2) * X 2 ∧
    sub g (X 1) = C (2 * g.a * g.b) * X 0 + C (g.a * g.d + g.b * g.c) * X 1 + C (2 * g.c * g.d) * X 2 ∧
    sub g (X 2) = C (g.b ^ 2) * X 0 + C (g.b * g.d) * X 1 + C (g.d ^ 2) * X 2 := by
  simp [sub]

/-- The quadratic form is invariant. -/
theorem sub_Q {R : Type*} [CommRing R] (g : SL2 R) : sub g (Q : MvPolynomial (Fin 3) R) = Q := by
  have h : (C g.a * C g.d - C g.b * C g.c : MvPolynomial (Fin 3) R) = 1 := by rw [← map_mul, ← map_mul, ← map_sub, g.det, map_one]
  rw [Q, map_sub, map_pow, map_mul, map_mul, map_ofNat, (sub_X g).1, (sub_X g).2.1, (sub_X g).2.2]
  simp only [map_add, map_mul, map_pow, map_ofNat]
  linear_combination (X 1 ^ 2 - 4 * X 0 * X 2) * (C g.a * C g.d - C g.b * C g.c + 1) * h

theorem sub_mul {R : Type*} [CommRing R] (g h : SL2 R) : sub (g * h) = (sub g).comp (sub h) := by
  refine MvPolynomial.algHom_ext fun i => ?_
  have hC : ∀ r : R, sub g (C r) = C r := fun r => (sub g).commutes r
  rw [AlgHom.comp_apply]
  fin_cases i
  · change sub (g * h) (X 0) = sub g (sub h (X 0))
    rw [(sub_X _).1, (sub_X h).1]
    simp only [map_add, map_mul, map_pow, map_ofNat, hC, (sub_X g).1, (sub_X g).2.1, (sub_X g).2.2, SL2.mul_a, SL2.mul_c]
    ring
  · change sub (g * h) (X 1) = sub g (sub h (X 1))
    rw [(sub_X _).2.1, (sub_X h).2.1]
    simp only [map_add, map_mul, map_pow, map_ofNat, hC, (sub_X g).1, (sub_X g).2.1, (sub_X g).2.2, SL2.mul_a, SL2.mul_b, SL2.mul_c,
        SL2.mul_d]
    ring
  · change sub (g * h) (X 2) = sub g (sub h (X 2))
    rw [(sub_X _).2.2, (sub_X h).2.2]
    simp only [map_add, map_mul, map_pow, map_ofNat, hC, (sub_X g).1, (sub_X g).2.1, (sub_X g).2.2, SL2.mul_b, SL2.mul_d]
    ring

theorem sub_one {R : Type*} [CommRing R] : sub (1 : SL2 R) = AlgHom.id R (MvPolynomial (Fin 3) R) := by
  refine MvPolynomial.algHom_ext fun i => ?_
  fin_cases i <;> simp [sub]

theorem sub_hom {R : Type*} [CommRing R] (g : SL2 R) (d : ℕ) {p : MvPolynomial (Fin 3) R} (hp : p ∈ homogeneousSubmodule (Fin 3) R d) :
    sub g p ∈ homogeneousSubmodule (Fin 3) R d := by
  rw [mem_homogeneousSubmodule] at hp ⊢
  have h1 : ∀ r s t : R, (C r * X 0 + C s * X 1 + C t * X 2 : MvPolynomial (Fin 3) R).IsHomogeneous 1 := fun r s t =>
    (((isHomogeneous_C_mul_X r 0)).add (isHomogeneous_C_mul_X s 1)).add (isHomogeneous_C_mul_X t 2)
  let v : Fin 3 → MvPolynomial (Fin 3) R := ![C (g.a ^ 2) * X 0 + C (g.a * g.c) * X 1 + C (g.c ^ 2) * X 2,
    C (2 * g.a * g.b) * X 0 + C (g.a * g.d + g.b * g.c) * X 1 + C (2 * g.c * g.d) * X 2,
    C (g.b ^ 2) * X 0 + C (g.b * g.d) * X 1 + C (g.d ^ 2) * X 2]
  have := hp.aeval v (n := 1) (fun i => by
      fin_cases i
      exacts [h1 (g.a ^ 2) (g.a * g.c) (g.c ^ 2), h1 (2 * g.a * g.b) (g.a * g.d + g.b * g.c) (2 * g.c * g.d), h1 (g.b ^ 2) (g.b * g.d)
          (g.d ^ 2)])
  rw [one_mul] at this; exact this

theorem der_hom {R : Type*} [CommRing R] (D : Derivation R (MvPolynomial (Fin 3) R) (MvPolynomial (Fin 3) R)) (hD : ∀ i,
    (D (X i)).IsHomogeneous 1)
    (d : ℕ) {p : MvPolynomial (Fin 3) R} (hp : p ∈ homogeneousSubmodule (Fin 3) R d) : D p ∈ homogeneousSubmodule (Fin 3) R d := by
  refine hom_induction (S := (homogeneousSubmodule (Fin 3) R d).comap D.toLinearMap) (fun a b c h => ?_) hp
  change D (mon a b c) ∈ homogeneousSubmodule (Fin 3) R d
  have pw : ∀ (i : Fin 3) (k : ℕ), D (X i ^ k) ∈ homogeneousSubmodule (Fin 3) R k := fun i k => by
    rw [Derivation.leibniz_pow]
    rcases k with _ | k
    · simp
    · refine Submodule.smul_of_tower_mem _ _ ?_
      rw [mem_homogeneousSubmodule, smul_eq_mul]
      exact ((isHomogeneous_X R i).pow k).mul (hD i) |> fun h => by simpa using h
  have hp : ∀ (i : Fin 3) (k : ℕ), (X i ^ k : MvPolynomial (Fin 3) R).IsHomogeneous k := fun i k => by
    simpa using (isHomogeneous_X R i).pow k
  rw [mon, Derivation.leibniz, Derivation.leibniz, mem_homogeneousSubmodule, ← h, smul_eq_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul]
  refine ((((hp 0 a).mul (hp 1 b)).mul (pw 2 c)).add ?_)
  have h2 := (hp 2 c).mul (((hp 0 a).mul (pw 1 b)).add (by rw [add_comm a b]; exact (hp 1 b).mul (pw 0 a)))
  rwa [add_comm c] at h2

/-- The forms of degree `d`. -/
abbrev Fm (d : ℕ) : Type := homogeneousSubmodule (Fin 3) ℂ d

theorem gens_hom (i : Fin 3) : (dE (X i : MvPolynomial (Fin 3) ℂ)).IsHomogeneous 1 ∧ (dF (X i : MvPolynomial (Fin 3) ℂ)).IsHomogeneous 1 ∧
    (dH (X i : MvPolynomial (Fin 3) ℂ)).IsHomogeneous 1 := by
  have h2 : ∀ j : Fin 3, (2 * X j : MvPolynomial (Fin 3) ℂ).IsHomogeneous 1 := fun j => by
    have := isHomogeneous_C_mul_X (2 : ℂ) j; rwa [map_ofNat] at this
  have hX : ∀ j : Fin 3, (X j : MvPolynomial (Fin 3) ℂ).IsHomogeneous 1 := isHomogeneous_X ℂ
  have h0 : (0 : MvPolynomial (Fin 3) ℂ).IsHomogeneous 1 := isHomogeneous_zero _ _ _
  refine ⟨?_, ?_, ?_⟩ <;> fin_cases i <;> simp only [dE, dF, dH, mkDerivation_X] <;>
    first | exact h2 _ | exact hX _ | exact h0 | exact (h2 _).neg

/-- `sl₂` on the forms of degree `d`. -/
noncomputable def repF (d : ℕ) : Rep ℂ (Fm d) :=
  Rep.ofApply (dE.toLinearMap.restrict fun _ h => der_hom dE (fun i => (gens_hom i).1) d h)
    (dF.toLinearMap.restrict fun _ h => der_hom dF (fun i => (gens_hom i).2.1) d h)
    (dH.toLinearMap.restrict fun _ h => der_hom dH (fun i => (gens_hom i).2.2) d h)
    (fun x => Subtype.ext ((sub_eq_iff_eq_add.2 (rep.ef_apply x.1))))
    (fun x => Subtype.ext ((sub_eq_iff_eq_add.2 (rep.he_apply x.1))))
    (fun x => Subtype.ext ((sub_eq_iff_eq_add.2 (rep.hf_apply x.1))))

/-- The group on the forms of degree `d`. -/
noncomputable def subF (d : ℕ) : Representation ℂ (SL2 ℂ) (Fm d) where
  toFun g := (sub g).toLinearMap.restrict fun _ h => sub_hom g d h
  map_one' := LinearMap.ext fun x => Subtype.ext (DFunLike.congr_fun sub_one x.1)
  map_mul' g h := LinearMap.ext fun x => Subtype.ext (DFunLike.congr_fun (sub_mul g h) x.1)

/-- A quotient of an integrating pair integrates. -/
theorem integrates_of_surjective {M N : Type*} [AddCommGroup M] [Module ℂ M] [Module ℚ M] [AddCommGroup N] [Module ℂ N] [Module ℚ N]
    {A : Representation ℂ (SL2 ℂ) M} {B : Representation ℂ (SL2 ℂ) N} {ρ : Rep ℂ M} {σ : Rep ℂ N} (h : SL2.Integrates A ρ)
    {φ : M →ₗ[ℂ] N} (hs : Function.Surjective φ) (hi : Intertwines ρ σ φ) (hg : ∀ g x, φ (A g x) = B g (φ x)) : SL2.Integrates B σ := by
  have nil : ∀ (X : Module.End ℂ M) (Y : Module.End ℂ N), φ ∘ₗ X = Y ∘ₗ φ → IsNilpotent X → IsNilpotent Y := fun X Y e ⟨k, hk⟩ => by
    refine ⟨k, LinearMap.ext fun y => ?_⟩
    obtain ⟨x, rfl⟩ := hs y
    have : ∀ j, (Y ^ j) (φ x) = φ ((X ^ j) x) := fun j => by
      induction j with
      | zero => rfl
      | succ j ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, ih]; exact (LinearMap.congr_fun e _).symm
    rw [this, hk]; simp
  have ex : ∀ (X : Module.End ℂ M) (Y : Module.End ℂ N), φ ∘ₗ X = Y ∘ₗ φ → IsNilpotent X → ∀ t : ℂ, ∀ x,
      φ (IsNilpotent.exp (t • X) x) = IsNilpotent.exp (t • Y) (φ x) := fun X Y e hX t x =>
    (LinearMap.congr_fun (Module.End.commute_exp_left_of_commute (hX.smul t) ((nil X Y e hX).smul t)
      (by rw [LinearMap.smul_comp, LinearMap.comp_smul, e])) x).symm
  refine ⟨nil _ _ hi.e h.nil_e, nil _ _ hi.f h.nil_f, fun t => LinearMap.ext fun y => ?_, fun t => LinearMap.ext fun y => ?_⟩
  · obtain ⟨x, rfl⟩ := hs y
    rw [← hg, h.upper, ex _ _ hi.e h.nil_e]
  · obtain ⟨x, rfl⟩ := hs y
    rw [← hg, h.lower, ex _ _ hi.f h.nil_f]

/-- `V(2)` in coordinates. -/
theorem repV_two (g : SL2 ℂ) (v : Fin 3 → ℂ) : SL2.repV 2 g v =
    ![g.a ^ 2 * v 0 + 2 * g.a * g.b * v 1 + g.b ^ 2 * v 2, g.a * g.c * v 0 + (g.a * g.d + g.b * g.c) * v 1 + g.b * g.d * v 2,
      g.c ^ 2 * v 0 + 2 * g.c * g.d * v 1 + g.d ^ 2 * v 2] := by
  refine SL2.form_injective 2 ?_
  rw [SL2.form_repV]
  funext z
  rw [SL2.subst_apply, SL2.form_apply, SL2.form_apply, Fin.sum_univ_three, Fin.sum_univ_three]
  simp
  ring

/-- The linear forms are `V(2)`. -/
noncomputable def lin : (Fin 3 → ℂ) →ₗ[ℂ] Fm 1 where
  toFun v := ⟨v 0 • X 0 + v 1 • X 1 + v 2 • X 2, Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ (isHomogeneous_X _ _))
    (Submodule.smul_mem _ _ (isHomogeneous_X _ _))) (Submodule.smul_mem _ _ (isHomogeneous_X _ _))⟩
  map_add' u v := Subtype.ext (by simp only [Pi.add_apply, add_smul, Submodule.coe_add]; abel)
  map_smul' c v := Subtype.ext (by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, RingHom.id_apply, Submodule.coe_smul, smul_add])

theorem lin_surj : Function.Surjective lin := by
  rintro ⟨p, hp⟩
  have h : homogeneousSubmodule (Fin 3) ℂ 1 ≤ (LinearMap.range lin).map (homogeneousSubmodule (Fin 3) ℂ 1).subtype := by
    refine hom_induction fun a b c h => ?_
    have h3 : (a = 1 ∧ b = 0 ∧ c = 0) ∨ (a = 0 ∧ b = 1 ∧ c = 0) ∨ (a = 0 ∧ b = 0 ∧ c = 1) := by omega
    rcases h3 with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
    · exact ⟨_, ⟨![1, 0, 0], rfl⟩, by simp [lin, mon]⟩
    · exact ⟨_, ⟨![0, 1, 0], rfl⟩, by simp [lin, mon]⟩
    · exact ⟨_, ⟨![0, 0, 1], rfl⟩, by simp [lin, mon]⟩
  obtain ⟨_, ⟨v, rfl⟩, e⟩ := h hp
  exact ⟨v, Subtype.ext e⟩

set_option maxHeartbeats 1600000 in
theorem integrates_one : SL2.Integrates (subF 1) (repF 1) := by
  have h2 : (C 2 : MvPolynomial (Fin 3) ℂ) = 2 := map_ofNat C 2
  have hl : ∀ v, (lin v).1 = v 0 • X 0 + v 1 • X 1 + v 2 • X 2 := fun _ => rfl
  have hE : ∀ x : Fm 1, ((repF 1).e x).1 = dE x.1 := fun _ => rfl
  have hF : ∀ x : Fm 1, ((repF 1).f x).1 = dF x.1 := fun _ => rfl
  have hH : ∀ x : Fm 1, ((repF 1).h x).1 = dH x.1 := fun _ => rfl
  have hVe : (V 2).e = eV (R := ℂ) 2 := rfl
  have hVf : (V 2).f = fV (R := ℂ) 2 := rfl
  have hVh : (V 2).h = hV (R := ℂ) 2 := rfl
  have hS : ∀ g (x : Fm 1), (subF 1 g x).1 = sub g x.1 := fun _ _ => rfl
  refine integrates_of_surjective (SL2.integrates_repV 2) (φ := lin) lin_surj ⟨?_, ?_, ?_⟩ fun g v => Subtype.ext ?_
  · refine LinearMap.ext fun v => Subtype.ext ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, hE, hl, hl, hVe]
    simp [eV_apply, dE, mkDerivation_X, MvPolynomial.smul_eq_C_mul]
    simp only [h2]; ring
  · refine LinearMap.ext fun v => Subtype.ext ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, hF, hl, hl, hVf]
    simp [fV_apply, dF, mkDerivation_X, MvPolynomial.smul_eq_C_mul]
    simp only [h2]; ring
  · refine LinearMap.ext fun v => Subtype.ext ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, hH, hl, hl, hVh]
    simp [hV_apply, dH, mkDerivation_X, MvPolynomial.smul_eq_C_mul]
    simp only [h2]; ring
  · rw [hl, hS, hl, repV_two, map_add, map_add, map_smul, map_smul, map_smul, (sub_X g).1, (sub_X g).2.1, (sub_X g).2.2]
    simp [lin, MvPolynomial.smul_eq_C_mul]; ring

/-- Multiplication of forms. -/
noncomputable def mulF (d : ℕ) : Fm 1 ⊗[ℂ] Fm d →ₗ[ℂ] Fm (d + 1) := TensorProduct.lift
  (LinearMap.mk₂ ℂ (fun p r => ⟨p.1 * r.1, by rw [add_comm]; exact ((mem_homogeneousSubmodule _ _).1 p.2).mul r.2⟩)
    (fun _ _ _ => Subtype.ext (add_mul _ _ _)) (fun _ _ _ => Subtype.ext (smul_mul_assoc _ _ _))
    (fun _ _ _ => Subtype.ext (mul_add _ _ _)) (fun _ _ _ => Subtype.ext (mul_smul_comm _ _ _)))

theorem mulF_tmul (d : ℕ) (p : Fm 1) (r : Fm d) : (mulF d (p ⊗ₜ r)).1 = p.1 * r.1 := rfl

theorem mulF_surj (d : ℕ) : Function.Surjective (mulF d) := by
  rintro ⟨p, hp⟩
  have hX : ∀ i : Fin 3, (X i : MvPolynomial (Fin 3) ℂ) ∈ homogeneousSubmodule (Fin 3) ℂ 1 := fun i => isHomogeneous_X _ _
  have hm : ∀ a b c, a + b + c = d → (mon a b c : MvPolynomial (Fin 3) ℂ) ∈ homogeneousSubmodule (Fin 3) ℂ d :=
      fun a b c h => h ▸ mon_hom a b c
  have h : homogeneousSubmodule (Fin 3) ℂ (d + 1) ≤ (LinearMap.range (mulF d)).map (homogeneousSubmodule (Fin 3) ℂ (d + 1)).subtype := by
    refine hom_induction fun a b c h => ?_
    rcases a with _ | a
    · rcases b with _ | b
      · rcases c with _ | c
        · omega
        · exact ⟨_, ⟨⟨X 2, hX 2⟩ ⊗ₜ ⟨mon 0 0 c, hm _ _ _ (by omega)⟩, rfl⟩, by
            rw [Submodule.subtype_apply, mulF_tmul]; simp only [mon]; ring⟩
      · exact ⟨_, ⟨⟨X 1, hX 1⟩ ⊗ₜ ⟨mon 0 b c, hm _ _ _ (by omega)⟩, rfl⟩, by
          rw [Submodule.subtype_apply, mulF_tmul]; simp only [mon]; ring⟩
    · exact ⟨_, ⟨⟨X 0, hX 0⟩ ⊗ₜ ⟨mon a b c, hm _ _ _ (by omega)⟩, rfl⟩, by
        rw [Submodule.subtype_apply, mulF_tmul]; simp only [mon]; ring⟩
  obtain ⟨_, ⟨v, rfl⟩, e⟩ := h hp
  exact ⟨v, Subtype.ext e⟩

/-- **The forms of degree `d` integrate their `sl₂`-module structure.** -/
theorem integrates (d : ℕ) : SL2.Integrates (subF d) (repF d) := by
  induction d with
  | zero =>
    have h0 : ∀ p : Fm 0, ∃ r : ℂ, p.1 = C r := fun p => ⟨_,
        (totalDegree_eq_zero_iff_eq_C.1 (Nat.le_zero.1 ((mem_homogeneousSubmodule _ _).1 p.2).totalDegree_le))⟩
    have he : (repF 0).e = 0 := LinearMap.ext fun p => Subtype.ext (by
      obtain ⟨r, hr⟩ := h0 p
      change dE p.1 = 0
      rw [hr]; simp)
    have hf : (repF 0).f = 0 := LinearMap.ext fun p => Subtype.ext (by
      obtain ⟨r, hr⟩ := h0 p
      change dF p.1 = 0
      rw [hr]; simp)
    have h1 : ∀ g, subF 0 g = 1 := fun g => LinearMap.ext fun p => Subtype.ext (by
      obtain ⟨r, hr⟩ := h0 p
      change sub g p.1 = p.1
      rw [hr]; exact (sub g).commutes r)
    exact ⟨by rw [he]; exact IsNilpotent.zero, by rw [hf]; exact IsNilpotent.zero, fun t => by rw [h1, he, smul_zero,
        IsNilpotent.exp_zero],
      fun t => by rw [h1, hf, smul_zero, IsNilpotent.exp_zero]⟩
  | succ d ih =>
    refine integrates_of_surjective (integrates_one.tensor ih) (φ := mulF d) (mulF_surj d) ⟨?_, ?_, ?_⟩ fun g x => ?_
    · exact TensorProduct.ext' fun p r => Subtype.ext (by
        change dE p.1 * r.1 + p.1 * dE r.1 = dE (p.1 * r.1)
        rw [Derivation.leibniz]; simp only [smul_eq_mul]; ring)
    · exact TensorProduct.ext' fun p r => Subtype.ext (by
        change dF p.1 * r.1 + p.1 * dF r.1 = dF (p.1 * r.1)
        rw [Derivation.leibniz]; simp only [smul_eq_mul]; ring)
    · exact TensorProduct.ext' fun p r => Subtype.ext (by
        change dH p.1 * r.1 + p.1 * dH r.1 = dH (p.1 * r.1)
        rw [Derivation.leibniz]; simp only [smul_eq_mul]; ring)
    · refine LinearMap.congr_fun (f := mulF d ∘ₗ ((subF 1).tprod (subF d) g)) (g := subF (d + 1) g ∘ₗ mulF d) ?_ x
      exact TensorProduct.ext' fun p r => Subtype.ext (map_mul (sub g) p.1 r.1).symm

/-- `V(2n) → Sym^n(V(2))` commutes with the group. -/
theorem phi_sub (n : ℕ) (g : SL2 ℂ) (y : Fin (2 * n + 1) → ℂ) : phi n (SL2.repV (2 * n) g y) = sub g (phi n y) := by
  let φ : (Fin (2 * n + 1) → ℂ) →ₗ[ℂ] Fm n := (phi n).codRestrict _ (phi_hom n)
  have h := phi_intertwines (R := ℂ) n
  have hi : Intertwines (V (2 * n)) (repF n) φ :=
    ⟨LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun h.e x), LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun h.f x),
      LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun h.h x)⟩
  exact congrArg Subtype.val ((SL2.integrates_repV (2 * n)).intertwines (integrates n) hi g y)

/-- **`Sym^d(V(2)) = V(2d) ⊕ V(2d − 4) ⊕ ⋯` as representations of `SL₂(ℂ)`.** -/
theorem group_decomposition (d : ℕ) :
    ∃ E : (∀ k : Fin (d / 2 + 1), Fin (2 * (d - 2 * k.val) + 1) → ℂ) →ₗ[ℂ] MvPolynomial (Fin 3) ℂ, Function.Injective E ∧
      LinearMap.range E = homogeneousSubmodule (Fin 3) ℂ d ∧
      ∀ (g : SL2 ℂ) y, E (fun k => SL2.repV (2 * (d - 2 * k.val)) g (y k)) = sub g (E y) := by
  obtain ⟨E, h1, h2, h3, -⟩ := decomposition (R := ℂ) d
  refine ⟨E, h2, h3, fun g y => ?_⟩
  rw [h1, h1, map_sum]
  exact Finset.sum_congr rfl fun k _ => by rw [phi_sub, map_mul, map_pow, sub_Q]

end MathlibExt.SL2SymPowerSpinOne
