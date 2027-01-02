import BraidKnotOctonion.OneLoop.Isotropic
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal

/-!
# The rows of the gluing equations span a Lagrangian subspace

A triangulation of a one-cusped manifold with `n` tetrahedra has `n` edges, with the numbers `edge
c`. Leave out the edge `I₀`, and put the row of a closed curve in its place. `rows I p` is the
matrix with these `n` rows.

`exists_double`: let `t` be integers with sum `0` in every tetrahedron, orthogonal to all rows. Then
`2 t` comes from a combination of the rows with integer coefficients, through the symplectic form.

*Proof.* The rows are independent over `ℚ` (`two_nsmul_eq` with `W = ℚ`) and isotropic
(`form_eq_zero`). There are `n` of them in a symplectic space of dimension `2 n`, so they span their
own orthogonal space. This gives rational coefficients. They are half integers, by `two_nsmul_eq`
with `W = ℚ/ℤ`.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §2.3, §3.5 and Appendix A.
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

variable {n : ℕ} {G : Gluing n}

section Comb

variable {W W' : Type*} [AddCommGroup W] [AddCommGroup W']

/-- The combination of the rows with the coefficients `c`, before the sum over opposite edges. The
coefficient of the curve is `c I₀`. -/
def comb (edge : Side n → Fin n) (I₀ : Fin n) (y : Side n → ℤ) (c : Fin n → W) : Side n → W :=
  total (fun s => if edge s = I₀ then 0 else c (edge s)) fun s => y s • c I₀

theorem map_comb (φ : W →+ W') (edge : Side n → Fin n) (I₀ : Fin n) (y : Side n → ℤ) (c : Fin n → W)
    (s : Side n) : φ (comb edge I₀ y c s) = comb edge I₀ y (fun I => φ (c I)) s := by
  simp only [comb, total, map_add, map_zsmul]
  split_ifs <;> simp

theorem map_pairSum (φ : W →+ W') (T : Side n → W) (p : Fin n × Fin 3) :
    φ (pairSum T p) = pairSum (fun s => φ (T s)) p := by
  obtain ⟨i, c⟩ := p
  fin_cases c <;> exact map_add φ _ _

theorem pairSum_add (T T' : Side n → W) (p : Fin n × Fin 3) :
    pairSum (T + T') p = pairSum T p + pairSum T' p := by
  obtain ⟨i, c⟩ := p
  fin_cases c <;> exact add_add_add_comm _ _ _ _

theorem comb_add (edge : Side n → Fin n) (I₀ : Fin n) (y : Side n → ℤ) (c c' : Fin n → W) :
    comb edge I₀ y (c + c') = comb edge I₀ y c + comb edge I₀ y c' := by
  funext s
  simp only [comb, total, Pi.add_apply, smul_add]
  split_ifs <;> abel

/-- **The matrix of the gluing equations.** The entry of the edge `I` at `(i, c)` counts the edges
of the tetrahedron `i` with the label `c` that are glued to `I`. The row `I₀` is that of the curve.
-/
def rows (edge : Side n → Fin n) (I₀ : Fin n) (y : Side n → ℤ) (I : Fin n) : Fin n × Fin 3 → ℤ :=
  if I = I₀ then pairSum fun s => y s + y (flip s)
  else pairSum fun s => if edge s = I then 1 else 0

theorem pairSum_comb (edge : Side n → Fin n) (I₀ : Fin n) (y : Side n → ℤ) (c : Fin n → W)
    (p : Fin n × Fin 3) :
    pairSum (comb edge I₀ y c) p = ∑ I, rows edge I₀ y I p • c I := by
  have h1 : ∀ s, comb edge I₀ y c s =
      ∑ I, (if I = I₀ then y s + y (flip s) else if edge s = I then 1 else 0) • c I := by
    intro s
    rw [← add_sum_erase _ _ (mem_univ I₀), if_pos rfl]
    have h2 : ∀ I ∈ univ.erase I₀, (if I = I₀ then y s + y (flip s) else
        if edge s = I then 1 else 0) • c I = if edge s = I then c I else 0 := by
      intro I hI
      rw [if_neg (ne_of_mem_erase hI)]
      split_ifs <;> simp
    rw [sum_congr rfl h2, sum_ite_eq, comb, total, add_comm, add_smul]
    congr 1
    by_cases e : edge s = I₀ <;> simp [e]
  have h3 : pairSum (comb edge I₀ y c) p = pairSum (fun s => ∑ I,
      (if I = I₀ then y s + y (flip s) else if edge s = I then 1 else 0) • c I) p := by
    congr 1
    exact funext h1
  have h4 : ∀ f : Fin n → Side n → ℤ, pairSum (fun s => ∑ I, f I s • c I) p =
      ∑ I, pairSum (f I) p • c I := by
    intro f
    obtain ⟨i, k⟩ := p
    fin_cases k <;> simp [pairSum, sum_add_distrib, add_smul]
  rw [h3, h4]
  refine sum_congr rfl fun I _ => ?_
  rw [rows]
  split_ifs <;> rfl

theorem isBalanced_iff {T : Side n → W} : IsBalanced T ↔
    ∀ i, pairSum T (i, 0) = pairSum T (i, 1) ∧ pairSum T (i, 2) = pairSum T (i, 1) :=
  forall_congr' fun _ => ⟨fun h => ⟨h.1, h.2.symm.trans h.1⟩, fun h => ⟨h.1, h.1.trans h.2.symm⟩⟩

end Comb

/-- The symplectic form on `ℚ^n × ℚ^n`. -/
def sympl (n : ℕ) : LinearMap.BilinForm ℚ ((Fin n → ℚ) × (Fin n → ℚ)) :=
  LinearMap.mk₂ ℚ (fun a b => ∑ i, (a.1 i * b.2 i - a.2 i * b.1 i))
    (fun a a' b => by
      rw [← sum_add_distrib]
      exact sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
    (fun r a b => by
      rw [smul_eq_mul, mul_sum]
      exact sum_congr rfl fun i _ => by
        simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)
    (fun a b b' => by
      rw [← sum_add_distrib]
      exact sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
    (fun r a b => by
      rw [smul_eq_mul, mul_sum]
      exact sum_congr rfl fun i _ => by
        simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)

theorem sympl_apply (a b : (Fin n → ℚ) × (Fin n → ℚ)) :
    sympl n a b = ∑ i, (a.1 i * b.2 i - a.2 i * b.1 i) := rfl

theorem sympl_swap (a b : (Fin n → ℚ) × (Fin n → ℚ)) : sympl n a b = -sympl n b a := by
  rw [sympl_apply, sympl_apply, ← sum_neg_distrib]
  exact sum_congr rfl fun i _ => by ring

theorem sympl_isRefl : (sympl n).IsRefl := fun a b h => by rw [sympl_swap, h, neg_zero]

theorem sympl_nondegenerate : (sympl n).Nondegenerate := by
  have key : ∀ a, (∀ b, sympl n a b = 0) → a = 0 := by
    intro a ha
    refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
    · have := ha (0, Pi.single i 1)
      simpa [sympl_apply, Pi.single_apply] using this
    · have := ha (Pi.single i 1, 0)
      simpa [sympl_apply, Pi.single_apply] using this
  exact ⟨fun a ha => key a ha, fun b hb => key b fun a => by rw [sympl_swap, hb a, neg_zero]⟩

/-- An isotropic subspace of dimension `n` is its own orthogonal space. -/
theorem mem_range_of_orthogonal {L : (Fin n → ℚ) →ₗ[ℚ] (Fin n → ℚ) × (Fin n → ℚ)}
    (hL : Function.Injective L) (h0 : ∀ a b, sympl n (L a) (L b) = 0)
    {v : (Fin n → ℚ) × (Fin n → ℚ)} (hv : ∀ a, sympl n (L a) v = 0) : ∃ a, L a = v := by
  have h1 : Module.finrank ℚ (LinearMap.range L) = n := by
    rw [LinearMap.finrank_range_of_inj hL, Module.finrank_fin_fun]
  have h2 := LinearMap.BilinForm.finrank_orthogonal sympl_nondegenerate
    (LinearMap.range L)
  have h3 : LinearMap.range L ≤ (sympl n).orthogonal (LinearMap.range L) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact h0 b a
  have h4 : LinearMap.range L = (sympl n).orthogonal (LinearMap.range L) := by
    refine Submodule.eq_of_le_of_finrank_eq h3 ?_
    rw [h2, h1, Module.finrank_prod, Module.finrank_fin_fun]
    omega
  have h5 : v ∈ (sympl n).orthogonal (LinearMap.range L) := by
    rintro _ ⟨a, rfl⟩
    exact hv a
  rw [← h4] at h5
  exact h5

/-- A one-cusped triangulation whose edges are numbered, with a closed curve `y` in the link and a
closed path along the sides that crosses it once. -/
structure IsCurved (G : Gluing n) (edge : Side n → Fin n) (y : Side n → ℤ) : Prop where
  wellFormed : G.WellFormed
  oneCusp : HasOneCusp G
  edgeFun : IsEdgeFun G edge
  edge_surjective : ∀ I, ∃ c : Side n, c.2.1 ≠ c.2.2 ∧ edge c = I
  turning : IsTurning G y
  crossing : ∃ (e : ℕ → Side n) (M : ℕ), IsSidePath G e M ∧ ∑ j ∈ range M, diff y (e j) = 1

namespace IsCurved

variable {edge : Side n → Fin n} {y : Side n → ℤ} (hC : IsCurved G edge y) (I₀ : Fin n)
include hC

theorem coeff_edgeFun {W : Type*} [AddCommGroup W] (c : Fin n → W) :
    IsEdgeFun G fun s => if edge s = I₀ then 0 else c (edge s) where
  flip s := by simp only [hC.edgeFun.flip]
  around s hs := by simp only [hC.edgeFun.around s hs]

/-- If a combination of the rows is `0`, then twice the coefficients are `0`. -/
theorem add_self_eq_zero {W : Type*} [AddCommGroup W] (c : Fin n → W)
    (h : IsBalanced (comb edge I₀ y c)) (I : Fin n) : c I + c I = 0 := by
  obtain ⟨e, M, hp, h1⟩ := hC.crossing
  obtain ⟨c₀, hc₀, h0⟩ := hC.edge_surjective I₀
  obtain ⟨hw, hX⟩ := two_nsmul_eq hC.wellFormed hC.oneCusp (hC.coeff_edgeFun I₀ c) hC.turning hp h1
    (c I₀) h hc₀ (if_pos h0)
  by_cases e : I = I₀
  · rw [e, hw]
  · obtain ⟨s, hs, rfl⟩ := hC.edge_surjective I
    have := hX s hs
    rwa [if_neg e] at this

theorem turning_mul (r : ℚ) : IsTurning G fun s => y s • r := fun e he => by
  have h1 : ∀ e, diff (fun s => y s • r) e = diff y e • r := fun e => (sub_smul _ _ _).symm
  rw [h1, h1, hC.turning e he, neg_smul]

theorem form_comb (c c' : Fin n → ℚ) :
    form (pairSum (comb edge I₀ y c)) (pairSum (comb edge I₀ y c')) = 0 := by
  have h2 : ∀ r : ℚ, r + r = 0 → r = 0 := fun r h => by linarith
  set X := fun s => if edge s = I₀ then 0 else c (edge s) with hX
  set X' := fun s => if edge s = I₀ then 0 else c' (edge s) with hX'
  set z : Side n → ℚ := fun s => y s + y (flip s) with hz
  have a1 := form_eq_zero h2 hC.wellFormed (hC.coeff_edgeFun I₀ c) (hC.coeff_edgeFun I₀ c')
    (hC.turning_mul (c' I₀))
  have a2 := form_eq_zero h2 hC.wellFormed (hC.coeff_edgeFun I₀ c') (hC.coeff_edgeFun I₀ c)
    (hC.turning_mul (c I₀))
  have a3 := form_eq_zero h2 hC.wellFormed (hC.coeff_edgeFun I₀ c) (hC.coeff_edgeFun I₀ c')
    (hC.turning_mul 0)
  have e1 : ∀ c : Fin n → ℚ, ∀ p, pairSum (comb edge I₀ y c) p =
      pairSum (fun s => if edge s = I₀ then 0 else c (edge s)) p + c I₀ * pairSum z p := by
    rintro c ⟨i, k⟩
    fin_cases k <;> simp only [pairSum, comb, total, hz, zsmul_eq_mul, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, Fin.isValue, Matrix.cons_val] <;> ring
  have e2 : ∀ p, pairSum (total X' fun s => y s • (0 : ℚ)) p = pairSum X' p := by
    rintro ⟨i, k⟩
    fin_cases k <;> simp [pairSum, total]
  have e3 : ∀ H H' K : Fin n × Fin 3 → ℚ, ∀ r : ℚ, form H (fun p => H' p + r * K p) =
      form H H' + r * form H K := by
    intro H H' K r
    rw [form, form, form, mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => by ring
  have e4 : ∀ H K : Fin n × Fin 3 → ℚ, form H K = -form K H := by
    intro H K
    rw [form, form, ← sum_neg_distrib]
    exact sum_congr rfl fun i _ => by ring
  have e5 : ∀ H : Fin n × Fin 3 → ℚ, form H H = 0 := fun H => h2 _ (by
    nth_rw 1 [e4]
    exact neg_add_cancel _)
  change form _ (pairSum (comb edge I₀ y c')) = 0 at a1
  change form _ (pairSum (comb edge I₀ y c)) = 0 at a2
  rw [funext e2] at a3
  rw [funext (e1 c'), e3] at a1 ⊢
  rw [funext (e1 c), e3] at a2
  rw [e4 (pairSum (comb edge I₀ y c)), e4 (pairSum (comb edge I₀ y c)), funext (e1 c), e3, e3, e5,
    a2]
  have a4 : form (pairSum X') (pairSum X) = 0 := by rw [e4, a3, neg_zero]
  rw [a3, zero_add] at a1
  rw [e4 (pairSum z)]
  linear_combination a1

/-- **The rows span a Lagrangian subspace**, and half integers suffice. -/
theorem exists_double (t : Fin n × Fin 3 → ℤ) (ht0 : ∀ i, ∑ c, t (i, c) = 0)
    (ht : ∀ I, ∑ p, rows edge I₀ y I p * t p = 0) : ∃ c : Fin n → ℤ, ∀ i,
      2 * t (i, 0) = pairSum (comb edge I₀ y c) (i, 2) - pairSum (comb edge I₀ y c) (i, 1) ∧
        2 * t (i, 2) = pairSum (comb edge I₀ y c) (i, 1) - pairSum (comb edge I₀ y c) (i, 0) := by
  let H : (Fin n → ℚ) → Fin n × Fin 3 → ℚ := fun c => pairSum (comb edge I₀ y c)
  have hH : ∀ c p, H c p = ∑ I, (rows edge I₀ y I p : ℚ) * c I := fun c p => by
    rw [show H c p = _ from pairSum_comb edge I₀ y c p]
    exact sum_congr rfl fun I _ => zsmul_eq_mul _ _
  let L : (Fin n → ℚ) →ₗ[ℚ] (Fin n → ℚ) × (Fin n → ℚ) :=
    { toFun := fun c => (fun i => H c (i, 0) - H c (i, 1), fun i => H c (i, 2) - H c (i, 1))
      map_add' := fun c c' => by
        refine Prod.ext (funext fun i => ?_) (funext fun i => ?_) <;>
          simp only [H, comb_add, pairSum_add, Prod.fst_add, Prod.snd_add, Pi.add_apply] <;> ring
      map_smul' := fun r c => by
        refine Prod.ext (funext fun i => ?_) (funext fun i => ?_) <;>
          simp only [hH, Pi.smul_apply, smul_eq_mul, Prod.smul_fst, Prod.smul_snd, RingHom.id_apply,
            mul_sub, mul_sum, mul_left_comm] }
  have hL : Function.Injective L := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro c hc
    have h1 : IsBalanced (comb edge I₀ y c) := isBalanced_iff.2 fun i =>
      ⟨sub_eq_zero.1 (congrFun (congrArg Prod.fst hc) i),
        sub_eq_zero.1 (congrFun (congrArg Prod.snd hc) i)⟩
    exact funext fun I => by
      have := hC.add_self_eq_zero I₀ c h1 I
      simp only [Pi.zero_apply]
      linarith
  have h0 : ∀ a b, sympl n (L a) (L b) = 0 := fun a b => hC.form_comb I₀ a b
  let v : (Fin n → ℚ) × (Fin n → ℚ) := (fun i => -(t (i, 2) : ℚ), fun i => (t (i, 0) : ℚ))
  have hv : ∀ a, sympl n (L a) v = 0 := by
    intro a
    have h1 : sympl n (L a) v = ∑ p, H a p * (t p : ℚ) := by
      rw [sympl_apply, Fintype.sum_prod_type]
      refine sum_congr rfl fun i _ => ?_
      have h2 := ht0 i
      rw [Fin.sum_univ_three] at h2 ⊢
      have h3 : (t (i, 1) : ℚ) = -t (i, 0) - t (i, 2) := by
        rw [show t (i, 1) = -t (i, 0) - t (i, 2) by omega]
        push_cast
        ring
      rw [h3]
      change (H a (i, 0) - H a (i, 1)) * _ - (H a (i, 2) - H a (i, 1)) * -_ = _
      ring
    rw [h1]
    simp only [hH, sum_mul]
    rw [sum_comm]
    refine sum_eq_zero fun I _ => ?_
    have h4 : ((∑ p, rows edge I₀ y I p * t p : ℤ) : ℚ) = 0 := by rw [ht I, Int.cast_zero]
    push_cast at h4
    rw [← mul_zero (a I), ← h4, mul_sum]
    exact sum_congr rfl fun p _ => by ring
  obtain ⟨c, hc⟩ := mem_range_of_orthogonal hL h0 hv
  have hc1 : ∀ i, H c (i, 0) - H c (i, 1) = -t (i, 2) := fun i => congrFun (congrArg Prod.fst hc) i
  have hc2 : ∀ i, H c (i, 2) - H c (i, 1) = t (i, 0) := fun i => congrFun (congrArg Prod.snd hc) i
  -- the coefficients are half integers
  let N := AddSubgroup.zmultiples (1 : ℚ)
  let π : ℚ →+ ℚ ⧸ N := QuotientAddGroup.mk' N
  have hπ : ∀ (a b : ℚ) (k : ℤ), a - b = k → π a = π b := fun a b k hk => by
    refine (QuotientAddGroup.eq_iff_sub_mem).2 ?_
    rw [hk]
    exact AddSubgroup.mem_zmultiples_iff.2 ⟨k, by simp⟩
  have hb : IsBalanced (comb edge I₀ y fun I => π (c I)) := by
    have e : ∀ p, pairSum (comb edge I₀ y fun I => π (c I)) p = π (H c p) := fun p => by
      rw [show H c p = pairSum (comb edge I₀ y c) p from rfl, map_pairSum]
      congr 1
      exact funext fun s => (map_comb π edge I₀ y c s).symm
    refine isBalanced_iff.2 fun i => ⟨?_, ?_⟩
    · rw [e, e]
      exact hπ _ _ (-t (i, 2)) (by rw [hc1]; push_cast; rfl)
    · rw [e, e]
      exact hπ _ _ (t (i, 0)) (hc2 i)
  have hz : ∀ I, ∃ k : ℤ, (k : ℚ) = c I + c I := fun I => by
    have h1 : π (c I + c I) = 0 := by rw [map_add]; exact hC.add_self_eq_zero I₀ _ hb I
    obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.1 ((QuotientAddGroup.eq_zero_iff _).1 h1)
    exact ⟨k, by rw [← hk]; simp⟩
  choose k hk using hz
  have hkH : ∀ p, ((pairSum (comb edge I₀ y k) p : ℤ) : ℚ) = H c p + H c p := fun p => by
    rw [pairSum_comb, hH]
    push_cast
    rw [← sum_add_distrib]
    refine sum_congr rfl fun I _ => ?_
    rw [smul_eq_mul]
    push_cast
    rw [hk]
    ring
  refine ⟨k, fun i => ⟨?_, ?_⟩⟩
  · have : ((2 * t (i, 0) : ℤ) : ℚ) =
        ((pairSum (comb edge I₀ y k) (i, 2) - pairSum (comb edge I₀ y k) (i, 1) : ℤ) : ℚ) := by
      push_cast
      rw [hkH, hkH, ← hc2 i]
      ring
    exact_mod_cast this
  · have : ((2 * t (i, 2) : ℤ) : ℚ) =
        ((pairSum (comb edge I₀ y k) (i, 1) - pairSum (comb edge I₀ y k) (i, 0) : ℤ) : ℚ) := by
      push_cast
      rw [hkH, hkH]
      linear_combination 2 * hc1 i
    exact_mod_cast this

end IsCurved

end OneLoop
