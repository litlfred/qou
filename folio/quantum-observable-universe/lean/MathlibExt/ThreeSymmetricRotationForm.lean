import MathlibExt.ThreeSymmetricFrame
import MathlibExt.ThreeSymmetricSo3
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The subalgebras of `𝔰𝔲(3)` of dimension three in an adapted basis

Let `V` be a real space of dimension 6 with a nearly Kähler tensor `P` that is not zero, and let
`X 0, X 1, X 2` be infinitesimal symmetries with `[X 0, X 1] = X 2`, `[X 1, X 2] = X 0`,
`[X 2, X 0] = X 1` that are not zero. Then there is an adapted basis in which one of the following
holds (`IsAdapted.exists_form_of_triple`).

* The `X i` are the standard `𝔰𝔲(2)`: they act on `e 0, e 1` by half the Pauli matrices and kill
  `e 2`.
* The `X i` are the standard `𝔰𝔬(3)`: they act on `e 0, e 1, e 2` as the rotations.

The proof diagonalises `X 0`. The maps `X 1 ∓ J X 2` raise and lower the weights by one. With the
norm of the lowered vectors, the largest weight `m` satisfies `m = 1 / 2` or the weights are
`m, m - 1, m - 2`. In the second case `m = 1`, because the trace is zero. For `𝔰𝔬(3)` the basis is
adapted after multiplication by a cube root of a complex number of modulus one.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {V : Type*} [AddCommGroup V] [Module ℝ V]
  {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V} {P : V →ₗ[ℝ] V →ₗ[ℝ] V}

section weight

variable (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) {x : Module.End ℝ V}
  (hx : IsSymmetry g J P x)
include hJ hgJ hx

/-- Vectors of different weights are orthogonal. -/
theorem weight_orth {a c : ℝ} (hac : a ≠ c) {u v : V} (hu : x u = a • J u) (hv : x v = c • J v) :
    g u v = 0 ∧ g (J u) v = 0 := by
  have key : ∀ u, x u = a • J u → g (J u) v = 0 := fun u hu => by
    have e := hx.skew u v
    rw [hu, hv, map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul] at e
    have e2 := hgJ u v
    have : (a - c) * g (J u) v = 0 := by rw [e2] at e ⊢; linear_combination e
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hac)
  have h2 := key (J u) (by rw [hx.complex, hu, map_smul])
  rw [hJ, map_neg, LinearMap.neg_apply, neg_eq_zero] at h2
  exact ⟨h2, key u hu⟩

/-- A number that is not a weight of the basis has no weight vector. -/
theorem IsAdapted.weight_absent {μ : ℝ} {b : Basis (Fin 3 ⊕ Fin 3) ℝ V} (h : IsAdapted g J P μ b)
    {α : Fin 3 → ℝ} (hα : ∀ i, x (b (Sum.inl i)) = α i • J (b (Sum.inl i))) {a : ℝ}
    (ha : ∀ i, α i ≠ a) {u : V} (hu : x u = a • J u) : u = 0 := by
  rw [← h.sum_eq u]
  refine Finset.sum_eq_zero fun s _ => ?_
  rcases s with i | i
  · rw [(weight_orth hJ hgJ hx (ha i) (hα i) hu).1, zero_smul]
  · rw [h.inr, (weight_orth hJ hgJ hx (ha i) (hα i) hu).2, zero_smul]

end weight

/-- A complex number of modulus one has a cube root, in real terms. -/
theorem exists_cube_root {a d : ℝ} (h : a ^ 2 + d ^ 2 = 1) :
    ∃ p q : ℝ, p ^ 2 + q ^ 2 = 1 ∧ p ^ 3 - 3 * p * q ^ 2 = a ∧ 3 * p ^ 2 * q - q ^ 3 = d := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (⟨a, d⟩ : ℂ) (n := 3) (by norm_num)
  have e1 : z.re ^ 3 - 3 * z.re * z.im ^ 2 = a := by
    have := congrArg Complex.re hz
    simp only [pow_succ, pow_zero, one_mul, Complex.mul_re, Complex.mul_im] at this
    linear_combination this
  have e2 : 3 * z.re ^ 2 * z.im - z.im ^ 3 = d := by
    have := congrArg Complex.im hz
    simp only [pow_succ, pow_zero, one_mul, Complex.mul_re, Complex.mul_im] at this
    linear_combination this
  refine ⟨z.re, z.im, ?_, e1, e2⟩
  have : (z.re ^ 2 + z.im ^ 2) ^ 3 = 1 := by rw [← h, ← e1, ← e2]; ring
  exact (pow_eq_one_iff_of_nonneg (by positivity) three_ne_zero).1 this

section triple

variable {μ : ℝ} {b : Basis (Fin 3 ⊕ Fin 3) ℝ V} (h : IsAdapted g J P μ b)
  (hμ : 0 < μ) (hsymm : ∀ x y, g x y = g y x) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hPJ : ∀ x y, P x (J y) = -J (P x y)) (hPg : ∀ x y z, g (P x y) z = -g (P x z) y)
  {X : Fin 3 → Module.End ℝ V} (hX : ∀ i, IsSymmetry g J P (X i))
  (h01 : ∀ v, X 0 (X 1 v) - X 1 (X 0 v) = X 2 v) (h12 : ∀ v, X 1 (X 2 v) - X 2 (X 1 v) = X 0 v)
  (h20 : ∀ v, X 2 (X 0 v) - X 0 (X 2 v) = X 1 v)
include h hμ hsymm hJ hgJ hP hPJ hPg

/-- A frame of rotations becomes adapted after multiplication by a complex number. -/
theorem IsAdapted.exists_of_frame [FiniteDimensional ℝ V] {u v w : V} (hu : g u u = 1)
    (hv : g v v = 1) (hw : g w w = 1) (huv : g u v = 0) (huv' : g (J u) v = 0) (huw : g u w = 0)
    (huw' : g (J u) w = 0) (hvw : g v w = 0) (hvw' : g (J v) w = 0) :
    ∃ p q : ℝ, ∃ b' : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P μ b' ∧
      b' (Sum.inl 0) = p • u + q • J u ∧ b' (Sum.inl 1) = p • v + q • J v ∧
      b' (Sum.inl 2) = p • w + q • J w := by
  obtain ⟨c, hc, c0, c1⟩ := h.exists_of_pair hμ hsymm hJ hgJ hP hPJ hPg hu hv huv huv'
  have JJ : ∀ x y, g (J x) (J y) = g x y := fun x y => by rw [hgJ, hJ, map_neg, neg_neg]
  have s0 : ∀ x, g x (J x) = 0 := fun x => by have := hgJ x x; rw [hsymm] at this; linarith
  have s0' : ∀ x, g (J x) x = 0 := fun x => by rw [hsymm, s0]
  obtain ⟨z, hz⟩ : ∃ z, c (Sum.inl 2) = z := ⟨_, rfl⟩
  have hz1 : g z z = 1 := by rw [← hz, hc.orthonormal, if_pos rfl]
  have ew : w = g z w • z + g (J z) w • J z := by
    have k := hc.sum_eq w
    simp only [Fintype.sum_sum_type, Fin.sum_univ_three, hc.inr, c0, c1, hz, huw, huw', hvw, hvw',
      zero_smul, zero_add] at k
    exact k.symm
  obtain ⟨a, ha⟩ : ∃ a, g z w = a := ⟨_, rfl⟩
  obtain ⟨d, hd⟩ : ∃ d, g (J z) w = d := ⟨_, rfl⟩
  rw [ha, hd] at ew
  have hn : a ^ 2 + d ^ 2 = 1 := by
    rw [ew] at hw
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, JJ, hz1,
      s0, s0'] at hw
    linear_combination hw
  have ez : z = a • w - d • J w := by
    rw [ew]
    simp only [map_add, map_smul, hJ]
    rw [show a • (a • z + d • J z) - d • (a • J z + d • -z) = (a ^ 2 + d ^ 2) • z by module, hn,
      one_smul]
  have pz : P u v = μ • z := by rw [← c0, ← c1, hc.p01, hz]
  obtain ⟨p, q, hpq, e1, e2⟩ := exists_cube_root (a := a) (d := -d) (by rw [neg_sq, hn])
  have JP := apply_J_left hP hPJ
  obtain ⟨b', hb', b0, b1⟩ := h.exists_of_pair hμ hsymm hJ hgJ hP hPJ hPg
    (x := p • u + q • J u) (y := p • v + q • J v)
    (by simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, JJ,
          hu, s0, s0']; linear_combination hpq)
    (by simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, JJ,
          hv, s0, s0']; linear_combination hpq)
    (by
      have : g u (J v) = 0 := by have := hgJ u v; linarith
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, JJ, huv,
        huv', this]; ring)
    (by
      have : g u (J v) = 0 := by have := hgJ u v; linarith
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, JJ, huv,
        huv', this, hJ, map_neg, LinearMap.neg_apply]; ring)
  refine ⟨p, q, b', hb', b0, b1, ?_⟩
  apply smul_right_injective V hμ.ne'
  change μ • _ = μ • _
  rw [← hb'.p01, b0, b1]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, JP, hPJ, pz, ez, map_neg,
    map_sub, hJ]
  rw [show d = q ^ 3 - 3 * p ^ 2 * q by linear_combination e2, ← e1]
  match_scalars
  · linear_combination μ * p * (p ^ 2 + q ^ 2 + 1) * hpq
  · linear_combination μ * q * (p ^ 2 + q ^ 2 + 1) * hpq

omit h hμ hsymm hP hPJ hPg in
include hX h01 h12 h20 in
/-- The maps `E = X 1 - J X 2` and `F = X 1 + J X 2` raise and lower the weights of `X 0`. -/
theorem exists_ladder : ∃ E F : Module.End ℝ V,
    (∀ v, X 1 v = (2 : ℝ)⁻¹ • (E v + F v)) ∧ (∀ v, X 2 v = (2 : ℝ)⁻¹ • J (E v - F v)) ∧
    (∀ v, E (J v) = J (E v)) ∧ (∀ v, F (J v) = J (F v)) ∧
    (∀ u v, g (E u) v = -g u (F v)) ∧ (∀ u v, g (F u) v = -g u (E v)) ∧
    (∀ (a : ℝ) v, X 0 v = a • J v → X 0 (E v) = (a + 1) • J (E v)) ∧
    (∀ (a : ℝ) v, X 0 v = a • J v → X 0 (F v) = (a - 1) • J (F v)) ∧
    ∀ (a : ℝ) v, X 0 v = a • J v → E (F v) = F (E v) - (2 * a) • v := by
  have c := fun i => (hX i).complex
  have k : ∀ x y, g x (J y) = -g (J x) y := fun x y => by rw [hgJ, neg_neg]
  refine ⟨X 1 - J ∘ₗ X 2, X 1 + J ∘ₗ X 2, fun v => ?_, fun v => ?_, fun v => ?_, fun v => ?_,
    fun u v => ?_, fun u v => ?_, fun a v hv => ?_, fun a v hv => ?_, fun a v hv => ?_⟩ <;>
    simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.comp_apply, map_add, map_sub, c,
      hJ]
  · module
  · module
  · rw [(hX 1).skew, hgJ, (hX 2).skew, c]; ring
  · rw [(hX 1).skew, hgJ, (hX 2).skew, c]; ring
  · have e1 := h01 v
    have e2 := h20 v
    rw [hv, map_smul, c] at e1 e2
    rw [sub_eq_iff_eq_add.1 e1, show X 0 (X 2 v) = a • J (X 2 v) - X 1 v by rw [← e2]; abel]
    simp only [map_sub, map_smul, hJ]
    module
  · have e1 := h01 v
    have e2 := h20 v
    rw [hv, map_smul, c] at e1 e2
    rw [sub_eq_iff_eq_add.1 e1, show X 0 (X 2 v) = a • J (X 2 v) - X 1 v by rw [← e2]; abel]
    simp only [map_sub, map_smul, hJ]
    module
  · have e := congrArg J (h12 v)
    rw [hv, map_sub, map_smul, hJ] at e
    linear_combination (norm := module) (2 : ℝ) • e

set_option linter.unusedSimpArgs false in
include hX h01 h12 h20 hpos in
/-- **The subalgebras of `𝔰𝔲(3)` that are spanned by an `𝔰𝔲(2)`-triple.** In a suitable adapted
basis the triple is the standard `𝔰𝔲(2)` or the standard `𝔰𝔬(3)`. -/
theorem IsAdapted.exists_form_of_triple [FiniteDimensional ℝ V] (hX0 : X 0 ≠ 0) :
    ∃ b' : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P μ b' ∧
      ((X 0 (b' (Sum.inl 0)) = (2 : ℝ)⁻¹ • J (b' (Sum.inl 0)) ∧
        X 0 (b' (Sum.inl 1)) = -(2 : ℝ)⁻¹ • J (b' (Sum.inl 1)) ∧
        X 1 (b' (Sum.inl 0)) = (2 : ℝ)⁻¹ • b' (Sum.inl 1) ∧
        X 1 (b' (Sum.inl 1)) = -(2 : ℝ)⁻¹ • b' (Sum.inl 0) ∧ ∀ i, X i (b' (Sum.inl 2)) = 0) ∨
      IsRotation (fun i => b' (Sum.inl i)) X) := by
  obtain ⟨E, F, h1, h2, EJ, FJ, Ea, Fa, E1, F1, EF⟩ := exists_ladder hJ hgJ hX h01 h12 h20
  obtain ⟨c, hc, α, -, hα, -, hs, -⟩ := h.exists_diagonal hμ hsymm hJ hgJ hP hPJ hPg hpos (hX 0)
    (hX 0) fun _ => rfl
  have orth := fun {a c : ℝ} (hac : a ≠ c) {u v : V} =>
    weight_orth hJ hgJ (hX 0) hac (u := u) (v := v)
  have absent := fun {a : ℝ} (ha : ∀ i, α i ≠ a) {u : V} =>
    hc.weight_absent hJ hgJ (hX 0) hα ha (u := u)
  have g0 : ∀ {u}, g u u = 0 → u = 0 := fun {u} hu => by
    by_contra hne
    exact (hpos u hne).ne' hu
  have s0 : ∀ x, g x (J x) = 0 := fun x => by have := hgJ x x; rw [hsymm] at this; linarith
  have JJ : ∀ x y, g (J x) (J y) = g x y := fun x y => by rw [hgJ, hJ, map_neg, neg_neg]
  obtain ⟨i₀, hi₀⟩ := Finite.exists_max α
  obtain ⟨m, hm⟩ : ∃ m, α i₀ = m := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, c (Sum.inl i₀) = v := ⟨_, rfl⟩
  have hv1 : g v v = 1 := by rw [← hv, hc.orthonormal, if_pos rfl]
  have xv : X 0 v = m • J v := by rw [← hv, ← hm, hα]
  rw [hm] at hi₀
  -- the largest weight is positive
  have hm0 : 0 < m := by
    by_contra hneg
    have a0 : ∀ i, α i = 0 := by
      have t0 := hi₀ 0
      have t1 := hi₀ 1
      have t2 := hi₀ 2
      intro i
      fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;> linarith
    refine hX0 (c.ext fun s => ?_)
    rcases s with i | i
    · rw [hα, a0, zero_smul, LinearMap.zero_apply]
    · rw [hc.inr, (hX 0).complex, hα, a0, zero_smul, map_zero, LinearMap.zero_apply]
  have Ev : E v = 0 := absent (fun i hi => by have := hi₀ i; linarith) (E1 m v xv)
  have EFv : E (F v) = -(2 * m) • v := by rw [EF m v xv, Ev, map_zero, zero_sub, neg_smul]
  have nF : g (F v) (F v) = 2 * m := by
    rw [Fa, EFv, map_smul, hv1, smul_eq_mul]; ring
  have xF := F1 m v xv
  have EFF : E (F (F v)) = -(4 * m - 2) • F v := by
    rw [EF _ _ xF, EFv, map_smul]; module
  have nFF : g (F (F v)) (F (F v)) = (4 * m - 2) * (2 * m) := by
    rw [Fa, EFF, map_smul, nF, smul_eq_mul]; ring
  by_cases hm2 : m = 2⁻¹
  · -- the weights are `1/2, -1/2, 0`
    subst hm2
    have FF : F (F v) = 0 := g0 (by rw [nFF]; norm_num)
    have y0 : X 1 v = (2 : ℝ)⁻¹ • F v := by rw [h1, Ev, zero_add]
    have y1 : X 1 (F v) = -(2 : ℝ)⁻¹ • v := by rw [h1, FF, add_zero, EFv]; module
    have z0 : X 2 v = -(2 : ℝ)⁻¹ • J (F v) := by rw [h2, Ev, zero_sub, map_neg]; module
    have z1 : X 2 (F v) = -(2 : ℝ)⁻¹ • J v := by
      rw [h2, FF, sub_zero, EFv, map_smul]; module
    have xF' : X 0 (F v) = -(2 : ℝ)⁻¹ • J (F v) := by rw [xF]; norm_num
    have o := orth (by norm_num) xv xF'
    obtain ⟨b', hb', b0, b1⟩ := h.exists_of_pair hμ hsymm hJ hgJ hP hPJ hPg hv1
      (by rw [nF]; norm_num) o.1 o.2
    have p0 : ∀ u, P u u = 0 := fun u => by
      have h2 : (2 : ℝ) • P u u = 0 := by rw [two_smul]; exact add_eq_zero_iff_eq_neg.2 (hP u u)
      exact (smul_eq_zero.1 h2).resolve_left two_ne_zero
    have JP := apply_J_left hP hPJ
    have two : ∀ i, X i v = X i v → P (X i v) (F v) + P v (X i (F v)) = 0 →
        X i (b' (Sum.inl 2)) = 0 := fun i _ hi => by
      apply smul_right_injective V hμ.ne'
      change μ • _ = μ • _
      rw [← map_smul, ← hb'.p01, (hX i).derivation, b0, b1, hi, smul_zero]
    refine ⟨b', hb', Or.inl ⟨by rw [b0, xv], by rw [b1, xF'], by rw [b0, b1, y0],
      by rw [b0, b1, y1], fun i => ?_⟩⟩
    refine two i rfl ?_
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, xv, xF', y0, y1, z0, z1,
      map_smul, LinearMap.smul_apply, JP, hPJ, p0, smul_zero, map_zero, neg_zero, add_zero]
    module
  · -- the weights are `1, 0, -1`
    have hF0 : F v ≠ 0 := fun h0 => by
      rw [h0, map_zero] at nF; linarith
    have hFF0 : F (F v) ≠ 0 := fun h0 => by
      rw [h0, map_zero] at nFF
      rcases mul_eq_zero.1 nFF.symm with h | h
      · exact hm2 (by linarith)
      · linarith
    have w1 : ∃ i, α i = m - 1 := by
      by_contra hne; push_neg at hne; exact hF0 (absent hne xF)
    have w2 : ∃ i, α i = m - 1 - 1 := by
      by_contra hne; push_neg at hne; exact hFF0 (absent hne (F1 _ _ xF))
    have hm1 : m = 1 ∧ ∀ i, α i = m ∨ α i = m - 1 ∨ α i = m - 1 - 1 := by
      obtain ⟨i, hi⟩ := w1
      obtain ⟨j, hj⟩ := w2
      have hs' : ∑ i, α i = 0 := by rw [Fin.sum_univ_three, hs]
      have d1 : i₀ ≠ i := fun h => by rw [← h, hm] at hi; linarith
      have d2 : i₀ ≠ j := fun h => by rw [← h, hm] at hj; linarith
      have d3 : i ≠ j := fun h => by rw [← h, hi] at hj; linarith
      have hu : (Finset.univ : Finset (Fin 3)) = {i₀, i, j} := by
        symm; rw [Finset.eq_univ_iff_forall]; intro x
        simp only [Finset.mem_insert, Finset.mem_singleton]; omega
      refine ⟨?_, fun x => ?_⟩
      swap
      · have hx := Finset.mem_univ x
        rw [hu] at hx
        simp only [Finset.mem_insert, Finset.mem_singleton] at hx
        rcases hx with rfl | rfl | rfl
        exacts [Or.inl hm, Or.inr (Or.inl hi), Or.inr (Or.inr hj)]
      rw [hu, Finset.sum_insert (by simp [d1, d2]), Finset.sum_insert (by simp [d3]),
        Finset.sum_singleton, hm, hi, hj] at hs'
      linarith
    obtain ⟨rfl, hall⟩ := hm1
    have FFF : F (F (F v)) = 0 := by
      refine absent (fun i hi => ?_) (F1 _ _ (F1 _ _ xF))
      rcases hall i with h | h | h <;> linarith
    -- a unit vector `u` of weight zero
    obtain ⟨r, -, hr⟩ := exists_unit_smul hsymm hpos hF0
    rw [nF] at hr
    obtain ⟨u, hu⟩ : ∃ u, u = r • F v := ⟨_, rfl⟩
    have xu : X 0 u = (0 : ℝ) • J u := by rw [hu, map_smul, xF]; norm_num
    have hu1 : g u u = 1 := by
      rw [hu, map_smul, map_smul, LinearMap.smul_apply, nF, smul_eq_mul, smul_eq_mul, hr]
    have EFu : E (F u) = -(2 : ℝ) • u := by rw [hu, map_smul, map_smul, EFF]; module
    have FEu : F (E u) = -(2 : ℝ) • u := by rw [hu, map_smul, map_smul, EFv, map_smul]; module
    have EEu : E (E u) = 0 := by rw [hu, map_smul, map_smul, EFv, map_smul, Ev]; simp
    have FFu : F (F u) = 0 := by rw [hu, map_smul, map_smul, FFF, smul_zero]
    have nEu : g (E u) (E u) = 2 := by rw [Ea, FEu, map_smul, hu1, smul_eq_mul]; ring
    have nFu : g (F u) (F u) = 2 := by rw [Fa, EFu, map_smul, hu1, smul_eq_mul]; ring
    have xEu := E1 _ _ xu
    have xFu := F1 _ _ xu
    have oEF := orth (by norm_num) xEu xFu
    have oFE := orth (by norm_num) xFu xEu
    have ouE := orth (by norm_num) xu xEu
    have ouF := orth (by norm_num) xu xFu
    have k : ∀ x y, g x (J y) = -g (J x) y := fun x y => by rw [hgJ, neg_neg]
    have t1 : g (J (E u)) (E u) = 0 := by rw [hsymm, s0]
    have t2 : g (J (F u)) (F u) = 0 := by rw [hsymm, s0]
    obtain ⟨p, q, b', hb', b0, b1, b2⟩ := h.exists_of_frame hμ hsymm hJ hgJ hP hPJ hPg (u := u)
      (v := X 2 u) (w := -X 1 u) hu1 (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2]; norm_num) (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2]; norm_num) (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2])
      (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2]) (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2]) (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2]) (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2]) (by
        simp [h1, h2, JJ, k, hJ, nEu, nFu, t1, t2, oEF.1, oFE.1, oEF.2, oFE.2, ouE.1, ouE.2,
          ouF.1, ouF.2])
    refine ⟨b', hb', Or.inr ?_⟩
    have c0 : X 0 u = 0 := by rw [xu, zero_smul]
    have c11 : X 1 (X 1 u) = -u := by
      simp only [h1, map_add, map_smul, EEu, FFu, EFu, FEu]; module
    have c22 : X 2 (X 2 u) = -u := by
      simp only [h2, map_add, map_sub, map_smul, EJ, FJ, hJ, EEu, FFu, EFu, FEu]; module
    have c12 : X 1 (X 2 u) = 0 := by
      simp only [h1, h2, map_add, map_sub, map_smul, EJ, FJ, EEu, FFu, EFu, FEu, map_zero]; module
    have c21 : X 2 (X 1 u) = 0 := by
      simp only [h1, h2, map_add, map_sub, map_smul, EEu, FFu, EFu, FEu, map_zero]; module
    have c01 : X 0 (X 1 u) = X 2 u := by have := h01 u; rwa [c0, map_zero, sub_zero] at this
    have c02 : X 0 (X 2 u) = -X 1 u := by
      have := h20 u; rw [c0, map_zero, zero_sub] at this; rw [← this, neg_neg]
    have cJ := fun i => (hX i).complex
    refine ⟨fun i => ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, b0, b1, b2, map_add,
        map_smul, cJ, map_neg, c0, c22, c21, c12, c11, map_zero, smul_zero, add_zero, neg_zero]
    all_goals simp only [b0, b1, b2, map_add, map_smul, cJ, map_neg, c11, c22, c01, c02, neg_neg]
    all_goals module

end triple

end MathlibExt.ThreeSymmetric
