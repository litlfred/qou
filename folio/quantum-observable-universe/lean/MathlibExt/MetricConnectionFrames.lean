import MathlibExt.DerivationConnection
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

/-!
# Metric connections are connections on the orthonormal frame bundle

Setting. `A` is a commutative `k`-algebra (the smooth functions on an open set over which the
bundle is trivial), `Derivation k A A` its vector fields, and `E` an `A`-module (the sections of
the vector bundle) with a bilinear form `g`. An orthonormal frame is an `A`-basis `b` of `E` with
`g (b i) (b j) = δ i j`.

A connection on the principal bundle of orthonormal frames is given by its local forms: one form
`ω_b` with values in the skew arrays `so(n)` for every local section `b`, subject to the gauge rule

  `a · ω_{b'} = ω_b · a + X(a)`   when   `b' = b · a`,

that is `ω_{b'} = a⁻¹ ω_b a + a⁻¹ da` (Kobayashi–Nomizu I, Ch. II §1). `FrameConnection` is this
datum. Then:

* `metricConnectionEquiv`: covariant derivatives on `E` that preserve `g` are the same thing as
  connections on the orthonormal frames, by `∇_X (b j) = Σ i, ω_b(X) i j • b i`;
* `isCompatible_iff_skew`: in one orthonormal frame, `∇` preserves `g` exactly when its
  coefficients are skew. This is the only place where the metric enters;
* `jet_prolongation_frameConnection`: the prolonged connection
  `∇' = ∇^A ⊕ (∇^g ⊗ 1 + 1 ⊗ ∇^A)` therefore is one connection on the orthonormal frames of
  `S ⊕ (T ⊗ S)`;
* `jetSplitting`: a connection splits the first jets, `J¹E ≃ E × (Ω ⊗ E)`, by
  `j¹ s ↦ (s, ∇ s)`, and is the identity on the subbundle `Ω ⊗ E`.

Why it holds: a connection is determined by its values on a basis, and any values are allowed
(Leibniz extends them). The gauge rule says exactly that two frames describe the same covariant
derivative. Differentiating `g (b i) (b j) = δ i j` gives `ω i j + ω j i = 0`.

A bundle that is not trivial is covered by open sets of this kind; the statement holds on each,
and the gauge rule is what makes the local connections agree on overlaps.

Ref: [kobayashi1963].
LaTeX label: `cor:jet-prolongation-C`
-/

open TensorProduct

noncomputable section

namespace MathlibExt.DerivationConnection

open DerivConnection Finset

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]
variable {E : Type*} [AddCommGroup E] [Module A E]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

namespace DerivConnection

variable {D : Derivation k A A}

@[ext] theorem ext {c c' : DerivConnection D E} (h : ∀ s, c s = c' s) : c = c' := by
  cases c; cases c'; congr; exact AddMonoidHom.ext h

omit [DecidableEq ι] in
theorem apply_sum_smul (c : DerivConnection D E) (f : ι → A) (e : ι → E) :
    c (∑ i, f i • e i) = ∑ i, (f i • c (e i) + D (f i) • e i) := by
  show c.toAddHom _ = _
  rw [map_sum]; exact sum_congr rfl fun i _ => c.leibniz _ _

omit [DecidableEq ι] in
/-- A connection is determined by its values on a basis. -/
theorem ext_basis (b : Module.Basis ι A E) {c c' : DerivConnection D E}
    (h : ∀ j, c (b j) = c' (b j)) : c = c' := by
  ext s; rw [← b.sum_repr s, apply_sum_smul, apply_sum_smul]; simp only [h]

/-- The connection with prescribed coefficients in a basis:
`∇ (b j) = Σ i, ω i j • b i`. -/
def ofCoeff (D : Derivation k A A) (b : Module.Basis ι A E) (ω : ι → ι → A) :
    DerivConnection D E where
  toAddHom := AddMonoidHom.mk' (fun s => ∑ j, (b.repr s j • ∑ i, ω i j • b i + D (b.repr s j) • b j))
    fun s t => by
      simp only [map_add, Finsupp.add_apply, add_smul, ← sum_add_distrib]
      exact sum_congr rfl fun _ _ => by abel
  leibniz a s := by
    show ∑ j, (b.repr (a • s) j • ∑ i, ω i j • b i + D (b.repr (a • s) j) • b j) =
      a • ∑ j, (b.repr s j • ∑ i, ω i j • b i + D (b.repr s j) • b j) + D a • s
    have hs : D a • s = ∑ j, D a • b.repr s j • b j := by rw [← smul_sum, b.sum_repr]
    rw [hs, smul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun j _ => ?_
    simp only [map_smul, Finsupp.smul_apply, smul_eq_mul, Derivation.leibniz, add_smul, mul_smul,
      smul_add]
    rw [smul_comm (b.repr s j) (D a)]
    abel

omit [DecidableEq ι] in
theorem ofCoeff_basis (D : Derivation k A A) (b : Module.Basis ι A E) (ω : ι → ι → A) (j : ι) :
    ofCoeff D b ω (b j) = ∑ i, ω i j • b i := by
  show ∑ j', (b.repr (b j) j' • ∑ i, ω i j' • b i + D (b.repr (b j) j') • b j') = _
  rw [sum_eq_single j]
  · simp
  · intro x _ hx; simp [Finsupp.single_eq_of_ne' hx.symm]
  · intro h; exact absurd (mem_univ j) h

end DerivConnection

/-- An orthonormal frame of `(E, g)`: a basis with `g (b i) (b j) = δ i j`. -/
structure OrthoFrame (ι : Type*) [DecidableEq ι] (g : LinearMap.BilinForm A E) where
  /-- The basis. -/
  basis : Module.Basis ι A E
  /-- It is orthonormal. -/
  orthonormal : ∀ i j, g (basis i) (basis j) = if i = j then 1 else 0

variable {g : LinearMap.BilinForm A E}

omit [Fintype ι] in
theorem map_orthonormal (D : Derivation k A A) (b : OrthoFrame ι g) (i j : ι) :
    D (g (b.basis i) (b.basis j)) = 0 := by
  rw [b.orthonormal]; split_ifs <;> simp

/-- In an orthonormal frame, `g s (b i)` is the `i`-th coordinate of `s`. -/
theorem repr_eq (b : OrthoFrame ι g) (s : E) (i : ι) :
    b.basis.repr s i = g s (b.basis i) := by
  conv_rhs => rw [← b.basis.sum_repr s]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, b.orthonormal,
    smul_eq_mul, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, if_true]

theorem repr_eq' (b : OrthoFrame ι g) (s : E) (i : ι) :
    b.basis.repr s i = g (b.basis i) s := by
  conv_rhs => rw [← b.basis.sum_repr s]
  simp only [map_sum, map_smul, b.orthonormal, smul_eq_mul, mul_ite, mul_one, mul_zero,
    sum_ite_eq, mem_univ, if_true]

/-- **The metric condition in one frame.** `∇` preserves `g` exactly when its coefficients in an
orthonormal frame are skew. -/
theorem isCompatible_iff_skew {D : Derivation k A A} (c : DerivConnection D E)
    (b : OrthoFrame ι g) :
    c.IsCompatible g ↔
      ∀ i j, b.basis.repr (c (b.basis j)) i + b.basis.repr (c (b.basis i)) j = 0 := by
  constructor
  · intro h i j
    have := h (b.basis i) (b.basis j)
    rw [map_orthonormal] at this
    rw [repr_eq' b, repr_eq b, add_comm, ← this]
  · intro h
    -- it is enough to test on multiples of basis vectors
    have key : ∀ i j (x y : A), D (g (x • b.basis i) (y • b.basis j)) =
        g (c (x • b.basis i)) (y • b.basis j) + g (x • b.basis i) (c (y • b.basis j)) := by
      intro i j x y
      have hij := h i j
      rw [repr_eq' b, repr_eq b] at hij
      have h1 : c (x • b.basis i) = x • c (b.basis i) + D x • b.basis i := c.leibniz _ _
      have h2 : c (y • b.basis j) = y • c (b.basis j) + D y • b.basis j := c.leibniz _ _
      rw [h1, h2]
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
        Derivation.leibniz, map_orthonormal D b i j, mul_zero, zero_add]
      linear_combination -(x * y) * hij
    intro s t
    rw [← b.basis.sum_repr s, ← b.basis.sum_repr t]
    have hs : ∀ (f : ι → E), c (∑ i, f i) = ∑ i, c (f i) := fun f => map_sum c.toAddHom f _
    simp only [hs, map_sum, LinearMap.sum_apply, ← sum_add_distrib]
    exact sum_congr rfl fun j _ => sum_congr rfl fun i _ => key _ _ _ _

variable (k) in
/-- A covariant derivative on `E` that preserves `g`: a connection along every vector field,
`A`-linear in the vector field. -/
structure MetricConnection (g : LinearMap.BilinForm A E) where
  /-- The derivative along `X`. -/
  along : ∀ X : Derivation k A A, DerivConnection X E
  /-- Additive in the vector field. -/
  along_add : ∀ X Y s, along (X + Y) s = along X s + along Y s
  /-- `A`-linear in the vector field. -/
  along_smul : ∀ (a : A) X s, along (a • X) s = a • along X s
  /-- It preserves the metric. -/
  compatible : ∀ X, (along X).IsCompatible g

variable (k) in
/-- A connection on the orthonormal frame bundle, given by its local forms: a skew-valued one-form
for every orthonormal frame, with the gauge rule relating any two frames. For `b' = b · a` the
array `a` has entries `a i j = b.repr (b' j) i`. -/
structure FrameConnection (ι : Type*) [Fintype ι] [DecidableEq ι]
    (g : LinearMap.BilinForm A E) where
  /-- The local form in the frame `b`, evaluated on a vector field. -/
  form : OrthoFrame ι g → (Derivation k A A →ₗ[A] ι → ι → A)
  /-- Its values are skew, that is, in `so(n)`. -/
  skew : ∀ b X i j, form b X i j + form b X j i = 0
  /-- Gauge rule `a · ω' = ω · a + X(a)`. -/
  gauge : ∀ b b' X i j, ∑ l, b.basis.repr (b'.basis l) i * form b' X l j =
    ∑ l, form b X i l * b.basis.repr (b'.basis j) l + X (b.basis.repr (b'.basis j) i)

@[ext] theorem MetricConnection.ext' {c c' : MetricConnection k g}
    (h : ∀ X s, c.along X s = c'.along X s) : c = c' := by
  have : c.along = c'.along := funext fun X => DerivConnection.ext (h X)
  cases c; cases c'; congr

@[ext] theorem FrameConnection.ext' {w w' : FrameConnection k ι g}
    (h : ∀ b X i j, w.form b X i j = w'.form b X i j) : w = w' := by
  have : w.form = w'.form := funext fun b => LinearMap.ext fun X => by ext i j; exact h b X i j
  cases w; cases w'; congr

/-- The local forms of a metric connection: `ω_b(X) i j` is the `b i`-coordinate of
`∇_X (b j)`. -/
def MetricConnection.toFrame (c : MetricConnection k g) : FrameConnection k ι g where
  form b :=
    { toFun := fun X i j => b.basis.repr (c.along X (b.basis j)) i
      map_add' := fun X Y => by ext i j; simp [c.along_add]
      map_smul' := fun a X => by ext i j; simp [c.along_smul] }
  skew b X i j := (isCompatible_iff_skew _ b).1 (c.compatible X) i j
  gauge b b' X i j := by
    show ∑ l, b.basis.repr (b'.basis l) i * b'.basis.repr (c.along X (b'.basis j)) l =
      ∑ l, b.basis.repr (c.along X (b.basis l)) i * b.basis.repr (b'.basis j) l + _
    -- the `b i`-coordinate of `∇_X (b' j)`, computed in the two frames
    have h1 : b.basis.repr (c.along X (b'.basis j)) i =
        ∑ l, b.basis.repr (b'.basis l) i * b'.basis.repr (c.along X (b'.basis j)) l := by
      conv_lhs => rw [← b'.basis.sum_repr (c.along X (b'.basis j))]
      simp only [map_sum, map_smul, Finsupp.finset_sum_apply, Finsupp.smul_apply, smul_eq_mul]
      exact sum_congr rfl fun l _ => mul_comm _ _
    rw [← h1]
    conv_lhs => rw [← b.basis.sum_repr (b'.basis j), DerivConnection.apply_sum_smul]
    simp only [map_sum, map_add, map_smul, Finsupp.finset_sum_apply, Finsupp.add_apply,
      Finsupp.smul_apply, smul_eq_mul, sum_add_distrib, b.basis.repr_self]
    congr 1
    · exact sum_congr rfl fun l _ => mul_comm _ _
    · rw [sum_eq_single i (fun x _ hx => by rw [Finsupp.single_eq_of_ne' hx, mul_zero])
        (fun h => absurd (mem_univ i) h), Finsupp.single_eq_same, mul_one]

/-- The covariant derivative of a frame connection, read in the frame `b`. -/
def FrameConnection.toMetric (w : FrameConnection k ι g) (b : OrthoFrame ι g) :
    MetricConnection k g where
  along X := ofCoeff X b.basis (w.form b X)
  along_add X Y s := by
    show ∑ j, _ = ∑ j, _ + ∑ j, _
    rw [← sum_add_distrib]
    refine sum_congr rfl fun j _ => ?_
    simp only [map_add, Pi.add_apply, add_smul, sum_add_distrib, smul_add, Derivation.add_apply]
    abel
  along_smul a X s := by
    show ∑ j, _ = a • ∑ j, _
    rw [smul_sum]
    refine sum_congr rfl fun j _ => ?_
    simp only [map_smul, Pi.smul_apply, smul_eq_mul, Derivation.smul_apply, smul_add, smul_smul,
      smul_sum]
    congr 1
    exact sum_congr rfl fun i _ => by rw [mul_left_comm]
  compatible X := (isCompatible_iff_skew _ b).2 fun i j => by
    rw [ofCoeff_basis, ofCoeff_basis]
    simpa [Finsupp.finset_sum_apply, Finsupp.single_apply] using w.skew b X i j

/-- In every frame `b'`, the covariant derivative built in the frame `b` has the coefficients
`ω_{b'}`. This is where the gauge rule is used. -/
theorem FrameConnection.repr_toMetric (w : FrameConnection k ι g) (b b' : OrthoFrame ι g)
    (X : Derivation k A A) (i j : ι) :
    b'.basis.repr ((w.toMetric b).along X (b'.basis j)) i = w.form b' X i j := by
  have key : (w.toMetric b).along X (b'.basis j) = ∑ l, w.form b' X l j • b'.basis l := by
    apply b.basis.repr.injective
    ext m
    have hg := w.gauge b b' X m j
    have hl : b.basis.repr ((w.toMetric b).along X (b'.basis j)) m =
        ∑ l, w.form b X m l * b.basis.repr (b'.basis j) l + X (b.basis.repr (b'.basis j) m) := by
      conv_lhs => rw [← b.basis.sum_repr (b'.basis j), DerivConnection.apply_sum_smul]
      have hb : ∀ l, (w.toMetric b).along X (b.basis l) = ∑ i, w.form b X i l • b.basis i :=
        fun l => ofCoeff_basis X b.basis _ l
      simp only [hb, map_sum, map_add, map_smul, Finsupp.finset_sum_apply, Finsupp.add_apply,
        Finsupp.smul_apply, smul_eq_mul, sum_add_distrib, b.basis.repr_self]
      have hs : ∀ f : ι → A, ∑ x, f x * (Finsupp.single x (1 : A)) m = f m := fun f => by
        rw [sum_eq_single m (fun x _ hx => by rw [Finsupp.single_eq_of_ne' hx, mul_zero])
          (fun h => absurd (mem_univ m) h), Finsupp.single_eq_same, mul_one]
      rw [hs]
      congr 1
      exact sum_congr rfl fun l _ => by rw [hs, mul_comm]
    rw [hl, ← hg]
    simp [Finsupp.finset_sum_apply, mul_comm]
  rw [key]
  simp [Finsupp.finset_sum_apply, Finsupp.single_apply]

/-- **Reduction to orthonormal frames.** If `(E, g)` has an orthonormal frame, covariant
derivatives on `E` preserving `g` are the same as connections on the bundle of orthonormal
frames: `ω_b(X) i j` is the `b i`-coordinate of `∇_X (b j)`. The correspondence does not depend
on the chosen frame `b₀` (`FrameConnection.repr_toMetric`). -/
def metricConnectionEquiv (b₀ : OrthoFrame ι g) :
    MetricConnection k g ≃ FrameConnection k ι g where
  toFun := MetricConnection.toFrame
  invFun w := w.toMetric b₀
  left_inv c := by
    ext X s
    have : (c.toFrame.toMetric b₀).along X = c.along X :=
      DerivConnection.ext_basis b₀.basis fun j => by
        rw [show (c.toFrame.toMetric b₀).along X (b₀.basis j) = _ from ofCoeff_basis X _ _ j]
        exact b₀.basis.sum_repr _
    rw [this]
  right_inv w := by
    ext b X i j
    exact w.repr_toMetric b₀ b X i j

/-! ## The prolonged connection on orthonormal frames -/

section Prolong

variable {F : Type*} [AddCommGroup F] [Module A F] {h : LinearMap.BilinForm A F}
variable {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- The direct sum of metric connections. -/
def MetricConnection.sum (c : MetricConnection k g) (d : MetricConnection k h) :
    MetricConnection k (sumForm g h) where
  along X := DerivConnection.sum (c.along X) (d.along X)
  along_add X Y s := Prod.ext (c.along_add X Y s.1) (d.along_add X Y s.2)
  along_smul a X s := Prod.ext (c.along_smul a X s.1) (d.along_smul a X s.2)
  compatible X := isCompatible_sum (c.compatible X) (d.compatible X)

/-- The tensor product of metric connections. -/
def MetricConnection.tensor (c : MetricConnection k g) (d : MetricConnection k h) :
    MetricConnection k (tensorForm g h) where
  along X := DerivConnection.tensor (c.along X) (d.along X)
  along_add X Y x := by
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul s u =>
      simp only [DerivConnection.tensor_tmul, c.along_add, d.along_add, add_tmul, tmul_add]
      abel
    | add x y hx hy => simp only [map_add, hx, hy]; abel
  along_smul a X x := by
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul s u =>
      simp only [DerivConnection.tensor_tmul, c.along_smul, d.along_smul, smul_add, tmul_smul,
        smul_tmul']
    | add x y hx hy => simp only [map_add, hx, hy, smul_add]
  compatible X := isCompatible_tensor (c.compatible X) (d.compatible X)

/-- Orthonormal frames of two summands give one of the direct sum. -/
def OrthoFrame.sum (b : OrthoFrame ι g) (b' : OrthoFrame κ h) :
    OrthoFrame (ι ⊕ κ) (sumForm g h) where
  basis := b.basis.prod b'.basis
  orthonormal i j := by
    rcases i with i | i <;> rcases j with j | j <;>
      simp [b.orthonormal, b'.orthonormal]

/-- Orthonormal frames of two factors give one of the tensor product. -/
def OrthoFrame.tensor (b : OrthoFrame ι g) (b' : OrthoFrame κ h) :
    OrthoFrame (ι × κ) (tensorForm g h) where
  basis := b.basis.tensorProduct b'.basis
  orthonormal i j := by
    simp only [Module.Basis.tensorProduct_apply', tensorForm_tmul, b.orthonormal,
      b'.orthonormal, Prod.ext_iff]
    split_ifs <;> simp_all

/-- **The prolonged connection on orthonormal frames (`cor:jet-prolongation-C`).** Let `∇^A`
preserve `g` on `S` and `∇^g` preserve `h` on `T`. Then `∇' = ∇^A ⊕ (∇^g ⊗ 1 + 1 ⊗ ∇^A)` is a
connection on the orthonormal frame bundle of `(S ⊕ (T ⊗ S), g ⊕ (h ⊗ g))`: a skew-valued form
in every orthonormal frame, obeying the gauge rule, with the coefficients of `∇'`. -/
theorem jet_prolongation_frameConnection (cA : MetricConnection k g) (cT : MetricConnection k h)
    (b : OrthoFrame ι g) (t : OrthoFrame κ h) :
    ∃! w : FrameConnection k (ι ⊕ (κ × ι)) (sumForm g (tensorForm h g)),
      ∀ X s, (w.toMetric (b.sum (t.tensor b))).along X s =
        DerivConnection.sum (cA.along X) (DerivConnection.tensor (cT.along X) (cA.along X)) s := by
  let e := metricConnectionEquiv (k := k) (b.sum (t.tensor b))
  refine ⟨e (cA.sum (cT.tensor cA)), fun X s => ?_, fun w hw => ?_⟩
  · exact congrArg (fun c : MetricConnection k (sumForm g (tensorForm h g)) => c.along X s)
      (e.symm_apply_apply (cA.sum (cT.tensor cA)))
  · exact (e.symm_apply_eq).1 (MetricConnection.ext' hw)

end Prolong

/-! ## The jet splitting -/

section Jets

variable (k A E)

/-- First jets of `E`. As a group it is `E × (Ω ⊗ E)`; the pair `(s, η)` stands for `j¹ s + η`.
The module structure is the one of jets, `a • j¹ s = j¹ (a • s) - da ⊗ s`. -/
def Jet : Type _ := E × (Ω[A⁄k] ⊗[A] E)

instance : AddCommGroup (Jet k A E) := inferInstanceAs (AddCommGroup (E × (Ω[A⁄k] ⊗[A] E)))

variable {k A E}

instance : SMul A (Jet k A E) :=
  ⟨fun a p => (a • p.1, a • p.2 - KaehlerDifferential.D k A a ⊗ₜ p.1)⟩

theorem jet_smul_def (a : A) (p : Jet k A E) :
    a • p = ((a • p.1, a • p.2 - KaehlerDifferential.D k A a ⊗ₜ p.1) : E × _) := rfl

instance : Module A (Jet k A E) where
  one_smul p := by rw [jet_smul_def]; simp
  mul_smul a b p := by
    simp only [jet_smul_def]
    refine Prod.ext (mul_smul _ _ _) ?_
    simp only [Derivation.leibniz, add_tmul, smul_sub, mul_smul, tmul_smul, smul_tmul']
    abel
  smul_zero a := by rw [jet_smul_def]; exact Prod.ext (smul_zero _) (by simp)
  smul_add a p q := by
    simp only [jet_smul_def]
    refine Prod.ext (smul_add _ _ _) ?_
    show a • (p.2 + q.2) - _ ⊗ₜ (p.1 + q.1) = (a • p.2 - _) + (a • q.2 - _)
    rw [smul_add, tmul_add]; abel
  add_smul a b p := by
    simp only [jet_smul_def]
    refine Prod.ext (add_smul _ _ _) ?_
    show (a + b) • p.2 - _ = (a • p.2 - _) + (b • p.2 - _)
    rw [add_smul, map_add, add_tmul]; abel
  zero_smul p := by rw [jet_smul_def]; exact Prod.ext (zero_smul _ _) (by simp)

/-- The jet prolongation `s ↦ j¹ s`. -/
def Jet.prolong (s : E) : Jet k A E := ((s, 0) : E × _)

/-- The inclusion of `Ω ⊗ E` as the jets with value `0`. -/
def Jet.incl (η : Ω[A⁄k] ⊗[A] E) : Jet k A E := ((0, η) : E × _)

/-- `j¹ (a • s) = a • j¹ s + da ⊗ s`. -/
theorem Jet.prolong_smul (a : A) (s : E) :
    (Jet.prolong (a • s) : Jet k A E) =
      a • Jet.prolong s + Jet.incl (KaehlerDifferential.D k A a ⊗ₜ s) :=
  Prod.ext (show a • s = a • s + 0 by simp)
    (show (0 : Ω[A⁄k] ⊗[A] E) =
      (a • 0 - KaehlerDifferential.D k A a ⊗ₜ s) + KaehlerDifferential.D k A a ⊗ₜ s by simp)

/-- **The jet splitting.** A connection `∇ : E → Ω ⊗ E` with `∇ (a s) = a ∇ s + da ⊗ s` gives an
`A`-linear isomorphism `J¹E ≃ E × (Ω ⊗ E)`. -/
def jetSplitting (nabla : E →+ Ω[A⁄k] ⊗[A] E)
    (leibniz : ∀ (a : A) s, nabla (a • s) = a • nabla s + KaehlerDifferential.D k A a ⊗ₜ s) :
    Jet k A E ≃ₗ[A] E × (Ω[A⁄k] ⊗[A] E) where
  toFun p := (p.1, nabla p.1 + p.2)
  map_add' p q := Prod.ext rfl (by
    show nabla (p.1 + q.1) + (p.2 + q.2) = (nabla p.1 + p.2) + (nabla q.1 + q.2)
    rw [map_add]; abel)
  map_smul' a p := Prod.ext rfl (by
    show nabla (a • p.1) + (a • p.2 - _) = a • (nabla p.1 + p.2)
    rw [leibniz, smul_add]; abel)
  invFun q := ((q.1, q.2 - nabla q.1) : E × _)
  left_inv p := Prod.ext rfl (by show nabla p.1 + p.2 - nabla p.1 = p.2; abel)
  right_inv q := Prod.ext rfl (by show nabla q.1 + (q.2 - nabla q.1) = q.2; abel)

variable (nabla : E →+ Ω[A⁄k] ⊗[A] E)
    (leibniz : ∀ (a : A) s, nabla (a • s) = a • nabla s + KaehlerDifferential.D k A a ⊗ₜ s)

/-- The splitting sends `j¹ s` to `(s, ∇ s)`. -/
theorem jetSplitting_prolong (s : E) :
    jetSplitting nabla leibniz (Jet.prolong s) = (s, nabla s) :=
  Prod.ext rfl (add_zero _)

/-- The splitting is the identity on `Ω ⊗ E`. -/
theorem jetSplitting_incl (η : Ω[A⁄k] ⊗[A] E) :
    jetSplitting nabla leibniz (Jet.incl η) = (0, η) :=
  Prod.ext rfl (by show nabla 0 + η = η; rw [map_zero, zero_add])

end Jets

end MathlibExt.DerivationConnection

end
