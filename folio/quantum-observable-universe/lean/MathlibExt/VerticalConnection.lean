import MathlibExt.MetricConnectionFrames
import Mathlib.RingTheory.Derivation.Lie

/-!
# The connection on the vertical bundle, and on first jets of a fibre bundle

`A` is the ring of functions on the total space of a fibre bundle and `L = Der_k(A)` its vector
fields. An `A`-linear projection `v : L → L` splits the vector fields into the vertical ones
`V = range v` and the horizontal ones `ker v`; this is an Ehresmann connection. Let `g` be a metric on `V`.

* `verticalConnection`: from a covariant derivative on `V` along vertical fields (the Levi-Civita
  connection of each fibre) one gets a covariant derivative on `V` along all vector fields:
  `∇_X s = ∇_{vX} s + v[X - vX, s]`.
* `existsUnique_verticalConnection`: if a set `B` spans the horizontal fields and its flows preserve `g`, it
  preserves `g`, and it is the only one with `∇_X s = v[X, s]` for `X` in `B` and the given values
  along vertical fields.
* `jetEquiv`: a first jet is a lift `σ` of the fields of the base; `σ ↦ v ∘ σ` identifies the
  jets with the linear maps `Q → V`.
* `vertical_jet_frameConnection`: with a metric connection on the covectors of the base, the maps
  `Q → V`, written as `T ⊗ V`, get one connection on their orthonormal frames.

Why it holds: `v[X, s]` is not `A`-linear in `X` in general, the error being `s(a) • v X`. It vanishes
when `X` is horizontal. So `v[X, s]` is a covariant derivative along horizontal fields, and
its compatibility with `g` need only be checked on `B`.

LaTeX label: `prop:fibre-jet-connection`
-/

set_option autoImplicit false

open TensorProduct

noncomputable section

namespace MathlibExt.VerticalConnection

open DerivationConnection

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- The vertical part of a vector field, as an element of the vertical fields `V = range v`. -/
abbrev vert (v : Derivation k A A →ₗ[A] Derivation k A A) :
    Derivation k A A →ₗ[A] LinearMap.range v := v.rangeRestrict

/-- A metric covariant derivative on the vertical fields, along vertical fields only. -/
structure FibreConnection (v : Derivation k A A →ₗ[A] Derivation k A A)
    (g : LinearMap.BilinForm A (LinearMap.range v)) where
  /-- The covariant derivative along a vertical field. -/
  along (X : LinearMap.range v) : DerivConnection (X : Derivation k A A) (LinearMap.range v)
  /-- Additive in the direction. -/
  along_add : ∀ X Y s, along (X + Y) s = along X s + along Y s
  /-- Linear over functions in the direction. -/
  along_smul : ∀ (a : A) X s, along (a • X) s = a • along X s
  /-- It preserves the metric of the fibres. -/
  compatible : ∀ X, (along X).IsCompatible g

variable {v : Derivation k A A →ₗ[A] Derivation k A A}
  {g : LinearMap.BilinForm A (LinearMap.range v)}

theorem bracket_smul (X s : Derivation k A A) (a : A) : ⁅X, a • s⁆ = a • ⁅X, s⁆ + X a • s := by
  ext b
  simp only [Derivation.commutator_apply, Derivation.add_apply, Derivation.smul_apply, smul_eq_mul,
    Derivation.leibniz]
  ring

theorem smul_bracket (X s : Derivation k A A) (a : A) : ⁅a • X, s⁆ = a • ⁅X, s⁆ - s a • X := by
  ext b
  simp only [Derivation.commutator_apply, Derivation.sub_apply, Derivation.smul_apply, smul_eq_mul,
    Derivation.leibniz]
  ring

/-- The vertical part of a vertical field is the field itself. -/
theorem vert_coe (hv : ∀ X, v (v X) = v X) (s : LinearMap.range v) : vert v s = s := by
  obtain ⟨_, X, rfl⟩ := s
  exact Subtype.ext (hv X)

/-- **The covariant derivative on the vertical fields:** `∇_X s = ∇_{vX} s + v[X - vX, s]`. -/
def alongField (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g) (X : Derivation k A A) :
    DerivConnection X (LinearMap.range v) where
  toAddHom := AddMonoidHom.mk' (fun s => c.along (vert v X) s + vert v ⁅X - v X, (s : Derivation k A A)⁆)
    fun s t => by
      show (c.along _).toAddHom (s + t) + _ = _
      rw [map_add, Submodule.coe_add, lie_add, map_add]
      exact add_add_add_comm _ _ _ _
  leibniz a s := by
    show (c.along _).toAddHom (a • s) + _ = a • ((c.along _) s + _) + _
    rw [(c.along _).leibniz, Submodule.coe_smul, bracket_smul, map_add, map_smul, map_smul, vert_coe hv]
    have : X a • s = (v X) a • s + (X - v X) a • s := by
      rw [← add_smul, Derivation.sub_apply, add_sub_cancel]
    rw [this, smul_add]
    show a • (c.along _) s + (v X) a • s + _ = _
    abel

theorem alongField_apply (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g) (X : Derivation k A A)
    (s : LinearMap.range v) :
    alongField hv c X s = c.along (vert v X) s + vert v ⁅X - v X, (s : Derivation k A A)⁆ := rfl

theorem alongField_add (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g) (X Y : Derivation k A A)
    (s : LinearMap.range v) :
    alongField hv c (X + Y) s = alongField hv c X s + alongField hv c Y s := by
  have h := c.along_add (vert v X) (vert v Y) s
  rw [← map_add] at h
  rw [alongField_apply, alongField_apply, alongField_apply, h, map_add v,
    show X + Y - (v X + v Y) = (X - v X) + (Y - v Y) by abel, add_lie, map_add]
  exact add_add_add_comm _ _ _ _

/-- The step that needs `X - vX` horizontal: the error term `s(a) • v(X - vX)` is zero. -/
theorem alongField_smul (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g) (a : A)
    (X : Derivation k A A) (s : LinearMap.range v) :
    alongField hv c (a • X) s = a • alongField hv c X s := by
  have h0 : vert v (X - v X) = 0 := Subtype.ext (by
    show v (X - v X) = 0
    rw [map_sub, hv, sub_self])
  have h := c.along_smul a (vert v X) s
  rw [← map_smul] at h
  rw [alongField_apply, alongField_apply, h, map_smul v, ← smul_sub, smul_bracket, map_sub (vert v),
    map_smul, map_smul, h0, smul_zero, sub_zero, smul_add]

theorem alongField_zero (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g)
    (s : LinearMap.range v) : alongField hv c 0 s = 0 := by
  have h := alongField_smul hv c 0 0 s
  rwa [zero_smul, zero_smul] at h

/-- Along a horizontal field the covariant derivative is `v[X, s]`. -/
theorem alongField_horizontal (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g)
    {X : Derivation k A A} (hX : v X = 0) (s : LinearMap.range v) :
    alongField hv c X s = vert v ⁅X, (s : Derivation k A A)⁆ := by
  have h0 : vert v X = 0 := Subtype.ext hX
  have hz := c.along_smul 0 0 s
  rw [zero_smul, zero_smul] at hz
  rw [alongField_apply, h0, hz, hX, sub_zero, zero_add]

/-- Along a vertical field it is the given covariant derivative of the fibres. -/
theorem alongField_vertical (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g)
    (X s : LinearMap.range v) : alongField hv c X s = c.along X s := by
  have h0 : v (X : Derivation k A A) = X := congrArg Subtype.val (vert_coe hv X)
  rw [alongField_apply, vert_coe hv, h0, sub_self, zero_lie, map_zero, add_zero]

/-- **The metric is preserved** if it is preserved by a set `B` that spans the horizontal fields. -/
def verticalConnection (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g)
    (B : Set (Derivation k A A)) (hB : Submodule.span A B = LinearMap.ker v)
    (hg : ∀ X ∈ B, ∀ s t : LinearMap.range v, X (g s t) =
      g (vert v ⁅X, (s : Derivation k A A)⁆) t + g s (vert v ⁅X, (t : Derivation k A A)⁆)) :
    MetricConnection k g where
  along := alongField hv c
  along_add := alongField_add hv c
  along_smul := alongField_smul hv c
  compatible := by
    -- the fields along which `g` is preserved form a submodule
    have hadd : ∀ X Y, (alongField hv c X).IsCompatible g → (alongField hv c Y).IsCompatible g →
        (alongField hv c (X + Y)).IsCompatible g := fun X Y hX hY s t => by
      rw [Derivation.add_apply, hX s t, hY s t, alongField_add, alongField_add]
      simp only [map_add, LinearMap.add_apply]; abel
    have hH : ∀ X ∈ LinearMap.ker v, (alongField hv c X).IsCompatible g := fun X hX => by
      rw [← hB] at hX
      induction hX using Submodule.span_induction with
      | mem X hX =>
        have h0 : v X = 0 := by
          have : X ∈ LinearMap.ker v := hB ▸ Submodule.subset_span hX
          exact this
        intro s t
        rw [alongField_horizontal hv c h0, alongField_horizontal hv c h0, hg X hX]
      | zero =>
        intro s t
        have hz : ∀ s, alongField hv c 0 s = 0 := alongField_zero hv c
        rw [hz, hz]; simp
      | add X Y _ _ hX hY => exact hadd X Y hX hY
      | smul a X _ hX =>
        intro s t
        rw [Derivation.smul_apply, hX s t, alongField_smul, alongField_smul]
        simp only [map_smul, LinearMap.smul_apply, smul_eq_mul, mul_add]
    intro X
    have hV : (alongField hv c (v X)).IsCompatible g := fun s t => by
      have := c.compatible (vert v X) s t
      rw [show alongField hv c (v X) s = _ from alongField_vertical hv c (vert v X) s,
        show alongField hv c (v X) t = _ from alongField_vertical hv c (vert v X) t]
      exact this
    have h := hadd (v X) (X - v X) hV (hH _ (by
      show v (X - v X) = 0
      rw [map_sub, hv, sub_self]))
    rwa [add_sub_cancel] at h

/-- **The vertical connection exists and is unique.** The uniqueness is among all covariant
derivatives on `V`, not only among those that preserve `g`. -/
theorem existsUnique_verticalConnection (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g)
    (B : Set (Derivation k A A)) (hB : Submodule.span A B = LinearMap.ker v)
    (hg : ∀ X ∈ B, ∀ s t : LinearMap.range v, X (g s t) =
      g (vert v ⁅X, (s : Derivation k A A)⁆) t + g s (vert v ⁅X, (t : Derivation k A A)⁆)) :
    ∃ d : MetricConnection k g,
      ((∀ X s : LinearMap.range v, d.along X s = c.along X s) ∧
        ∀ X ∈ B, ∀ s : LinearMap.range v, d.along X s = vert v ⁅X, (s : Derivation k A A)⁆) ∧
      ∀ d' : ∀ X : Derivation k A A, DerivConnection X (LinearMap.range v),
        (∀ X Y s, d' (X + Y) s = d' X s + d' Y s) → (∀ (a : A) X s, d' (a • X) s = a • d' X s) →
        (∀ X s : LinearMap.range v, d' X s = c.along X s) →
        (∀ X ∈ B, ∀ s : LinearMap.range v, d' X s = vert v ⁅X, (s : Derivation k A A)⁆) →
        ∀ X s, d' X s = d.along X s := by
  have hB0 : ∀ X ∈ B, v X = 0 := fun X hX => by
    have : X ∈ LinearMap.ker v := hB ▸ Submodule.subset_span hX
    exact this
  refine ⟨verticalConnection hv c B hB hg, ⟨alongField_vertical hv c, fun X hX s =>
    alongField_horizontal hv c (hB0 X hX) s⟩, fun d hadd hsmul hdV hdB X s => ?_⟩
  show d X s = alongField hv c X s
  have hH : ∀ X ∈ LinearMap.ker v, d X s = alongField hv c X s := fun X hX => by
    rw [← hB] at hX
    induction hX using Submodule.span_induction with
    | mem X hX => rw [hdB X hX, alongField_horizontal hv c (hB0 X hX)]
    | zero =>
      have h1 := hsmul 0 0 s
      rw [zero_smul, zero_smul] at h1
      rw [h1, alongField_zero]
    | add X Y _ _ hX hY => rw [hadd, alongField_add, hX, hY]
    | smul a X _ hX => rw [hsmul, alongField_smul, hX]
  have hsplit : v X + (X - v X) = X := add_sub_cancel _ _
  rw [← hsplit, hadd, alongField_add]
  congr 1
  · exact (hdV (vert v X) s).trans (alongField_vertical hv c (vert v X) s).symm
  · refine hH _ ?_
    show v (X - v X) = 0
    rw [map_sub, hv, sub_self]

/-! ## First jets -/

/-- **First jets of sections.** Let `π : L → Q` have kernel the vertical fields, and let `lift` be the
horizontal lift. A jet is a linear map `σ : Q → L` with `π ∘ σ = id`. Its vertical part `v ∘ σ`
determines it, and every linear map `Q → V` occurs. -/
def jetEquiv {Q : Type*} [AddCommGroup Q] [Module A Q] (hv : ∀ X, v (v X) = v X)
    (π : Derivation k A A →ₗ[A] Q) (hπ : LinearMap.ker π = LinearMap.range v)
    (lift : Q →ₗ[A] Derivation k A A) (hl : ∀ y, π (lift y) = y) (hvl : ∀ y, v (lift y) = 0) :
    {σ : Q →ₗ[A] Derivation k A A // ∀ y, π (σ y) = y} ≃ (Q →ₗ[A] LinearMap.range v) where
  toFun σ := (vert v).comp σ.1
  invFun φ := ⟨lift + (LinearMap.range v).subtype.comp φ, fun y => by
    have : π (φ y : Derivation k A A) = 0 := by
      have h : (φ y : Derivation k A A) ∈ LinearMap.ker π := by rw [hπ]; exact (φ y).2
      exact h
    show π (lift y + (φ y : Derivation k A A)) = y
    rw [map_add, hl, this, add_zero]⟩
  left_inv σ := Subtype.ext (LinearMap.ext fun y => by
    show lift y + v (σ.1 y) = σ.1 y
    have h : σ.1 y - lift y ∈ LinearMap.range v := by
      rw [← hπ, LinearMap.mem_ker, map_sub, σ.2, hl, sub_self]
    obtain ⟨Z, hZ⟩ := h
    have h1 : v (σ.1 y) = σ.1 y - lift y := by
      have h2 : v (σ.1 y - lift y) = σ.1 y - lift y := by rw [← hZ, hv]
      rwa [map_sub, hvl, sub_zero] at h2
    rw [h1, add_sub_cancel])
  right_inv φ := LinearMap.ext fun y => by
    show vert v (lift y + (φ y : Derivation k A A)) = φ y
    rw [map_add, vert_coe hv, show vert v (lift y) = 0 from Subtype.ext (hvl y), zero_add]

/-- **The connection on first jets.** With a metric connection `cT` on the covectors `T` of the
base, `T ⊗ V` has exactly one connection on its orthonormal frames with covariant derivative
`∇^T ⊗ 1 + 1 ⊗ ∇^V`, where `∇^V` is the vertical connection. -/
theorem vertical_jet_frameConnection {T : Type*} [AddCommGroup T] [Module A T]
    {h : LinearMap.BilinForm A T} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g)
    (B : Set (Derivation k A A)) (hB : Submodule.span A B = LinearMap.ker v)
    (hg : ∀ X ∈ B, ∀ s t : LinearMap.range v, X (g s t) =
      g (vert v ⁅X, (s : Derivation k A A)⁆) t + g s (vert v ⁅X, (t : Derivation k A A)⁆))
    (cT : MetricConnection k h) (b : OrthoFrame ι g) (t : OrthoFrame κ h) :
    ∃! w : FrameConnection k (κ × ι) (tensorForm h g),
      ∀ X s, (w.toMetric (t.tensor b)).along X s =
        DerivConnection.tensor (cT.along X) (alongField hv c X) s := by
  let e := metricConnectionEquiv (k := k) (t.tensor b)
  let d := cT.tensor (verticalConnection hv c B hB hg)
  refine ⟨e d, fun X s => ?_, fun w hw => ?_⟩
  · exact congrArg (fun c : MetricConnection k (tensorForm h g) => c.along X s) (e.symm_apply_apply d)
  · exact (e.symm_apply_eq).1 (MetricConnection.ext' hw)

/-- **The connection on the first jets of a fibre bundle.** Let `g` be a metric on the vertical fields
with a metric covariant derivative `c` along the fibres, and let a set `B` that spans the horizontal
fields preserve `g`. Then:

1. first jets are the linear maps `Q → V`, by their vertical part;
2. exactly one covariant derivative on `V` extends `c` and is `v[X, s]` along the fields of `B`, and it
   preserves `g`;
3. with a metric connection on the covectors `T` of the base it gives exactly one connection on the
   orthonormal frames of `T ⊗ V`;
4. the dimension `r (r - 1) / 2` of an orthogonal group is never `2`, so the frames of rank `r`
   never have the dimension of a projective line. -/
theorem fibre_jet_connection {Q T : Type*} [AddCommGroup Q] [Module A Q] [AddCommGroup T]
    [Module A T] {h : LinearMap.BilinForm A T} {ι κ : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (hv : ∀ X, v (v X) = v X) (c : FibreConnection v g)
    (π : Derivation k A A →ₗ[A] Q) (hπ : LinearMap.ker π = LinearMap.range v)
    (lift : Q →ₗ[A] Derivation k A A) (hl : ∀ y, π (lift y) = y) (hvl : ∀ y, v (lift y) = 0)
    (B : Set (Derivation k A A)) (hB : Submodule.span A B = LinearMap.ker v)
    (hg : ∀ X ∈ B, ∀ s t : LinearMap.range v, X (g s t) =
      g (vert v ⁅X, (s : Derivation k A A)⁆) t + g s (vert v ⁅X, (t : Derivation k A A)⁆))
    (cT : MetricConnection k h) (b : OrthoFrame ι g) (t : OrthoFrame κ h) :
    (Function.Bijective fun σ : {σ : Q →ₗ[A] Derivation k A A // ∀ y, π (σ y) = y} =>
      (vert v).comp σ.1) ∧
    (∃ d : MetricConnection k g,
      ((∀ X s : LinearMap.range v, d.along X s = c.along X s) ∧
        ∀ X ∈ B, ∀ s : LinearMap.range v, d.along X s = vert v ⁅X, (s : Derivation k A A)⁆) ∧
      ∀ d' : ∀ X : Derivation k A A, DerivConnection X (LinearMap.range v),
        (∀ X Y s, d' (X + Y) s = d' X s + d' Y s) → (∀ (a : A) X s, d' (a • X) s = a • d' X s) →
        (∀ X s : LinearMap.range v, d' X s = c.along X s) →
        (∀ X ∈ B, ∀ s : LinearMap.range v, d' X s = vert v ⁅X, (s : Derivation k A A)⁆) →
        ∀ X s, d' X s = d.along X s) ∧
    (∃! w : FrameConnection k (κ × ι) (tensorForm h g),
      ∀ X s, (w.toMetric (t.tensor b)).along X s =
        DerivConnection.tensor (cT.along X) (alongField hv c X) s) ∧
    ∀ r : ℕ, r * (r - 1) / 2 ≠ 2 := by
  refine ⟨(jetEquiv hv π hπ lift hl hvl).bijective, existsUnique_verticalConnection hv c B hB hg,
    vertical_jet_frameConnection hv c B hB hg cT b t, fun r hr => ?_⟩
  rcases Nat.lt_or_ge r 3 with h3 | h3
  · interval_cases r <;> simp at hr
  · have : 3 * 2 ≤ r * (r - 1) := Nat.mul_le_mul h3 (by omega)
    omega

end MathlibExt.VerticalConnection
