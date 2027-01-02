import MathlibExt.KoszulPair.Pair
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.LinearAlgebra.Pi
import Mathlib.RingTheory.Coprime.Basic

/-!
# The Koszul pair of two strands

`TwoSided ε d ∂ c` says that `d` and `∂` square to zero, change the parity `ε`, and have the bracket
`d ∂ + ∂ d = c`.

* `twoSided_row`: the spaces `K p j` with `p + j = n`, taken together, form one with `c = ⟨n⟩`, for every crossing
  with two eigenvalues. The parity is that of `j`.
* `TwoSided.tensor`: on `E ⊗ E'` the maps `d ⊗ 1 + ε ⊗ d'` and `u (∂ ⊗ 1) + v (ε ⊗ ∂')` form one with
  `c'' = u c + v c'`. For `u = v = 1` **the brackets add**.
* `TwoSided.curvature`: `(d + ∂)² = c`. So the curvature of two strands is the sum of the curvatures.
* `TwoSided.exact_tensor`: if `c` and `c'` generate the unit ideal, the complex of two strands is exact, also
  where neither factor is.
* `exact_of_contraction`: one contractible factor is enough.
* `two_strands`, `two_strands_exact`: the case of two strands, for `n` copies of the first and `m` of the second.

The ring is commutative and arbitrary, and no number is inverted. The two strands may have different
eigenvalues. Their crossing with each other does not enter.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open TensorProduct

variable {R E E' M M' : Type*} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E'] [Module R E']
  [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']

/-- **A two-sided complex** with parity `ε` and bracket `c`. -/
structure TwoSided (ε d del : Module.End R E) (c : R) : Prop where
  parity : ε * ε = 1
  odd_d : ε * d = -(d * ε)
  odd_del : ε * del = -(del * ε)
  d_d : d * d = 0
  del_del : del * del = 0
  bracket : d * del + del * d = c • 1

namespace TwoSided

variable {ε d del : Module.End R E} {c : R} {ε' d' del' : Module.End R E'} {c' : R}

/-- **The curvature**: `(d + ∂)² = c`. -/
theorem curvature (h : TwoSided ε d del c) : (d + del) * (d + del) = c • 1 := by
  rw [add_mul, mul_add, mul_add, h.d_d, h.del_del, zero_add, add_zero, h.bracket]

/-- The parity of two strands. -/
abbrev parity₂ (ε : Module.End R E) (ε' : Module.End R E') : Module.End R (E ⊗[R] E') :=
  TensorProduct.map ε ε'

/-- The sum `u (f ⊗ 1) + v (ε ⊗ g)`. -/
abbrev total (u v : R) (ε f : Module.End R E) (g : Module.End R E') : Module.End R (E ⊗[R] E') :=
  u • TensorProduct.map f 1 + v • TensorProduct.map ε g

theorem map_mul' (f g : Module.End R E) (f' g' : Module.End R E') :
    (TensorProduct.map f f' : Module.End R (E ⊗[R] E')) * TensorProduct.map g g' =
      TensorProduct.map (f * g) (f' * g') := (TensorProduct.map_mul f g f' g').symm

theorem map_neg_left (f : Module.End R E) (g : Module.End R E') :
    TensorProduct.map (-f) g = -TensorProduct.map f g := 
  TensorProduct.ext' fun x y => by simp [TensorProduct.neg_tmul]

theorem map_neg_right (f : Module.End R E) (g : Module.End R E') :
    TensorProduct.map f (-g) = -TensorProduct.map f g := 
  TensorProduct.ext' fun x y => by simp [TensorProduct.tmul_neg]

/-- The product of two totals: the mixed terms cancel. -/
theorem total_mul_total {f g : Module.End R E} (f' g' : Module.End R E') (hε : ε * ε = 1)
    (u v s t : R) :
    total u v ε f f' * total s t ε g g' =
      (u * s) • TensorProduct.map (f * g) 1 + (v * t) • TensorProduct.map 1 (f' * g')
        + ((u * t) • TensorProduct.map (f * ε) g' + (v * s) • TensorProduct.map (ε * g) f') := by
  simp only [total, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, map_mul', hε, one_mul, mul_one]
  module

/-- **Two strands together**: the brackets add, with the weights of `∂`. -/
theorem tensor (h : TwoSided ε d del c) (h' : TwoSided ε' d' del' c') (u v : R) :
    TwoSided (parity₂ ε ε') (total 1 1 ε d d') (total u v ε del del') (u * c + v * c') where
  parity := by rw [map_mul', h.parity, h'.parity]; exact TensorProduct.map_one
  odd_d := by
    simp only [total, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_mul', h.parity, h.odd_d, h'.odd_d, one_mul,
      mul_one, TwoSided.map_neg_left, TwoSided.map_neg_right, smul_neg, neg_add]
  odd_del := by
    simp only [total, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_mul', h.parity, h.odd_del, h'.odd_del,
      one_mul, mul_one, TwoSided.map_neg_left, TwoSided.map_neg_right, smul_neg, neg_add]
  d_d := by
    rw [total_mul_total _ _ h.parity, h.d_d, h'.d_d, h.odd_d, TwoSided.map_neg_left]
    simp
  del_del := by
    rw [total_mul_total _ _ h.parity, h.del_del, h'.del_del, h.odd_del, TwoSided.map_neg_left, mul_comm v u]
    simp
  bracket := by
    rw [total_mul_total _ _ h.parity, total_mul_total _ _ h.parity, h.odd_d, h.odd_del]
    have e : TensorProduct.map (d * del) (1 : Module.End R E') + TensorProduct.map (del * d) 1
        = c • (1 : Module.End R (E ⊗[R] E')) := by
      rw [← TensorProduct.map_add_left, h.bracket, TensorProduct.map_smul_left, TensorProduct.map_one]
    have e' : TensorProduct.map (1 : Module.End R E) (d' * del') + TensorProduct.map 1 (del' * d')
        = c' • (1 : Module.End R (E ⊗[R] E')) := by
      rw [← TensorProduct.map_add_right, h'.bracket, TensorProduct.map_smul_right, TensorProduct.map_one]
    simp only [TwoSided.map_neg_left]
    linear_combination (norm := module) u • e + v • e'

/-- If the bracket is a unit, the `d`-complex is exact. -/
theorem exact (h : TwoSided ε d del c) (hc : IsUnit c) : LinearMap.ker d = LinearMap.range d := by
  obtain ⟨b, hb⟩ := hc.exists_left_inv
  refine le_antisymm (fun z hz => ?_) ?_
  · refine ⟨b • del z, ?_⟩
    have e := LinearMap.congr_fun h.bracket z
    simp only [LinearMap.add_apply, Module.End.mul_apply, LinearMap.mem_ker.1 hz, map_zero, add_zero,
      LinearMap.smul_apply, Module.End.one_apply] at e
    rw [map_smul, e, smul_smul, hb, one_smul]
  · rintro _ ⟨z, rfl⟩
    exact LinearMap.congr_fun h.d_d z

/-- **Exactness of two strands**: it is enough that the two brackets generate the unit ideal. -/
theorem exact_tensor (h : TwoSided ε d del c) (h' : TwoSided ε' d' del' c') (hc : IsCoprime c c') :
    LinearMap.ker (total 1 1 ε d d') = LinearMap.range (total 1 1 ε d d') := by
  obtain ⟨u, v, e⟩ := hc
  exact (h.tensor h' u v).exact (e ▸ isUnit_one)

end TwoSided

open TwoSided in
/-- **One contractible factor is enough.** Here `s` contracts the first complex; no bracket is used. -/
theorem exact_of_contraction {ε d s : Module.End R E} {d' : Module.End R E'} (hε : ε * ε = 1)
    (hd : ε * d = -(d * ε)) (hs : ε * s = -(s * ε)) (h : d * d = 0) (h' : d' * d' = 0) (e : d * s + s * d = 1) :
    LinearMap.ker (total 1 1 ε d d') = LinearMap.range (total 1 1 ε d d') := by
  have sq : total 1 1 ε d d' * total 1 1 ε d d' = 0 := by
    rw [total_mul_total _ _ hε, h, h', hd, TwoSided.map_neg_left]; simp
  have c : total 1 1 ε d d' * total 1 0 ε s (0 : Module.End R E')
      + total 1 0 ε s (0 : Module.End R E') * total 1 1 ε d d' = 1 := by
    rw [total_mul_total _ _ hε, total_mul_total _ _ hε, hs]
    have q : TensorProduct.map (d * s) (1 : Module.End R E') + TensorProduct.map (s * d) 1 = 1 := by
      rw [← TensorProduct.map_add_left, e, TensorProduct.map_one]
    simp only [mul_zero, zero_mul, TensorProduct.map_zero_right, TwoSided.map_neg_left]
    linear_combination (norm := module) q
  refine le_antisymm (fun z hz => ?_) ?_
  · refine ⟨total 1 0 ε s (0 : Module.End R E') z, ?_⟩
    have q := LinearMap.congr_fun c z
    rwa [LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, LinearMap.mem_ker.1 hz, map_zero,
      add_zero] at q
  · rintro _ ⟨z, rfl⟩
    exact LinearMap.congr_fun sq z

/-! ### One strand -/

section Row

variable (a b : R) (T : ℕ → Module.End R M) (n : ℕ)

/-- All spaces `K p j` with `p + j = n`. -/
abbrev RowSum := ∀ x : {x : ℕ × ℕ // x.1 + x.2 = n}, K a b T x.1.1 x.1.2

/-- The parity of the number of exterior strands. -/
def rowParity : Module.End R (RowSum a b T n) where
  toFun f x := (-1 : R) ^ x.1.2 • f x
  map_add' f g := by funext x; simp
  map_smul' r f := by funext x; simp [smul_comm r]

variable {a b T n}

/-- `d` on all `K p j` with `p + j = n`. -/
def rowD (h : Crossings a b T n) : Module.End R (RowSum a b T n) where
  toFun f
    | ⟨(0, _), _⟩ => 0
    | ⟨(p + 1, j), hn⟩ => d h p j (by dsimp at hn; omega) (f ⟨(p, j + 1), by dsimp at hn ⊢; omega⟩)
  map_add' f g := by funext ⟨⟨p, j⟩, hn⟩; cases p <;> simp
  map_smul' r f := by funext ⟨⟨p, j⟩, hn⟩; cases p <;> simp

/-- `∂` on all `K p j` with `p + j = n`. -/
def rowDel (h : Crossings a b T n) : Module.End R (RowSum a b T n) where
  toFun f
    | ⟨(_, 0), _⟩ => 0
    | ⟨(p, j + 1), hn⟩ => del h p j (by dsimp at hn; omega) (f ⟨(p + 1, j), by dsimp at hn ⊢; omega⟩)
  map_add' f g := by funext ⟨⟨p, j⟩, hn⟩; cases j <;> simp
  map_smul' r f := by funext ⟨⟨p, j⟩, hn⟩; cases j <;> simp

/-- **One strand**: the bracket is `⟨n⟩`. -/
theorem twoSided_row (h : Crossings a b T n) :
    TwoSided (rowParity a b T n) (rowD h) (rowDel h) (bracket a b n) where
  parity := by
    refine LinearMap.ext fun f => ?_
    funext ⟨⟨p, j⟩, hn⟩
    dsimp only at hn
    change (-1 : R) ^ j • (-1 : R) ^ j • f ⟨(p, j), hn⟩ = f ⟨(p, j), hn⟩
    rw [smul_smul, ← mul_pow]; simp
  odd_d := by
    refine LinearMap.ext fun f => ?_
    funext ⟨⟨p, j⟩, hn⟩
    dsimp only at hn
    rcases p with _ | p
    · change (-1 : R) ^ j • (0 : K a b T 0 j) = -0
      simp
    · change (-1 : R) ^ j • d h p j (by omega) (f ⟨(p, j + 1), _⟩) =
        -d h p j (by omega) ((-1 : R) ^ (j + 1) • f ⟨(p, j + 1), _⟩)
      rw [map_smul, pow_succ]; simp
  odd_del := by
    refine LinearMap.ext fun f => ?_
    funext ⟨⟨p, j⟩, hn⟩
    dsimp only at hn
    rcases j with _ | j
    · change (-1 : R) ^ 0 • (0 : K a b T p 0) = -0
      simp
    · change (-1 : R) ^ (j + 1) • del h p j (by omega) (f ⟨(p + 1, j), _⟩) =
        -del h p j (by omega) ((-1 : R) ^ j • f ⟨(p + 1, j), _⟩)
      rw [map_smul, pow_succ]; simp
  d_d := by
    refine LinearMap.ext fun f => ?_
    funext ⟨⟨p, j⟩, hn⟩
    dsimp only at hn
    rcases p with _ | _ | p
    · rfl
    · exact map_zero (d h 0 j (by omega))
    · exact LinearMap.congr_fun (d_d h (p := p) (j := j) (by omega)) _
  del_del := by
    refine LinearMap.ext fun f => ?_
    funext ⟨⟨p, j⟩, hn⟩
    dsimp only at hn
    rcases j with _ | _ | j
    · rfl
    · exact map_zero (del h p 0 (by omega))
    · exact LinearMap.congr_fun (del_del h (p := p) (j := j) (by omega)) _
  bracket := by
    refine LinearMap.ext fun f => ?_
    funext ⟨⟨p, j⟩, hn⟩
    dsimp only at hn
    subst hn
    rcases p with _ | p <;> rcases j with _ | j
    · change (0 : K a b T 0 0) + 0 = bracket a b 0 • f ⟨(0, 0), _⟩
      simp [bracket]
    · have e := LinearMap.congr_fun (del_d_first h (j := j) (by omega)) (f ⟨(0, j + 1), rfl⟩)
      change (0 : K a b T 0 (j + 1)) + del h 0 j (by omega) (d h 0 j (by omega) (f ⟨(0, j + 1), _⟩)) =
          bracket a b (0 + (j + 1)) • f ⟨(0, j + 1), _⟩
      rw [zero_add, show bracket a b (0 + (j + 1)) = bracket a b (j + 1) from congrArg _ (Nat.zero_add _)]
      exact e
    · have e := LinearMap.congr_fun (d_del_last h (p := p) (by omega)) (f ⟨(p + 1, 0), rfl⟩)
      change d h p 0 (by omega) (del h p 0 (by omega) (f ⟨(p + 1, 0), _⟩)) + (0 : K a b T (p + 1) 0) =
          bracket a b (p + 1 + 0) • f ⟨(p + 1, 0), _⟩
      rw [add_zero]
      exact e
    · exact LinearMap.congr_fun (d_del_add_del_d h (p := p) (j := j) (by omega)) (f ⟨(p + 1, j + 1), rfl⟩)

end Row

/-! ### Two strands -/

section Two

variable {a b a' b' : R} {T : ℕ → Module.End R M} {T' : ℕ → Module.End R M'} {n m : ℕ}

/-- **Two strands**: with `n` copies of the first and `m` of the second, the bracket is `⟨n⟩ + ⟨m⟩`. -/
theorem two_strands (h : Crossings a b T n) (h' : Crossings a' b' T' m) :
    TwoSided (TwoSided.parity₂ (rowParity a b T n) (rowParity a' b' T' m))
      (TwoSided.total 1 1 (rowParity a b T n) (rowD h) (rowD h'))
      (TwoSided.total 1 1 (rowParity a b T n) (rowDel h) (rowDel h')) (bracket a b n + bracket a' b' m) := by
  simpa only [one_mul] using (twoSided_row h).tensor (twoSided_row h') 1 1

/-- **Two strands are exact together** if `⟨n⟩` and `⟨m⟩` generate the unit ideal. -/
theorem two_strands_exact (h : Crossings a b T n) (h' : Crossings a' b' T' m)
    (hc : IsCoprime (bracket a b n) (bracket a' b' m)) :
    LinearMap.ker (TwoSided.total 1 1 (rowParity a b T n) (rowD h) (rowD h'))
      = LinearMap.range (TwoSided.total 1 1 (rowParity a b T n) (rowD h) (rowD h')) :=
  (twoSided_row h).exact_tensor (twoSided_row h') hc

end Two

end MathlibExt.KoszulPair
