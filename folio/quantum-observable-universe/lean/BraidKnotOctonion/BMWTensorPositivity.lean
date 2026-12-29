import BraidKnotOctonion.BMWPositivity
import BraidKnotOctonion.BMWTensorRepresentation
import Mathlib.LinearAlgebra.Dual.Lemmas

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Positive representations of the BMW algebra on tensor powers

Let `K` be a linearly ordered commutative ring and `V` a module with a form `B` that has a finite
orthonormal basis. If `T` and `Ω ∘ β` on `V ⊗ V` satisfy the BMW relations and are self-adjoint,
the representation `tensorRep` on `V^{⊗(n+2)}` is positive in the sense of `PosRep` (`posRep`).
Therefore every representation of the same BMW algebra in which `e_0 e_2 ⋯ e_{2k}` is torsion-free
has its kernel, on the first `k + 1` strands, inside that of `tensorRep` (`tensorRep_ker_le`).
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid
open LinearMap (BilinForm)

universe u

/-! ### Forms with an orthonormal basis -/

section Forms

variable {K : Type u} [CommRing K] {W W' : Type u} [AddCommGroup W] [Module K W]
  [AddCommGroup W'] [Module K W']

/-- `B` has a finite orthonormal basis. -/
def HasON (B : BilinForm K W) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι) (b : Module.Basis ι K W),
    ∀ i j, B (b i) (b j) = if i = j then 1 else 0

lemma HasON.apply_eq {ι : Type} [Fintype ι] [DecidableEq ι] {B : BilinForm K W}
    (b : Module.Basis ι K W) (h : ∀ i j, B (b i) (b j) = if i = j then 1 else 0) (u v : W) :
    B u v = ∑ i, b.repr u i * b.repr v i := by
  conv_lhs => rw [← b.sum_repr u, ← b.sum_repr v]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, h, smul_eq_mul,
    mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

lemma HasON.symm {B : BilinForm K W} (h : HasON B) (u v : W) : B u v = B v u := by
  obtain ⟨ι, _, _, b, hb⟩ := h
  rw [apply_eq b hb, apply_eq b hb]
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

lemma HasON.pos [LinearOrder K] [IsStrictOrderedRing K] {B : BilinForm K W} (h : HasON B) (u : W)
    (hu : u ≠ 0) : 0 < B u u := by
  obtain ⟨ι, _, _, b, hb⟩ := h
  rw [apply_eq b hb]
  obtain ⟨i, hi⟩ : ∃ i, b.repr u i ≠ 0 := by
    by_contra hne
    push_neg at hne
    exact hu (b.repr.map_eq_zero_iff.mp (Finsupp.ext hne))
  exact Finset.sum_pos' (fun j _ => mul_self_nonneg _) ⟨i, Finset.mem_univ i, mul_self_pos.mpr hi⟩

/-- The form on `W ⊗ W'`. -/
noncomputable def tf (B : BilinForm K W) (B' : BilinForm K W') : BilinForm K (W ⊗[K] W') :=
  TensorProduct.dualDistrib K W W' ∘ₗ TensorProduct.map B B'

lemma tmul_apply (B : BilinForm K W) (B' : BilinForm K W') (w v : W) (w' v' : W') :
    tf B B' (w ⊗ₜ w') (v ⊗ₜ v') = B w v * B' w' v' :=
  TensorProduct.dualDistrib_apply _ _ _ _

lemma HasON.tmul {B : BilinForm K W} {B' : BilinForm K W'} (h : HasON B) (h' : HasON B') :
    HasON (tf B B') := by
  obtain ⟨ι, _, _, b, hb⟩ := h
  obtain ⟨ι', _, _, b', hb'⟩ := h'
  refine ⟨ι × ι', inferInstance, inferInstance, b.tensorProduct b', ?_⟩
  rintro ⟨i, i'⟩ ⟨j, j'⟩
  rw [Module.Basis.tensorProduct_apply, Module.Basis.tensorProduct_apply, tmul_apply, hb, hb']
  simp only [Prod.mk.injEq, ite_and, ite_mul, one_mul, zero_mul]

lemma adj_of_tmul {B : BilinForm K W} {B' : BilinForm K W'} {a a' : Module.End K (W ⊗[K] W')}
    (h : ∀ w w' v v', tf B B' (a (w ⊗ₜ w')) (v ⊗ₜ v') = tf B B' (w ⊗ₜ w') (a' (v ⊗ₜ v'))) :
    Adj (tf B B') a a' := by
  intro u v
  induction u using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add x y hx hy => simp only [map_add, LinearMap.add_apply, hx, hy]
  | tmul w w' =>
    induction v using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul v v' => exact h w w' v v'

lemma adj_ext1 {B : BilinForm K W} {B' : BilinForm K W'} {a : Module.End K W} (h : Adj B a a) :
    Adj (tf B B') (ext1 W' W a) (ext1 W' W a) :=
  adj_of_tmul fun w w' v v' => by
    rw [ext1_tmul, ext1_tmul, tmul_apply, tmul_apply, h]

lemma exists_sum_tmul {ι : Type} [Fintype ι] (b : Module.Basis ι K W') (u : W ⊗[K] W') :
    ∃ g : ι → W, u = ∑ i, g i ⊗ₜ b i := by
  induction u using TensorProduct.induction_on with
  | zero => exact ⟨0, by simp only [Pi.zero_apply, zero_tmul, Finset.sum_const_zero]⟩
  | add x y hx hy =>
    obtain ⟨g, rfl⟩ := hx
    obtain ⟨g', rfl⟩ := hy
    exact ⟨g + g', by simp only [Pi.add_apply, add_tmul, Finset.sum_add_distrib]⟩
  | tmul w w' =>
    refine ⟨fun i => b.repr w' i • w, ?_⟩
    conv_lhs => rw [← b.sum_repr w']
    simp only [tmul_sum, tmul_smul, smul_tmul']

lemma _root_.QOU.KohnoBCD.Semidef.ext1 [LinearOrder K] [IsStrictOrderedRing K]
    {B : BilinForm K W} {B' : BilinForm K W'} (h' : HasON B') {a : Module.End K W}
    (h : Semidef B a) : Semidef (tf B B') (ext1 W' W a) := by
  refine ⟨adj_ext1 h.adj, ?_⟩
  obtain ⟨ι, _, _, b, hb⟩ := h'
  have key (g : ι → W) : tf B B'
      (HeckeTemperleyLieb.YangBaxterBraidAction.ext1 W' W a (∑ i, g i ⊗ₜ b i)) (∑ i, g i ⊗ₜ b i) =
        ∑ i, B (a (g i)) (g i) := by
    simp only [map_sum, LinearMap.sum_apply, ext1_tmul, tmul_apply, hb, mul_ite, mul_one,
      mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  refine h.sign.imp (fun p u => ?_) fun p u => ?_ <;>
    obtain ⟨g, rfl⟩ := exists_sum_tmul b u <;> rw [key]
  exacts [Finset.sum_nonneg fun i _ => p _, Finset.sum_nonpos fun i _ => p _]

lemma tmul_assoc_symm (B : BilinForm K W) (B' : BilinForm K W') (w v : W) (p p' : W' ⊗[K] W') :
    tf (tf B B') B' ((TensorProduct.assoc K W W' W').symm (w ⊗ₜ p))
      ((TensorProduct.assoc K W W' W').symm (v ⊗ₜ p')) = B w v * tf B' B' p p' := by
  induction p using TensorProduct.induction_on with
  | zero => simp only [tmul_zero, map_zero, LinearMap.zero_apply, mul_zero]
  | add x y hx hy => simp only [tmul_add, map_add, LinearMap.add_apply, hx, hy, mul_add]
  | tmul x y =>
    induction p' using TensorProduct.induction_on with
    | zero => simp only [tmul_zero, map_zero, mul_zero]
    | add x y hx hy => simp only [tmul_add, map_add, hx, hy, mul_add]
    | tmul x' y' =>
      rw [assoc_symm_tmul, assoc_symm_tmul, tmul_apply, tmul_apply, tmul_apply, mul_assoc]

lemma last_assoc_symm (c : Module.End K (W' ⊗[K] W')) (w : W) (p : W' ⊗[K] W') :
    last W c ((TensorProduct.assoc K W W' W').symm (w ⊗ₜ p)) =
      (TensorProduct.assoc K W W' W').symm (w ⊗ₜ c p) := by
  induction p using TensorProduct.induction_on with
  | zero => simp only [tmul_zero, map_zero]
  | add x y hx hy => simp only [tmul_add, map_add, hx, hy]
  | tmul x y => rfl

lemma ext1_ext1_assoc_symm (f : Module.End K W) (w : W) (p : W' ⊗[K] W') :
    ext1 W' (W ⊗[K] W') (ext1 W' W f) ((TensorProduct.assoc K W W' W').symm (w ⊗ₜ p)) =
      (TensorProduct.assoc K W W' W').symm (f w ⊗ₜ p) := by
  induction p using TensorProduct.induction_on with
  | zero => simp only [tmul_zero, map_zero]
  | add x y hx hy => simp only [tmul_add, map_add, hx, hy]
  | tmul x y => rfl

lemma adj_last {B : BilinForm K W} {B' : BilinForm K W'} {c : Module.End K (W' ⊗[K] W')}
    (h : Adj (tf B' B') c c) : Adj (tf (tf B B') B') (last W c) (last W c) := by
  have key (w v : W) (p p' : W' ⊗[K] W') :
      tf (tf B B') B' (last W c
        ((TensorProduct.assoc K W W' W').symm (w ⊗ₜ p)))
        ((TensorProduct.assoc K W W' W').symm (v ⊗ₜ p')) =
      tf (tf B B') B' ((TensorProduct.assoc K W W' W').symm (w ⊗ₜ p))
        (last W c ((TensorProduct.assoc K W W' W').symm (v ⊗ₜ p'))) := by
    rw [last_assoc_symm, last_assoc_symm, tmul_assoc_symm, tmul_assoc_symm, h]
  intro u v
  obtain ⟨u, rfl⟩ := (TensorProduct.assoc K W W' W').symm.surjective u
  obtain ⟨v, rfl⟩ := (TensorProduct.assoc K W W' W').symm.surjective v
  induction u using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add x y hx hy => simp only [map_add, LinearMap.add_apply, hx, hy]
  | tmul w p =>
    induction v using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul v p' => exact key w v p p'

end Forms

/-! ### Tensor powers -/

section Powers

variable {K V : Type u} [CommRing K] [AddCommGroup V] [Module K V] (B : BilinForm K V)

/-- The form on `V^{⊗n}`. -/
noncomputable def powForm : (n : ℕ) → BilinForm K (TPow K V n)
  | 0 => LinearMap.mul K K
  | n + 1 => tf (powForm n) B

variable {B}

lemma HasON.pow (h : HasON B) : ∀ n, HasON (powForm B n)
  | 0 => ⟨PUnit, inferInstance, inferInstance, Module.Basis.singleton PUnit K, fun i j => by
      rw [if_pos (Subsingleton.elim i j)]
      exact (congrArg₂ (· * ·) (Module.Basis.singleton_apply PUnit K i)
        (Module.Basis.singleton_apply PUnit K j)).trans (mul_one 1)⟩
  | n + 1 => (HasON.pow h n).tmul h

lemma adj_strand {c : Module.End K (V ⊗[K] V)} (h : Adj (tf B B) c c) :
    ∀ n i, Adj (powForm B (n + 2)) (strand c n i) (strand c n i)
  | 0, _ => adj_last (B := powForm B 0) h
  | n + 1, i => by
    rw [strand]; split_ifs
    · exact adj_last (B := powForm B (n + 1)) h
    · exact adj_ext1 (B := powForm B (n + 2)) (adj_strand h n i)

variable (K V) in
/-- `f ↦ f ⊗ 1 ⊗ 1` on `V^{⊗(n+2)}`. -/
noncomputable def up2 (n : ℕ) :
    Module.End K (TPow K V n) →ₐ[K] Module.End K (TPow K V (n + 2)) :=
  (ext1 V (TPow K V (n + 1))).comp (ext1 V (TPow K V n))

/-- An element of `S_k`, `k < n`, does not act on the last two factors of `V^{⊗(n+2)}`. -/
lemma exists_ext1 {T E : Module.End K (V ⊗[K] V)} {n k : ℕ} (hk : k < n)
    {x : Module.End K (TPow K V (n + 2))}
    (hx : x ∈ tower K (fun i : Fin (n + 1) => strand T n i) (fun i => strand E n i) k) :
    ∃ f : Module.End K (TPow K V n), x = up2 K V n f := by
  have hle : tower K (fun i : Fin (n + 1) => strand T n i) (fun i => strand E n i) k ≤
      (up2 K V n).range := by
    refine Algebra.adjoin_le ?_
    rintro x ⟨i, hi, hx⟩
    obtain ⟨n, rfl⟩ : ∃ l, n = l + 2 := ⟨n - 2, by omega⟩
    rcases hx with rfl | rfl
    · exact ⟨strand T n i, by
        simp only []; rw [strand_succ T (by omega), strand_succ T (by omega)]; rfl⟩
    · exact ⟨strand E n i, by
        simp only []; rw [strand_succ E (by omega), strand_succ E (by omega)]; rfl⟩
  obtain ⟨f, hf⟩ := hle hx
  exact ⟨f, hf.symm⟩

/-- The value of the form on `(f ⊗ c)(w ⊗ v)` and `w' ⊗ v`. -/
lemma powForm_up2 (c : Module.End K (V ⊗[K] V)) (v : V ⊗[K] V) (n : ℕ)
    (f : Module.End K (TPow K V n)) :
    ∃ ι : TPow K V n → TPow K V (n + 2), ∀ w w',
      powForm B (n + 2) ((up2 K V n f * strand c n n) (ι w)) (ι w') =
        powForm B n (f w) w' * tf B B (c v) v := by
  refine ⟨fun w => (TensorProduct.assoc K (TPow K V n) V V).symm (w ⊗ₜ v), fun w w' => ?_⟩
  rw [strand_top]
  have e1 := (congrArg (up2 K V n f) (last_assoc_symm c w v)).trans
    (ext1_ext1_assoc_symm f w (c v))
  exact (congrArg (fun y => tf (tf (powForm B n) B) B y
    ((TensorProduct.assoc K (TPow K V n) V V).symm (w' ⊗ₜ v))) e1).trans
      (tmul_assoc_symm (powForm B n) B (f w) w' (c v) v)

variable [LinearOrder K] [IsStrictOrderedRing K]

lemma up2_cancel (hB : HasON B) {c : Module.End K (V ⊗[K] V)} {v : V ⊗[K] V}
    (hv : tf B B (c v) v ≠ 0) {n : ℕ} {f : Module.End K (TPow K V n)}
    (h : up2 K V n f * strand c n n = 0) : f = 0 := by
  obtain ⟨ι, key⟩ := powForm_up2 (B := B) c v n f
  refine LinearMap.ext fun w => ?_
  by_contra hne
  have h1 := key w (f w)
  rw [h, LinearMap.zero_apply, LinearMap.map_zero₂] at h1
  exact mul_ne_zero ((hB.pow n).pos _ hne).ne' hv h1.symm

lemma sign_of_mul {ι : Type*} {g : ι → K} {c : K} (hc : c ≠ 0)
    (h : (∀ i, 0 ≤ g i * c) ∨ ∀ i, g i * c ≤ 0) : (∀ i, 0 ≤ g i) ∨ ∀ i, g i ≤ 0 := by
  rcases hc.lt_or_gt with c | c <;> rcases h with p | p
  · exact Or.inr fun i => by by_contra hn; nlinarith [p i, not_le.mp hn]
  · exact Or.inl fun i => by by_contra hn; nlinarith [p i, not_le.mp hn]
  · exact Or.inl fun i => by by_contra hn; nlinarith [p i, not_le.mp hn]
  · exact Or.inr fun i => by by_contra hn; nlinarith [p i, not_le.mp hn]

lemma up2_semidef (hB : HasON B) {c : Module.End K (V ⊗[K] V)} {v : V ⊗[K] V}
    (hv : tf B B (c v) v ≠ 0) {n : ℕ} {f : Module.End K (TPow K V n)}
    (h : Semidef (powForm B (n + 2)) (up2 K V n f * strand c n n)) :
    Semidef (powForm B (n + 2)) (up2 K V n f) := by
  obtain ⟨ι, key⟩ := powForm_up2 (B := B) c v n f
  have hf : Semidef (powForm B n) f := by
    refine ⟨fun w w' => mul_right_cancel₀ hv ?_, ?_⟩
    · rw [← key, h.adj, (hB.pow _).symm, key, (hB.pow n).symm]
    · refine sign_of_mul (g := fun w => powForm B n (f w) w) hv (h.sign.imp ?_ ?_) <;>
        exact fun p w => key w w ▸ p (ι w)
  exact Semidef.ext1 hB (Semidef.ext1 hB hf)

variable {q q' r r' : K} {T : Module.End K (V ⊗[K] V)} {Ω : V ⊗[K] V} {β : V ⊗[K] V →ₗ[K] K}

/-- **Self-adjoint `T` and `Ω ∘ β` give a positive representation on every tensor power.** -/
theorem posRep (h : IsBMW q q' r r' T Ω β) (hB : HasON B) (hT : Adj (tf B B) T T)
    (hE : Adj (tf B B) (capCup Ω β) (capCup Ω β)) (v : V ⊗[K] V)
    (hv : tf B B (capCup Ω β v) v ≠ 0) (n : ℕ) :
    PosRep (n + 1) (q - q') r r' (β Ω) (fun i => strand T n i)
      (fun i => strand (capCup Ω β) n i) (powForm B (n + 2)) := by
  refine ⟨isBMWRep h n, (hB.pow _).symm, (hB.pow _).pos, fun i => adj_strand hT n i,
    fun i => adj_strand hE n i, ?_, ?_⟩
  · intro i hi k hk x hx hx0
    obtain rfl : i = Fin.last n := Fin.ext (Nat.succ.inj hi)
    obtain ⟨f, rfl⟩ := exists_ext1 hk hx
    exact (congrArg (up2 K V n) (up2_cancel hB hv hx0)).trans (map_zero _)
  · intro i hi k hk x hx hs
    obtain rfl : i = Fin.last n := Fin.ext (Nat.succ.inj hi)
    obtain ⟨f, rfl⟩ := exists_ext1 hk hx
    exact up2_semidef hB hv hs

/-- **The kernel of the action on `V^{⊗(n+2)}` is the largest one**, on the first `k + 1` strands,
`2k ≤ n - 1`, among all representations of the same BMW algebra in which `e_0 e_2 ⋯ e_{2k}` is
torsion-free. -/
theorem tensorRep_ker_le (h : IsBMW q q' r r' T Ω β) (hB : HasON B) (hT : Adj (tf B B) T T)
    (hE : Adj (tf B B) (capCup Ω β) (capCup Ω β)) (v : V ⊗[K] V)
    (hv : tf B B (capCup Ω β v) v ≠ 0) {n k : ℕ} (hk : 2 * k < n) {A : Type*} [Ring A] [Algebra K A]
    (θ : BMW (n + 1) (q - q') r r' (β Ω) →ₐ[K] A)
    (hθ : ∀ s : K, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0)
    {x : BMW (n + 1) (q - q') r r' (β Ω)} (hx : x ∈ tower K BMW.T BMW.E k) (h0 : θ x = 0) :
    tensorRep h n x = 0 :=
  (posRep h hB hT hE v hv n).ker_le (by omega) θ hθ hx h0

/-- Linear independence passes from the action on `V^{⊗(n+2)}` to every such representation `θ`,
also over a larger ring `L`, free over `K`. -/
theorem tensorRep_linearIndependent (h : IsBMW q q' r r' T Ω β) (hB : HasON B)
    (hT : Adj (tf B B) T T) (hE : Adj (tf B B) (capCup Ω β) (capCup Ω β)) (v : V ⊗[K] V)
    (hv : tf B B (capCup Ω β v) v ≠ 0) {n k : ℕ} (hk : 2 * k < n) {L A κ : Type*} [CommRing L]
    [Algebra K L] [Fintype κ] (l : Module.Basis κ K L) [Ring A] [Algebra K A] [Algebra L A]
    [IsScalarTower K L A] (θ : BMW (n + 1) (q - q') r r' (β Ω) →ₐ[K] A)
    (hθ : ∀ s : L, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0) {ι : Type*} [Fintype ι]
    {w : ι → BMW (n + 1) (q - q') r r' (β Ω)} (hw : ∀ i, w i ∈ tower K BMW.T BMW.E k)
    (hi : LinearIndependent K fun i => tensorRep h n (w i)) :
    LinearIndependent L fun i => θ (w i) :=
  (posRep h hB hT hE v hv n).linearIndependent (by omega) l θ hθ hw hi

end Powers

end QOU.KohnoBCD.BMWTensor
