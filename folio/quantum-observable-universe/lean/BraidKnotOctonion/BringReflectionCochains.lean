/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.BringHarmonicCochains
import BraidKnotOctonion.BringReflectionQuotient
import MathlibExt.IntegralSplittingSignedMult
import QOU.BringsSurface.BringReflectionParity

set_option autoImplicit false

/-!
# The parity of the harmonic cochains of Bring's regular map

The reflection `c(x) = x T`, `T = (2 4)`, of the darts commutes with `S₅`. So `S₅ × {1, -1}` acts on the harmonic `1`-cochains and on the
functions on the vertices, and `(1, -1)` acts by `z ↦ z ∘ c`.

* `harmonic_parity`: if `210` is a unit, the harmonic `1`-cochains are `[2,1³]⁺ + [2,1³]⁻`.
* `vertex_parity`: if `30` is a unit, the functions on the vertices are
  `[5]⁺ + [4,1]⁺ + [2,1³]⁻ + [3,2]⁺ + [2²,1]⁺ + [2²,1]⁻ + [3,1²]⁻`.

*Proof.* Let `P₀, P₁` be the two vectors of periods of a closed cochain. The periods of `z ∘ c` are `P₀` and `-P₀ - P₁`. So `P₀` is even and
`P₀ + 2 P₁` is odd. The functions on the vertices are the functions on the cosets of a group of order `8` in `S₅ × {1, -1}`. ∎
-/

namespace QOU.BraidKnotOctonion.BringReflection

open Equiv Equiv.Perm MathlibExt MathlibExt.IntegralSplitting QOU.BringRegularMap QOU.BringsSurface.BringH1Standard
open QOU.BraidKnotOctonion.S5Splitting QOU.BraidKnotOctonion.BringHarmonicCochains QOU.Brings.S5CharacterDerivation
open QOU.Brings.ReflectionParity (T)

variable {R : Type*} [CommRing R]

/-! ## The reflection of the cochains -/

/-- The reflection of a function on the darts. -/
def cc : (Dart → R) →ₗ[R] (Dart → R) := LinearMap.funLeft R R fun x => x * T

theorem cc_apply (z : Dart → R) (g : Dart) : cc z g = z (g * T) := rfl

theorem mul_T_T (g : Dart) : g * T * T = g := by rw [mul_assoc, show T * T = 1 by decide, mul_one]

theorem pow_S {f : Dart → R} (hf : f ∈ C0 R) (g : Dart) : f (g * T * S) = f (g * T) ∧ f (g * S * T) = f (g * T) := by
  refine ⟨mem_C0.1 hf _, ?_⟩
  have h := mem_C0.1 hf (g * S * T)
  rw [← h]
  congr 1
  rw [mul_assoc g, mul_assoc g, show S * T * S = T by decide]

theorem cc_C0 {f : Dart → R} (hf : f ∈ C0 R) : cc f ∈ C0 R := mem_C0.2 fun g => (pow_S hf g).2

theorem AT : A * T = T * A := by decide

theorem cc_C1 {z : Dart → R} (hz : z ∈ C1 R) : cc z ∈ C1 R := mem_C1.2 fun g => by
  rw [cc_apply, cc_apply, mul_assoc g, AT, ← mul_assoc, mem_C1.1 hz]

theorem cc_Z1 {z : Dart → R} (hz : z ∈ Z1 R) : cc z ∈ Z1 R := by
  obtain ⟨h1, h2⟩ := mem_Z1.1 hz
  refine mem_Z1.2 ⟨cc_C1 h1, fun g => ?_⟩
  have h3 := h2 (g * T * A)
  have hA := mem_C1.1 h1
  have e0 := hA (g * T)
  have e1 := hA (g * F * T)
  have e2 := hA (g * F * F * T)
  have e3 := hA (g * F * F * F * T)
  have e4 := hA (g * F * F * F * F * T)
  unfold faceSum at h3 ⊢
  simp only [cc_apply]
  simp only [mul_assoc] at h3 e0 e1 e2 e3 e4 ⊢
  rw [show T * (A * F) = F * (F * (F * (F * (T * A)))) by decide, show T * (A * (F * F)) = F * (F * (F * (T * A))) by decide,
    show T * (A * (F * (F * F))) = F * (F * (T * A)) by decide, show T * (A * (F * (F * (F * F)))) = F * (T * A) by decide,
    e0, e1, e2, e3, e4] at h3
  linear_combination -h3

theorem star_cc (z : Dart → R) (g : Dart) : BringHarmonicCochains.star (cc z) g = BringHarmonicCochains.star z (g * T) := by
  unfold BringHarmonicCochains.star
  simp only [cc_apply, mul_assoc]
  rw [show T * (S * (S * S)) = S * T by decide, show T * (S * S) = S * (S * T) by decide, show T * S = S * (S * (S * T)) by decide]
  ring

/-- The reflection of closed cochains. -/
def cZ : Z1 R →ₗ[R] Z1 R := cc.restrict fun _ hz => cc_Z1 hz

theorem cZ_Bz : Bz R ≤ (Bz R).comap (cZ (R := R)) := by
  rintro z ⟨y, ⟨f, rfl⟩, hy⟩
  refine ⟨d0 ⟨cc f.1, cc_C0 f.2⟩, ⟨_, rfl⟩, ?_⟩
  funext g
  have h1 : ∀ x, (f : Dart → R) (x * A) - (f : Dart → R) x = (z : Dart → R) x := fun x => congrFun hy x
  change (f : Dart → R) (g * A * T) - (f : Dart → R) (g * T) = (z : Dart → R) (g * T)
  rw [← h1, mul_assoc g, AT, mul_assoc g]

/-- The index of `x T`. -/
def rT (n : ℕ) : ℕ := 6 * (n / 6) + [5, 3, 4, 1, 2, 0].getD (n % 6) 0

theorem code_mulT (g : Dart) : (code (g * T)).val = rT (code g) := by
  have h : ∀ i : Fin 120, (code (dec i * T)).val = rT i := by decide +kernel
  simpa [dec_code] using h (code g)

/-- The matrix of the reflection on the periods. -/
def nT (a b : Fin 2) : ℤ := if a = 0 then (if b = 0 then 1 else 0) else -1

theorem periods_rT : ∀ a b : Fin 2, ∀ j k : Fin 4,
    recSum (fun n => cT a j n * zT b k (rT n)) 120 = if j = k then 30 * nT a b else 0 := by decide +kernel

theorem period_zR (p q : Fin 2 × Fin 4) :
    periodZ (R := R) (cZ ⟨zR q, zR_mem q⟩) p = if p.2 = q.2 then 30 * (nT p.1 q.1 : R) else 0 := by
  rw [periodZ_apply, pairW_apply]
  have h : ∑ g, cR (R := R) p g * (cZ (R := R) ⟨zR q, zR_mem q⟩ : Dart → R) g =
      ∑ g : Dart, ((cT p.1 p.2 (code g) * zT q.1 q.2 (rT (code g)) : ℤ) : R) := Finset.sum_congr rfl fun g _ => by
    change cR (R := R) p g * zR q (g * T) = _
    simp [cR, zR, code_mulT]
  rw [h, sum_code (fun n => cT p.1 p.2 n * zT q.1 q.2 (rT n)), ← recSum_eq, periods_rT]
  split_ifs <;> push_cast <;> rfl

/-- **The periods of the reflected cochain** are `P₀` and `-P₀ - P₁`. -/
theorem period_cZ (h30 : IsUnit (30 : R)) (z : Z1 R) (k : Fin 4) :
    periodZ (cZ z) (0, k) = periodZ z (0, k) ∧ periodZ (cZ z) (1, k) = - periodZ z (0, k) - periodZ z (1, k) := by
  obtain ⟨w, hw⟩ := h30.exists_right_inv
  have h1 : z - ∑ q, (periodZ z q * w) • (⟨zR q, zR_mem q⟩ : Z1 R) ∈ Bz R := by
    refine (Submodule.Quotient.eq _).1 ?_
    have h2 := Psi_Phi w hw (Submodule.Quotient.mk z)
    rw [← h2]
    change ∑ q, (periodZ z q * w) • Submodule.Quotient.mk (⟨zR q, zR_mem q⟩ : Z1 R) = _
    rw [← Submodule.mkQ_apply, map_sum]
    simp only [map_smul, Submodule.mkQ_apply]
  have h3 : ∀ p, periodZ (cZ z) p = ∑ q : Fin 2 × Fin 4, periodZ z q * w * if p.2 = q.2 then 30 * (nT p.1 q.1 : R) else 0 := fun p => by
    have h4 := congrFun (LinearMap.mem_ker.1 (periodZ_Bz hw (cZ_Bz h1))) p
    rw [map_sub, map_sub, map_sum, map_sum] at h4
    simp only [map_smul] at h4
    rw [Pi.sub_apply, Finset.sum_apply] at h4
    simp only [Pi.smul_apply, period_zR, smul_eq_mul] at h4
    exact sub_eq_zero.1 h4
  have h5 : ∀ a : Fin 2, periodZ (cZ z) (a, k) = periodZ z (0, k) * w * (30 * (nT a 0 : R)) + periodZ z (1, k) * w * (30 * (nT a 1 : R)) :=
    fun a => by
      rw [h3, Fintype.sum_prod_type, Fin.sum_univ_two]
      simp only [mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  constructor
  · rw [h5]; simp only [nT]; norm_num
    linear_combination periodZ z (0, k) * hw
  · rw [h5]; simp only [nT]; norm_num
    linear_combination (- periodZ z (0, k) - periodZ z (1, k)) * hw

/-! ## The harmonic cochains -/

/-- The reflection of the harmonic cochains. -/
def cH : Harm R →ₗ[R] Harm R := cc.restrict fun z hz => ⟨cc_Z1 hz.1, fun g => by rw [star_cc]; exact hz.2 _⟩

theorem cH_apply (z : Harm R) (g : Dart) : (cH z : Dart → R) g = (z : Dart → R) (g * T) := rfl

variable (R) in
/-- **The action of `S₅ × {1, -1}` on the harmonic cochains.** -/
def harmRep₂ : Representation R (Dart × ℤˣ) (Harm R) :=
  withInvolution harmRep cH (fun z => Subtype.ext <| funext fun g => congrArg (z : Dart → R) (mul_T_T g))
    fun _ z => Subtype.ext <| funext fun _ => congrArg (z : Dart → R) (mul_assoc _ _ _).symm

/-- The multiplicities in the harmonic cochains. -/
def mPar (r : Fin 7 × Fin 2) : ℕ := if r.1 = 3 then 1 else 0

theorem exists_inv_card₂ (h30 : IsUnit (30 : R)) : (∃ w : R, w * 2 = 1) ∧ ∃ u : R, u * (Fintype.card (Dart × ℤˣ) : R) = 1 := by
  obtain ⟨u, hu⟩ := exists_inv_card h30
  obtain ⟨w, hw⟩ := h30.exists_left_inv
  have h2 : (w * 15) * (2 : R) = 1 := by linear_combination hw
  refine ⟨⟨_, h2⟩, u * (w * 15), ?_⟩
  rw [Fintype.card_prod, Nat.cast_mul, show ((Fintype.card ℤˣ : ℕ) : R) = 2 by simp]
  linear_combination (w * 15 * 2) * hu + h2

set_option backward.isDefEq.respectTransparency false in
/-- **The harmonic `1`-cochains are `[2,1³]⁺ + [2,1³]⁻`**, over every commutative ring in which `210` is a unit. -/
theorem harmonic_parity (h210 : IsUnit (210 : R)) (r : Fin 7 × Fin 2) :
    Nonempty (splitting.signed.Mult (harmRep₂ R) r ≃ₗ[R] (Fin (mPar r) → R)) := by
  have h30 : IsUnit (30 : R) := isUnit_of_mul_isUnit_left (y := 7) (by rw [show (30 : R) * 7 = 210 by norm_num]; exact h210)
  obtain ⟨⟨t, ht⟩, u, hu⟩ := exists_inv_card₂ h30
  obtain ⟨w, hw⟩ := h30.exists_right_inv
  let e : Harm R ≃ₗ[R] (Fin 2 × Fin 4 → R) := (LinearEquiv.ofBijective toH1 (toH1_bijective h210)).trans (h1Equiv w hw)
  have he : ∀ g z, e (harmRep (R := R) g z) = tgt g (e z) := fun g z => h1Equiv_equivariant w hw g (toH1 (R := R) z)
  have hc : ∀ z k, e (cH z) (0, k) = e z (0, k) ∧ e (cH z) (1, k) = - e z (0, k) - e z (1, k) := fun z k =>
    period_cZ h30 ⟨z.1, z.2.1⟩ k
  let f : (∀ r : Fin 7 × Fin 2, Fin (splitting.signed.d r) → Fin (mPar r) → R) →ₗ[R] (Fin 2 × Fin 4 → R) :=
    { toFun := fun x p => if p.1 = 0 then x (3, 0) p.2 (0 : Fin 1) else t * (x (3, 1) p.2 (0 : Fin 1) - x (3, 0) p.2 (0 : Fin 1))
      map_add' := fun x y => funext fun p => by
        change (if p.1 = 0 then x (3, 0) p.2 (0 : Fin 1) + y (3, 0) p.2 (0 : Fin 1) else
          t * (x (3, 1) p.2 (0 : Fin 1) + y (3, 1) p.2 (0 : Fin 1) - (x (3, 0) p.2 (0 : Fin 1) + y (3, 0) p.2 (0 : Fin 1)))) =
          (if p.1 = 0 then x (3, 0) p.2 (0 : Fin 1) else t * (x (3, 1) p.2 (0 : Fin 1) - x (3, 0) p.2 (0 : Fin 1))) +
          if p.1 = 0 then y (3, 0) p.2 (0 : Fin 1) else t * (y (3, 1) p.2 (0 : Fin 1) - y (3, 0) p.2 (0 : Fin 1))
        split_ifs <;> ring
      map_smul' := fun a x => funext fun p => by
        change (if p.1 = 0 then a * x (3, 0) p.2 (0 : Fin 1) else
          t * (a * x (3, 1) p.2 (0 : Fin 1) - a * x (3, 0) p.2 (0 : Fin 1))) =
          a * if p.1 = 0 then x (3, 0) p.2 (0 : Fin 1) else t * (x (3, 1) p.2 (0 : Fin 1) - x (3, 0) p.2 (0 : Fin 1))
        split_ifs <;> ring }
  have f0 : ∀ x k, f x (0, k) = x (3, 0) k (0 : Fin 1) := fun _ _ => rfl
  have f1 : ∀ x k, f x (1, k) = t * (x (3, 1) k (0 : Fin 1) - x (3, 0) k (0 : Fin 1)) := fun _ _ => rfl
  have hf : Function.Bijective f := by
    constructor
    · intro x y h
      have h0 : ∀ k, x (3, 0) k (0 : Fin 1) = y (3, 0) k (0 : Fin 1) := fun k => congrFun h (0, k)
      have h1 : ∀ k, x (3, 1) k (0 : Fin 1) = y (3, 1) k (0 : Fin 1) := fun k => by
        have h2 := congrFun h (1, k)
        rw [f1, f1] at h2
        linear_combination 2 * h2 + h0 k + (y (3, 1) k (0 : Fin 1) - x (3, 1) k (0 : Fin 1) + x (3, 0) k (0 : Fin 1) - y (3,
            0) k (0 : Fin 1)) * ht
      funext r k a
      obtain ⟨r, ε⟩ := r
      by_cases hr : r = 3
      · subst hr
        have ha : a = (0 : Fin 1) := Subsingleton.elim (α := Fin 1) _ _
        subst ha
        fin_cases ε
        · exact h0 k
        · exact h1 k
      · have h3 : mPar (r, ε) = 0 := if_neg hr
        exact absurd (Nat.lt_of_lt_of_eq a.2 h3) (Nat.not_lt_zero _)
    · intro v
      refine ⟨Pi.single (3, 0) (fun k _ => v (0, k)) + Pi.single (3, 1) (fun k _ => v (0, k) + 2 * v (1, k)), funext fun p => ?_⟩
      obtain ⟨a, k⟩ := p
      have hn : ((3, 1) : Fin 7 × Fin 2) ≠ (3, 0) := by decide
      have g0 : (Pi.single (3, 0) (fun k _ => v (0, k)) + Pi.single (3, 1) (fun k _ => v (0, k) + 2 * v (1, k)) :
          ∀ r : Fin 7 × Fin 2, Fin (splitting.signed.d r) → Fin (mPar r) → R) (3, 0) = fun k _ => v (0, k) := by
        rw [Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne hn.symm, add_zero]
      have g1 : (Pi.single (3, 0) (fun k _ => v (0, k)) + Pi.single (3, 1) (fun k _ => v (0, k) + 2 * v (1, k)) :
          ∀ r : Fin 7 × Fin 2, Fin (splitting.signed.d r) → Fin (mPar r) → R) (3, 1) = fun k _ => v (0, k) + 2 * v (1, k) := by
        rw [Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne hn, zero_add]
      fin_cases a
      · refine (f0 _ k).trans ?_
        rw [g0]; rfl
      · refine (f1 _ k).trans ?_
        rw [g0, g1]
        change t * (v (0, k) + 2 * v (1, k) - v (0, k)) = v (1, k)
        linear_combination v (1, k) * ht
  refine (splitting.signed.mult_model (harmRep₂ R) u hu ((LinearEquiv.ofBijective f hf).trans e.symm) (fun g x => ?_) r ?_).map
    LinearEquiv.symm
  · apply e.injective
    change e (e.symm _) = _
    rw [e.apply_symm_apply]
    obtain ⟨g, s⟩ := g
    -- the right side
    set z := e.symm (f x) with hz
    have hez : e z = f x := e.apply_symm_apply _
    have hs : ∀ ε, ∀ y : Fin 4 → R, ∀ k, ∑ i, ((splitting.signed.c (3, ε) (g, s) k i : ℤ) : R) * y i =
        (par ε s : R) * (sgnR g * ∑ i, stdR g k i * y i) := fun ε y k => by
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      change ((par ε s * splitting.c 3 g k i : ℤ) : R) * y i = _
      rw [Int.cast_mul, ← coef_std]; ring
    have hL : ∀ ε, ∀ k : Fin 4, (∑ i, ((splitting.signed.c (3, ε) (g, s) k i : ℤ) : R) • x (3, ε) i) (0 : Fin 1) =
        (par ε s : R) * (sgnR g * ∑ i, stdR g k i * x (3, ε) i (0 : Fin 1)) := fun ε k => by
      rw [Finset.sum_apply]
      exact hs ε (fun i => x (3, ε) i (0 : Fin 1)) k
    have hR : ∀ s' : ℤˣ, ∀ a k, e (harmRep₂ R (g, s') z) (a, k) =
        sgnR g * ∑ i, stdR g k i * (if s' = 1 then f x (a, i) else if a = 0 then f x (0, i) else - f x (0, i) - f x (1, i)) :=
            fun s' a k => by
      rcases Int.units_eq_one_or s' with rfl | rfl
      · change e (harmRep (R := R) g z) (a, k) = _
        rw [he, hez, tgt_apply]
        rfl
      · change e (harmRep (R := R) g (cH z)) (a, k) = _
        rw [he, tgt_apply]
        have h4 : ∀ i, e (cH z) (a, i) = if a = 0 then f x (0, i) else - f x (0, i) - f x (1, i) := fun i => by
          rw [← hez]
          fin_cases a
          · exact (hc z i).1
          · exact (hc z i).2
        exact congrArg _ (Finset.sum_congr rfl fun i _ => by rw [h4]; rfl)
    funext p
    obtain ⟨a, k⟩ := p
    refine Eq.trans ?_ (hR s a k).symm
    fin_cases a
    · refine (f0 _ k).trans ((hL 0 k).trans ?_)
      rw [show par 0 s = 1 from rfl, Int.cast_one, one_mul]
      refine congrArg _ (Finset.sum_congr rfl fun i _ => ?_)
      exact congrArg (stdR g k i * ·) <| by
        split_ifs with _ h
        · exact (f0 x i).symm
        · exact (f0 x i).symm
        · exact absurd rfl h
    · refine (f1 _ k).trans ?_
      refine (congrArg₂ (fun a b => t * (a - b)) (hL 1 k) (hL 0 k)).trans ?_
      rw [show par 0 s = 1 from rfl, show par 1 s = (s : ℤ) from rfl]
      simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rcases Int.units_eq_one_or s with rfl | rfl
      · rw [if_pos rfl]
        refine Eq.trans ?_ (congrArg (fun y => sgnR g * (stdR g k i * y)) (f1 x i).symm)
        push_cast; ring
      · rw [if_neg (by decide)]
        refine Eq.trans ?_ (congrArg₂ (fun y y' => sgnR g * (stdR g k i * (- y - y'))) (f0 x i).symm (f1 x i).symm)
        push_cast
        linear_combination (-(sgnR g * (stdR g k i * x (3, 0) i (0 : Fin 1)))) * ht
  · obtain ⟨r, ε⟩ := r
    revert r; change ∀ r : Fin 7, 0 < splitting.d r; decide

/-! ## The functions on the vertices -/

/-- The reflection of the functions on the vertices. -/
def cV : C0 R →ₗ[R] C0 R := cc.restrict fun _ hf => cc_C0 hf

variable (R) in
/-- **The action of `S₅ × {1, -1}` on the functions on the vertices.** -/
def vertexRep₂ : Representation R (Dart × ℤˣ) (C0 R) :=
  withInvolution vertexRep cV (fun f => Subtype.ext <| funext fun g => congrArg (f : Dart → R) (mul_T_T g))
    fun _ f => Subtype.ext <| funext fun _ => congrArg (f : Dart → R) (mul_assoc _ _ _).symm

/-- The stabiliser of a vertex. -/
def stabList : List (Dart × ℤˣ) :=
  [(1, 1), (S, 1), (S * S, 1), (S * S * S, 1), (T, -1), (S * T, -1), (S * S * T, -1), (S * S * S * T, -1)]

def stab : Subgroup (Dart × ℤˣ) where
  carrier := {p | p ∈ stabList}
  one_mem' := by decide
  mul_mem' := fun {a b} ha hb => by
    have h : ∀ a ∈ stabList, ∀ b ∈ stabList, a * b ∈ stabList := by decide +kernel
    exact h a ha b hb
  inv_mem' := fun {a} ha => by
    have h : ∀ a ∈ stabList, a⁻¹ ∈ stabList := by decide +kernel
    exact h a ha

theorem mem_stab {p : Dart × ℤˣ} : p ∈ stab ↔ p ∈ stabList := Iff.rfl

/-- The multiplicities in the functions on the vertices. -/
def vPar : Fin 7 × Fin 2 → ℕ := fun r => (![![1, 0], ![0, 0], ![1, 0], ![0, 1], ![1, 0], ![1, 1], ![0, 1]] : Fin 7 → Fin 2 → ℕ) r.1 r.2

theorem stab_sum : ∀ r : Fin 7, ∀ ε : Fin 2,
    (stabList.map fun p => par ε p.2 * dchi r p.1).sum = 8 * (vPar (r, ε) : ℤ) := by decide +kernel

theorem rank_stab (r : Fin 7 × Fin 2) : Module.finrank ℤ (splitting.signed.fixedInt stab r) = vPar r := by
  letI : Fintype stab := Fintype.subtype stabList.toFinset fun p => List.mem_toFinset
  have hn : stabList.Nodup := by decide +kernel
  have h1 := splitting.signed.card_mul_rank stab r
  have h2 : ∑ h : stab, splitting.signed.chi r (h : Dart × ℤˣ) = 8 * (vPar r : ℤ) := by
    rw [← stab_sum r.1 r.2, ← List.sum_toFinset _ hn, @Finset.sum_subtype _ _ _ (fun p => p ∈ stab) this stabList.toFinset fun p =>
        List.mem_toFinset]
    exact Finset.sum_congr (by ext; simp) fun p _ => by rw [signed_chi, chi_eq]
  have h3 : Fintype.card stab = 8 := by
    refine (Fintype.card_of_subtype stabList.toFinset (p := fun p => p ∈ stab) fun p => List.mem_toFinset).trans ?_
    rw [List.toFinset_card_of_nodup hn]; rfl
  rw [h2, h3] at h1
  push_cast at h1
  omega

theorem tw_mul {f : Dart → R} (hf : f ∈ C0 R) (a : Dart × ℤˣ) {p : Dart × ℤˣ} (hp : p ∈ stab) : f (tw (a * p)) = f (tw a) := by
  have h1 : ∀ p ∈ stabList, (∃ i : Fin 4, tw p = S ^ i.val) ∧ ∃ i : Fin 4, tw (p.1, -p.2) = T * S ^ i.val := by decide +kernel
  have hS : ∀ (n : ℕ) g, f (g * S ^ n) = f g := fun n => by
    induction n with
    | zero => intro g; rw [pow_zero, mul_one]
    | succ n ih => intro g; rw [pow_succ, ← mul_assoc, mem_C0.1 hf, ih]
  obtain ⟨⟨i, hi⟩, j, hj⟩ := h1 p hp
  obtain ⟨g, s⟩ := a
  rcases Int.units_eq_one_or s with rfl | rfl
  · have h2 : tw ((g, 1) * p) = g * tw p := by
      unfold tw; simp only [Prod.fst_mul, Prod.snd_mul, one_mul]; split_ifs <;> simp [mul_assoc]
    rw [h2, hi, hS]; rfl
  · have h2 : tw ((g, -1) * p) = g * tw (p.1, -p.2) := by
      unfold tw; simp only [Prod.fst_mul, Prod.snd_mul, neg_mul, one_mul]; split_ifs <;> simp [mul_assoc]
    rw [h2, hj, ← mul_assoc, hS]; rfl

/-- **The functions on the vertices** are `[5]⁺ + [4,1]⁺ + [2,1³]⁻ + [3,2]⁺ + [2²,1]⁺ + [2²,1]⁻ + [3,1²]⁻`, over every commutative ring in
which `30` is a unit. -/
theorem vertex_parity (h30 : IsUnit (30 : R)) (r : Fin 7 × Fin 2) :
    Nonempty (splitting.signed.Mult (vertexRep₂ R) r ≃ₗ[R] (Fin (vPar r) → R)) := by
  obtain ⟨-, u, hu⟩ := exists_inv_card₂ h30
  let X := (Dart × ℤˣ) ⧸ stab
  let f : (X → R) →ₗ[R] C0 R :=
    { toFun := fun φ => ⟨fun g => φ (QuotientGroup.mk (g, 1)), mem_C0.2 fun g => congrArg φ <| (QuotientGroup.eq.2 <| by
        rw [Prod.inv_mk, Prod.mk_mul_mk, ← mul_assoc, inv_mul_cancel, one_mul, inv_mul_cancel]
        exact mem_stab.2 (by decide)).symm⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hT : ((T, -1) : Dart × ℤˣ) ∈ stab := mem_stab.2 (by decide)
  have hm : ∀ g, (QuotientGroup.mk (g, -1) : X) = QuotientGroup.mk (g * T, 1) := fun g => QuotientGroup.eq.2 <| by
    rw [Prod.inv_mk, Prod.mk_mul_mk, ← mul_assoc, inv_mul_cancel, one_mul, mul_one, show ((-1 : ℤˣ))⁻¹ = -1 by decide]; exact hT
  have hf : Function.Bijective f := by
    constructor
    · intro φ ψ h
      funext x
      obtain ⟨⟨g, s⟩, rfl⟩ := QuotientGroup.mk_surjective x
      rcases Int.units_eq_one_or s with rfl | rfl
      · exact congrFun (congrArg Subtype.val h) g
      · rw [hm]; exact congrFun (congrArg Subtype.val h) (g * T)
    · rintro ⟨v, hv⟩
      refine ⟨fun x => Quotient.liftOn' x (fun p => v (tw p)) fun a b hab => ?_, Subtype.ext <| funext fun g => rfl⟩
      rw [QuotientGroup.leftRel_apply] at hab
      have h2 := tw_mul hv a hab
      rw [mul_inv_cancel_left] at h2
      exact h2.symm
  have he := (splitting.signed.multCongr (IntegralSplitting.functions R X) (vertexRep₂ R) (LinearEquiv.ofBijective f hf) (fun g a =>
      ?_) r).symm
  · have h2 := (splitting.signed.mult_functions (R := R) u hu (X := X) (QuotientGroup.mk 1) r).some
    have h3 : MulAction.stabilizer (Dart × ℤˣ) (QuotientGroup.mk 1 : X) = stab := MulAction.stabilizer_quotient _
    rw [h3, rank_stab] at h2
    exact ⟨he.trans h2⟩
  · obtain ⟨g, s⟩ := g
    refine Subtype.ext <| funext fun x => ?_
    rcases Int.units_eq_one_or s with rfl | rfl
    · rfl
    · change a (QuotientGroup.mk (g⁻¹ * x, -1)) = a (QuotientGroup.mk (g⁻¹ * (x * T), 1))
      rw [hm, mul_assoc]

end QOU.BraidKnotOctonion.BringReflection
