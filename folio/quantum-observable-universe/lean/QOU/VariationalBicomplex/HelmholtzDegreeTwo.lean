import Mathlib.Algebra.DualNumber
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Algebra.Prod
import QOU.VariationalBicomplex.ObservabilityDualityH1


/-!
# The degree-two (Helmholtz) obstruction is not supplied by observability and duality

In the global inverse problem of Giachetta, Mangiarotti and Sardanashvily
(arXiv math/0006074, Theorem 21), the Helmholtz conditions are governed by a
degree-two cohomology group. `ObservabilityDualityH1` shows that, at the Lie
point, observability (trivial centre) together with an invariant non-degenerate
form gives the vanishing of the degree-one group `H¹`.

This file states the degree-two analogue as a conjecture,
`ObservabilityDualityGivesH2`: every finite-dimensional Lie algebra over `ℚ`
with an invariant non-degenerate form and trivial centre has `H²(𝔤; ℚ) = 0`.
It then refutes the conjecture.

The counterexample is `𝔤 = 𝔰𝔩₂(A)` with `A = ℚ[x, y]/(x², y²)`, which is
twelve-dimensional over `ℚ`. Here `A` is realised as
`DualNumber (DualNumber ℚ)`, with `x` the inner and `y` the outer dual unit.
The ingredients are:

* the invariant form `B(X, Y) = φ(tr XY)`, where `φ` reads the `xy`
  coefficient (`A` is a Frobenius algebra);
* the 2-cocycle `ω(X, Y) = Σᵢⱼ c(Xᵢⱼ, Yⱼᵢ)`, built from the cyclic cocycle
  `c(f, g)` = the `x dy` coefficient of `f dg` modulo exact forms, which is
  nonzero because `HC₁(A) ≠ 0` (Kassel–Loday);
* the observation that `ω` is not a coboundary: two pairs of elements have
  the same bracket but opposite values of `ω`.

So any condition that forces Helmholtz exactness on a truncation must come
from outside observability and duality. Semisimplicity is one such condition
(Whitehead's second lemma).

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

section Conjecture

variable {L : Type*} [LieRing L] [LieAlgebra ℚ L]

/-- An alternating Chevalley–Eilenberg 2-cocycle with trivial coefficients. -/
def IsCE2Cocycle (ω : L → L → ℚ) : Prop :=
  (∀ X, ω X X = 0) ∧ ∀ X Y Z, ω ⁅X, Y⁆ Z + ω ⁅Y, Z⁆ X + ω ⁅Z, X⁆ Y = 0

/-- A 2-coboundary: `ω(X, Y) = μ([X, Y])` for some linear functional `μ`. -/
def IsCE2Coboundary (ω : L → L → ℚ) : Prop :=
  ∃ μ : L → ℚ, IsLinearFunctional μ ∧ ∀ X Y, ω X Y = μ ⁅X, Y⁆

end Conjecture

/-- **Conjecture (refuted below).** Observability and duality supply the
degree-two (Helmholtz) condition at the Lie point: a finite-dimensional Lie
algebra over `ℚ` with an invariant non-degenerate form and trivial centre has
`H²(𝔤; ℚ) = 0`. Forms are plain functions `L → L → ℚ` with their bilinearity as
a hypothesis; non-degenerate means `X ↦ B X` is injective. -/
class ObservabilityDualityGivesH2 : Prop where
  h2_vanishes : ∀ (L : Type) [LieRing L] [LieAlgebra ℚ L] [FiniteDimensional ℚ L]
    (B : L → L → ℚ), IsBilinear B → Function.Injective B → IsAdInvariant B →
    AdObservable L → ∀ ω : L → L → ℚ, IsBilinear ω → IsCE2Cocycle ω → IsCE2Coboundary ω

namespace HelmholtzCounterexample

abbrev A := DualNumber (DualNumber ℚ)

-- Lean v4.35 port: Mathlib no longer finds these by instance search for the nested dual numbers.
instance : IsScalarTower ℚ A A := IsScalarTower.right (R := ℚ) (A := A)
instance : SMulCommClass ℚ A A := Algebra.to_smulCommClass (R := ℚ) (A := A)

def c0 (f : A) : ℚ := f.fst.fst
def cx (f : A) : ℚ := f.fst.snd
def cy (f : A) : ℚ := f.snd.fst
def cxy (f : A) : ℚ := f.snd.snd

@[simp] lemma c0_mul (f g : A) : c0 (f*g) = c0 f * c0 g := by simp [c0]
@[simp] lemma cx_mul (f g : A) : cx (f*g) = c0 f * cx g + cx f * c0 g := by
  simp [cx, c0, TrivSqZeroExt.snd_mul]; try ring
@[simp] lemma cy_mul (f g : A) : cy (f*g) = c0 f * cy g + cy f * c0 g := by
  simp [cy, c0, TrivSqZeroExt.snd_mul]; try ring
@[simp] lemma cxy_mul (f g : A) :
    cxy (f*g) = c0 f * cxy g + cx f * cy g + cy f * cx g + cxy f * c0 g := by
  simp [cxy, cx, cy, c0, TrivSqZeroExt.snd_mul]; try ring
@[simp] lemma c0_add (f g : A) : c0 (f+g) = c0 f + c0 g := by simp [c0]
@[simp] lemma cx_add (f g : A) : cx (f+g) = cx f + cx g := by simp [cx]
@[simp] lemma cy_add (f g : A) : cy (f+g) = cy f + cy g := by simp [cy]
@[simp] lemma cxy_add (f g : A) : cxy (f+g) = cxy f + cxy g := by simp [cxy]
@[simp] lemma c0_sub (f g : A) : c0 (f-g) = c0 f - c0 g := by simp [c0]
@[simp] lemma cx_sub (f g : A) : cx (f-g) = cx f - cx g := by simp [cx]
@[simp] lemma cy_sub (f g : A) : cy (f-g) = cy f - cy g := by simp [cy]
@[simp] lemma cxy_sub (f g : A) : cxy (f-g) = cxy f - cxy g := by simp [cxy]
@[simp] lemma c0_neg (f : A) : c0 (-f) = - c0 f := by simp [c0]
@[simp] lemma cx_neg (f : A) : cx (-f) = - cx f := by simp [cx]
@[simp] lemma cy_neg (f : A) : cy (-f) = - cy f := by simp [cy]
@[simp] lemma cxy_neg (f : A) : cxy (-f) = - cxy f := by simp [cxy]
@[simp] lemma c0_smul (r : ℚ) (f : A) : c0 (r • f) = r * c0 f := by simp [c0]
@[simp] lemma cx_smul (r : ℚ) (f : A) : cx (r • f) = r * cx f := by simp [cx]
@[simp] lemma cy_smul (r : ℚ) (f : A) : cy (r • f) = r * cy f := by simp [cy]
@[simp] lemma cxy_smul (r : ℚ) (f : A) : cxy (r • f) = r * cxy f := by simp [cxy]
@[simp] lemma c0_zero : c0 0 = 0 := rfl
@[simp] lemma cx_zero : cx 0 = 0 := rfl
@[simp] lemma cy_zero : cy 0 = 0 := rfl
@[simp] lemma cxy_zero : cxy 0 = 0 := rfl

lemma ext_coord {f : A} (h0 : c0 f = 0) (hx : cx f = 0) (hy : cy f = 0) (hxy : cxy f = 0) :
    f = 0 := by
  apply TrivSqZeroExt.ext <;> apply TrivSqZeroExt.ext <;> assumption

/-- The four basis elements `1, x, y, xy` of `A = ℚ[x,y]/(x², y²)`. -/
def e1 : A := 1
def ex : A := TrivSqZeroExt.inl (TrivSqZeroExt.inr 1)
def ey : A := TrivSqZeroExt.inr 1
def exy : A := TrivSqZeroExt.inr (TrivSqZeroExt.inr 1)

@[simp] lemma coords_e1 : c0 e1 = 1 ∧ cx e1 = 0 ∧ cy e1 = 0 ∧ cxy e1 = 0 := by
  simp [e1, c0, cx, cy, cxy]
@[simp] lemma coords_ex : c0 ex = 0 ∧ cx ex = 1 ∧ cy ex = 0 ∧ cxy ex = 0 := by
  simp [ex, c0, cx, cy, cxy]
@[simp] lemma coords_ey : c0 ey = 0 ∧ cx ey = 0 ∧ cy ey = 1 ∧ cxy ey = 0 := by
  simp [ey, c0, cx, cy, cxy]
@[simp] lemma coords_exy : c0 exy = 0 ∧ cx exy = 0 ∧ cy exy = 0 ∧ cxy exy = 1 := by
  simp [exy, c0, cx, cy, cxy]


instance : FiniteDimensional ℚ (DualNumber ℚ) := inferInstanceAs (FiniteDimensional ℚ (ℚ × ℚ))
instance : FiniteDimensional ℚ A :=
  inferInstanceAs (FiniteDimensional ℚ (DualNumber ℚ × DualNumber ℚ))

/-- `𝔰𝔩₂(A)` in its Chevalley basis: an element `h H + e E + f F` is the triple
`(h, e, f)` of coefficients in `A`, i.e. the traceless matrix `[[h, e], [f, -h]]`.
The bracket is `[H, E] = 2E`, `[H, F] = -2F`, `[E, F] = H`, extended `A`-bilinearly
(`A` is commutative). -/
def sl2A : Type := A × A × A

abbrev L := sl2A

instance : AddCommGroup L := inferInstanceAs (AddCommGroup (A × A × A))
instance : Module ℚ L := inferInstanceAs (Module ℚ (A × A × A))
instance : FiniteDimensional ℚ L := inferInstanceAs (FiniteDimensional ℚ (A × A × A))

/-- Build `h H + e E + f F`. -/
def mk (h e f : A) : L := (h, e, f)
/-- The `H`, `E`, `F` coefficients. -/
def hc (X : L) : A := Prod.fst (α := A) (β := A × A) X
def ec (X : L) : A := (Prod.snd (α := A) (β := A × A) X).1
def fc (X : L) : A := (Prod.snd (α := A) (β := A × A) X).2

@[simp] lemma hc_mk (h e f : A) : hc (mk h e f) = h := rfl
@[simp] lemma ec_mk (h e f : A) : ec (mk h e f) = e := rfl
@[simp] lemma fc_mk (h e f : A) : fc (mk h e f) = f := rfl
@[simp] lemma hc_add (X Y : L) : hc (X + Y) = hc X + hc Y := rfl
@[simp] lemma ec_add (X Y : L) : ec (X + Y) = ec X + ec Y := rfl
@[simp] lemma fc_add (X Y : L) : fc (X + Y) = fc X + fc Y := rfl
@[simp] lemma hc_smul (r : ℚ) (X : L) : hc (r • X) = r • hc X := rfl
@[simp] lemma ec_smul (r : ℚ) (X : L) : ec (r • X) = r • ec X := rfl
@[simp] lemma fc_smul (r : ℚ) (X : L) : fc (r • X) = r • fc X := rfl
@[simp] lemma hc_neg (X : L) : hc (-X) = - hc X := rfl
@[simp] lemma ec_neg (X : L) : ec (-X) = - ec X := rfl
@[simp] lemma fc_neg (X : L) : fc (-X) = - fc X := rfl
@[simp] lemma hc_zero : hc (0 : L) = 0 := rfl
@[simp] lemma ec_zero : ec (0 : L) = 0 := rfl
@[simp] lemma fc_zero : fc (0 : L) = 0 := rfl

lemma ext' {X Y : L} (h1 : hc X = hc Y) (h2 : ec X = ec Y) (h3 : fc X = fc Y) : X = Y :=
  Prod.ext h1 (Prod.ext h2 h3)

/-- The commutator of `[[h₁, e₁], [f₁, -h₁]]` and `[[h₂, e₂], [f₂, -h₂]]`. -/
instance : Bracket L L where
  bracket X Y := mk (ec X * fc Y - ec Y * fc X) (2 * (hc X * ec Y - hc Y * ec X))
    (2 * (fc X * hc Y - fc Y * hc X))

@[simp] lemma hc_lie (X Y : L) : hc ⁅X, Y⁆ = ec X * fc Y - ec Y * fc X := rfl
@[simp] lemma ec_lie (X Y : L) : ec ⁅X, Y⁆ = 2 * (hc X * ec Y - hc Y * ec X) := rfl
@[simp] lemma fc_lie (X Y : L) : fc ⁅X, Y⁆ = 2 * (fc X * hc Y - fc Y * hc X) := rfl

instance : LieRing L where
  add_lie X Y Z := ext' (by simp only [hc_lie, ec_add, fc_add, hc_add]; ring)
    (by simp only [ec_lie, hc_add, ec_add]; ring) (by simp only [fc_lie, hc_add, fc_add]; ring)
  lie_add X Y Z := ext' (by simp only [hc_lie, ec_add, fc_add, hc_add]; ring)
    (by simp only [ec_lie, hc_add, ec_add]; ring) (by simp only [fc_lie, hc_add, fc_add]; ring)
  lie_self X := ext' (by simp only [hc_lie, hc_zero]; ring) (by simp only [ec_lie, ec_zero]; ring)
    (by simp only [fc_lie, fc_zero]; ring)
  leibniz_lie X Y Z := ext' (by simp only [hc_lie, ec_lie, fc_lie, hc_add]; ring)
    (by simp only [hc_lie, ec_lie, ec_add]; ring)
    (by simp only [hc_lie, fc_lie, fc_add]; ring)

instance : LieAlgebra ℚ L where
  lie_smul r X Y := ext'
    (by rw [hc_smul, hc_lie, hc_lie, ec_smul, fc_smul, mul_smul_comm, smul_mul_assoc, smul_sub])
    (by rw [ec_smul, ec_lie, ec_lie, hc_smul, ec_smul, mul_smul_comm, smul_mul_assoc, ← smul_sub,
      mul_smul_comm])
    (by rw [fc_smul, fc_lie, fc_lie, hc_smul, fc_smul, mul_smul_comm, smul_mul_assoc, ← smul_sub,
      mul_smul_comm])

/-- The cyclic 1-cocycle of `A`: `c(f, g)` is the coefficient of `x dy` in `f dg` modulo exact forms. -/
def ccyc (f g : A) : ℚ := cx f * cy g - cy f * cx g

/-- The candidate 2-cocycle `ω(X, Y) = Σᵢⱼ c(Xᵢⱼ, Yⱼᵢ)`; in the Chevalley basis
`2 c(h₁, h₂) + c(e₁, f₂) + c(f₁, e₂)`. -/
def omegaFun (X Y : L) : ℚ :=
  2 * ccyc (hc X) (hc Y) + ccyc (ec X) (fc Y) + ccyc (fc X) (ec Y)

/-- The invariant form `B(X, Y) = φ(tr(XY))`, `φ` = the coefficient of `xy`;
`tr(XY) = 2 h₁ h₂ + e₁ f₂ + f₁ e₂`. -/
def bFun (X Y : L) : ℚ := cxy (2 * (hc X * hc Y) + ec X * fc Y + fc X * ec Y)

@[simp] lemma c0_two : c0 (2 : A) = 2 := by
  rw [← one_add_one_eq_two, c0_add]; simp [c0]; norm_num
@[simp] lemma cx_two : cx (2 : A) = 0 := by
  rw [← one_add_one_eq_two, cx_add]; simp [cx]
@[simp] lemma cy_two : cy (2 : A) = 0 := by
  rw [← one_add_one_eq_two, cy_add]; simp [cy]
@[simp] lemma cxy_two : cxy (2 : A) = 0 := by
  rw [← one_add_one_eq_two, cxy_add]; simp [cxy]

/-- The 2-cocycle `ω`, as a form `L → L → ℚ`. -/
def omega : L → L → ℚ := omegaFun

/-- The invariant form `B`, as a form `L → L → ℚ`. -/
def bForm : L → L → ℚ := bFun

@[simp] lemma omega_apply (X Y : L) : omega X Y = omegaFun X Y := rfl
@[simp] lemma bForm_apply (X Y : L) : bForm X Y = bFun X Y := rfl

theorem omega_bilinear : IsBilinear omega :=
  ⟨fun _ => ⟨by intros; simp [omegaFun, ccyc]; ring, by intros; simp [omegaFun, ccyc]; ring⟩,
    fun _ => ⟨by intros; simp [omegaFun, ccyc]; ring, by intros; simp [omegaFun, ccyc]; ring⟩⟩

theorem bForm_bilinear : IsBilinear bForm :=
  ⟨fun _ => ⟨by intros; simp [bFun, add_mul, mul_add]; ring,
      by intros; simp [bFun, smul_mul_assoc]; ring⟩,
    fun _ => ⟨by intros; simp [bFun, mul_add]; ring, by intros; simp [bFun, mul_smul_comm]; ring⟩⟩

theorem omega_self (X : L) : omega X X = 0 := by
  simp [omegaFun, ccyc]; ring

theorem omega_cocycle (X Y Z : L) :
    omega ⁅X, Y⁆ Z + omega ⁅Y, Z⁆ X + omega ⁅Z, X⁆ Y = 0 := by
  simp [omegaFun, ccyc]
  ring

theorem bForm_invariant (X Y Z : L) : bForm ⁅X, Y⁆ Z = - bForm Y ⁅X, Z⁆ := by
  simp [bFun]
  ring

/-- Off-diagonal and diagonal test elements `u E`, `u F`, `u H`. -/
def e12 (u : A) : L := mk 0 u 0
def e21 (u : A) : L := mk 0 0 u
def hd (u : A) : L := mk u 0 0

lemma coords_zero_of_pairing {f : A}
    (h : ∀ u : A, cxy (f * u) = 0) : f = 0 := by
  have h1 := h e1; have h2 := h ex; have h3 := h ey; have h4 := h exy
  simp at h1 h2 h3 h4
  apply ext_coord <;> linarith

theorem bForm_injective : Function.Injective bForm := by
  intro X₁ X₂ hX
  have hB : ∀ Y : L, bFun (X₁ - X₂) Y = 0 := fun Y => by
    have h := congrFun hX Y
    have hs : bFun (X₁ - X₂) Y = bFun X₁ Y - bFun X₂ Y := by
      simp only [bFun, hc_add, ec_add, fc_add, hc_neg, ec_neg, fc_neg, sub_eq_add_neg]
      simp [add_mul, mul_add]; ring
    rw [hs]; simpa using sub_eq_zero.mpr h
  have he : ec (X₁ - X₂) = 0 := coords_zero_of_pairing fun u => by
    have := hB (e21 u); simpa [bFun, e21] using this
  have hf : fc (X₁ - X₂) = 0 := coords_zero_of_pairing fun u => by
    have := hB (e12 u); simpa [bFun, e12] using this
  have hh : hc (X₁ - X₂) = 0 := coords_zero_of_pairing fun u => by
    have := hB (hd u)
    simp [bFun, hd] at this
    rw [cxy_mul]; linarith
  have h0 : X₁ - X₂ = 0 := ext' (by simp [hh]) (by simp [he]) (by simp [hf])
  exact sub_eq_zero.mp h0

theorem sl2A_observable : AdObservable L := by
  intro z hz
  have hE := hz (e12 1)
  have hF := hz (e21 1)
  have a := congrArg hc hE
  have b := congrArg ec hE
  have c := congrArg hc hF
  simp [e12, e21] at a b c
  have hh : hc z = 0 := by
    apply ext_coord
    · have := congrArg c0 b; simp at this; linarith
    · have := congrArg cx b; simp at this; linarith
    · have := congrArg cy b; simp at this; linarith
    · have := congrArg cxy b; simp at this; linarith
  exact ext' (by simp [hh]) (by simp [c]) (by simp [a])

/-- `ω` is not `μ ∘ [·,·]` for any function `μ : L → ℚ`, linear or not. -/
theorem omega_not_coboundary :
    ¬ ∃ μ : L → ℚ, ∀ X Y : L, omega X Y = μ ⁅X, Y⁆ := by
  rintro ⟨μ, hμ⟩
  have hb : (⁅e12 ex, e21 ey⁆ : L) = ⁅e12 ey, e21 ex⁆ :=
    ext' (by simp [e12, e21]; exact mul_comm (G := A) _ _) (by simp [e12, e21])
      (by simp [e12, e21])
  have h1 := hμ (e12 ex) (e21 ey)
  have h2 := hμ (e12 ey) (e21 ex)
  rw [hb, ← h2] at h1
  simp [omegaFun, ccyc, e12, e21] at h1
  norm_num at h1

end HelmholtzCounterexample

open HelmholtzCounterexample in
/-- Observability and duality do not supply the degree-two condition:
`𝔰𝔩₂(ℚ[x, y]/(x², y²))` satisfies both hypotheses and has `H² ≠ 0`. -/
theorem not_observabilityDualityGivesH2 : ¬ ObservabilityDualityGivesH2 := by
  intro h
  obtain ⟨μ, _, hμ⟩ := h.h2_vanishes L bForm bForm_bilinear bForm_injective
    (fun X Y Z => bForm_invariant X Y Z) sl2A_observable omega omega_bilinear
    ⟨omega_self, omega_cocycle⟩
  exact omega_not_coboundary ⟨μ, hμ⟩

end QOU.VariationalBicomplex
