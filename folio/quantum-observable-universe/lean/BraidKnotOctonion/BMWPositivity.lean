import BraidKnotOctonion.BMWClosure
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.LinearAlgebra.LinearIndependent.Basic

/-!
# A self-adjoint BMW representation has the largest kernel

Let `K` be a linearly ordered commutative ring and let the BMW algebra act on `W` with every `t_i`,
`e_i` self-adjoint for a positive definite form (`PosRep`). Assume that `x ↦ x e_top` is injective
and reflects semidefiniteness on operators `x` that avoid the last two strands, as on a tensor
power.

`PosRep.ker_le`: if `θ` is *any* representation of the same BMW algebra in which `e_0 e_2 ⋯ e_{2k}`
is torsion-free, then `θ x = 0` implies `ρ x = 0` for every `x` on the first `k + 1` strands.

`PosRep.linearIndependent` is the same for a representation `θ` over a larger ring `L`, free over
`K`: elements whose images under `ρ` are linearly independent over `K` have images under `θ` that are
linearly independent over `L`.

The closure `s` of `x x*` (`IsBMWRep.exists_close`) is read off in both representations. If
`θ x = 0` then `s = 0`. In `ρ` the operator `x x*` is positive, and the closure of a positive
operator vanishes only if the operator does (`PosRep.eq_zero_of_close`). No semisimplicity of the
BMW algebra is used; it fails for some of the parameters that occur here.
-/

namespace QOU.KohnoBCD

open LinearMap (BilinForm)

variable {K W : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [AddCommGroup W]
  [Module K W]

/-- `a` and `a'` are adjoint for `B`. -/
def Adj (B : BilinForm K W) (a a' : Module.End K W) : Prop := ∀ u v, B (a u) v = B u (a' v)

/-- `x` is self-adjoint and semidefinite, of either sign. -/
structure Semidef (B : BilinForm K W) (x : Module.End K W) : Prop where
  adj : Adj B x x
  sign : (∀ u, 0 ≤ B (x u) u) ∨ ∀ u, B (x u) u ≤ 0

namespace Semidef

variable {B : BilinForm K W} {x a a' : Module.End K W}

omit [IsStrictOrderedRing K] in
/-- `a x a'` is semidefinite when `x` is and `a'` is the adjoint of `a`. -/
lemma conj (h : Semidef B x) (ha : Adj B a a') (ha' : Adj B a' a) : Semidef B (a * x * a') := by
  refine ⟨fun u v => ?_, h.sign.imp (fun p u => ?_) fun p u => ?_⟩
  · simp only [Module.End.mul_apply, ha _ v, h.adj _ (a' v), ha' u]
  · simpa only [Module.End.mul_apply, ha _ u] using p (a' u)
  · simpa only [Module.End.mul_apply, ha _ u] using p (a' u)

/-- A vector on which the quadratic form of `x` vanishes is in the kernel of `x`. -/
lemma apply_eq_zero (h : Semidef B x)
    (hpos : ∀ u, u ≠ 0 → 0 < B u u) {u : W} (hu : B (x u) u = 0) : x u = 0 := by
  by_contra hne
  have hb := hpos _ hne
  set b := B (x u) (x u)
  set f := B (x (x u)) (x u)
  have key (c s : K) : B (x (c • x u + s • u)) (c • x u + s • u) = c * c * f + 2 * (c * s) * b := by
    have e1 : B (x (x u)) u = b := by rw [h.adj]
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hu, e1]
    ring
  have hbb : 0 < b * b := mul_pos hb hb
  rcases h.sign with p | p
  · have h1 := p (b • x u + (-(f * f) - 1) • u)
    rw [key] at h1
    nlinarith [mul_nonneg hbb.le (sq_nonneg (f - 1)), mul_nonneg hbb.le (sq_nonneg f)]
  · have h1 := p (b • x u + (f * f + 1) • u)
    rw [key] at h1
    nlinarith [mul_nonneg hbb.le (sq_nonneg (f + 1)), mul_nonneg hbb.le (sq_nonneg f)]

end Semidef

variable {m : ℕ} {z r r' δ : K} {t e : Fin m → Module.End K W}

/-- A representation of the BMW algebra by self-adjoint operators for a positive definite form, in
which an operator on the strands before the last two is controlled by its product with the last
`e_i`. -/
structure PosRep (m : ℕ) (z r r' δ : K) (t e : Fin m → Module.End K W) (B : BilinForm K W) :
    Prop extends IsBMWRep m z r r' δ t e where
  symm : ∀ u v, B u v = B v u
  pos : ∀ u, u ≠ 0 → 0 < B u u
  adj_t : ∀ i, Adj B (t i) (t i)
  adj_e : ∀ i, Adj B (e i) (e i)
  cancel : ∀ i : Fin m, (i : ℕ) + 1 = m → ∀ k < (i : ℕ), ∀ x ∈ tower K t e k, x * e i = 0 → x = 0
  semidef : ∀ i : Fin m, (i : ℕ) + 1 = m → ∀ k < (i : ℕ), ∀ x ∈ tower K t e k,
    Semidef B (x * e i) → Semidef B x

namespace PosRep

variable {B : BilinForm K W} (H : PosRep m z r r' δ t e B)
include H

omit [IsStrictOrderedRing K] in
lemma adj_eN (i : ℕ) : Adj B (eN e i) (eN e i) := by
  unfold eN; split_ifs
  exacts [H.adj_e _, fun _ _ => rfl]

omit [IsStrictOrderedRing K] in
/-- `x e_i = 0` implies `x = 0` when `x` is on strands before those of `e_i`. -/
lemma cancel_of_lt {k i : ℕ} (hk : k < i) (hi : i < m) {x : Module.End K W}
    (hx : x ∈ tower K t e k) (h : x * eN e i = 0) : x = 0 := by
  obtain ⟨d, rfl⟩ : ∃ d, m = i + 1 + d := ⟨m - (i + 1), by omega⟩
  have up : ∀ j ≤ d, x * eN e (i + j) = 0 := by
    intro j hj
    induction j with
    | zero => exact h
    | succ j ih =>
      rw [← add_assoc, ← H.toIsBMWRep.move (i := i + j) (by omega) (by omega) hx, ih (by omega)]
      simp only [mul_zero, zero_mul]
  have hlt : i + d < i + 1 + d := by omega
  refine H.cancel ⟨i + d, hlt⟩ (by simp only []; omega) k (by simp only []; omega) x hx ?_
  simpa only [eN, dif_pos hlt] using up d le_rfl

omit [IsStrictOrderedRing K] in
/-- If `x e_i` is semidefinite, so is `x`, when `x` is on strands before those of `e_i`. -/
lemma semidef_of_lt {k i : ℕ} (hk : k < i) (hi : i < m) {x : Module.End K W}
    (hx : x ∈ tower K t e k) (h : Semidef B (x * eN e i)) : Semidef B x := by
  obtain ⟨d, rfl⟩ : ∃ d, m = i + 1 + d := ⟨m - (i + 1), by omega⟩
  have up : ∀ j ≤ d, Semidef B (x * eN e (i + j)) := by
    intro j hj
    induction j with
    | zero => exact h
    | succ j ih =>
      rw [← add_assoc, ← H.toIsBMWRep.move (i := i + j) (by omega) (by omega) hx]
      exact (ih (by omega)).conj (H.adj_eN _) (H.adj_eN _)
  have hlt : i + d < i + 1 + d := by omega
  refine H.semidef ⟨i + d, hlt⟩ (by simp only []; omega) k (by simp only []; omega) x hx ?_
  simpa only [eN, dif_pos hlt] using up d le_rfl

/-- **The closure of a semidefinite operator vanishes only if the operator vanishes.** -/
theorem eq_zero_of_close : ∀ {k : ℕ}, 2 * k + 1 < m → ∀ {x : Module.End K W}, x ∈ tower K t e k →
    Semidef B x → closeL e k * x * closeR e k = 0 → x = 0
  | 0, hk, x, hx, _, h => by
    have hc : x * eN e 0 = 0 := by
      have hx' : x ∈ Subalgebra.toSubmodule (tower K t e 0) := hx
      rw [IsBMWRep.tower_zero] at hx'
      obtain ⟨s, rfl⟩ := Submodule.mem_one.mp hx'
      rw [Algebra.commutes]
      simpa only [closeL, closeR, mul_one] using h
    refine H.cancel_of_lt (Nat.lt_succ_self 0) hk hx ?_
    rw [← H.toIsBMWRep.move hk le_rfl hx, hc, mul_zero, zero_mul]
  | k + 1, hk, x, hx, hs, h => by
    have HR := H.toIsBMWRep
    obtain ⟨y, hy, hxy, hc⟩ := HR.exists_close_step (by omega) hx
    have hy0 : y = 0 := by
      refine eq_zero_of_close (by omega) hy ?_ ?_
      · refine H.semidef_of_lt (Nat.lt_succ_self k) (by omega) hy ?_
        rw [← hxy]; exact hs.conj (H.adj_eN _) (H.adj_eN _)
      · refine H.cancel_of_lt (k := 2 * k + 1) (Nat.lt_succ_self _) (by omega) ?_ (hc ▸ h)
        exact mul_mem (mul_mem (closeL_mem k) (tower_mono (by omega) hy)) (closeR_mem k)
    rw [hy0, zero_mul] at hxy
    have hxe : x * eN e (k + 1) = 0 := LinearMap.ext fun u =>
      hs.apply_eq_zero H.pos (by
        rw [← H.adj_eN (k + 1), ← Module.End.mul_apply, ← Module.End.mul_apply, hxy,
          LinearMap.zero_apply, LinearMap.map_zero₂])
    refine H.cancel_of_lt (Nat.lt_succ_self (k + 1)) (by omega) hx ?_
    rw [← HR.move (by omega) le_rfl hx, hxe, mul_zero, zero_mul]

omit [IsStrictOrderedRing K] in
/-- The image of `S_k` is closed under adjoints. -/
lemma exists_adj {k : ℕ} {x : BMW m z r r' δ} (hx : x ∈ tower K BMW.T BMW.E k) :
    ∃ x' ∈ tower K (BMW.T : Fin m → BMW m z r r' δ) BMW.E k,
      Adj B (BMW.lift H.toIsBMWRep x) (BMW.lift H.toIsBMWRep x') := by
  refine Algebra.adjoin_induction (p := fun x _ => ∃ x' ∈ tower K BMW.T BMW.E k,
    Adj B (BMW.lift H.toIsBMWRep x) (BMW.lift H.toIsBMWRep x')) ?_ ?_ ?_ ?_ hx
  · rintro x ⟨i, hi, rfl | rfl⟩
    · exact ⟨_, Algebra.subset_adjoin ⟨i, hi, Or.inl rfl⟩, by
        rw [BMW.lift_T]; exact H.adj_t i⟩
    · exact ⟨_, Algebra.subset_adjoin ⟨i, hi, Or.inr rfl⟩, by
        rw [BMW.lift_E]; exact H.adj_e i⟩
  · intro c
    refine ⟨_, (tower K BMW.T BMW.E k).algebraMap_mem c, fun u v => ?_⟩
    simp only [AlgHom.commutes, Module.algebraMap_end_apply, map_smul, LinearMap.smul_apply]
  · rintro x y _ _ ⟨x', hx, h⟩ ⟨y', hy, h'⟩
    refine ⟨_, add_mem hx hy, fun u v => ?_⟩
    simp only [map_add, LinearMap.add_apply, h u v, h' u v]
  · rintro x y _ _ ⟨x', hx, h⟩ ⟨y', hy, h'⟩
    refine ⟨_, mul_mem hy hx, fun u v => ?_⟩
    simp only [map_mul, Module.End.mul_apply, h _ v, h' u]

/-- `ρ x = 0` as soon as the closure of `x x'` vanishes in the BMW algebra for every `x'` on the
same strands. -/
theorem eq_zero_of_forall_close {k : ℕ} (hk : 2 * k + 1 < m) {x : BMW m z r r' δ}
    (hx : x ∈ tower K BMW.T BMW.E k)
    (h : ∀ x' ∈ tower K (BMW.T : Fin m → BMW m z r r' δ) BMW.E k,
      closeL BMW.E k * (x * x') * closeR BMW.E k = 0) :
    BMW.lift H.toIsBMWRep x = 0 := by
  set ρ := BMW.lift H.toIsBMWRep
  obtain ⟨x', hx', hadj⟩ := H.exists_adj hx
  have hadj' : Adj B (ρ x') (ρ x) := fun u v => by rw [H.symm, ← hadj v u, H.symm]
  have hT : (fun i => ρ (BMW.T i)) = t := funext fun i => BMW.lift_T _ i
  have hE : (fun i => ρ (BMW.E i)) = e := funext fun i => BMW.lift_E _ i
  have hz : closeL e k * ρ (x * x') * closeR e k = 0 := by
    have := congrArg ρ (h x' hx')
    rwa [map_zero, map_mul, map_mul, map_closeL, map_closeR, hE] at this
  have hρ : ρ (x * x') ∈ tower K t e k := by
    have h1 : ρ (x * x') ∈ (tower K BMW.T BMW.E k).map ρ := ⟨_, mul_mem hx hx', rfl⟩
    refine (?_ : (tower K BMW.T BMW.E k).map ρ ≤ tower K t e k) h1
    rw [tower, AlgHom.map_adjoin]
    refine Algebra.adjoin_le ?_
    rintro _ ⟨_, ⟨i, hi, rfl | rfl⟩, rfl⟩
    · exact Algebra.subset_adjoin ⟨i, hi, Or.inl (congrFun hT i)⟩
    · exact Algebra.subset_adjoin ⟨i, hi, Or.inr (congrFun hE i)⟩
  have nonneg (u : W) : 0 ≤ B u u := by
    rcases eq_or_ne u 0 with rfl | hu
    · rw [map_zero]
    · exact (H.pos u hu).le
  have hsd : Semidef B (ρ (x * x')) := by
    rw [map_mul]
    refine ⟨fun u v => ?_, Or.inl fun u => ?_⟩
    · rw [Module.End.mul_apply, Module.End.mul_apply, hadj, hadj']
    · rw [Module.End.mul_apply, hadj]; exact nonneg _
  have h0 := H.eq_zero_of_close hk hρ hsd hz
  have h1 : ρ x' = 0 := LinearMap.ext fun u => by
    by_contra hne
    have := H.pos _ hne
    rw [← hadj, ← Module.End.mul_apply, ← map_mul, h0, LinearMap.zero_apply,
      LinearMap.map_zero₂] at this
    exact lt_irrefl _ this
  refine LinearMap.ext fun u => ?_
  by_contra hne
  have := H.pos _ hne
  rw [hadj, h1, LinearMap.zero_apply, map_zero] at this
  exact lt_irrefl _ this

section Compare

variable {k : ℕ} {L A : Type*} [CommRing L] [Algebra K L] [Ring A] [Algebra K A] [Algebra L A]
  [IsScalarTower K L A]

/-- **Relations with larger coefficients.** Let `L ⊇ K` and let `θ` be a representation of the same
BMW algebra in an `L`-algebra, in which the closing element is torsion-free over `L`. If
`Σ_j l_j θ(x_j) = 0` with `l_j ∈ L` linearly independent over `K`, then `ρ x_j = 0` for all `j`. -/
theorem eq_zero_of_sum (hk : 2 * k + 1 < m) (θ : BMW m z r r' δ →ₐ[K] A)
    (hθ : ∀ s : L, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0) {ι : Type*} [Fintype ι]
    {l : ι → L} (hl : LinearIndependent K l) {x : ι → BMW m z r r' δ}
    (hx : ∀ j, x j ∈ tower K BMW.T BMW.E k) (h : ∑ j, l j • θ (x j) = 0) (j : ι) :
    BMW.lift H.toIsBMWRep (x j) = 0 := by
  refine H.eq_zero_of_forall_close hk (hx j) fun x' hx' => ?_
  have hc (i : ι) : ∃ s : K, closeL BMW.E k * (x i * x') * closeR BMW.E k = s • cups BMW.E k :=
    (BMW.isBMWRep (K := K) (m := m) (z := z) (r := r) (r' := r') (δ := δ)).exists_close
      (by omega) (mul_mem (hx i) hx')
  choose s hs using hc
  have hsum : (∑ i, s i • l i) • cups (fun i => θ (BMW.E i)) k = 0 := by
    calc _ = ∑ i, l i • θ (s i • cups BMW.E k) := by
          rw [Finset.sum_smul]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [map_smul, map_cups, smul_assoc, smul_comm]
      _ = θ (closeL BMW.E k) * (∑ i, l i • θ (x i)) * θ (x' * closeR BMW.E k) := by
          rw [Finset.mul_sum, Finset.sum_mul]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [← hs, mul_smul_comm, smul_mul_assoc, ← map_mul, ← map_mul]
          simp only [mul_assoc]
      _ = 0 := by rw [h, mul_zero, zero_mul]
  rw [hs, Fintype.linearIndependent_iff.mp hl s (hθ _ hsum) j, zero_smul]

/-- **Every representation in which the closing element is torsion-free has its kernel inside that
of the self-adjoint one.** -/
theorem ker_le (hk : 2 * k + 1 < m) (θ : BMW m z r r' δ →ₐ[K] A)
    (hθ : ∀ s : K, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0)
    {x : BMW m z r r' δ} (hx : x ∈ tower K BMW.T BMW.E k) (h : θ x = 0) :
    BMW.lift H.toIsBMWRep x = 0 :=
  H.eq_zero_of_sum hk θ hθ (ι := Unit) (l := fun _ => (1 : K))
    (Fintype.linearIndependent_iff.mpr fun g hg i => by simpa using hg) (fun _ => hx)
    (by simpa using h) ()

/-- **Linear independence passes from `ρ` over `K` to `θ` over `L`**, for `L` free over `K`. -/
theorem linearIndependent (hk : 2 * k + 1 < m) {κ : Type*} [Fintype κ] (l : Module.Basis κ K L)
    (θ : BMW m z r r' δ →ₐ[K] A)
    (hθ : ∀ s : L, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0) {ι : Type*} [Fintype ι]
    {w : ι → BMW m z r r' δ} (hw : ∀ i, w i ∈ tower K BMW.T BMW.E k)
    (h : LinearIndependent K fun i => BMW.lift H.toIsBMWRep (w i)) :
    LinearIndependent L fun i => θ (w i) := by
  refine Fintype.linearIndependent_iff.mpr fun c hc i => ?_
  have key : ∑ j, l j • θ (∑ i, l.repr (c i) j • w i) = 0 := by
    rw [← hc]
    simp only [map_sum, map_smul, Finset.smul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_rhs => rw [← l.sum_repr (c i), Finset.sum_smul]
    exact Finset.sum_congr rfl fun j _ => by rw [smul_assoc, smul_comm]
  have h0 := H.eq_zero_of_sum hk θ hθ l.linearIndependent
    (fun j => Subalgebra.sum_mem _ fun i _ => Subalgebra.smul_mem _ (hw i) _) key
  refine l.repr.map_eq_zero_iff.mp (Finsupp.ext fun j => ?_)
  refine Fintype.linearIndependent_iff.mp h (fun i => l.repr (c i) j) ?_ i
  simpa only [map_sum, map_smul] using h0 j

end Compare

end PosRep

end QOU.KohnoBCD
