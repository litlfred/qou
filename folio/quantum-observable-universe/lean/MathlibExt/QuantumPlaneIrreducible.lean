/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumPlaneKoszul

/-!
# The degrees of the quantum plane are irreducible

The quantum plane `A = K⟨u, v⟩ / (u v − q v u)` carries two ladder operators: `E` turns a letter `u` into `v`, and `F` turns a `v` into
`u`. They are the twisted derivations fixed by `E 1 = F 1 = 0` and

  `E (u x) = v x + q u E x`,   `E (v x) = q⁻¹ v E x`,
  `F (u x) = q u F x`,         `F (v x) = u x + q⁻¹ v F x`

(`opE_gen0_mul`, `opE_gen1_mul`, `opF_gen0_mul`, `opF_gen1_mul`): the action of the raising and lowering operators of `U_q(sl₂)`. On ordered
monomials, `E` and `F` move one step along the `n + 1` monomials of degree `n`, with coefficients `q^{-b} (1 + q² + ⋯ + q^{2(a−1)})` and
`q^{b−1} + q^{b−3} + ⋯ + q^{1−b}`.

The base is a commutative ring in which every `q^{2a} − 1` with `a > 0` is a unit; for a field this says that `q` is not a root of unity.

* `coord_smul_mem`: a submodule of degree `n` that is stable under `E` and `F` contains every coordinate of its elements times every
  monomial of degree `n`. It is an ideal of the ring times degree `n`.
* `eq_bot_or_eq_deg`: so a stable submodule of degree `n` with torsion-free quotient is zero or everything. Over a field every subspace
  has torsion-free quotient, and degree `n` is irreducible.
* `ideal_free_or_cutoff`: a left ideal with torsion-free quotient, stable under `E` and `F`, meets every degree in zero, or there is a
  degree `k` below which it meets each degree in zero and from which it contains everything.
* `exists_cutoff`: every `k` occurs.
* `singlet_free_or_cutoff`: the same dichotomy for the letters acting on a vector of any module with compatible ladder operators, when both
  operators kill the vector.
* `singlet_free`: if moreover no nonzero vector of the module is killed by both letters, the letters act freely.

Here `F` is the usual lowering operator times the weight operator `K`, so that both operators have the coproduct `X ⊗ 1 + K ⊗ X`; this
changes no stable subspace spanned by weight vectors.

Literature: Kassel, *Quantum Groups* (1995), ch. VII.
-/

namespace QuantumPlane

open Finset

section Ladder

variable {R : Type*} [CommRing R] (q qi : R)

/-- `1 + q² + ⋯ + q^{2(a−1)}`. -/
def coeffE (a : ℕ) : R := ∑ i ∈ range a, (q ^ 2) ^ i

/-- `q^{b−1} + q^{b−3} + ⋯ + q^{1−b}`, by recursion. -/
def coeffF : ℕ → R
  | 0 => 0
  | b + 1 => q ^ b + qi * coeffF b

theorem coeffE_succ (a : ℕ) : coeffE q (a + 1) = 1 + q ^ 2 * coeffE q a := by
  rw [coeffE, sum_range_succ', coeffE, mul_sum, add_comm]
  simp [pow_succ, mul_comm]

/-- The raising operator `E`. -/
noncomputable def opE : QPlane q →ₗ[R] QPlane q :=
  (basis q).constr R fun p => (qi ^ p.2 * coeffE q p.1) • mono q (p.1 - 1, p.2 + 1)

/-- The lowering operator `F`. -/
noncomputable def opF : QPlane q →ₗ[R] QPlane q :=
  (basis q).constr R fun p => coeffF q qi p.2 • mono q (p.1 + 1, p.2 - 1)

theorem opE_mono (a b : ℕ) : opE q qi (mono q (a, b)) = (qi ^ b * coeffE q a) • mono q (a - 1, b + 1) := by
  rw [opE, ← basis_apply, Module.Basis.constr_basis]

theorem opF_mono (a b : ℕ) : opF q qi (mono q (a, b)) = coeffF q qi b • mono q (a + 1, b - 1) := by
  rw [opF, ← basis_apply, Module.Basis.constr_basis]

variable {q qi}

/-- Two linear maps out of the quantum plane that agree on ordered monomials agree. -/
theorem hom_ext {M : Type*} [AddCommGroup M] [Module R M] {f g : QPlane q →ₗ[R] M}
    (h : ∀ a b, f (mono q (a, b)) = g (mono q (a, b))) (x : QPlane q) : f x = g x := by
  have : f = g := (basis q).ext fun p => by rw [basis_apply]; exact h p.1 p.2
  rw [this]

@[simp] theorem opE_one : opE q qi (1 : QPlane q) = 0 := by
  rw [← mono_zero, opE_mono]; simp [coeffE]

@[simp] theorem opF_one : opF q qi (1 : QPlane q) = 0 := by
  rw [← mono_zero, opF_mono]; simp [coeffF]

theorem opE_gen1_mul (x : QPlane q) : opE q qi (gen q 1 * x) = qi • (gen q 1 * opE q qi x) :=
  hom_ext (f := (opE q qi).comp (LinearMap.mulLeft R (gen q 1)))
    (g := qi • (LinearMap.mulLeft R (gen q 1)).comp (opE q qi)) (fun a b => by
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.mulLeft_apply,
        gen1_mul_mono, opE_mono, mul_smul_comm, smul_smul]
      congr 1
      ring) x

theorem opF_gen1_mul (x : QPlane q) :
    opF q qi (gen q 1 * x) = gen q 0 * x + qi • (gen q 1 * opF q qi x) :=
  hom_ext (f := (opF q qi).comp (LinearMap.mulLeft R (gen q 1)))
    (g := LinearMap.mulLeft R (gen q 0) +
      qi • (LinearMap.mulLeft R (gen q 1)).comp (opF q qi)) (fun a b => by
      simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply,
        LinearMap.mulLeft_apply, gen1_mul_mono, gen0_mul_mono, opF_mono, mul_smul_comm, smul_smul]
      rcases b with _ | b
      · simp [coeffF]
      · simp only [Nat.add_sub_cancel, ← add_smul]
        rfl) x

theorem opF_gen0_mul (x : QPlane q) : opF q qi (gen q 0 * x) = q • (gen q 0 * opF q qi x) :=
  hom_ext (f := (opF q qi).comp (LinearMap.mulLeft R (gen q 0)))
    (g := q • (LinearMap.mulLeft R (gen q 0)).comp (opF q qi)) (fun a b => by
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.mulLeft_apply,
        gen0_mul_mono, opF_mono, map_smul, smul_smul]
      rcases b with _ | b
      · simp [coeffF]
      · simp only [Nat.add_sub_cancel]
        congr 1
        ring) x

theorem opE_gen0_mul (h : q * qi = 1) (x : QPlane q) :
    opE q qi (gen q 0 * x) = gen q 1 * x + q • (gen q 0 * opE q qi x) :=
  hom_ext (f := (opE q qi).comp (LinearMap.mulLeft R (gen q 0)))
    (g := LinearMap.mulLeft R (gen q 1) +
      q • (LinearMap.mulLeft R (gen q 0)).comp (opE q qi)) (fun a b => by
      have hb : q ^ b * qi ^ b = 1 := by rw [← mul_pow, h, one_pow]
      simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply,
        LinearMap.mulLeft_apply, gen0_mul_mono, gen1_mul_mono, opE_mono, map_smul,
        smul_smul, Nat.add_sub_cancel]
      rcases a with _ | a
      · simp [coeffE, hb]
      · simp only [Nat.add_sub_cancel]
        have hc : q ^ b * (qi ^ b * coeffE q (a + 1 + 1)) =
            1 + q * (qi ^ b * coeffE q (a + 1) * q ^ (b + 1)) := by
          rw [coeffE_succ q (a + 1)]
          linear_combination hb
        rw [hc, add_smul, one_smul]) x

/-! ## Coordinates -/

theorem repr_mono (p : ℕ × ℕ) : (basis q).repr (mono q p) = Finsupp.single p 1 := by
  rw [← basis_apply, Module.Basis.repr_self]

theorem repr_opE_succ (a b : ℕ) (x : QPlane q) :
    (basis q).repr (opE q qi x) (a, b + 1) =
      qi ^ b * coeffE q (a + 1) * (basis q).repr x (a + 1, b) :=
  hom_ext (f := (Finsupp.lapply (a, b + 1)).comp ((basis q).repr.toLinearMap.comp (opE q qi)))
    (g := (qi ^ b * coeffE q (a + 1)) •
      (Finsupp.lapply (a + 1, b)).comp (basis q).repr.toLinearMap) (fun c d => by
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearEquiv.coe_coe,
        Finsupp.lapply_apply, opE_mono, map_smul, repr_mono, smul_eq_mul]
      rcases c with _ | c
      · simp [coeffE, Finsupp.single_apply]
      · simp only [Nat.add_sub_cancel, Finsupp.single_apply, Prod.mk.injEq,
          Nat.add_right_cancel_iff]
        by_cases hc : c = a ∧ d = b
        · obtain ⟨rfl, rfl⟩ := hc; simp
        · simp [hc]) x

theorem repr_opE_zero (a : ℕ) (x : QPlane q) : (basis q).repr (opE q qi x) (a, 0) = 0 :=
  hom_ext (f := (Finsupp.lapply (a, 0)).comp ((basis q).repr.toLinearMap.comp (opE q qi)))
    (g := 0) (fun c d => by
      simp [opE_mono, repr_mono]) x

theorem mem_deg_iff {n : ℕ} {x : QPlane q} :
    x ∈ deg q n ↔ ∀ a b, a + b ≠ n → (basis q).repr x (a, b) = 0 := by
  have h : mono q '' antidiag n = basis q '' antidiag n := by
    apply Set.image_congr; intro p _; rw [basis_apply]
  rw [deg_eq_span, h, Module.Basis.mem_span_image]
  constructor
  · intro hs a b hab
    by_contra hne
    exact hab (mem_antidiag.mp (hs (Finsupp.mem_support_iff.mpr hne)))
  · intro hs p hp
    rw [mem_antidiag]
    by_contra hab
    exact Finsupp.mem_support_iff.mp hp (hs p.1 p.2 hab)

theorem opE_mem_deg {n : ℕ} {x : QPlane q} (hx : x ∈ deg q n) : opE q qi x ∈ deg q n := by
  rw [mem_deg_iff] at hx ⊢
  intro a b hab
  rcases b with _ | b
  · exact repr_opE_zero a x
  · rw [repr_opE_succ, hx (a + 1) b (by omega), mul_zero]

theorem mono_mem_deg (a b : ℕ) : mono q (a, b) ∈ deg q (a + b) := by
  rw [deg_eq_span]
  exact Submodule.subset_span ⟨(a, b), mem_antidiag.mpr rfl, rfl⟩

theorem opF_mem_deg {n : ℕ} {x : QPlane q} (hx : x ∈ deg q n) : opF q qi x ∈ deg q n := by
  rw [deg_eq_span] at hx
  refine Submodule.span_induction ?_ (by simp) (fun _ _ _ _ h k => by
    rw [map_add]; exact add_mem h k) (fun c _ _ h => by
    rw [map_smul]; exact Submodule.smul_mem _ c h) hx
  rintro _ ⟨⟨a, b⟩, hp, rfl⟩
  rw [mem_antidiag] at hp
  rw [opF_mono]
  rcases b with _ | b
  · simp [coeffF]
  · have : n = a + 1 + b := by simp only at hp; omega
    rw [this]
    exact Submodule.smul_mem _ _ (mono_mem_deg _ _)

/-! ## Units among the coefficients -/

theorem isUnit_coeffE {a : ℕ} (h : IsUnit (q ^ (2 * a) - 1)) : IsUnit (coeffE q a) := by
  rw [pow_mul, ← mul_geom_sum (q ^ 2) a] at h
  exact isUnit_of_mul_isUnit_right h

theorem sub_mul_coeffF (h : q * qi = 1) (b : ℕ) :
    q ^ b * (q - qi) * coeffF q qi b = q ^ (2 * b) - 1 := by
  have key : ∀ b, (q - qi) * coeffF q qi b = q ^ b - qi ^ b := fun b => by
    induction b with
    | zero => simp [coeffF]
    | succ b ih =>
      rw [coeffF, pow_succ, pow_succ]
      linear_combination qi * ih
  have hb : q ^ b * qi ^ b = 1 := by rw [← mul_pow, h, one_pow]
  rw [two_mul, pow_add]
  linear_combination q ^ b * key b - hb

theorem isUnit_coeffF (h : q * qi = 1) {b : ℕ} (hb : IsUnit (q ^ (2 * b) - 1)) :
    IsUnit (coeffF q qi b) := by
  rw [← sub_mul_coeffF h b] at hb
  exact isUnit_of_mul_isUnit_right hb

/-! ## Stable submodules of one degree -/

/-- If `x` has no coordinate beyond `m`, raising it `m` times leaves the coordinate at `m` on the
top monomial `vⁿ`, up to a unit. -/
theorem top_mem (h : q * qi = 1) (hq : ∀ a, 0 < a → IsUnit (q ^ (2 * a) - 1))
    {N : Submodule R (QPlane q)} (hE : ∀ x ∈ N, opE q qi x ∈ N) {n : ℕ} (m : ℕ) :
    ∀ (x : QPlane q), x ∈ N → x ∈ deg q n → (∀ a b, m < a → (basis q).repr x (a, b) = 0) →
      ∀ b, m + b = n → (basis q).repr x (m, b) • mono q (0, n) ∈ N := by
  have hqi : IsUnit qi := isUnit_iff_exists_inv.mpr ⟨q, by rw [mul_comm, h]⟩
  induction m with
  | zero =>
    intro x hx hd ht b hb
    rw [mem_deg_iff] at hd
    obtain rfl : b = n := by omega
    have hxe : x = (basis q).repr x (0, b) • mono q (0, b) := by
      apply (basis q).repr.injective
      ext ⟨c, d⟩
      rw [map_smul, repr_mono, Finsupp.smul_apply, Finsupp.single_apply]
      by_cases hc : ((0, b) : ℕ × ℕ) = (c, d)
      · rw [← hc]; simp
      · rw [if_neg hc, smul_zero]
        rcases c with _ | c
        · exact hd 0 d (fun hh => hc (by rw [show b = d by omega]))
        · exact ht _ _ (by omega)
    rwa [← hxe]
  | succ m ih =>
    intro x hx hd ht b hb
    have hstep := ih (opE q qi x) (hE x hx) (opE_mem_deg hd) (fun a c hac => by
      rcases c with _ | c
      · exact repr_opE_zero a x
      · rw [repr_opE_succ, ht (a + 1) c (by omega), mul_zero]) (b + 1) (by omega)
    rw [repr_opE_succ, mul_smul] at hstep
    exact (N.smul_mem_iff_of_isUnit
      ((hqi.pow b).mul (isUnit_coeffE (hq (m + 1) (Nat.succ_pos m))))).mp hstep

/-- Lowering `c vⁿ` reaches `c` times every monomial of degree `n`. -/
theorem spread_mem (h : q * qi = 1) (hq : ∀ a, 0 < a → IsUnit (q ^ (2 * a) - 1))
    {N : Submodule R (QPlane q)} (hF : ∀ x ∈ N, opF q qi x ∈ N) {n : ℕ} {c : R}
    (hc : c • mono q (0, n) ∈ N) (a : ℕ) : ∀ b, a + b = n → c • mono q (a, b) ∈ N := by
  induction a with
  | zero => intro b hb; rwa [show b = n by omega]
  | succ a ih =>
    intro b hb
    have h1 := hF _ (ih (b + 1) (by omega))
    rw [map_smul, opF_mono, Nat.add_sub_cancel, smul_comm] at h1
    exact (N.smul_mem_iff_of_isUnit (isUnit_coeffF h (hq (b + 1) (Nat.succ_pos b)))).mp h1

/-- **Stable submodules of degree `n` are made of coefficients alone.** Over a commutative ring in
which all `q^{2a} − 1` are units, let `N` be a submodule of degree `n` that is stable under both
ladder operators. Then every coordinate of an element of `N`, times every monomial of degree `n`,
lies in `N`. So `N` is an ideal of the ring times degree `n`. -/
theorem coord_smul_mem (h : q * qi = 1) (hq : ∀ a, 0 < a → IsUnit (q ^ (2 * a) - 1)) {n : ℕ}
    {N : Submodule R (QPlane q)} (hN : N ≤ deg q n) (hE : ∀ x ∈ N, opE q qi x ∈ N)
    (hF : ∀ x ∈ N, opF q qi x ∈ N) {x : QPlane q} (hx : x ∈ N) (p : ℕ × ℕ) {a b : ℕ}
    (hab : a + b = n) : (basis q).repr x p • mono q (a, b) ∈ N := by
  have main : ∀ m ≤ n, ∀ x ∈ N, (∀ a b, m < a → (basis q).repr x (a, b) = 0) →
      ∀ c d, c + d = n → (basis q).repr x (c, d) • mono q (0, n) ∈ N := by
    intro m
    induction m with
    | zero =>
      intro _ x hx ht c d hcd
      rcases c with _ | c
      · exact top_mem h hq hE 0 x hx (hN hx) ht d hcd
      · rw [ht _ _ (Nat.succ_pos c), zero_smul]; exact N.zero_mem
    | succ m ih =>
      intro hm x hx ht c d hcd
      have htop := top_mem h hq hE (m + 1) x hx (hN hx) ht (n - (m + 1)) (by omega)
      by_cases hc : c = m + 1
      · subst hc
        rwa [show n - (m + 1) = d by omega] at htop
      have hy : x - (basis q).repr x (m + 1, n - (m + 1)) • mono q (m + 1, n - (m + 1)) ∈ N :=
        N.sub_mem hx (spread_mem h hq hF htop _ _ (by omega))
      have hcoord : ∀ e f, (basis q).repr
          (x - (basis q).repr x (m + 1, n - (m + 1)) • mono q (m + 1, n - (m + 1))) (e, f) =
            (basis q).repr x (e, f) -
              if m + 1 = e ∧ n - (m + 1) = f then (basis q).repr x (m + 1, n - (m + 1)) else 0 :=
        fun e f => by
          rw [map_sub, map_smul, repr_mono, Finsupp.sub_apply, Finsupp.smul_apply,
            Finsupp.single_apply]
          simp only [Prod.mk.injEq, smul_eq_mul, mul_ite, mul_one, mul_zero]
      have := ih (by omega) _ hy (fun e f hef => by
        rw [hcoord]
        by_cases he : m + 1 = e ∧ n - (m + 1) = f
        · obtain ⟨rfl, rfl⟩ := he; simp
        · rw [if_neg he, sub_zero]
          by_cases he' : m + 1 = e
          · exact mem_deg_iff.mp (hN hx) e f (fun hef' => he ⟨he', by omega⟩)
          · exact ht e f (by omega)) c d hcd
      rwa [hcoord, if_neg (fun hh => hc hh.1.symm), sub_zero] at this
  obtain ⟨c, d⟩ := p
  by_cases hcd : c + d = n
  · refine spread_mem h hq hF (main n le_rfl x hx (fun e f hef => ?_) c d hcd) a b hab
    exact mem_deg_iff.mp (hN hx) e f (by omega)
  · rw [mem_deg_iff.mp (hN hx) c d hcd, zero_smul]; exact N.zero_mem

/-- `c x ∈ N` only when `c = 0` or `x ∈ N`: the quotient by `N` has no torsion. Every subspace over
a field has this property. -/
def IsPure (N : Submodule R (QPlane q)) : Prop := ∀ (c : R) (x : QPlane q), c • x ∈ N → c = 0 ∨ x ∈ N

/-- **Degree `n` of the quantum plane is irreducible.** A pure submodule of degree `n` that is
stable under both ladder operators is zero or everything. -/
theorem eq_bot_or_eq_deg (h : q * qi = 1) (hq : ∀ a, 0 < a → IsUnit (q ^ (2 * a) - 1)) {n : ℕ}
    {N : Submodule R (QPlane q)} (hN : N ≤ deg q n) (hp : IsPure N)
    (hE : ∀ x ∈ N, opE q qi x ∈ N) (hF : ∀ x ∈ N, opF q qi x ∈ N) : N = ⊥ ∨ N = deg q n := by
  by_cases hb : ∀ x ∈ N, ∀ p, (basis q).repr x p = 0
  · left
    rw [Submodule.eq_bot_iff]
    intro x hx
    apply (basis q).repr.injective
    rw [map_zero]
    ext p
    exact hb x hx p
  · right
    push_neg at hb
    obtain ⟨x, hx, p, hne⟩ := hb
    apply le_antisymm hN
    rw [deg_eq_span, Submodule.span_le]
    rintro _ ⟨⟨a, b⟩, hab, rfl⟩
    exact (hp _ _ (coord_smul_mem h hq hN hE hF hx p (mem_antidiag.mp hab))).resolve_left hne

/-! ## Stable left ideals and modules generated by a singlet -/

/-- A left ideal of the quantum plane that is stable under both ladder operators. -/
structure IsStable (q qi : R) (I : Submodule R (QPlane q)) : Prop where
  mul_mem : ∀ i, ∀ x ∈ I, gen q i * x ∈ I
  opE_mem : ∀ x ∈ I, opE q qi x ∈ I
  opF_mem : ∀ x ∈ I, opF q qi x ∈ I

theorem deg_succ_le {I : Submodule R (QPlane q)} (hI : IsStable q qi I) {n : ℕ}
    (hn : deg q n ≤ I) : deg q (n + 1) ≤ I := by
  rw [deg, sup_le_iff, Submodule.map_le_iff_le_comap, Submodule.map_le_iff_le_comap]
  exact ⟨fun x hx => hI.mul_mem 0 x (hn hx), fun x hx => hI.mul_mem 1 x (hn hx)⟩

/-- **Free, or cut off at one degree.** A pure stable left ideal meets every degree in zero, or
there is a degree `k` below which it meets every degree in zero and from which it contains
everything. -/
theorem ideal_free_or_cutoff (h : q * qi = 1) (hq : ∀ a, 0 < a → IsUnit (q ^ (2 * a) - 1))
    {I : Submodule R (QPlane q)} (hI : IsStable q qi I) (hp : IsPure I) :
    (∀ n, I ⊓ deg q n = ⊥) ∨
      ∃ k, (∀ n < k, I ⊓ deg q n = ⊥) ∧ ∀ n, k ≤ n → deg q n ≤ I := by
  have hdich : ∀ n, I ⊓ deg q n = ⊥ ∨ deg q n ≤ I := fun n => by
    by_cases hle : deg q n ≤ I
    · exact Or.inr hle
    left
    have hlow : ∀ x ∈ I ⊓ deg q n, ∀ p, (basis q).repr x p = 0 := by
      intro x hx p
      by_contra hne
      apply hle
      rw [deg_eq_span, Submodule.span_le]
      rintro _ ⟨⟨a, b⟩, hab, rfl⟩
      have hc := coord_smul_mem h hq (N := I ⊓ deg q n) inf_le_right
        (fun x hx => ⟨hI.opE_mem x hx.1, opE_mem_deg hx.2⟩)
        (fun x hx => ⟨hI.opF_mem x hx.1, opF_mem_deg hx.2⟩) hx p (mem_antidiag.mp hab)
      exact (hp _ _ hc.1).resolve_left hne
    rw [Submodule.eq_bot_iff]
    intro x hx
    apply (basis q).repr.injective
    rw [map_zero]
    ext p
    exact hlow x hx p
  have search : ∀ m, (∀ n < m, I ⊓ deg q n = ⊥) ∨
      ∃ k, (∀ n < k, I ⊓ deg q n = ⊥) ∧ deg q k ≤ I := by
    intro m
    induction m with
    | zero => exact Or.inl fun n hn => absurd hn (Nat.not_lt_zero n)
    | succ m ih =>
      rcases ih with hlow | hk
      · rcases hdich m with h0 | h1
        · exact Or.inl fun n hn =>
            (Nat.lt_succ_iff_lt_or_eq.mp hn).elim (hlow n) fun he => he ▸ h0
        · exact Or.inr ⟨m, hlow, h1⟩
      · exact Or.inr hk
  by_cases hall : ∀ n, I ⊓ deg q n = ⊥
  · exact Or.inl hall
  right
  obtain ⟨m, hm⟩ := not_forall.mp hall
  rcases search (m + 1) with hlow | ⟨k, hlow, hk⟩
  · exact absurd (hlow m (Nat.lt_succ_self m)) hm
  refine ⟨k, hlow, fun n hn => ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
  induction j with
  | zero => exact hk
  | succ j ih => exact deg_succ_le hI (ih (by omega))

/-- **A cut-off at any degree is consistent.** For every `k` there is a stable left ideal that
meets the degrees below `k` in zero and contains all degrees from `k` on. -/
theorem exists_cutoff (q qi : R) (k : ℕ) : ∃ I : Submodule R (QPlane q), IsStable q qi I ∧
    (∀ n < k, I ⊓ deg q n = ⊥) ∧ ∀ n, k ≤ n → deg q n ≤ I := by
  have hle : ∀ n, k ≤ n → deg q n ≤ ⨆ j, deg q (k + j) := fun n hn => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
    exact le_iSup (fun j => deg q (k + j)) j
  have hmap : ∀ T : QPlane q →ₗ[R] QPlane q, (∀ n, ∀ x ∈ deg q n, ∃ m, n ≤ m ∧ T x ∈ deg q m) →
      ∀ x ∈ ⨆ j, deg q (k + j), T x ∈ ⨆ j, deg q (k + j) := by
    intro T hT x hx
    have : (⨆ j, deg q (k + j)) ≤ (⨆ j, deg q (k + j)).comap T := by
      refine iSup_le fun j y hy => ?_
      obtain ⟨m, hm, hy'⟩ := hT _ y hy
      exact hle m (by omega) hy'
    exact this hx
  refine ⟨⨆ j, deg q (k + j), ⟨fun i => ?_, ?_, ?_⟩, fun n hn => ?_, hle⟩
  · refine hmap (LinearMap.mulLeft R (gen q i)) fun n x hx => ⟨n + 1, by omega, ?_⟩
    fin_cases i
    · exact Submodule.mem_sup_left ⟨x, hx, rfl⟩
    · exact Submodule.mem_sup_right ⟨x, hx, rfl⟩
  · exact hmap _ fun n x hx => ⟨n, le_rfl, opE_mem_deg hx⟩
  · exact hmap _ fun n x hx => ⟨n, le_rfl, opF_mem_deg hx⟩
  · rw [Submodule.eq_bot_iff]
    rintro x ⟨hx, hd⟩
    have hlow : ∀ a b, a + b < k → (basis q).repr x (a, b) = 0 := by
      intro a b hab
      have : (⨆ j, deg q (k + j)) ≤ LinearMap.ker
          ((Finsupp.lapply (a, b)).comp (basis q).repr.toLinearMap) := by
        refine iSup_le fun j y hy => ?_
        exact mem_deg_iff.mp hy a b (by omega)
      exact this hx
    apply (basis q).repr.injective
    rw [map_zero]
    ext ⟨a, b⟩
    by_cases hab : a + b = n
    · exact hlow a b (by omega)
    · exact mem_deg_iff.mp hd a b hab

section Dressing

variable {M : Type*} [AddCommGroup M] [Module R M] [Module (QPlane q) M]
  [IsScalarTower R (QPlane q) M]

/-- What the algebra kills on the vector `m`. -/
def annihilator (q : R) {M : Type*} [AddCommGroup M] [Module R M] [Module (QPlane q) M]
    [IsScalarTower R (QPlane q) M] (m : M) : Submodule R (QPlane q) where
  carrier := {x | x • m = 0}
  add_mem' := fun {x y} hx hy => by
    have hx' : x • m = 0 := hx
    have hy' : y • m = 0 := hy
    change (x + y) • m = 0
    rw [add_smul, hx', hy', add_zero]
  zero_mem' := zero_smul _ m
  smul_mem' := fun c x hx => by
    have hx' : x • m = 0 := hx
    change (c • x) • m = 0
    rw [smul_assoc, hx', smul_zero]

theorem mem_annihilator {m : M} {x : QPlane q} : x ∈ annihilator q m ↔ x • m = 0 := Iff.rfl

/-- Ladder operators on a module over the quantum plane, compatible with the action of the
letters. -/
structure IsLadder (q qi : R) {M : Type*} [AddCommGroup M] [Module R M] [Module (QPlane q) M]
    (e f : M →ₗ[R] M) : Prop where
  e0 : ∀ m : M, e (gen q 0 • m) = gen q 1 • m + q • (gen q 0 • e m)
  e1 : ∀ m : M, e (gen q 1 • m) = qi • (gen q 1 • e m)
  f0 : ∀ m : M, f (gen q 0 • m) = q • (gen q 0 • f m)
  f1 : ∀ m : M, f (gen q 1 • m) = gen q 0 • m + qi • (gen q 1 • f m)

/-- Every element is reached from `1` by adding letters on the left. -/
theorem induction_letters {P : QPlane q → Prop} (h1 : P 1) (hadd : ∀ x y, P x → P y → P (x + y))
    (hsmul : ∀ (c : R) x, P x → P (c • x)) (hg : ∀ i x, P x → P (gen q i * x)) (x : QPlane q) :
    P x := by
  have hu : ∀ a, P (gen q 0 ^ a) := fun a => by
    induction a with
    | zero => simpa using h1
    | succ a ih => rw [pow_succ']; exact hg 0 _ ih
  have hm : ∀ a b, P (mono q (a, b)) := fun a b => by
    induction b with
    | zero => simpa [mono] using hu a
    | succ b ih => rw [← gen1_mul_mono]; exact hg 1 _ ih
  have hx : x ∈ Submodule.span R (Set.range (basis q)) := by
    rw [(basis q).span_eq]; trivial
  refine Submodule.span_induction ?_ ?_ (fun _ _ _ _ => hadd _ _) (fun c _ _ => hsmul c _) hx
  · rintro _ ⟨⟨a, b⟩, rfl⟩
    rw [basis_apply]; exact hm a b
  · simpa using hsmul 0 1 h1

variable {e f : M →ₗ[R] M} {m : M}

theorem opE_smul (h : q * qi = 1) (hl : IsLadder q qi e f) (hm : e m = 0) (x : QPlane q) :
    opE q qi x • m = e (x • m) := by
  refine induction_letters (P := fun x => opE q qi x • m = e (x • m)) ?_ ?_ ?_ ?_ x
  · simp [hm]
  · intro x y hx hy; simp only [map_add, add_smul, hx, hy]
  · intro c x hx; simp only [map_smul, smul_assoc, hx]
  · intro i x hx
    fin_cases i
    · change opE q qi (gen q 0 * x) • m = e ((gen q 0 * x) • m)
      rw [opE_gen0_mul h, mul_smul, hl.e0, add_smul, mul_smul, smul_assoc, mul_smul, hx]
    · change opE q qi (gen q 1 * x) • m = e ((gen q 1 * x) • m)
      rw [opE_gen1_mul, mul_smul, hl.e1, smul_assoc, mul_smul, hx]

theorem opF_smul (hl : IsLadder q qi e f) (hm : f m = 0) (x : QPlane q) :
    opF q qi x • m = f (x • m) := by
  refine induction_letters (P := fun x => opF q qi x • m = f (x • m)) ?_ ?_ ?_ ?_ x
  · simp [hm]
  · intro x y hx hy; simp only [map_add, add_smul, hx, hy]
  · intro c x hx; simp only [map_smul, smul_assoc, hx]
  · intro i x hx
    fin_cases i
    · change opF q qi (gen q 0 * x) • m = f ((gen q 0 * x) • m)
      rw [opF_gen0_mul, mul_smul, hl.f0, smul_assoc, mul_smul, hx]
    · change opF q qi (gen q 1 * x) • m = f ((gen q 1 * x) • m)
      rw [opF_gen1_mul, mul_smul, hl.f1, add_smul, mul_smul, smul_assoc, mul_smul, hx]

/-- The relations satisfied by a singlet form a stable left ideal. -/
theorem annihilator_isStable (h : q * qi = 1) (hl : IsLadder q qi e f) (he : e m = 0)
    (hf : f m = 0) : IsStable q qi (annihilator q m) where
  mul_mem i x hx := by
    rw [mem_annihilator] at hx ⊢; rw [mul_smul, hx, smul_zero]
  opE_mem x hx := by
    rw [mem_annihilator] at hx ⊢; rw [opE_smul h hl he, hx, map_zero]
  opF_mem x hx := by
    rw [mem_annihilator] at hx ⊢; rw [opF_smul hl hf, hx, map_zero]

theorem annihilator_isPure (htf : ∀ (c : R) (y : M), c • y = 0 → c = 0 ∨ y = 0) :
    IsPure (annihilator q m) := fun c x hx => by
  rw [mem_annihilator] at hx ⊢
  rw [smul_assoc] at hx
  exact htf c _ hx

/-- **The letters act freely on a singlet, or are cut off at one degree.** The module has no
torsion over the base ring; over a field that is automatic. -/
theorem singlet_free_or_cutoff (h : q * qi = 1) (hq : ∀ a, 0 < a → IsUnit (q ^ (2 * a) - 1))
    (htf : ∀ (c : R) (y : M), c • y = 0 → c = 0 ∨ y = 0)
    (hl : IsLadder q qi e f) (he : e m = 0) (hf : f m = 0) :
    (∀ n, ∀ x ∈ deg q n, x • m = 0 → x = 0) ∨
      ∃ k, (∀ n < k, ∀ x ∈ deg q n, x • m = 0 → x = 0) ∧
        ∀ n, k ≤ n → ∀ x ∈ deg q n, x • m = 0 := by
  rcases ideal_free_or_cutoff h hq (annihilator_isStable h hl he hf)
    (annihilator_isPure htf) with h0 | ⟨k, h1, h2⟩
  · exact Or.inl fun n x hx hxm => (Submodule.eq_bot_iff _).mp (h0 n) x ⟨hxm, hx⟩
  · exact Or.inr ⟨k, fun n hn x hx hxm => (Submodule.eq_bot_iff _).mp (h1 n hn) x ⟨hxm, hx⟩,
      fun n hn x hx => h2 n hn hx⟩

/-- **If a letter can always be added, there is no cut-off.** When no nonzero vector is killed by
both letters, the letters act freely on every nonzero singlet. -/
theorem singlet_free (h : q * qi = 1) (hq : ∀ a, 0 < a → IsUnit (q ^ (2 * a) - 1))
    (htf : ∀ (c : R) (y : M), c • y = 0 → c = 0 ∨ y = 0)
    (hl : IsLadder q qi e f) (he : e m = 0) (hf : f m = 0) (hm : m ≠ 0)
    (hadd : ∀ y : M, gen q 0 • y = 0 → gen q 1 • y = 0 → y = 0) (n : ℕ) :
    ∀ x ∈ deg q n, x • m = 0 → x = 0 := by
  rcases singlet_free_or_cutoff h hq htf hl he hf with h0 | ⟨k, _, hk⟩
  · exact h0 n
  exfalso
  have hdown : ∀ k, (∀ x ∈ deg q k, x • m = 0) → False := by
    intro k
    induction k with
    | zero =>
      intro h0
      exact hm (by simpa using h0 1 (Submodule.mem_span_singleton_self 1))
    | succ k ih =>
      intro hk
      refine ih fun x hx => hadd _ ?_ ?_
      · rw [← mul_smul]; exact hk _ (Submodule.mem_sup_left ⟨x, hx, rfl⟩)
      · rw [← mul_smul]; exact hk _ (Submodule.mem_sup_right ⟨x, hx, rfl⟩)
  exact hdown k (hk k le_rfl)

end Dressing

end Ladder

end QuantumPlane
