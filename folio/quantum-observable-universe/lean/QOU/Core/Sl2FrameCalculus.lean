import QOU.Core.BeltramiSteadyEuler
import MathlibExt.KoszulTransfer
import Mathlib.RingTheory.Derivation.Basic

/-!
# Vector calculus on a three-manifold with an `sl₂` frame

`QOU.Core.BeltramiSteadyEuler` computes the operators of the left-invariant metric
`diag(1, 1, s²)` in the Lie algebra `sl₂`. This file shows that these are the operators of the
manifold. Let `A` be the ring of functions on a three-manifold with vector fields `X, Y, V`
that form a frame and have the brackets of `sl₂` (`Sl2Frame`), for example a quotient
`Γ\PSL₂(ℝ)`. A vector field is then `a X + b Y + c V` with `a, b, c ∈ A`, that is an element of
`L3 A`, and the metric makes `X, Y, V/s` orthonormal. Everything is algebra over a commutative ring
`A` in which `s` and `2` are units and the frame kills `s`.

* `dir_lie`: `lie u v` is the commutator of `u` and `v` as derivations of `A`.
* `conn_isLeviCivita`, `conn_unique`: `conn` is torsion-free and metric, and nothing else is.
* `curvF_eq`: the curvature is a tensor, given by the formula of the Lie algebra.
* `weitzenbock`: `∇*∇ z + Ric z = curl curl z − grad div z` for every field `z`.
* `codiff_dFlat`: `δ d (z♭) = (curl curl z)♭`, so `hodgeF` is the Hodge Laplacian `δd + dδ`.
* `divDef_eq`, `divDef_eq_of_divF_eq_zero`: `2 div Def z = −(Δ_H z − 2 Ric z)` if `div z = 0`.
* `operators_of_const`: on fields with constant coefficients every operator is the one of the Lie
  algebra.
* `fibre_rotation`: `V` is Killing, and its curl, Ricci and rough Laplacian on the manifold.
* `nsResidual_V`: the flows `a V` solve the Navier–Stokes equations for the three viscous operators.

The coefficients in the `linear_combination` steps were computed by reducing modulo
`s · s⁻¹ = 1` and `2 · 2⁻¹ = 1`.
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler

open L3

/-- Three derivations `X, Y, V` of a commutative ring `A` of functions, with the brackets
`[X, Y] = V`, `[X, V] = Y`, `[Y, V] = −X` of `sl₂`. -/
structure Sl2Frame (A : Type*) [CommRing A] where
  X : Derivation ℤ A A
  Y : Derivation ℤ A A
  V : Derivation ℤ A A
  XY : ∀ f, X (Y f) - Y (X f) = V f
  XV : ∀ f, X (V f) - V (X f) = Y f
  YV : ∀ f, Y (V f) - V (Y f) = -X f

namespace Sl2Frame

variable {A : Type*} [CommRing A] (F : Sl2Frame A)

/-- `f` is killed by the three fields. -/
def IsConst (f : A) : Prop := F.X f = 0 ∧ F.Y f = 0 ∧ F.V f = 0

variable {F} in
theorem IsConst.ringInverse {f : A} (h : F.IsConst f) (hf : IsUnit f) :
    F.IsConst (Ring.inverse f) := by
  have e := Ring.mul_inverse_cancel f hf
  have key : ∀ D : Derivation ℤ A A, D f = 0 → D (Ring.inverse f) = 0 := fun D hD => by
    have := congrArg D e
    rw [D.leibniz, hD, smul_zero, add_zero, D.map_one_eq_zero, smul_eq_mul] at this
    exact hf.mul_left_cancel (by rw [this, mul_zero])
  exact ⟨key _ h.1, key _ h.2.1, key _ h.2.2⟩

theorem isConst_ofNat (n : ℕ) [n.AtLeastTwo] : F.IsConst (OfNat.ofNat n : A) := by
  refine ⟨?_, ?_, ?_⟩ <;> exact Derivation.map_natCast _ n

/-- The derivative of the function `f` along the field `u = u.a X + u.b Y + u.c V`. -/
def dir (u : L3 A) (f : A) : A := u.a * F.X f + u.b * F.Y f + u.c * F.V f

/-- The coefficientwise derivative of a field. -/
def dirF (u v : L3 A) : L3 A := ⟨F.dir u v.a, F.dir u v.b, F.dir u v.c⟩

/-- The Lie bracket of vector fields. -/
def lie (u v : L3 A) : L3 A := add (sub (F.dirF u v) (F.dirF v u)) (br u v)

variable (s : A)

/-- The Levi-Civita connection. -/
noncomputable def conn (u v : L3 A) : L3 A := add (F.dirF u v) (nab s u v)

/-- `lie u v` is the commutator of `u` and `v` as derivations. -/
theorem dir_lie (u v : L3 A) (f : A) :
    F.dir (F.lie u v) f = F.dir u (F.dir v f) - F.dir v (F.dir u f) := by
  have h1 := F.XY f; have h2 := F.XV f; have h3 := F.YV f
  simp only [dir, lie, dirF, br, add, sub, map_add, Derivation.leibniz, smul_eq_mul]
  linear_combination (-(u.a*v.b-u.b*v.a))*h1 - (u.a*v.c-u.c*v.a)*h2 - (u.b*v.c-u.c*v.b)*h3

variable {s}

theorem conn_torsion_free (hs : IsUnit s) (h2 : IsUnit (2 : A)) (u v : L3 A) :
    sub (F.conn s u v) (F.conn s v u) = F.lie u v := by
  have h := nab_torsion_free hs h2 u v
  have ha := congrArg L3.a h; have hb := congrArg L3.b h; have hc := congrArg L3.c h
  ext <;> simp only [conn, lie, add, sub] at ha hb hc ⊢
  · linear_combination ha
  · linear_combination hb
  · linear_combination hc

theorem conn_metric (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) (u v w : L3 A) :
    F.dir u (g s v w) = g s (F.conn s u v) w + g s v (F.conn s u w) := by
  have h := nab_metric hs h2 u v w
  obtain ⟨h1, h3, h4⟩ := hc
  simp only [g, conn, add, dirF, dir, map_add, Derivation.leibniz, Derivation.leibniz_pow,
    smul_eq_mul, h1, h3, h4, nsmul_eq_mul, mul_zero] at h ⊢
  linear_combination -h

variable (s)

/-- Curvature. -/
noncomputable def curvF (u v w : L3 A) : L3 A :=
  sub (sub (F.conn s u (F.conn s v w)) (F.conn s v (F.conn s u w))) (F.conn s (F.lie u v) w)

/-- Ricci operator. -/
noncomputable def ricF (z : L3 A) : L3 A :=
  add (add (F.curvF s z eX eX) (F.curvF s z eY eY)) (F.curvF s z (e3 s) (e3 s))

/-- Rough Laplacian `∇*∇`. -/
noncomputable def roughF (z : L3 A) : L3 A :=
  smul (-1) (add (add
    (sub (F.conn s eX (F.conn s eX z)) (F.conn s (F.conn s eX eX) z))
    (sub (F.conn s eY (F.conn s eY z)) (F.conn s (F.conn s eY eY) z)))
    (sub (F.conn s (e3 s) (F.conn s (e3 s) z)) (F.conn s (F.conn s (e3 s) (e3 s)) z)))

/-- The two-form `d(z♭)`. -/
def dFlat (z u v : L3 A) : A :=
  F.dir u (g s z v) - F.dir v (g s z u) - g s z (F.lie u v)

/-- `curl z`, with `(curl z)♭ = ⋆ d(z♭)`. -/
noncomputable def curlF (z : L3 A) : L3 A :=
  ⟨F.dFlat s z eY (e3 s), F.dFlat s z (e3 s) eX, F.dFlat s z eX eY * Ring.inverse s⟩

/-- Divergence. -/
noncomputable def divF (z : L3 A) : A :=
  g s (F.conn s eX z) eX + g s (F.conn s eY z) eY + g s (F.conn s (e3 s) z) (e3 s)

/-- Gradient. -/
noncomputable def gradF (f : A) : L3 A := ⟨F.X f, F.Y f, Ring.inverse s ^ 2 * F.V f⟩

variable {s}

theorem divF_eq (hs : IsUnit s) (h2 : IsUnit (2 : A)) (z : L3 A) :
    F.divF s z = F.X z.a + F.Y z.b + F.V z.c := by
  have es := Ring.mul_inverse_cancel s hs
  simp only [divF, conn, dirF, dir, nab_eq hs h2, g, add, eX, eY, e3]
  linear_combination (F.V z.c) * (s * Ring.inverse s + 1) * es

theorem g_gradF (hs : IsUnit s) (f : A) (u : L3 A) : g s (F.gradF s f) u = F.dir u f := by
  have es := Ring.mul_inverse_cancel s hs
  simp only [g, gradF, dir]
  linear_combination (F.V f * u.c) * (s * Ring.inverse s + 1) * es

/-- **Curvature is a tensor**: it is given by the formula of the Lie algebra on all fields. -/
theorem curvF_eq (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) (u v w : L3 A) :
    F.curvF s u v w = curv s u v w := by
  have ch := (F.isConst_ofNat 2).ringInverse h2
  have h1 := F.XY; have h3 := F.XV; have h4 := F.YV
  obtain ⟨c1, c2, c3⟩ := hc
  obtain ⟨d1, d2, d3⟩ := ch
  have e2 := Ring.mul_inverse_cancel (2 : A) h2
  ext <;> simp only [curvF, curv, conn, lie, dirF, dir, nab_eq hs h2, br, add, sub, map_add, map_sub,
    map_neg, Derivation.leibniz, Derivation.leibniz_pow, smul_eq_mul, nsmul_eq_mul, c1, c2, c3,
    d1, d2, d3, mul_zero, zero_add]
  · linear_combination (u.a*v.b-u.b*v.a)*h1 w.a + (u.a*v.c-u.c*v.a)*h3 w.a + (u.b*v.c-u.c*v.b)*h4 w.a
  · linear_combination (u.a*v.b-u.b*v.a)*h1 w.b + (u.a*v.c-u.c*v.a)*h3 w.b + (u.b*v.c-u.c*v.b)*h4 w.b
  · linear_combination (u.a*v.b-u.b*v.a)*h1 w.c + (u.a*v.c-u.c*v.a)*h3 w.c + (u.b*v.c-u.c*v.b)*h4 w.c

theorem ricF_eq (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) (z : L3 A) :
    F.ricF s z = ric s z := by simp only [ricF, ric, F.curvF_eq hc hs h2]

/-- The Hodge Laplacian on vector fields, `curl curl − grad div`. -/
noncomputable def hodgeF (z : L3 A) : L3 A := sub (F.curlF s (F.curlF s z)) (F.gradF s (F.divF s z))

/-- **Weitzenböck formula**, for all fields: `∇*∇ z + Ric z = curl curl z − grad div z`. -/
theorem weitzenbock (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) (z : L3 A) :
    add (F.roughF s z) (F.ricF s z) = F.hodgeF (s := s) z := by
  have ch := (F.isConst_ofNat 2).ringInverse h2
  have ci := hc.ringInverse hs
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : A) h2
  obtain ⟨c1, c2, c3⟩ := hc
  obtain ⟨d1, d2, d3⟩ := ch
  obtain ⟨i1, i2, i3⟩ := ci
  have a1 := F.XY z.a; have a2 := F.XV z.a; have a3 := F.YV z.a
  have b1 := F.XY z.b; have b2 := F.XV z.b; have b3 := F.YV z.b
  have g1 := F.XY z.c; have g2 := F.XV z.c; have g3 := F.YV z.c
  rw [F.ricF_eq ⟨c1, c2, c3⟩ hs h2]
  simp only [hodgeF, F.divF_eq hs h2]
  ext <;> simp only [roughF, ric, curv, curlF, gradF, dFlat, g, conn, lie, dirF, dir, nab_eq hs h2, br, add,
    sub, smul, eX, eY, e3, map_add, map_sub, map_neg, map_zero, Derivation.map_one_eq_zero,
    Derivation.leibniz, Derivation.leibniz_pow, smul_eq_mul, nsmul_eq_mul, c1, c2, c3, d1, d2, d3, i1, i2, i3,
    mul_zero, zero_mul, one_mul, mul_one, add_zero, zero_add, sub_zero, zero_sub, neg_zero] <;>
  generalize Ring.inverse s = t at * <;> generalize Ring.inverse (2 : A) = h at *
  · linear_combination (s^2*t^2)*g2 + (s^2*t^2)*b1 + ((s*t + 1)*(-2*F.V z.b*h + F.V z.b - F.X (F.V z.c) - F.X (F.Y z.b) + F.Y (F.Y z.a) + F.Y z.c*s^2 + 2*h^2*s^2*z.a + 2*h*z.a))*es + (-F.V z.b - F.Y z.c*s^2 + h*s^2*z.a + z.a)*e2
  · linear_combination (s^2*t^2)*g3 + (-1)*a1 + ((s*t + 1)*(2*F.V z.a*h + F.X (F.X z.b) - F.X (F.Y z.a) - F.X z.c*s^2 - F.Y (F.V z.c) + 2*h^2*s^2*z.b + 2*h*z.b))*es + (F.V z.a + F.X z.c*s^2 + h*s^2*z.b + z.b)*e2
  · linear_combination (-t^2)*a2 + (-t^2)*b3 + (-(s*t + 1)*(-F.X (F.X z.c) - F.X z.b - F.Y (F.Y z.c) + F.Y z.a + s^2*z.c))*es + (-F.X z.b + F.Y z.a + 2*h*s^2*z.c + s^2*z.c)*e2

/-- The codifferential of a two-form `β`: `(δβ)(w) = −Σᵢ (∇_{eᵢ} β)(eᵢ, w)`. -/
noncomputable def codiff (s : A) (β : L3 A → L3 A → A) (w : L3 A) : A :=
  -((F.dir eX (β eX w) - β (F.conn s eX eX) w - β eX (F.conn s eX w))
    + (F.dir eY (β eY w) - β (F.conn s eY eY) w - β eY (F.conn s eY w))
    + (F.dir (e3 s) (β (e3 s) w) - β (F.conn s (e3 s) (e3 s)) w - β (e3 s) (F.conn s (e3 s) w)))

/-- `δ d (z♭) = (curl curl z)♭`. -/
theorem codiff_dFlat (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) (z w : L3 A) :
    F.codiff s (F.dFlat s z) w = g s (F.curlF s (F.curlF s z)) w := by
  have ch := (F.isConst_ofNat 2).ringInverse h2
  have ci := hc.ringInverse hs
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : A) h2
  obtain ⟨c1, c2, c3⟩ := hc
  obtain ⟨d1, d2, d3⟩ := ch
  obtain ⟨i1, i2, i3⟩ := ci
  have a1 := F.XY z.a; have a2 := F.XV z.a; have a3 := F.YV z.a
  have b1 := F.XY z.b; have b2 := F.XV z.b; have b3 := F.YV z.b
  have g1 := F.XY z.c; have g2 := F.XV z.c; have g3 := F.YV z.c
  simp only [codiff, curlF, dFlat, g, conn, lie, dirF, dir, nab_eq hs h2, br, add,
    sub, smul, eX, eY, e3, map_add, map_sub, map_neg, map_zero, Derivation.map_one_eq_zero,
    Derivation.leibniz, Derivation.leibniz_pow, smul_eq_mul, nsmul_eq_mul, c1, c2, c3, d1, d2, d3, i1, i2, i3,
    mul_zero, zero_mul, one_mul, mul_one, add_zero, zero_add, sub_zero, zero_sub, neg_zero]
  generalize Ring.inverse s = t at *; generalize Ring.inverse (2 : A) = h at *
  linear_combination (w.a*(s*t - 1)*(s*t + 1))*b1 + (-(s*t + 1)*(-F.V z.a*h*w.b + F.V z.b*h*w.a - F.V z.b*w.a + F.X (F.V z.a)*w.c - F.X (F.X z.b)*w.b - F.X (F.X z.c)*s^2*w.c + F.X (F.Y z.a)*w.b + F.X (F.Y z.b)*w.a - F.X z.b*s^2*w.c + F.X z.b*w.c + F.X z.c*h*s^2*w.b + F.X z.c*s^2*w.b + F.Y (F.V z.b)*w.c - F.Y (F.Y z.a)*w.a - F.Y (F.Y z.c)*s^2*w.c + F.Y z.a*s^2*w.c - F.Y z.a*w.c - F.Y z.c*h*s^2*w.a - F.Y z.c*s^2*w.a - h*w.a*z.a - h*w.b*z.b + s^4*w.c*z.c))*es + (s^2*w.c*(-F.X z.b + F.Y z.a + s^2*z.c))*e2

/-- The divergence of the deformation tensor, doubled:
`(2 div Def z)(w) = Σᵢ (∇_{eᵢ} S)(eᵢ, w)` with `S(u, v) = g(∇ᵤ z, v) + g(∇ᵥ z, u)`. -/
noncomputable def divDef (s : A) (z w : L3 A) : A :=
  -F.codiff s (fun u v => g s (F.conn s u z) v + g s (F.conn s v z) u) w

/-- **The deformation operator**, on all fields:
`2 div Def z = −(∇*∇ z − Ric z) + grad div z`. -/
theorem divDef_eq (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) (z w : L3 A) :
    F.divDef s z w = F.dir w (F.divF s z) + g s (F.ricF s z) w - g s (F.roughF s z) w := by
  have ch := (F.isConst_ofNat 2).ringInverse h2
  have ci := hc.ringInverse hs
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : A) h2
  obtain ⟨c1, c2, c3⟩ := hc
  obtain ⟨d1, d2, d3⟩ := ch
  obtain ⟨i1, i2, i3⟩ := ci
  have a1 := F.XY z.a; have a2 := F.XV z.a; have a3 := F.YV z.a
  have b1 := F.XY z.b; have b2 := F.XV z.b; have b3 := F.YV z.b
  have g1 := F.XY z.c; have g2 := F.XV z.c; have g3 := F.YV z.c
  rw [F.ricF_eq ⟨c1, c2, c3⟩ hs h2, F.divF_eq hs h2]
  simp only [divDef, codiff, roughF, ric, curv, g, conn, dirF, dir, nab_eq hs h2, br, add,
    sub, smul, eX, eY, e3, map_add, map_sub, map_neg, map_zero, Derivation.map_one_eq_zero,
    Derivation.leibniz, Derivation.leibniz_pow, smul_eq_mul, nsmul_eq_mul, c1, c2, c3, d1, d2, d3, i1, i2, i3,
    mul_zero, zero_mul, one_mul, mul_one, add_zero, zero_add, sub_zero, zero_sub, neg_zero]
  generalize Ring.inverse s = t at *; generalize Ring.inverse (2 : A) = h at *
  linear_combination (w.c)*a2 + (-s^2*t^2*w.a)*g2 + (w.c)*b3 + (-s^2*t^2*w.b)*g3 + (w.b)*a1 + (-w.a)*b1 + (-(s*t + 1)*(-F.V (F.V z.c)*w.c + F.V z.a*h*w.b - F.V z.b*h*w.a - F.X (F.V z.c)*w.a + F.X z.c*h*s^2*w.b - F.Y (F.V z.c)*w.b - F.Y z.c*h*s^2*w.a + 2*h^2*s^2*w.a*z.a + 2*h^2*s^2*w.b*z.b + h*w.a*z.a + h*w.b*z.b))*es + (-F.V z.a*w.b + F.V z.b*w.a - h*s^2*w.a*z.a - h*s^2*w.b*z.b - w.a*z.a - w.b*z.b)*e2

/-- If `div z = 0` then `2 div Def z = −(Δ_H z − 2 Ric z)`. -/
theorem divDef_eq_of_divF_eq_zero (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A))
    {z : L3 A} (hz : F.divF s z = 0) (w : L3 A) :
    F.divDef s z w = -(g s (F.hodgeF (s := s) z) w - 2 * g s (F.ricF s z) w) := by
  rw [F.divDef_eq hc hs h2, hz, ← F.weitzenbock hc hs h2]
  simp only [dir, map_zero, g, add]
  ring

/-! ### Uniqueness of the connection -/

instance instAddCommGroupL3 : AddCommGroup (L3 A) where
  add := L3.add
  zero := ⟨0, 0, 0⟩
  neg u := ⟨-u.a, -u.b, -u.c⟩
  add_assoc _ _ _ := by ext <;> exact add_assoc _ _ _
  zero_add _ := by ext <;> exact zero_add _
  add_zero _ := by ext <;> exact add_zero _
  neg_add_cancel _ := by ext <;> exact neg_add_cancel _
  add_comm _ _ := by ext <;> exact add_comm _ _
  sub := L3.sub
  sub_eq_add_neg _ _ := by ext <;> exact sub_eq_add_neg _ _
  nsmul := @nsmulRec _ ⟨⟨0, 0, 0⟩⟩ ⟨L3.add⟩
  zsmul := @zsmulRec _ ⟨⟨0, 0, 0⟩⟩ ⟨L3.add⟩ ⟨fun u => ⟨-u.a, -u.b, -u.c⟩⟩
    (@nsmulRec _ ⟨⟨0, 0, 0⟩⟩ ⟨L3.add⟩)

/-- The metric as a biadditive map. -/
def gHom (s : A) : L3 A →+ L3 A →+ A :=
  AddMonoidHom.mk' (fun u => AddMonoidHom.mk' (g s u) fun v w => by
      change g s u (add v w) = _; simp only [g, add]; ring) fun u v => by
    ext w; change g s (add u v) w = g s u w + g s v w; simp only [g, add]; ring

/-- `conn` is torsion-free and metric. -/
theorem conn_isLeviCivita (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) :
    MathlibExt.Koszul.IsLeviCivita F.lie F.dir (gHom s) (F.conn s) :=
  ⟨F.conn_torsion_free hs h2, F.conn_metric hc hs h2⟩

/-- **`conn` is the only torsion-free metric connection.** No linearity is assumed. -/
theorem conn_unique (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) {nabla : L3 A → L3 A → L3 A}
    (h : MathlibExt.Koszul.IsLeviCivita F.lie F.dir (gHom s) nabla) : nabla = F.conn s := by
  refine MathlibExt.Koszul.leviCivita_unique h2 (fun u v => ?_) (fun x hx => ?_) h
    (F.conn_isLeviCivita hc hs h2)
  · change g s u v = g s v u; simp only [g]; ring
  · have ha : g s x eX = 0 := hx eX
    have hb : g s x eY = 0 := hx eY
    have hv : g s x eV = 0 := hx eV
    simp only [g, eX, eY, eV, mul_one, mul_zero, add_zero, zero_add] at ha hb hv
    change x = ⟨0, 0, 0⟩
    exact L3.ext ha hb ((hs.pow 2).mul_left_cancel (hv.trans (mul_zero _).symm))

/-! ### Fields with constant coefficients -/

/-- The coefficients of `z` are killed by the frame: `z` is a left-invariant field. -/
def IsConstField (z : L3 A) : Prop := F.IsConst z.a ∧ F.IsConst z.b ∧ F.IsConst z.c

variable {F} in
theorem IsConst.dir {f : A} (h : F.IsConst f) (u : L3 A) : F.dir u f = 0 := by
  simp only [Sl2Frame.dir, h.1, h.2.1, h.2.2, mul_zero, add_zero]

variable {F} in
theorem IsConst.add {f h : A} (hf : F.IsConst f) (hh : F.IsConst h) : F.IsConst (f + h) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [map_add, hf.1, hf.2.1, hf.2.2, hh.1, hh.2.1, hh.2.2, add_zero]

variable {F} in
theorem IsConst.neg {f : A} (hf : F.IsConst f) : F.IsConst (-f) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [map_neg, hf.1, hf.2.1, hf.2.2, neg_zero]

variable {F} in
theorem IsConst.mul {f h : A} (hf : F.IsConst f) (hh : F.IsConst h) : F.IsConst (f * h) := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [Derivation.leibniz, hf.1, hf.2.1, hf.2.2, hh.1, hh.2.1, hh.2.2, smul_zero, add_zero]

theorem isConst_zero : F.IsConst (0 : A) := ⟨map_zero _, map_zero _, map_zero _⟩

theorem isConst_one : F.IsConst (1 : A) :=
  ⟨Derivation.map_one_eq_zero _, Derivation.map_one_eq_zero _, Derivation.map_one_eq_zero _⟩

/-- **On left-invariant fields the operators are those of the Lie algebra**: bracket, connection,
curvature, Ricci operator, rough Laplacian, curl. The divergence is zero, and the Hodge Laplacian
is `curl curl`. -/
theorem operators_of_const (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) {z : L3 A}
    (hz : F.IsConstField z) :
    (∀ u, F.IsConstField u → F.lie u z = br u z) ∧ (∀ u, F.conn s u z = nab s u z) ∧
      (∀ u v, F.curvF s u v z = curv s u v z) ∧ F.ricF s z = ric s z ∧
      F.roughF s z = rough s z ∧ F.curlF s z = curl s z ∧ F.divF s z = 0 ∧
      F.hodgeF (s := s) z = curl s (curl s z) := by
  have ci := hc.ringInverse hs
  have ch := (F.isConst_ofNat 2).ringInverse h2
  have z0 := F.isConst_zero
  have z1 := F.isConst_one
  have hconn : ∀ u v, F.IsConstField v → F.conn s u v = nab s u v := fun u v hv => by
    ext <;> simp only [conn, add, dirF, hv.1.dir, hv.2.1.dir, hv.2.2.dir, zero_add]
  have cX : F.IsConstField eX := ⟨z1, z0, z0⟩
  have cY : F.IsConstField eY := ⟨z0, z1, z0⟩
  have c3 : F.IsConstField (e3 s) := ⟨z0, z0, ci⟩
  have hs2 : F.IsConst (s ^ 2) := by rw [pow_two]; exact hc.mul hc
  have cg : ∀ u v, F.IsConstField u → F.IsConstField v → F.IsConst (g s u v) := fun u v hu hv =>
    ((hu.1.mul hv.1).add (hu.2.1.mul hv.2.1)).add ((hs2.mul hu.2.2).mul hv.2.2)
  have cbr : ∀ u v, F.IsConstField u → F.IsConstField v → F.IsConstField (br u v) :=
    fun u v hu hv => by
      refine ⟨?_, ?_, ?_⟩ <;> simp only [br, sub_eq_add_neg]
      · exact ((hu.2.1.mul hv.2.2).add (hu.2.2.mul hv.2.1).neg).neg
      · exact (hu.1.mul hv.2.2).add (hu.2.2.mul hv.1).neg
      · exact (hu.1.mul hv.2.1).add (hu.2.1.mul hv.1).neg
  have cK : ∀ u v w, F.IsConstField u → F.IsConstField v → F.IsConstField w →
      F.IsConst (K s u v w) := fun u v w hu hv hw => by
    simp only [K, sub_eq_add_neg]
    exact (((cg _ _ (cbr _ _ hu hv) hw).add (cg _ _ (cbr _ _ hv hw) hu).neg).add
      (cg _ _ (cbr _ _ hw hu) hv)).mul ch
  have cV : F.IsConstField eV := ⟨z0, z0, z1⟩
  have cnab : ∀ u v, F.IsConstField u → F.IsConstField v → F.IsConstField (nab s u v) :=
    fun u v hu hv => ⟨cK _ _ _ hu hv cX, cK _ _ _ hu hv cY,
      (cK _ _ _ hu hv cV).mul (hs2.ringInverse (hs.pow 2))⟩
  have hlie : ∀ u v, F.IsConstField u → F.IsConstField v → F.lie u v = br u v := fun u v hu hv => by
    ext <;> simp only [lie, add, sub, dirF, hv.1.dir, hv.2.1.dir, hv.2.2.dir, hu.1.dir, hu.2.1.dir,
      hu.2.2.dir, sub_zero, zero_add]
  have hcurl : ∀ v, F.IsConstField v → F.curlF s v = curl s v := fun v hv => by
    ext <;> simp only [curlF, curl, dFlat, hlie _ _ cX cY, hlie _ _ cY c3, hlie _ _ c3 cX,
      (cg _ _ hv cX).dir, (cg _ _ hv cY).dir, (cg _ _ hv c3).dir, sub_zero, zero_sub]
  have ccurl : F.IsConstField (curl s z) :=
    ⟨(cg _ _ hz (cbr _ _ cY c3)).neg, (cg _ _ hz (cbr _ _ c3 cX)).neg,
      (cg _ _ hz (cbr _ _ cX cY)).neg.mul ci⟩
  have hdiv : F.divF s z = 0 := by
    rw [F.divF_eq hs h2, hz.1.1, hz.2.1.2.1, hz.2.2.2.2, add_zero, add_zero]
  refine ⟨fun u hu => hlie u z hu hz, fun u => hconn u z hz, fun u v => F.curvF_eq hc hs h2 u v z,
    F.ricF_eq hc hs h2 z, ?_, hcurl z hz, hdiv, ?_⟩
  · simp only [roughF, rough, hconn _ _ hz, hconn _ _ cX, hconn _ _ cY, hconn _ _ c3,
      hconn _ _ (cnab _ _ cX hz), hconn _ _ (cnab _ _ cY hz), hconn _ _ (cnab _ _ c3 hz)]
  · rw [hodgeF, hcurl z hz, hcurl _ ccurl, hdiv]
    ext <;> simp only [sub, gradF, map_zero, mul_zero, sub_zero]

/-! ### The fibre-rotation field -/

/-- **The field `V` on the manifold.** It is Killing (`g(∇ᵤ V, v) + g(u, ∇ᵥ V) = 0` for all fields),
divergence-free, `∇_V V = 0`, `curl V = −s V`, `curl (V/s) = −s (V/s)`, `curl curl V = s² V`,
`Ric V = (s²/2) V` and `∇*∇ V = (s²/2) V`. -/
theorem fibre_rotation (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) :
    (∀ u v, g s (F.conn s u eV) v + g s u (F.conn s v eV) = 0) ∧ F.divF s eV = 0 ∧
      F.conn s eV eV = ⟨0, 0, 0⟩ ∧ F.curlF s eV = smul (-s) eV ∧
      F.curlF s (e3 s) = smul (-s) (e3 s) ∧ F.curlF s (F.curlF s eV) = smul (s ^ 2) eV ∧
      F.ricF s eV = smul (s ^ 2 * Ring.inverse 2) eV ∧
      F.roughF s eV = smul (s ^ 2 * Ring.inverse 2) eV := by
  have z0 := F.isConst_zero
  have cV : F.IsConstField eV := ⟨z0, z0, F.isConst_one⟩
  have c3 : F.IsConstField (e3 s) := ⟨z0, z0, hc.ringInverse hs⟩
  have csV : F.IsConstField (smul (-s) eV) := by
    refine ⟨?_, ?_, ?_⟩ <;> simp only [smul, eV, mul_zero, mul_one]
    exacts [z0, z0, hc.neg]
  obtain ⟨-, h3, -, h4, h5, h6, h7, -⟩ := F.operators_of_const hc hs h2 cV
  have e6 := h6.trans (curl_V hs)
  have es := Ring.mul_inverse_cancel s hs
  refine ⟨fun u v => ?_, h7, (h3 _).trans (nab_VV hs h2), e6, ?_, ?_, h4.trans (ric_V hs h2),
    h5.trans (rough_V hs h2)⟩
  · rw [h3, h3, nab_eq hs h2, nab_eq hs h2]; simp only [g, eV]; ring
  · rw [(F.operators_of_const hc hs h2 c3).2.2.2.2.2.1]
    ext <;> simp only [curl, g, br, eX, eY, e3, smul]
    · ring
    · ring
    · linear_combination (-s * Ring.inverse s) * es
  · rw [e6, (F.operators_of_const hc hs h2 csV).2.2.2.2.2.1, ← curl_V hs, curl_curl_V hs]

/-- The three viscous operators: `2 div Def`, written as `−(Δ_H − 2 Ric)`; `−Δ_H`; `−∇*∇`. -/
noncomputable def viscous (s : A) : Fin 3 → L3 A → L3 A
  | 0 => fun z => smul (-1) (sub (F.hodgeF (s := s) z) (smul 2 (F.ricF s z)))
  | 1 => fun z => smul (-1) (F.hodgeF (s := s) z)
  | 2 => fun z => smul (-1) (F.roughF s z)

/-- The eigenvalues of the three operators on `V`: `0`, `−s²`, `−s²/2`. -/
noncomputable def viscousRate (s : A) : Fin 3 → A
  | 0 => 0
  | 1 => -s ^ 2
  | 2 => -(s ^ 2 * Ring.inverse 2)

/-- Navier–Stokes residual `∂ₜu + ∇ᵤu + grad p − ν L u`, given `u`, its rate `u'` and `p`. -/
noncomputable def nsResidual (s ν : A) (L : L3 A → L3 A) (u u' : L3 A) (p : A) : L3 A :=
  sub (add (add u' (F.conn s u u)) (F.gradF s p)) (smul ν (L u))

/-- **The fibre-rotation flow.** For constant functions `a, a', p, ν` with `a' = ν κ a`, where `κ` is
the eigenvalue of the viscous operator, `u = a V` with rate `a' V` and pressure `p` is
divergence-free and its Navier–Stokes residual is zero. -/
theorem nsResidual_V (hc : F.IsConst s) (hs : IsUnit s) (h2 : IsUnit (2 : A)) (i : Fin 3)
    {a a' p ν : A} (ha : F.IsConst a) (hp : F.IsConst p) (hr : a' = ν * viscousRate s i * a) :
    F.divF s (smul a eV) = 0 ∧
      F.nsResidual s ν (F.viscous s i) (smul a eV) (smul a' eV) p = ⟨0, 0, 0⟩ := by
  have es := Ring.mul_inverse_cancel s hs
  have e2 := Ring.mul_inverse_cancel (2 : A) h2
  have hz : F.IsConstField (smul a eV) := by
    refine ⟨?_, ?_, ?_⟩ <;> simp only [smul, eV, mul_zero, mul_one]
    exacts [F.isConst_zero, F.isConst_zero, ha]
  obtain ⟨-, h3, -, h4, h5, -, h6, h7⟩ := F.operators_of_const hc hs h2 hz
  refine ⟨h6, ?_⟩
  subst hr
  match i with
  | 0 =>
    simp only [nsResidual, viscous, viscousRate, h3, h4, h7]
    ext <;> simp only [ric, curv, curl, add, sub, smul, nab_eq hs h2, g, br, eX, eY, eV, e3, gradF,
      hp.1, hp.2.1, hp.2.2] <;> generalize Ring.inverse s = t at * <;>
      generalize Ring.inverse (2 : A) = h at *
    · ring
    · ring
    · linear_combination (a*ν*s^2*(s*t + 1))*es + (-a*ν*s^2*(2*h + 1))*e2
  | 1 =>
    simp only [nsResidual, viscous, viscousRate, h3, h4, h5, h7]
    ext <;> simp only [ric, curv, rough, curl, add, sub, smul, nab_eq hs h2, g, br, eX, eY, eV, e3, gradF,
      hp.1, hp.2.1, hp.2.2] <;> generalize Ring.inverse s = t at * <;>
      generalize Ring.inverse (2 : A) = h at *
    · ring
    · ring
    · linear_combination (a*ν*s^2*(s*t + 1))*es
  | 2 =>
    simp only [nsResidual, viscous, viscousRate, h3, h4, h5, h7]
    ext <;> simp only [ric, curv, rough, curl, add, sub, smul, nab_eq hs h2, g, br, eX, eY, eV, e3, gradF,
      hp.1, hp.2.1, hp.2.2] <;> generalize Ring.inverse s = t at * <;>
      generalize Ring.inverse (2 : A) = h at *
    · ring
    · ring
    · linear_combination (a*h*ν*s^2)*e2

end Sl2Frame

end QOU.FluidDynamics.BeltramiSteadyEuler
