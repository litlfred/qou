import QOU.Confinement.SkewAdjointRankEnd

/-!
# The rank of a skew-adjoint Lie algebra with no invertible element: `dim V ≤ 2 · rank + 1`

`SkewAdjointRankEnd.finrank_le_two_mul_rank` needs an invertible skew-adjoint endomorphism.
For a symmetric form on an odd-dimensional space there is none (`det A = det(−A)`), so this
file proves the variant: if some skew-adjoint endomorphism has charpoly coefficient `X¹`
nonzero (its kernel has dimension at most one), then `dim V ≤ 2 · rank + 1`. Basis-free, over
`Module.End` (owner ruling 2026-12-19); this is the lower bound for type `B`.

Tier: proved.
-/

namespace QOU.Atomicity.SkewAdjointRankOdd

universe u

open Module LieAlgebra LieSubalgebra QOU.Atomicity.SkewAdjointRank

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- Endomorphisms that commute with `x` and are killed by `x`. -/
def annihCommutant (x : Module.End K V) : Submodule K (Module.End K V) :=
  Commutant.commutant x ⊓ LinearMap.ker (LinearMap.mulLeft K x)

/-- If `ker x` has dimension at most one, so does `annihCommutant x`. -/
theorem finrank_annihCommutant_le (x : Module.End K V)
    (hk : finrank K (LinearMap.ker x) ≤ 1) : finrank K (annihCommutant x) ≤ 1 := by
  have hmem : ∀ y ∈ annihCommutant x, x * y = 0 ∧ y * x = 0 := by
    intro y hy
    have h1 : x * y = 0 := by simpa using hy.2
    exact ⟨h1, (Commutant.mem_commutant.mp hy.1) ▸ h1⟩
  have hrn := LinearMap.finrank_range_add_finrank_ker x
  by_cases hr : LinearMap.range x = ⊤
  · -- `x` is surjective, so `y * x = 0` forces `y = 0`.
    have : annihCommutant x = ⊥ := by
      rw [_root_.eq_bot_iff]
      intro y hy
      refine LinearMap.ext fun v => ?_
      obtain ⟨u, rfl⟩ := LinearMap.range_eq_top.mp hr v
      have := congrArg (fun f : Module.End K V => f u) (hmem y hy).2
      simpa using this
    rw [this, finrank_bot]; exact zero_le_one
  · obtain ⟨w, hw⟩ : ∃ w, w ∉ LinearMap.range x := by
      by_contra h; push_neg at h; exact hr (eq_top_iff.mpr fun v _ => h v)
    have hsup : LinearMap.range x ⊔ Submodule.span K {w} = ⊤ := by
      have hlt : finrank K (LinearMap.range x) < finrank K V :=
        Submodule.finrank_lt hr
      have hinf : LinearMap.range x ⊓ Submodule.span K {w} = ⊥ := by
        rw [_root_.eq_bot_iff]
        intro v ⟨hv, hv'⟩
        obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hv'
        by_cases hr0 : r = 0
        · simp [hr0]
        · exact absurd ((Submodule.smul_mem_iff _ hr0).mp hv) hw
      have hw0 : w ≠ 0 := fun h => hw (h ▸ Submodule.zero_mem _)
      have hdim := Submodule.finrank_sup_add_finrank_inf_eq (LinearMap.range x) (Submodule.span K {w})
      rw [hinf, finrank_bot, finrank_span_singleton hw0] at hdim
      apply Submodule.eq_top_of_finrank_eq
      have := Submodule.finrank_le (LinearMap.range x ⊔ Submodule.span K {w})
      omega
    let φ : annihCommutant x →ₗ[K] LinearMap.ker x :=
      { toFun := fun y => ⟨(y : Module.End K V) w, by
          rw [LinearMap.mem_ker, ← Module.End.mul_apply, (hmem y y.2).1, LinearMap.zero_apply]⟩
        map_add' := by intro a b; rfl
        map_smul' := by intro r a; rfl }
    have hinj : Function.Injective φ := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro y hy
      have hyw : (y : Module.End K V) w = 0 := congrArg Subtype.val hy
      apply Subtype.ext
      refine LinearMap.ext fun v => ?_
      have hv : v ∈ LinearMap.range x ⊔ Submodule.span K {w} := hsup ▸ Submodule.mem_top
      obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hv
      obtain ⟨u, rfl⟩ := ha
      obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hb
      have h2 := congrArg (fun f : Module.End K V => f u) (hmem y y.2).2
      simp only [Module.End.mul_apply, LinearMap.zero_apply] at h2
      simp [map_add, map_smul, h2, hyw]
    exact (LinearMap.finrank_le_finrank_of_injective hinj).trans hk

variable {B : LinearMap.BilinForm K V} {hB : B.Nondegenerate}

include hB in
/-- **The odd variant of the commutant bound.** For `x` skew-adjoint with `dim ker x ≤ 1`,
`dim V ≤ 2 · dim (skew-adjoint commutant of x) + 1`. -/
theorem finrank_le_two_mul_finrank_skewCommutant_add_one {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (x : Module.End K V)
    (hx : x ∈ skewAdjointLieSubalgebra B) (hk : finrank K (LinearMap.ker x) ≤ 1)
    (h2 : (2 : K) ≠ 0) :
    finrank K V ≤ 2 * finrank K (skewCommutant B x) + 1 := by
  have hτx : tau B hB x = -x := (mem_skew_iff x).mp hx
  have hτC : ∀ y, x * y = y * x → x * tau B hB y = tau B hB y * x := by
    intro y hy
    have := congrArg (tau B hB) hy
    rw [tau_mul, tau_mul, hτx, mul_neg, neg_mul, neg_inj] at this
    exact this.symm
  have hA : ∀ y : Commutant.commutant x, ((y : Module.End K V) - tau B hB y) ∈
      skewCommutant B x := by
    intro y
    have hy : x * y.1 = y.1 * x := Commutant.mem_commutant.mp y.2
    refine ⟨Commutant.mem_commutant.mpr (by rw [mul_sub, sub_mul, hy, hτC _ hy]), ?_⟩
    show _ ∈ skewAdjointLieSubalgebra B
    rw [mem_skew_iff (hB := hB), tau_sub, tau_tau hc hsym, neg_sub]
  have hBm : ∀ y : Commutant.commutant x, (x * ((y : Module.End K V) + tau B hB y)) ∈
      skewCommutant B x := by
    intro y
    have hy : x * y.1 = y.1 * x := Commutant.mem_commutant.mp y.2
    have hz : x * ((y : Module.End K V) + tau B hB y) =
        ((y : Module.End K V) + tau B hB y) * x := by
      rw [mul_add, add_mul, hy, hτC _ hy]
    refine ⟨Commutant.mem_commutant.mpr (by rw [hz, ← mul_assoc, hz]), ?_⟩
    show _ ∈ skewAdjointLieSubalgebra B
    rw [mem_skew_iff (hB := hB), tau_mul, tau_add, tau_tau hc hsym, hτx, add_comm (tau B hB _),
      mul_neg, hz]
  let Ψ : Commutant.commutant x →ₗ[K] skewCommutant B x × skewCommutant B x :=
    { toFun := fun y => (⟨_, hA y⟩, ⟨_, hBm y⟩)
      map_add' := by
        intro a b; ext <;> simp [tau_add, mul_add] <;> abel
      map_smul' := by
        intro a f; ext <;> simp [tau_smul, smul_sub, mul_add] }
  -- The kernel of `Ψ` lies in `annihCommutant x`.
  have hker : ∀ y ∈ LinearMap.ker Ψ, (y : Module.End K V) ∈ annihCommutant x := by
    intro y hy
    rw [LinearMap.mem_ker] at hy
    have h1 : y.1 - tau B hB y.1 = 0 :=
      congrArg (fun p : skewCommutant B x × skewCommutant B x => (p.1.1 : Module.End K V)) hy
    have h2' : x * (y.1 + tau B hB y.1) = 0 :=
      congrArg (fun p : skewCommutant B x × skewCommutant B x => (p.2.1 : Module.End K V)) hy
    have hτ : tau B hB y.1 = y.1 := (sub_eq_zero.mp h1).symm
    rw [hτ, ← two_smul K, mul_smul_comm, smul_eq_zero] at h2'
    refine ⟨y.2, ?_⟩
    simp only [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.mulLeft_apply]
    exact h2'.resolve_left h2
  have hkerle : finrank K (LinearMap.ker Ψ) ≤ 1 := by
    let ι : LinearMap.ker Ψ →ₗ[K] annihCommutant x :=
      { toFun := fun y => ⟨((y : Commutant.commutant x) : Module.End K V), hker y y.2⟩
        map_add' := by intro a b; rfl
        map_smul' := by intro r a; rfl }
    have hι : Function.Injective ι := fun a b h => by
      have := congrArg (fun z : annihCommutant x => (z : Module.End K V)) h
      exact Subtype.ext (Subtype.ext this)
    exact (LinearMap.finrank_le_finrank_of_injective hι).trans (finrank_annihCommutant_le x hk)
  have hC := Commutant.finrank_le_finrank_commutant x
  have hrn := LinearMap.finrank_range_add_finrank_ker Ψ
  have hrange := Submodule.finrank_le (LinearMap.range Ψ)
  rw [Module.finrank_prod] at hrange
  omega

/-- A nonzero `X¹` coefficient of the characteristic polynomial bounds the kernel by one. -/
theorem finrank_ker_le_one_of_coeff_one (x : Module.End K V)
    (h : (LinearMap.charpoly x).coeff 1 ≠ 0) : finrank K (LinearMap.ker x) ≤ 1 := by
  have h1 : (LinearMap.charpoly x).natTrailingDegree ≤ 1 :=
    Polynomial.natTrailingDegree_le_of_ne_zero h
  rw [← LinearMap.finrank_maxGenEigenspace_zero_eq] at h1
  refine le_trans (Submodule.finrank_mono ?_) h1
  rw [← Module.End.eigenspace_zero]
  exact Module.End.eigenspace_le_maxGenEigenspace

include hB in
/-- **Lower bound, odd case.** If some skew-adjoint endomorphism has nonzero `X¹` coefficient
in its characteristic polynomial, then over an infinite field with `2 ≠ 0`,
`dim V ≤ 2 · rank + 1`. -/
theorem finrank_le_two_mul_rank_add_one [Infinite K] {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (h2 : (2 : K) ≠ 0)
    (hwit : ∃ u ∈ skewAdjointLieSubalgebra B, (LinearMap.charpoly u).coeff 1 ≠ 0) :
    finrank K V ≤ 2 * LieAlgebra.rank K (skewAdjointLieSubalgebra B) + 1 := by
  let L := skewAdjointLieSubalgebra B
  let b := Module.Free.chooseBasis K L
  let incl : L →ₗ[K] Module.End K V := L.toSubmodule.subtype
  let D := (LinearMap.polyCharpoly incl b).coeff 1
  have hD : D ≠ 0 := by
    obtain ⟨u, hu, hu1⟩ := hwit
    intro h
    apply hu1
    have := LinearMap.polyCharpoly_coeff_eval incl b (⟨u, hu⟩ : L) 1
    rw [show (incl.polyCharpoly b).coeff 1 = D from rfl, h, map_zero] at this
    simpa [incl] using this.symm
  obtain ⟨x, hreg, hx⟩ := exists_isRegular_eval_ne_zero b D hD
  have hk : finrank K (LinearMap.ker (x : Module.End K V)) ≤ 1 := by
    apply finrank_ker_le_one_of_coeff_one
    rw [LinearMap.polyCharpoly_coeff_eval] at hx
    simpa [incl] using hx
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hreg]
  refine (finrank_le_two_mul_finrank_skewCommutant_add_one (hB := hB) hc hsym
    (x : Module.End K V) x.2 hk h2).trans (Nat.add_le_add_right (Nat.mul_le_mul_left 2 ?_) 1)
  let φ : skewCommutant B (x : Module.End K V) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨⟨y, y.2.2⟩, by
        rw [mem_engel_iff]
        refine ⟨1, ?_⟩
        apply Subtype.ext
        have hc' : x.1 * y.1 = y.1 * x.1 := Commutant.mem_commutant.mp y.2.1
        simp [LieRing.of_associative_ring_bracket, hc']⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b h => by
    have := congrArg (fun z : engel K x => (z.1.1 : Module.End K V)) h
    exact Subtype.ext this)

end QOU.Atomicity.SkewAdjointRankOdd
