import BraidKnotOctonion.SchurWeylUniform.Commutant
import BraidKnotOctonion.SchurWeylUniform.HighestPair
import MathlibExt.SplitBicommutant

/-!
# The multiplicity spaces are highest weight modules, over a commutative ring

`R` is a commutative ring, `q` a unit, and `1 + q² + ⋯ + q^{2(k-1)}` a unit for `k ≤ m + 1`. `M_λ`
is the multiplicity space of the Hecke module of `λ` in `(R^d)^{⊗(m+1)}`, and `uAlg` the image of
`U_q(gl_d)`.

* `uAlg_eq_centralizer`, `centralizer_uAlg`: the image of `U_q(gl_d)` and the image of the Hecke
  algebra are each other's centralisers;
* `exists_apply_eq`: `uAlg` acts on each `M_λ` by all its endomorphisms, and independently for
  different `λ`;
* `exists_highest`: if `λ` has at most `d` rows, `M_λ` contains a vector `v`, part of a basis, of
  weight `λ` and killed by every `E_i`; every vector of `M_λ` killed by every `E_i` is a multiple
  of `v`; and `M_λ = uAlg v`;
* `mult_eq_bot`: `M_λ = 0` if `λ` has more than `d` rows.

## Why there is one highest weight vector

The coordinates of `M_λ` are the sorted pairs, so the weights of `M_λ` are their contents, and `λ`
occurs once and is the highest (`exists_depth_eq`). Let `ψ` be the coordinate of weight `λ`. Then
`ψ ∘ F_i = 0` on `M_λ`, because a vector `F_i x` of weight `λ` comes from a weight above `λ`. If
`u` has weight `μ` and `E_i u = 0` for every `i`, the relations of `U_q(gl_d)` give `X u ∈ R u + ∑
F_i M_λ` for each `X ∈ uAlg`, so `ψ(X u) ∈ R ψ(u)`. If `ψ(u) = 0`, then `ψ(X u) = 0` for every `X`;
but the `ψ ∘ X` are all the linear functionals of `M_λ`, so `u = 0`.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.UniformDuality

open Finset QOU.IwahoriHecke.TensorEmbedGLEnd QOU.SchurWeyl.QuantumGLEnd QOU.BraidKnot
open QOU.SchurWeyl.UniformSplitting QOU.BraidKnot.SeminormalGeneral QOU.Mathlib
open QOU.SchurWeyl.QuantumGL (content)
open QOU.SchurWeyl.QuantumGLRing (Tensor weightEnd)
open QOU.SchurWeyl.SeparatedRing (wed act SortedPair weylMap weylMap_bijective)
open Module.SplitIsotypic

noncomputable section

variable {R : Type*} [CommRing R] {d m : ℕ} {q : Rˣ}

/-! ### The two centralisers -/

theorem uAlg_eq_centralizer (h : QIntUnits (R := R) q (m + 1)) :
    uAlg (R := R) d m q = Subalgebra.centralizer R (Set.range (act (R := R) d m q)) := by
  refine le_antisymm (Algebra.adjoin_le fun Y hY => (Subalgebra.mem_centralizer_iff R).2 ?_)
    fun T hT => (mem_uAlg_iff h).2 fun a => ?_
  · rintro _ ⟨x, rfl⟩
    exact QuantumGLRing.rhoGL_mem_commutant (q : R) ((q⁻¹ : Rˣ) : R) q.mul_inv m x Y hY
  · have h1 := (Subalgebra.mem_centralizer_iff R).1 hT _ ⟨Hecke.σ R _ _ m a, rfl⟩
    rwa [act, QuantumGLRing.rhoGL_σ, QuantumGLRing.braidEnd_eq_strandBraidE] at h1

variable (h : QIntUnits (R := R) q (m + 1))
  (b : ∀ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1))
  {lam : Nat.Partition (m + 1)}

theorem commute_act {X : Module.End R (Tensor R d (m + 1))} (hX : X ∈ uAlg (R := R) d m q)
    (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) : act d m q a * X = X * act d m q a := by
  have hle : uAlg (R := R) d m q ≤ Subalgebra.centralizer R (Set.range (act (R := R) d m q)) :=
    Algebra.adjoin_le fun Y hY => (Subalgebra.mem_centralizer_iff R).2 (by
      rintro _ ⟨x, rfl⟩
      exact QuantumGLRing.rhoGL_mem_commutant (q : R) ((q⁻¹ : Rˣ) : R) q.mul_inv m x Y hY)
  exact (Subalgebra.mem_centralizer_iff R).1 (hle hX) _ ⟨a, rfl⟩

variable (d) in
/-- The multiplicity space `M_λ`. -/
abbrev Mult (lam : Nat.Partition (m + 1)) : Submodule R (Tensor R d (m + 1)) :=
  M (wed h) (act d m q) b lam

theorem map_mem_mult {X : Module.End R (Tensor R d (m + 1))} (hX : X ∈ uAlg (R := R) d m q)
    {x : Tensor R d (m + 1)} (hx : x ∈ Mult d h b lam) : X x ∈ Mult d h b lam :=
  commutant_mapsTo (wed h) (act d m q) b (commute_act hX) lam x hx

/-- **`uAlg` acts on `⊕ M_λ` by all families of endomorphisms.** -/
theorem exists_apply_eq (g : ∀ lam, Module.End R (Mult d h b lam)) :
    ∃ X ∈ uAlg (R := R) d m q, ∀ lam (x : Mult d h b lam), X x = g lam x := by
  refine ⟨ofMultiplicity (wed h) (act d m q) b g, ?_, fun lam x => ?_⟩
  · rw [uAlg_eq_centralizer h]
    exact ofMultiplicity_mem (wed h) (act d m q) b g
  · have h1 := congrFun ((commutantEquiv (wed h) (act d m q) b).apply_symm_apply g) lam
    have h2 := congrArg Subtype.val (LinearMap.congr_fun h1 x)
    exact h2

/-! ### Coordinates -/

/-- The coordinate of the sorted pair `p = (w, T)`: the coefficient at `w` of `E_{Tb} x`. -/
def cf (p : SortedPair d lam) : Tensor R d (m + 1) →ₗ[R] R :=
  LinearMap.proj p.1.1 ∘ₗ E (wed h) (act d m q) lam p.1.2 (b lam)

theorem mult_ext {x y : Tensor R d (m + 1)} (hx : x ∈ Mult d h b lam) (hy : y ∈ Mult d h b lam)
    (hxy : ∀ p : SortedPair d lam, cf h b p x = cf h b p y) : x = y :=
  congrArg Subtype.val ((weylMap_bijective (d := d) h b lam).1
    (a₁ := ⟨x, hx⟩) (a₂ := ⟨y, hy⟩) (funext hxy))

theorem exists_coord (g : SortedPair d lam → R) :
    ∃ v ∈ Mult d h b lam, ∀ p : SortedPair d lam, cf h b p v = g p := by
  obtain ⟨v, hv⟩ := (weylMap_bijective (d := d) h b lam).2 g
  exact ⟨v, v.2, fun p => congrFun hv p⟩

/-- A function of the content acts on the coordinate `(w, T)` by its value at the content of `w`. -/
theorem cf_diag (p : SortedPair d lam) (f : (Fin d → ℕ) → R) (x : Tensor R d (m + 1)) :
    cf h b p (diagE (fun c => f (content c)) x) = f (content p.1.1) * cf h b p x := by
  have h1 := LinearMap.congr_fun (commute_act (diag_mem (q := q) (m := m) f)
    (unitA (wed h) lam p.1.2 (b lam))) x
  exact congrFun h1 p.1.1

theorem cf_weightEnd (p : SortedPair d lam) (μ : Fin d → ℕ) (x : Tensor R d (m + 1)) :
    cf h b p (weightEnd μ x) = if content p.1.1 = μ then cf h b p x else 0 := by
  rw [weightEnd_eq_diagE, cf_diag h b p fun ν => if ν = μ then (1 : R) else 0]
  split_ifs
  · rw [one_mul]
  · rw [zero_mul]

/-! ### Moves of the content -/

theorem depth_move {μ : Fin d → ℕ} {i j : Fin d} (hij : (j : ℕ) = i + 1) (hj : 0 < μ j) :
    depth (move μ j i) = depth μ + 1 := by
  have h1 := sum_move (fun x : Fin d => d - 1 - (x : ℕ)) (Adj.ne (Or.inr hij : Adj j i)) hj
  have := j.isLt
  simp only at h1
  rw [depth, depth]
  omega

theorem depth_move' {μ : Fin d → ℕ} {i j : Fin d} (hij : (j : ℕ) = i + 1) (hi : 0 < μ i) :
    depth (move μ i j) + 1 = depth μ := by
  have h1 := sum_move (fun x : Fin d => d - 1 - (x : ℕ)) (Adj.ne (Or.inl hij : Adj i j)) hi
  have := j.isLt
  simp only at h1
  rw [depth, depth]
  omega

/-- If a move of a content is a content, the letter that is moved occurs. -/
theorem pos_of_move_eq {c c' : Fin (m + 1) → Fin d} {y z : Fin d}
    (h : move (content c) y z = content c') : 0 < content c y := by
  by_contra h0
  have h0 : content c y = 0 := by omega
  have h1 : ∑ x, content c x < ∑ x, move (content c) y z x := by
    refine sum_lt_sum (fun x _ => ?_) ⟨z, mem_univ z, ?_⟩
    · rw [move]; split_ifs with h2 h3
      · omega
      · rw [h3, h0]
      · exact le_rfl
    · rw [move, if_pos rfl]; omega
  rw [h, sum_content, sum_content] at h1
  exact lt_irrefl _ h1

/-! ### The coordinate of the highest weight -/

section Top

variable {p₀ : SortedPair d lam} (hp : depth (content p₀.1.1) = rowSum (partitionShape lam))

include hp

/-- `ψ ∘ F_i = 0` on `M_λ`. -/
theorem cf_lower {x : Tensor R d (m + 1)} (hx : x ∈ Mult d h b lam) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) : cf h b p₀ (lE q (m + 1) i j x) = 0 := by
  have h1 := cf_weightEnd h b p₀ (content p₀.1.1) (lE q (m + 1) i j x)
  rw [if_pos rfl] at h1
  rw [← h1, weightEnd_eq_diagE]
  have h2 := LinearMap.congr_fun (siteOpE_mul_diag (n := m + 1) (Adj.ne (Or.inr hij : Adj j i))
    (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) fun ν => if ν = content p₀.1.1 then (1 : R) else 0) x
  rw [Module.End.mul_apply, Module.End.mul_apply] at h2
  refine (congrArg (cf h b p₀) h2).trans ?_
  have h3 : diagE (fun c => if move (content c) j i = content p₀.1.1 then (1 : R) else 0) x
      = 0 := by
    refine mult_ext h b (map_mem_mult h b (diag_mem (q := q)
      fun ν => if move ν j i = content p₀.1.1 then (1 : R) else 0) hx) (zero_mem _) fun p => ?_
    rw [cf_diag h b p fun ν => if move ν j i = content p₀.1.1 then (1 : R) else 0, map_zero]
    split_ifs with h4
    · have h5 := depth_move hij (pos_of_move_eq h4)
      have h6 := sorted_depth_le p.2
      rw [h4, hp] at h5
      omega
    · rw [zero_mul]
  rw [h3, map_zero, map_zero]

/-- A vector of `M_λ` of weight `λ` is killed by every `E_i`. -/
theorem raise_eq_zero {v : Tensor R d (m + 1)} (hv : v ∈ Mult d h b lam)
    (hw : weightEnd (content p₀.1.1) v = v) {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    rE q (m + 1) i j v = 0 := by
  have h1 := LinearMap.congr_fun (weightEnd_mul_siteOpE (m := m) (Adj.ne (Or.inl hij : Adj i j))
    (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) (content p₀.1.1)) v
  rw [Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, hw] at h1
  have h2 : weightEnd (move (content p₀.1.1) i j) (rE q (m + 1) i j v) = rE q (m + 1) i j v := h1
  refine mult_ext h b (map_mem_mult h b (rE_mem hij) hv) (zero_mem _) fun p => ?_
  rw [← h2, cf_weightEnd, map_zero]
  split_ifs with h4
  · have h5 := depth_move' hij (pos_of_move_eq h4.symm)
    have h6 := sorted_depth_le p.2
    rw [h4] at h6
    omega
  · rfl

end Top

/-! ### Vectors killed by the `E_i` -/

/-- The vectors obtained from `u` by the `F_i` and linear combinations. -/
inductive Low (q : Rˣ) (u : Tensor R d (m + 1)) : Tensor R d (m + 1) → Prop
  | base : Low q u u
  | lower (i j : Fin d) (hij : (j : ℕ) = i + 1) (x : Tensor R d (m + 1)) :
      Low q u x → Low q u (lE q (m + 1) i j x)
  | add (x y : Tensor R d (m + 1)) : Low q u x → Low q u y → Low q u (x + y)
  | smul (r : R) (x : Tensor R d (m + 1)) : Low q u x → Low q u (r • x)

section Lowering

variable {u : Tensor R d (m + 1)} {ν : Fin d → ℕ}
  (hu : ∀ i j : Fin d, (j : ℕ) = i + 1 → rE q (m + 1) i j u = 0) (hν : weightEnd ν u = u)

include hν in
theorem Low.diag {x : Tensor R d (m + 1)} (hx : Low q u x) :
    ∀ f : (Fin d → ℕ) → R, Low q u (diagE (fun c => f (content c)) x) := by
  induction hx with
  | base =>
    intro f
    have h1 : diagE (fun c => f (content c)) u = f ν • u := by
      conv_lhs => rw [← hν]
      rw [← Module.End.mul_apply, weightEnd_eq_diagE, diagE_mul]
      conv_rhs => rw [← hν, weightEnd_eq_diagE]
      rw [← LinearMap.smul_apply, ← diagE_smul]
      congr 2
      funext c
      split_ifs with h2
      · rw [h2]
      · rw [mul_zero, mul_zero]
    rw [h1]
    exact .smul _ _ .base
  | lower i j hij x _ ih =>
    intro f
    have h1 := LinearMap.congr_fun (siteOpE_mul_diag (n := m + 1) (Adj.ne (Or.inr hij : Adj j i))
      (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) f) x
    rw [Module.End.mul_apply, Module.End.mul_apply] at h1
    exact h1 ▸ .lower i j hij _ (ih fun μ => f (move μ j i))
  | add x y _ _ h1 h2 => intro f; rw [map_add]; exact .add _ _ (h1 f) (h2 f)
  | smul r x _ h => intro f; rw [map_smul]; exact .smul _ _ (h f)

include hu hν in
theorem Low.raise {x : Tensor R d (m + 1)} (hx : Low q u x) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) : Low q u (rE q (m + 1) i j x) := by
  induction hx with
  | base =>
    rw [hu i j hij, ← zero_smul R u]
    exact .smul _ _ .base
  | lower k l hkl x hx ih =>
    by_cases hk : i = k
    · subst hk
      obtain rfl : l = j := Fin.ext (hkl.trans hij.symm)
      have h1 := LinearMap.congr_fun (raise_lower_same (R := R) (q := q) hkl (m + 1)) x
      obtain ⟨s, hs⟩ := (q.isUnit.mul q.isUnit).exists_left_inv
      have h2 : rE q (m + 1) i l (lE q (m + 1) i l x)
          = s • lE q (m + 1) i l (rE q (m + 1) i l x) + balE q i l x := by
        have h3 := congrArg (fun v => s • v) h1
        simp only [LinearMap.smul_apply, LinearMap.add_apply, LinearMap.comp_apply, smul_add] at h3
        rw [smul_smul, smul_smul, hs, one_smul, one_smul] at h3
        exact h3
      rw [h2]
      exact .add _ _ (.smul _ _ (.lower _ _ hkl _ ih))
        (hx.diag hν fun μ => qz q ((μ l : ℤ) - μ i))
    · obtain ⟨s, hs⟩ := raise_lower_of_ne (R := R) (q := q) hij hkl hk
      have h2 : rE q (m + 1) i j (lE q (m + 1) k l x)
          = (s : R) • lE q (m + 1) k l (rE q (m + 1) i j x) := LinearMap.congr_fun (hs (m + 1)) x
      rw [h2]
      exact .smul _ _ (.lower _ _ hkl _ ih)
  | add x y _ _ h1 h2 => rw [map_add]; exact .add _ _ h1 h2
  | smul r x _ h => rw [map_smul]; exact .smul _ _ h

include hu hν in
/-- `X u` is a combination of `u` and vectors `F_{i_1} ⋯ F_{i_k} u`. -/
theorem Low.apply {X : Module.End R (Tensor R d (m + 1))} (hX : X ∈ uAlg (R := R) d m q) :
    ∀ x, Low q u x → Low q u (X x) := by
  induction hX using Algebra.adjoin_induction with
  | mem X h =>
    intro x hx
    rcases h with ⟨i, j, hij, rfl | rfl⟩ | ⟨c, rfl⟩ | ⟨μ, rfl⟩
    · rw [QuantumGLRing.raiseEnd_eq_raiseE]; exact hx.raise hu hν hij
    · rw [QuantumGLRing.lowerEnd_eq_lowerE]; exact .lower i j hij x hx
    · rw [cartanEnd_eq_diagE]; exact hx.diag hν fun μ => ∏ y, c y ^ μ y
    · rw [weightEnd_eq_diagE]; exact hx.diag hν fun ν => if ν = μ then 1 else 0
  | algebraMap r => exact fun x hx => .smul r x hx
  | add X Y _ _ h1 h2 => exact fun x hx => .add _ _ (h1 x hx) (h2 x hx)
  | mul X Y _ _ h1 h2 => exact fun x hx => h1 _ (h2 x hx)

end Lowering

theorem Low.cf {p₀ : SortedPair d lam} (hp : depth (content p₀.1.1) = rowSum (partitionShape lam))
    {u : Tensor R d (m + 1)} (hu : u ∈ Mult d h b lam) {x : Tensor R d (m + 1)} (hx : Low q u x) :
    x ∈ Mult d h b lam ∧ ∃ r : R, UniformDuality.cf h b p₀ x = r * UniformDuality.cf h b p₀ u := by
  induction hx with
  | base => exact ⟨hu, 1, (one_mul _).symm⟩
  | lower i j hij x _ ih =>
    exact ⟨map_mem_mult h b (lE_mem hij) ih.1, 0, by rw [cf_lower h b hp ih.1 hij, zero_mul]⟩
  | add x y _ _ h1 h2 =>
    obtain ⟨h1, r, hr⟩ := h1
    obtain ⟨h2, s, hs⟩ := h2
    exact ⟨add_mem h1 h2, r + s, by rw [map_add, hr, hs, add_mul]⟩
  | smul r x _ h1 =>
    obtain ⟨h1, s, hs⟩ := h1
    exact ⟨Submodule.smul_mem _ r h1, r * s, by rw [map_smul, hs, smul_eq_mul, mul_assoc]⟩

/-- Every weight component of a vector killed by the `E_i` is killed by them. -/
theorem raise_weightEnd {u : Tensor R d (m + 1)} {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (hu : rE q (m + 1) i j u = 0) (c₀ : Fin (m + 1) → Fin d) :
    rE q (m + 1) i j (weightEnd (content c₀) u) = 0 := by
  have hne := Adj.ne (Or.inl hij : Adj i j)
  rcases Nat.eq_zero_or_pos (content c₀ i) with h0 | h0
  · have h1 : rE q (m + 1) i j * weightEnd (content c₀)
        = (0 : Module.End R (Tensor R d (m + 1))) := by
      refine ext_δ fun c => ?_
      rw [Module.End.mul_apply, weightEnd_eq_diagE, diagE_δ]
      split_ifs with hc
      · rw [one_smul]
        exact siteOpE_eq_zero (by rw [hc, h0])
      · rw [zero_smul, map_zero]; rfl
    exact LinearMap.congr_fun h1 u
  · have h1 : rE q (m + 1) i j * weightEnd (content c₀)
        = weightEnd (move (content c₀) i j) * rE (R := R) q (m + 1) i j := by
      have h2 := siteOpE_mul_diag (n := m + 1) hne (kap (q : R) ((q⁻¹ : Rˣ) : R) i j)
        fun ν => if ν = move (content c₀) i j then (1 : R) else 0
      rw [weightEnd_eq_diagE (move _ _ _)]
      refine Eq.trans ?_ h2.symm
      refine ext_δ fun c => ?_
      rw [Module.End.mul_apply, Module.End.mul_apply, weightEnd_eq_diagE, diagE_δ, diagE_δ]
      by_cases hc : content c = content c₀
      · rw [if_pos hc, if_pos (by rw [hc])]; rfl
      · rw [if_neg hc, zero_smul, map_zero]
        split_ifs with h3
        · rcases Nat.eq_zero_or_pos (content c i) with h4 | h4
          · rw [one_smul]; exact (siteOpE_eq_zero h4).symm
          · refine absurd (funext fun x => ?_) hc
            have h5 := congrFun h3 x
            rw [move, move] at h5
            split_ifs at h5 with h6 h7
            · omega
            · rw [h7] at h5 ⊢; omega
            · exact h5
        · rw [zero_smul, map_zero]
    have h2 := LinearMap.congr_fun h1 u
    rw [Module.End.mul_apply, Module.End.mul_apply, hu, map_zero] at h2
    exact h2

/-- If `ψ(X u) = 0` for every `X ∈ uAlg`, then `u = 0`. -/
theorem eq_zero_of_forall {p₀ : SortedPair d lam} {u : Tensor R d (m + 1)}
    (hu : u ∈ Mult d h b lam) (h0 : ∀ X ∈ uAlg (R := R) d m q, cf h b p₀ (X u) = 0) : u = 0 := by
  obtain ⟨v, hv, hv'⟩ := exists_coord h b fun p : SortedPair d lam => if p = p₀ then (1 : R) else 0
  refine mult_ext h b hu (zero_mem _) fun p => ?_
  rw [map_zero]
  let g : Module.End R (Mult d h b lam) :=
    ((cf h b p).comp (Submodule.subtype _)).smulRight ⟨v, hv⟩
  obtain ⟨X, hX, hg⟩ := exists_apply_eq h b (Pi.single lam g)
  have h1 := h0 X hX
  have h2 := hg lam ⟨u, hu⟩
  rw [Pi.single_eq_same] at h2
  have h3 : X u = cf h b p u • v := h2
  rwa [h3, map_smul, hv', if_pos rfl, smul_eq_mul, mul_one] at h1

/-- **The highest weight vector.** If `λ` has at most `d` rows, there is `v ∈ M_λ` of weight `λ`,
killed by every `E_i`, on which a linear functional takes the value `1`, such that every vector of
`M_λ` killed by every `E_i`, and every vector of `M_λ` of weight `λ`, is a multiple of `v`, and
`M_λ = uAlg v`. -/
theorem exists_highest (hd : (partitionShape lam).colLen 0 ≤ d) :
    ∃ v ∈ Mult d h b lam, weightEnd (topWeight d (partitionShape lam)) v = v ∧
      (∀ i j : Fin d, (j : ℕ) = i + 1 → rE q (m + 1) i j v = 0) ∧
      (∃ φ : Tensor R d (m + 1) →ₗ[R] R, φ v = 1) ∧
      (∀ u ∈ Mult d h b lam, (∀ i j : Fin d, (j : ℕ) = i + 1 → rE q (m + 1) i j u = 0) →
        ∃ r : R, u = r • v) ∧
      (∀ u ∈ Mult d h b lam, weightEnd (topWeight d (partitionShape lam)) u = u →
        ∃ r : R, u = r • v) ∧
      ∀ u ∈ Mult d h b lam, ∃ X ∈ uAlg (R := R) d m q, X v = u := by
  obtain ⟨p₀, hp⟩ := exists_depth_eq (d := d) hd
  have hc := content_of_depth_eq hp
  obtain ⟨v, hv, hv'⟩ := exists_coord h b fun p : SortedPair d lam => if p = p₀ then (1 : R) else 0
  have hv1 : cf h b p₀ v = 1 := by rw [hv', if_pos rfl]
  have hiff : ∀ p : SortedPair d lam, content p.1.1 = content p₀.1.1 ↔ p = p₀ := fun p =>
    ⟨fun e => eq_of_depth_eq (by rw [e, hp]) hp, fun e => by rw [e]⟩
  have hw : weightEnd (content p₀.1.1) v = v :=
    mult_ext h b (map_mem_mult h b (weightEnd_mem (q := q) _) hv) hv fun p => by
      rw [cf_weightEnd, hv']
      by_cases e : p = p₀
      · rw [if_pos ((hiff p).2 e)]
      · rw [if_neg fun e' => e ((hiff p).1 e'), if_neg e]
  have hE : ∀ i j : Fin d, (j : ℕ) = i + 1 → rE q (m + 1) i j v = 0 := fun i j hij =>
    raise_eq_zero h b hp hv hw hij
  refine ⟨v, hv, hc ▸ hw, hE, ⟨cf h b p₀, hv1⟩, fun u hu hE' => ⟨cf h b p₀ u, ?_⟩,
    fun u hu hu' => ⟨cf h b p₀ u, ?_⟩, fun u hu => ?_⟩
  · -- `u' = u - ψ(u) v` is killed by the `E_i` and has `ψ(u') = 0`
    set u' := u - cf h b p₀ u • v with hu'
    have h1 : u' ∈ Mult d h b lam := sub_mem hu (Submodule.smul_mem _ _ hv)
    have h2 : cf h b p₀ u' = 0 := by
      rw [hu', map_sub, map_smul, hv1, smul_eq_mul, mul_one, sub_self]
    have h3 : ∀ i j : Fin d, (j : ℕ) = i + 1 → rE q (m + 1) i j u' = 0 := fun i j hij => by
      rw [hu', map_sub, map_smul, hE' i j hij, hE i j hij, smul_zero, sub_zero]
    have h4 : ∀ c₀ : Fin (m + 1) → Fin d, weightEnd (content c₀) u' = 0 := fun c₀ => by
      have h5 : weightEnd (content c₀) u' ∈ Mult d h b lam :=
        map_mem_mult h b (weightEnd_mem (q := q) _) h1
      have h6 : cf h b p₀ (weightEnd (content c₀) u') = 0 := by
        rw [cf_weightEnd, h2, ite_self]
      have h7 : weightEnd (content c₀) (weightEnd (content c₀) u') = weightEnd (content c₀) u' := by
        rw [← Module.End.mul_apply, weightEnd_eq_diagE, diagE_mul]
        congr 2
        funext c
        split_ifs
        · rw [mul_one]
        · rw [mul_zero]
      refine eq_zero_of_forall h b (p₀ := p₀) h5 fun X hX => ?_
      obtain ⟨-, r, hr⟩ := (Low.apply (fun i j hij => raise_weightEnd hij (h3 i j hij) c₀) h7 hX _
        .base).cf h b hp h5
      rw [hr, h6, mul_zero]
    have h5 : u' = 0 := by
      have h6 := LinearMap.congr_fun
        (QuantumGLRing.sum_weightEnd_eq_one (R := R) (d := d) (n := m + 1)) u'
      rw [LinearMap.sum_apply, Module.End.one_apply] at h6
      rw [← h6]
      refine sum_eq_zero fun μ hμ => ?_
      obtain ⟨c, -, rfl⟩ := mem_image.1 hμ
      exact h4 c
    exact sub_eq_zero.1 h5
  · refine mult_ext h b hu (Submodule.smul_mem _ _ hv) fun p => ?_
    rw [map_smul, hv', ← hu', ← hc, cf_weightEnd, cf_weightEnd, if_pos rfl]
    by_cases e : p = p₀
    · rw [if_pos ((hiff p).2 e), if_pos e, e, smul_eq_mul, mul_one]
    · rw [if_neg fun e' => e ((hiff p).1 e'), if_neg e, smul_zero]
  · let g : Module.End R (Mult d h b lam) :=
      ((cf h b p₀).comp (Submodule.subtype _)).smulRight ⟨u, hu⟩
    obtain ⟨X, hX, hg⟩ := exists_apply_eq h b (Pi.single lam g)
    refine ⟨X, hX, ?_⟩
    have h2 := hg lam ⟨v, hv⟩
    rw [Pi.single_eq_same] at h2
    have h3 : X v = cf h b p₀ v • u := h2
    rw [h3, hv1, one_smul]

/-- **`M_λ = 0` if `λ` has more than `d` rows.** -/
theorem mult_eq_bot (hd : d < (partitionShape lam).colLen 0) : Mult d h b lam = ⊥ := by
  refine (Submodule.eq_bot_iff _).2 fun x hx => mult_ext h b hx (zero_mem _) fun p => ?_
  obtain ⟨k, hk⟩ := p.1.2.2.bijective.2 ⟨(d, 0), YoungDiagram.mem_iff_lt_colLen.2 hd⟩
  have h1 := SeparatedRing.row_lt p.1.2 p.1.1 p.2.1 p.2.2 k k rfl
  rw [hk] at h1
  simp only at h1
  omega

include h in
/-- **The centraliser of the image of `U_q(gl_d)` is the image of the Hecke algebra.** -/
theorem centralizer_uAlg : Subalgebra.centralizer R (uAlg (R := R) d m q : Set _)
    = (act (R := R) d m q).range := by
  let b₀ : ∀ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1) :=
    fun lam => (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam))
      (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau (partitionShape lam))).some
  rw [uAlg_eq_centralizer h]
  refine centralizer_centralizer_range (W := splitting (R := R) h) (ρ := act d m q) (b := b₀)
    fun lam => ?_
  change E (wed h) (act d m q) lam (b₀ lam) (b₀ lam) = 0 ∨
    Unimodular (E (wed h) (act d m q) lam (b₀ lam) (b₀ lam))
  rcases le_or_gt ((partitionShape lam).colLen 0) d with hd | hd
  · right
    obtain ⟨v, hv, -, -, ⟨φ, hφ⟩, -⟩ := exists_highest h b₀ hd
    exact Submodule.subset_span ⟨φ, v, by rw [E_of_mem_M _ _ _ hv, hφ]⟩
  · left
    exact LinearMap.range_eq_bot.1 (mult_eq_bot h b₀ hd)

end

end QOU.SchurWeyl.UniformDuality
