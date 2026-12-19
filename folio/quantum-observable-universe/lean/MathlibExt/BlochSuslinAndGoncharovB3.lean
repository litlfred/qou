/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Division-Free `[CommRing R]` Pre-Bloch, Suslin `δ₂` Exact Annihilation, & Goncharov `B₃` `δ₃`

Constructs over **any commutative group `[CommGroup G]`** and **any commutative ring `[CommRing R]`**
(**zero `sorry`**, **zero custom axioms**, **zero `[Field]`**, **zero `Real.*`**, **zero `Complex`**,
**zero `QOU.*` upward imports** per `BP008`):

1. **Section 1 — Integral Exterior Square `ExteriorSquareZ G` & Suslin Antisymmetric Square `SuslinAntisymSquareZ G`:**
   - Defines `ExteriorSquareZ G := (Additive G ⊗[ℤ] Additive G) ⧸ ⟨a ⊗ₜ a⟩` ($G \wedge_{\mathbb{Z}} G$)
     with biadditive pairing `wedgeZ`, proving `wedgeZ_self`, `wedgeZ_add_swap`, `wedgeZ_swap`
     ($b \wedge a = -(a \wedge b)$), and universal property `ExteriorSquareZ.liftAlternating`.
   - Defines Suslin's antisymmetric tensor quotient
     `SuslinAntisymSquareZ G := (Additive G ⊗[ℤ] Additive G) ⧸ ⟨a ⊗ₜ b + b ⊗ₜ a⟩` ($\tilde{S}^2_{\mathbb{Z}} G$),
     proving `antisymWedgeZ_swap`, 2-torsion of diagonals `two_smul_antisymWedgeZ_self`
     ($2 (a \tilde{\wedge} a) = 0$), and canonical surjection `antisymToExteriorZ`.

2. **Section 2 — Admissible Units over `[CommRing R]` & Exact 5-Term Annihilation of `dehnSuslin₂`:**
   - Defines `AdmissibleUnit R` ($u \in R^\times$ equipped with $1 - u \in R^\times$, avoiding `[Field]`)
     and `RogersUnitPair R` ($x, y, 1 - x, 1 - y, x - y \in R^\times$), constructing all five
     pentagon arguments $(x,\; y,\; y x^{-1},\; y(1-x)(x(1-y))^{-1},\; (1-x)(1-y)^{-1})$ in
     `AdmissibleUnit R` by pure unit arithmetic.
   - Proves the **universal biadditive 5-term remainder formula** `suslinSymbol_fiveTermRel`
     (for *every* biadditive map $\beta$ with **no** symmetry assumption, all diagonal terms cancel):
     $$\delta_\beta(\mathrm{fiveTermRel}\;p) = (\beta(A, C) + \beta(C, A)) - (\beta(A, D) + \beta(D, A)).$$
   - Deduces **on-the-nose 5-term annihilation** in **both** conventions over arbitrary `[CommRing R]`:
     `dehnSuslin₂_fiveTermRel_eq_zero` (in $R^\times \wedge_{\mathbb{Z}} R^\times$) and
     `dehnSuslin₂Sym_fiveTermRel_eq_zero` (in $\tilde{S}^2_{\mathbb{Z}} R^\times$).
   - Defines `PreBlochGroup₂ R := FreeAbelianGroup (AdmissibleUnit R) ⧸ fiveTermSubgroup R`,
     descends `dehnSuslin₂ModPreBloch` and `dehnSuslin₂SymModPreBloch`, defines
     `BlochGroup₂ R := ker (dehnSuslin₂ModPreBloch R)` and `SuslinBlochGroup₂ R`, and proves the
     `[CommRing R]` cyclotomic figure-eight theorem `admissibleOfPhi6_mem_blochGroup₂` (valid in rings
     such as $\mathbb{Z}[\zeta_6]$ where $\zeta^2 - \zeta + 1 = 0$).

3. **Section 3 — Kummer Reflection, Inversion, Duplication & Goncharov Weight-3 `goncharovDelta₃`:**
   - Proves Dupont–Sah reflection constancy `preBloch_reflection_const`
     ($\llbracket [x] + [1 - x] \rrbracket = \llbracket [y] + [1 - y] \rrbracket$ in `PreBlochGroup₂ R`),
     `dehnSuslin₂_reflection_eq_zero`, and inversion 2-torsion `two_smul_dehnSuslin₂_inversion_eq_zero`.
   - For any `DoublingAdmissible R` ($u, 1 - u, 1 + u \in R^\times$), proves **inside `PreBlochGroup₂ R`**
     exact Kummer inversion on squares `preBloch_kummer_inversion_sq`
     ($\llbracket [u^2] + [u^{-2}] \rrbracket = 0$), the exact duplication-inversion identity
     `preBloch_duplication_inversion_defect`, and unconditional `dehnSuslin₂` duplication annihilation
     `dehnSuslin₂_duplication_eq_zero`.
   - Defines **Goncharov's weight-3 coboundary**
     `goncharovDelta₃ : FreeAbelianGroup (AdmissibleUnit R) →+ (PreBlochGroup₂ R ⊗[ℤ] Additive Rˣ)`
     ($[a] \mapsto \llbracket [a] \rrbracket \otimes_{\mathbb{Z}} a$), proving
     `goncharovDelta₃_kummer_inversion`, unconditional weight-3 square inversion
     `sq_sub_inv_sq_mem_ker_goncharovDelta₃` ($[u^2] - [u^{-2}] \in \ker \delta_3$),
     `goncharovDelta₃_kummer_duplication`, and unconditional fourth-power duplication
     `pow_four_duplication_mem_ker_goncharovDelta₃` when $-1 = i^2$ in `Rˣ`.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239
-- Ref: [bloch2000] Bloch, Higher Regulators, Algebraic K-Theory, and Zeta Functions of Elliptic Curves, AMS CRM 11 (2000)
-- Ref: [dupont-sah1982] Dupont & Sah, Scissors congruences II, J. Pure Appl. Algebra 25 (1982) 159-195
-- Ref: [deligne-goncharov2005] Deligne & Goncharov, Groupes fondamentaux motiviques de Tate mixtes, Ann. Sci. ÉNS 38 (2005) 1-56
-- Ref: [zagier-dilogarithm] Zagier, The dilogarithm function, Frontiers in Number Theory, Physics and Geometry II (2007)
-- Ref: [rogers1907] Rogers, On function sum theorems connected with the series ∑ x^n / n^2, Proc. LMS 4 (1907) 169-189
-/

set_option autoImplicit false

namespace MathlibExt
namespace BlochSuslinAndGoncharovB3

open scoped TensorProduct

noncomputable section

/-! ## Section 1: Integral Exterior Square `G ∧_ℤ G` & Suslin Antisymmetric Square -/

section ExteriorAndSuslinSquares

variable (G : Type*) [CommGroup G]

/-- Additive subgroup of `Additive G ⊗[ℤ] Additive G` generated by diagonal tensors `a ⊗ₜ[ℤ] a`. -/
def alternatingSubgroup : AddSubgroup (Additive G ⊗[ℤ] Additive G) :=
  AddSubgroup.closure (Set.range fun a : Additive G => a ⊗ₜ[ℤ] a)

/-- **Integral Exterior Square** $G \wedge_{\mathbb{Z}} G := (G_{\mathrm{add}} \otimes_{\mathbb{Z}} G_{\mathrm{add}}) / \langle a \otimes a \rangle$. -/
abbrev ExteriorSquareZ : Type _ :=
  (Additive G ⊗[ℤ] Additive G) ⧸ alternatingSubgroup G

/-- Additive subgroup of `Additive G ⊗[ℤ] Additive G` generated by symmetric sums `a ⊗ₜ b + b ⊗ₜ a`. -/
def antisymSubgroup : AddSubgroup (Additive G ⊗[ℤ] Additive G) :=
  AddSubgroup.closure {t | ∃ a b : Additive G, t = a ⊗ₜ[ℤ] b + b ⊗ₜ[ℤ] a}

/-- **Suslin's Antisymmetric Tensor Square**
$\tilde{S}^2_{\mathbb{Z}} G := (G_{\mathrm{add}} \otimes_{\mathbb{Z}} G_{\mathrm{add}}) / \langle a \otimes b + b \otimes a \rangle$. -/
abbrev SuslinAntisymSquareZ : Type _ :=
  (Additive G ⊗[ℤ] Additive G) ⧸ antisymSubgroup G

variable {G}

/-- Canonical biadditive wedge pairing `a, b ↦ a ∧_ℤ b` into `ExteriorSquareZ G`. -/
def wedgeZ : Additive G →+ Additive G →+ ExteriorSquareZ G :=
  AddMonoidHom.mk'
    (fun a =>
      AddMonoidHom.mk'
        (fun b => QuotientAddGroup.mk (a ⊗ₜ[ℤ] b))
        (fun b₁ b₂ => by
          rw [TensorProduct.tmul_add, QuotientAddGroup.mk_add]))
    (fun a₁ a₂ =>
      AddMonoidHom.ext fun b => by
        dsimp only [AddMonoidHom.mk'_apply, AddMonoidHom.add_apply]
        change QuotientAddGroup.mk _ = QuotientAddGroup.mk _ + QuotientAddGroup.mk _
        rw [TensorProduct.add_tmul, QuotientAddGroup.mk_add])

/--Alternating law $a \wedge_{\mathbb{Z}} a = 0$ in `ExteriorSquareZ G`. -/
@[simp]
theorem wedgeZ_self (a : Additive G) : wedgeZ a a = 0 := by
  change QuotientAddGroup.mk (a ⊗ₜ[ℤ] a) = (0 : ExteriorSquareZ G)
  rw [QuotientAddGroup.eq_zero_iff]
  exact AddSubgroup.subset_closure ⟨a, rfl⟩

/-- Skew-symmetry sum $(a \wedge_{\mathbb{Z}} b) + (b \wedge_{\mathbb{Z}} a) = 0$ in `ExteriorSquareZ G`. -/
theorem wedgeZ_add_swap (a b : Additive G) : wedgeZ a b + wedgeZ b a = 0 := by
  have h := wedgeZ_self (a + b)
  simp only [map_add, AddMonoidHom.add_apply, wedgeZ_self, zero_add, add_zero] at h
  rw [add_comm (wedgeZ b a) (wedgeZ a b)] at h
  exact h

/-- Skew-symmetry $b \wedge_{\mathbb{Z}} a = -(a \wedge_{\mathbb{Z}} b)$ in `ExteriorSquareZ G`. -/
theorem wedgeZ_swap (a b : Additive G) : wedgeZ b a = -wedgeZ a b :=
  eq_neg_of_add_eq_zero_right (wedgeZ_add_swap a b)

/-- Universal property of `ExteriorSquareZ G`: any alternating biadditive map out of `Additive G`
factors through `ExteriorSquareZ G`. -/
def liftAlternating {M : Type*} [AddCommGroup M]
    (f : Additive G →+ Additive G →+ M) (halt : ∀ a : Additive G, f a a = 0) :
    ExteriorSquareZ G →+ M :=
  QuotientAddGroup.lift (alternatingSubgroup G)
    (TensorProduct.lift
      (LinearMap.mk₂ ℤ (fun a b => f a b)
        (fun a₁ a₂ b => by simp)
        (fun c a b => by simp)
        (fun a b₁ b₂ => by simp)
        (fun c a b => by simp))).toAddMonoidHom
    (by
      refine (AddSubgroup.closure_le _).2 ?_
      rintro _ ⟨a, rfl⟩
      simp [halt a])

/-- `liftAlternating` evaluates to `f a b` on `wedgeZ a b`. -/
@[simp]
theorem liftAlternating_wedgeZ {M : Type*} [AddCommGroup M]
    (f : Additive G →+ Additive G →+ M) (halt : ∀ a : Additive G, f a a = 0)
    (a b : Additive G) :
    liftAlternating f halt (wedgeZ a b) = f a b :=
  rfl

/-- Canonical biadditive pairing `a, b ↦ a ∧̃_ℤ b` into `SuslinAntisymSquareZ G`. -/
def antisymWedgeZ : Additive G →+ Additive G →+ SuslinAntisymSquareZ G :=
  AddMonoidHom.mk'
    (fun a =>
      AddMonoidHom.mk'
        (fun b => QuotientAddGroup.mk (a ⊗ₜ[ℤ] b))
        (fun b₁ b₂ => by
          rw [TensorProduct.tmul_add, QuotientAddGroup.mk_add]))
    (fun a₁ a₂ =>
      AddMonoidHom.ext fun b => by
        dsimp only [AddMonoidHom.mk'_apply, AddMonoidHom.add_apply]
        change QuotientAddGroup.mk _ = QuotientAddGroup.mk _ + QuotientAddGroup.mk _
        rw [TensorProduct.add_tmul, QuotientAddGroup.mk_add])

/-- Defining antisymmetry $(a \tilde{\wedge} b) + (b \tilde{\wedge} a) = 0$ in `SuslinAntisymSquareZ G`. -/
theorem antisymWedgeZ_add_swap (a b : Additive G) :
    antisymWedgeZ a b + antisymWedgeZ b a = 0 := by
  change QuotientAddGroup.mk (a ⊗ₜ[ℤ] b + b ⊗ₜ[ℤ] a) = (0 : SuslinAntisymSquareZ G)
  rw [QuotientAddGroup.eq_zero_iff]
  exact AddSubgroup.subset_closure ⟨a, b, rfl⟩

/-- Skew-symmetry $b \tilde{\wedge} a = -(a \tilde{\wedge} b)$ in `SuslinAntisymSquareZ G`. -/
theorem antisymWedgeZ_swap (a b : Additive G) :
    antisymWedgeZ b a = -antisymWedgeZ a b :=
  eq_neg_of_add_eq_zero_right (antisymWedgeZ_add_swap a b)

/-- Diagonal elements in `SuslinAntisymSquareZ G` are $2$-torsion: $2 \cdot (a \tilde{\wedge} a) = 0$. -/
theorem two_smul_antisymWedgeZ_self (a : Additive G) :
    2 • antisymWedgeZ a a = 0 := by
  rw [two_nsmul]
  exact antisymWedgeZ_add_swap a a

/-- Every symmetric generator `a ⊗ₜ b + b ⊗ₜ a` lies in `alternatingSubgroup G`. -/
theorem antisymSubgroup_le_alternatingSubgroup :
    antisymSubgroup G ≤ alternatingSubgroup G := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro _ ⟨a, b, rfl⟩
  change a ⊗ₜ[ℤ] b + b ⊗ₜ[ℤ] a ∈ alternatingSubgroup G
  rw [← QuotientAddGroup.eq_zero_iff (N := alternatingSubgroup G), QuotientAddGroup.mk_add]
  exact wedgeZ_add_swap a b

/-- Canonical quotient homomorphism $\tilde{S}^2_{\mathbb{Z}} G \to G \wedge_{\mathbb{Z}} G$. -/
def antisymToExteriorZ : SuslinAntisymSquareZ G →+ ExteriorSquareZ G :=
  QuotientAddGroup.lift (antisymSubgroup G)
    (QuotientAddGroup.mk' (alternatingSubgroup G))
    (by
      intro x hx
      rw [AddMonoidHom.mem_ker, QuotientAddGroup.mk'_apply, QuotientAddGroup.eq_zero_iff]
      exact antisymSubgroup_le_alternatingSubgroup hx)

/-- `antisymToExteriorZ` sends `antisymWedgeZ a b` to `wedgeZ a b`. -/
@[simp]
theorem antisymToExteriorZ_apply (a b : Additive G) :
    antisymToExteriorZ (antisymWedgeZ a b) = wedgeZ a b :=
  rfl

end ExteriorAndSuslinSquares

/-! ## Section 2: Division-Free `[CommRing R]` Pre-Bloch & Suslin `δ₂` 5-Term Annihilation -/

section PreBlochCommRing

variable (R : Type*) [CommRing R]

/-- **Admissible unit** in `[CommRing R]`: a unit $u \in R^\times$ whose complement $1 - u$
is also a unit $v = 1 - u \in R^\times$ (replacing $F \setminus \{0, 1\}$ over `[Field F]` with
pure `[CommRing R]` unit data). -/
@[ext]
structure AdmissibleUnit where
  /-- Primary unit $u \in R^\times$. -/
  u : Rˣ
  /-- Complementary unit $1 - u \in R^\times$. -/
  oneSub : Rˣ
  /-- Defining relation $(1 - u)_{\mathrm{val}} = 1 - u_{\mathrm{val}}$ in `R`. -/
  val_oneSub : (oneSub : R) = 1 - (u : R)

variable {R}

/-- Equality of `AdmissibleUnit R` is determined solely by the primary unit `u`. -/
theorem AdmissibleUnit.ext_u {a b : AdmissibleUnit R} (h : a.u = b.u) : a = b := by
  ext1
  · exact h
  · apply Units.ext
    rw [a.val_oneSub, b.val_oneSub, h]

/-- Reflection involution $u \mapsto 1 - u$ on `AdmissibleUnit R`. -/
def AdmissibleUnit.reflect (a : AdmissibleUnit R) : AdmissibleUnit R where
  u := a.oneSub
  oneSub := a.u
  val_oneSub := by linear_combination a.val_oneSub

/-- Inversion involution $u \mapsto u^{-1}$ on `AdmissibleUnit R`, with
$1 - u^{-1} = -u^{-1}(1 - u) \in R^\times$. -/
def AdmissibleUnit.invUnit (a : AdmissibleUnit R) : AdmissibleUnit R where
  u := a.u⁻¹
  oneSub := -a.u⁻¹ * a.oneSub
  val_oneSub := by
    simp only [Units.val_mul, Units.val_neg, a.val_oneSub]
    linear_combination a.u.mul_inv

/-- **Division-free Rogers unit pair** in `[CommRing R]`: units $x, y \in R^\times$ together with
unit witnesses for $1 - x$, $1 - y$, and $x - y$. -/
structure RogersUnitPair (R : Type*) [CommRing R] where
  /-- First parameter $x \in R^\times$. -/
  x : Rˣ
  /-- Second parameter $y \in R^\times$. -/
  y : Rˣ
  /-- Unit witness for $1 - x$. -/
  oneSubX : Rˣ
  /-- Unit witness for $1 - y$. -/
  oneSubY : Rˣ
  /-- Unit witness for $x - y$. -/
  xSubY : Rˣ
  /-- Value identity $\mathrm{oneSubX} = 1 - x$. -/
  val_oneSubX : (oneSubX : R) = 1 - (x : R)
  /-- Value identity $\mathrm{oneSubY} = 1 - y$. -/
  val_oneSubY : (oneSubY : R) = 1 - (y : R)
  /-- Value identity $\mathrm{xSubY} = x - y$. -/
  val_xSubY : (xSubY : R) = (x : R) - (y : R)

/-- First 5-term entry $x \in \mathrm{AdmissibleUnit}\;R$. -/
def RogersUnitPair.entry₁ (p : RogersUnitPair R) : AdmissibleUnit R :=
  ⟨p.x, p.oneSubX, p.val_oneSubX⟩

/-- Second 5-term entry $y \in \mathrm{AdmissibleUnit}\;R$. -/
def RogersUnitPair.entry₂ (p : RogersUnitPair R) : AdmissibleUnit R :=
  ⟨p.y, p.oneSubY, p.val_oneSubY⟩

/-- Third 5-term entry $y x^{-1} \in \mathrm{AdmissibleUnit}\;R$, with $1 - y x^{-1} = (x - y)x^{-1}$. -/
def RogersUnitPair.entry₃ (p : RogersUnitPair R) : AdmissibleUnit R where
  u := p.y * p.x⁻¹
  oneSub := p.xSubY * p.x⁻¹
  val_oneSub := by
    simp only [Units.val_mul, p.val_xSubY]
    linear_combination p.x.mul_inv

/-- Fourth 5-term entry $(1 - x^{-1})(1 - y^{-1})^{-1} = y(1 - x)(x(1 - y))^{-1} \in \mathrm{AdmissibleUnit}\;R$,
with complement $(x - y)(x(1 - y))^{-1}$. -/
def RogersUnitPair.entry₄ (p : RogersUnitPair R) : AdmissibleUnit R where
  u := p.y * p.oneSubX * (p.x * p.oneSubY)⁻¹
  oneSub := p.xSubY * (p.x * p.oneSubY)⁻¹
  val_oneSub := by
    have hxy : ((p.x * p.oneSubY : Rˣ) : R) * ((↑(p.x * p.oneSubY)⁻¹ : Rˣ) : R) = 1 :=
      (p.x * p.oneSubY).mul_inv
    simp only [Units.val_mul, p.val_xSubY, p.val_oneSubX]
    simp only [Units.val_mul, p.val_oneSubY] at hxy
    linear_combination hxy

/-- Fifth 5-term entry $(1 - x)(1 - y)^{-1} \in \mathrm{AdmissibleUnit}\;R$, with complement
$(x - y)(1 - y)^{-1}$. -/
def RogersUnitPair.entry₅ (p : RogersUnitPair R) : AdmissibleUnit R where
  u := p.oneSubX * p.oneSubY⁻¹
  oneSub := p.xSubY * p.oneSubY⁻¹
  val_oneSub := by
    have hy : (p.oneSubY : R) * (↑p.oneSubY⁻¹ : R) = 1 := p.oneSubY.mul_inv
    simp only [Units.val_mul, p.val_xSubY, p.val_oneSubX]
    simp only [p.val_oneSubY] at hy
    linear_combination hy

/-- Swapped Rogers pair $(y, x)$ with $y - x = -(x - y) \in R^\times$. -/
def RogersUnitPair.swap (p : RogersUnitPair R) : RogersUnitPair R where
  x := p.y
  y := p.x
  oneSubX := p.oneSubY
  oneSubY := p.oneSubX
  xSubY := -p.xSubY
  val_oneSubX := p.val_oneSubY
  val_oneSubY := p.val_oneSubX
  val_xSubY := by simp only [Units.val_neg, p.val_xSubY]; ring

/-- Reflected Rogers pair $(1 - x, 1 - y)$ with $(1 - x) - (1 - y) = -(x - y) \in R^\times$. -/
def RogersUnitPair.reflect (p : RogersUnitPair R) : RogersUnitPair R where
  x := p.oneSubX
  y := p.oneSubY
  oneSubX := p.x
  oneSubY := p.y
  xSubY := -p.xSubY
  val_oneSubX := by linear_combination p.val_oneSubX
  val_oneSubY := by linear_combination p.val_oneSubY
  val_xSubY := by
    simp only [Units.val_neg, p.val_xSubY, p.val_oneSubX, p.val_oneSubY]
    ring

/-- Formal generator $[a] \in \mathbb{Z}[\mathrm{AdmissibleUnit}\;R]$. -/
def gen₂ (a : AdmissibleUnit R) : FreeAbelianGroup (AdmissibleUnit R) :=
  FreeAbelianGroup.of a

/-- **Suslin's 5-term pentagon generator** over `[CommRing R]`:
$$[x] - [y] + [y x^{-1}] - \bigl[y(1-x)(x(1-y))^{-1}\bigr] + \bigl[(1-x)(1-y)^{-1}\bigr].$$ -/
def fiveTermRel (p : RogersUnitPair R) : FreeAbelianGroup (AdmissibleUnit R) :=
  gen₂ p.entry₁ - gen₂ p.entry₂ + gen₂ p.entry₃ - gen₂ p.entry₄ + gen₂ p.entry₅

variable (R)

/-- Subgroup of `FreeAbelianGroup (AdmissibleUnit R)` generated by all `fiveTermRel p`. -/
def fiveTermSubgroup : AddSubgroup (FreeAbelianGroup (AdmissibleUnit R)) :=
  AddSubgroup.closure (Set.range (fiveTermRel (R := R)))

/-- **Division-Free Pre-Bloch Group** $\mathcal{P}(R) := \mathbb{Z}[\mathrm{AdmissibleUnit}\;R] / \langle \mathrm{fiveTermRel} \rangle$. -/
abbrev PreBlochGroup₂ : Type _ :=
  FreeAbelianGroup (AdmissibleUnit R) ⧸ fiveTermSubgroup R

variable {R}

/-- Canonical class $\llbracket [a] \rrbracket \in \mathrm{PreBlochGroup}_2\;R$ of an admissible unit. -/
def preBlochClass (a : AdmissibleUnit R) : PreBlochGroup₂ R :=
  QuotientAddGroup.mk (gen₂ a)

/-- Universal Suslin homomorphism `[a] ↦ β (ofMul a.u) (ofMul a.oneSub)` associated to any
biadditive map `β : Additive Rˣ →+ Additive Rˣ →+ M`. -/
def suslinSymbol {M : Type*} [AddCommGroup M]
    (β : Additive Rˣ →+ Additive Rˣ →+ M) :
    FreeAbelianGroup (AdmissibleUnit R) →+ M :=
  FreeAbelianGroup.lift fun a => β (Additive.ofMul a.u) (Additive.ofMul a.oneSub)

/-- `suslinSymbol β` evaluates to `β (ofMul a.u) (ofMul a.oneSub)` on `gen₂ a`. -/
@[simp]
theorem suslinSymbol_gen₂ {M : Type*} [AddCommGroup M]
    (β : Additive Rˣ →+ Additive Rˣ →+ M) (a : AdmissibleUnit R) :
    suslinSymbol β (gen₂ a) = β (Additive.ofMul a.u) (Additive.ofMul a.oneSub) :=
  FreeAbelianGroup.lift_apply_of _ a

/-- **Exact Universal Biadditive 5-Term Remainder Formula (`suslinSymbol_fiveTermRel`):**
for **any** biadditive map `β : Additive Rˣ →+ Additive Rˣ →+ M` (with *no* symmetry or
alternation assumption), all diagonal terms $\beta(A, A)$ and $\beta(D, D)$ cancel identically,
leaving
$$\delta_\beta(\mathrm{fiveTermRel}\;p) =
  \bigl(\beta(x, 1 - x) + \beta(1 - x, x)\bigr) - \bigl(\beta(x, 1 - y) + \beta(1 - y, x)\bigr).$$ -/
theorem suslinSymbol_fiveTermRel {M : Type*} [AddCommGroup M]
    (β : Additive Rˣ →+ Additive Rˣ →+ M) (p : RogersUnitPair R) :
    suslinSymbol β (fiveTermRel p) =
      (β (Additive.ofMul p.x) (Additive.ofMul p.oneSubX) +
        β (Additive.ofMul p.oneSubX) (Additive.ofMul p.x)) -
      (β (Additive.ofMul p.x) (Additive.ofMul p.oneSubY) +
        β (Additive.ofMul p.oneSubY) (Additive.ofMul p.x)) := by
  simp only [fiveTermRel, map_add, map_sub, suslinSymbol_gen₂,
    RogersUnitPair.entry₁, RogersUnitPair.entry₂, RogersUnitPair.entry₃,
    RogersUnitPair.entry₄, RogersUnitPair.entry₅,
    mul_inv_rev, ofMul_mul, ofMul_inv,
    map_neg, AddMonoidHom.add_apply, AddMonoidHom.neg_apply]
  abel

variable (R)

/-- **Dehn–Suslin homomorphism** $\delta_2 : \mathbb{Z}[\mathrm{AdmissibleUnit}\;R] \to R^\times \wedge_{\mathbb{Z}} R^\times$
sending $[u] \mapsto u \wedge_{\mathbb{Z}} (1 - u)$. -/
def dehnSuslin₂ : FreeAbelianGroup (AdmissibleUnit R) →+ ExteriorSquareZ Rˣ :=
  suslinSymbol wedgeZ

/-- **Suslin antisymmetric homomorphism**
$\tilde{\delta}_2 : \mathbb{Z}[\mathrm{AdmissibleUnit}\;R] \to \tilde{S}^2_{\mathbb{Z}} R^\times$
sending $[u] \mapsto u \tilde{\wedge}_{\mathbb{Z}} (1 - u)$. -/
def dehnSuslin₂Sym : FreeAbelianGroup (AdmissibleUnit R) →+ SuslinAntisymSquareZ Rˣ :=
  suslinSymbol antisymWedgeZ

variable {R}

/-- **Exact 5-Term Pentagon Annihilation in $R^\times \wedge_{\mathbb{Z}} R^\times$:**
`dehnSuslin₂ R (fiveTermRel p) = 0` on the nose over **every** `[CommRing R]`. -/
theorem dehnSuslin₂_fiveTermRel_eq_zero (p : RogersUnitPair R) :
    dehnSuslin₂ R (fiveTermRel p) = 0 := by
  rw [dehnSuslin₂, suslinSymbol_fiveTermRel, wedgeZ_add_swap, wedgeZ_add_swap, sub_self]

/-- **Exact 5-Term Pentagon Annihilation in Suslin's $\tilde{S}^2_{\mathbb{Z}} R^\times$:**
`dehnSuslin₂Sym R (fiveTermRel p) = 0` on the nose over **every** `[CommRing R]`. -/
theorem dehnSuslin₂Sym_fiveTermRel_eq_zero (p : RogersUnitPair R) :
    dehnSuslin₂Sym R (fiveTermRel p) = 0 := by
  rw [dehnSuslin₂Sym, suslinSymbol_fiveTermRel, antisymWedgeZ_add_swap,
    antisymWedgeZ_add_swap, sub_self]

/-- `fiveTermSubgroup R` lies inside `ker (dehnSuslin₂ R)`. -/
theorem fiveTermSubgroup_le_ker_dehnSuslin₂ :
    fiveTermSubgroup R ≤ (dehnSuslin₂ R).ker := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro _ ⟨p, rfl⟩
  exact dehnSuslin₂_fiveTermRel_eq_zero p

/-- `fiveTermSubgroup R` lies inside `ker (dehnSuslin₂Sym R)`. -/
theorem fiveTermSubgroup_le_ker_dehnSuslin₂Sym :
    fiveTermSubgroup R ≤ (dehnSuslin₂Sym R).ker := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro _ ⟨p, rfl⟩
  exact dehnSuslin₂Sym_fiveTermRel_eq_zero p

variable (R)

/-- Induced Dehn–Suslin boundary map $\bar{\delta}_2 : \mathcal{P}(R) \to R^\times \wedge_{\mathbb{Z}} R^\times$. -/
def dehnSuslin₂ModPreBloch : PreBlochGroup₂ R →+ ExteriorSquareZ Rˣ :=
  QuotientAddGroup.lift (fiveTermSubgroup R) (dehnSuslin₂ R) fiveTermSubgroup_le_ker_dehnSuslin₂

/-- Induced Suslin boundary map $\tilde{\delta}_2 : \mathcal{P}(R) \to \tilde{S}^2_{\mathbb{Z}} R^\times$. -/
def dehnSuslin₂SymModPreBloch : PreBlochGroup₂ R →+ SuslinAntisymSquareZ Rˣ :=
  QuotientAddGroup.lift (fiveTermSubgroup R) (dehnSuslin₂Sym R)
    fiveTermSubgroup_le_ker_dehnSuslin₂Sym

/-- **Division-Free Bloch Group** $B_2(R) := \ker(\bar{\delta}_2 : \mathcal{P}(R) \to R^\times \wedge_{\mathbb{Z}} R^\times)$. -/
def BlochGroup₂ : AddSubgroup (PreBlochGroup₂ R) :=
  (dehnSuslin₂ModPreBloch R).ker

/-- **Suslin's Stricter Bloch Group** $\tilde{B}_2(R) := \ker(\tilde{\delta}_2 : \mathcal{P}(R) \to \tilde{S}^2_{\mathbb{Z}} R^\times)$. -/
def SuslinBlochGroup₂ : AddSubgroup (PreBlochGroup₂ R) :=
  (dehnSuslin₂SymModPreBloch R).ker

variable {R}

/-- Compatibility `antisymToExteriorZ ∘ dehnSuslin₂SymModPreBloch R = dehnSuslin₂ModPreBloch R`. -/
theorem antisymToExteriorZ_comp_dehnSuslin₂SymModPreBloch :
    antisymToExteriorZ.comp (dehnSuslin₂SymModPreBloch R) = dehnSuslin₂ModPreBloch R := by
  apply QuotientAddGroup.addMonoidHom_ext
  ext a
  rfl

/-- Inclusion $\tilde{B}_2(R) \le B_2(R)$. -/
theorem suslinBlochGroup₂_le_blochGroup₂ :
    SuslinBlochGroup₂ R ≤ BlochGroup₂ R := by
  intro x hx
  rw [BlochGroup₂, AddMonoidHom.mem_ker, ← antisymToExteriorZ_comp_dehnSuslin₂SymModPreBloch,
    AddMonoidHom.comp_apply]
  rw [SuslinBlochGroup₂, AddMonoidHom.mem_ker] at hx
  rw [hx, map_zero]

/-- Any unit $\zeta \in R^\times$ satisfying $\zeta^2 - \zeta + 1 = 0$ in `[CommRing R]`
(for example in $\mathbb{Z}[\zeta_6]$) is an `AdmissibleUnit R` with $1 - \zeta = \zeta^{-1}$. -/
def admissibleOfPhi6 (ζ : Rˣ) (hζ : (ζ : R) ^ 2 - (ζ : R) + 1 = 0) : AdmissibleUnit R where
  u := ζ
  oneSub := ζ⁻¹
  val_oneSub := by
    linear_combination (↑ζ⁻¹ : R) * hζ + (1 - (ζ : R)) * ζ.mul_inv

/-- **Cyclotomic figure-eight class over `[CommRing R]`:** if $\zeta^2 - \zeta + 1 = 0$, then
$\llbracket [\zeta] \rrbracket \in B_2(R)$ on the nose, and $2\,\llbracket [\zeta] \rrbracket \in \tilde{B}_2(R)$. -/
theorem admissibleOfPhi6_mem_blochGroup₂ (ζ : Rˣ) (hζ : (ζ : R) ^ 2 - (ζ : R) + 1 = 0) :
    preBlochClass (admissibleOfPhi6 ζ hζ) ∈ BlochGroup₂ R ∧
      2 • preBlochClass (admissibleOfPhi6 ζ hζ) ∈ SuslinBlochGroup₂ R := by
  refine ⟨?_, ?_⟩
  · change dehnSuslin₂ R (gen₂ (admissibleOfPhi6 ζ hζ)) = 0
    simp [dehnSuslin₂, admissibleOfPhi6, ofMul_inv]
  · change dehnSuslin₂Sym R (2 • gen₂ (admissibleOfPhi6 ζ hζ)) = 0
    rw [map_nsmul]
    simp only [dehnSuslin₂Sym, suslinSymbol_gen₂, admissibleOfPhi6, ofMul_inv, map_neg, smul_neg]
    rw [two_smul_antisymWedgeZ_self, neg_zero]

end PreBlochCommRing

/-! ## Section 3: Kummer Inversion & Duplication Relations + Goncharov Weight-3 `goncharovDelta₃` -/

section KummerAndGoncharovB3

variable {R : Type*} [CommRing R]

private theorem units_inv_neg (u : Rˣ) : (-u)⁻¹ = -u⁻¹ :=
  inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])

/-- **Exact free-group identity for Dupont–Sah reflection constancy:**
`fiveTermRel p.reflect - fiveTermRel p.swap = ([x] + [1 - x]) - ([y] + [1 - y])`. -/
theorem fiveTermRel_reflect_sub_swap (p : RogersUnitPair R) :
    fiveTermRel p.reflect - fiveTermRel p.swap =
      (gen₂ p.entry₁ + gen₂ p.entry₁.reflect) -
        (gen₂ p.entry₂ + gen₂ p.entry₂.reflect) := by
  have h1 : p.reflect.entry₁ = p.entry₁.reflect := AdmissibleUnit.ext_u rfl
  have h2 : p.reflect.entry₂ = p.entry₂.reflect := AdmissibleUnit.ext_u rfl
  have h3 : p.reflect.entry₃ = p.swap.entry₅ := AdmissibleUnit.ext_u rfl
  have h4 : p.reflect.entry₄ = p.swap.entry₄ := by
    apply AdmissibleUnit.ext_u
    dsimp only [RogersUnitPair.reflect, RogersUnitPair.swap, RogersUnitPair.entry₄]
    rw [mul_comm p.oneSubY p.x, mul_comm p.oneSubX p.y]
  have h5 : p.reflect.entry₅ = p.swap.entry₃ := AdmissibleUnit.ext_u rfl
  have hs1 : p.swap.entry₁ = p.entry₂ := AdmissibleUnit.ext_u rfl
  have hs2 : p.swap.entry₂ = p.entry₁ := AdmissibleUnit.ext_u rfl
  simp only [fiveTermRel, h1, h2, h3, h4, h5, hs1, hs2]
  abel

/-- **Dupont–Sah Reflection Constancy in `PreBlochGroup₂ R`:** for every `RogersUnitPair R`,
$\llbracket [x] + [1 - x] \rrbracket = \llbracket [y] + [1 - y] \rrbracket$ in $\mathcal{P}(R)$. -/
theorem preBloch_reflection_const (p : RogersUnitPair R) :
    preBlochClass p.entry₁ + preBlochClass p.entry₁.reflect =
      preBlochClass p.entry₂ + preBlochClass p.entry₂.reflect := by
  rw [← sub_eq_zero]
  change QuotientAddGroup.mk
      ((gen₂ p.entry₁ + gen₂ p.entry₁.reflect) - (gen₂ p.entry₂ + gen₂ p.entry₂.reflect)) =
    (0 : PreBlochGroup₂ R)
  rw [← fiveTermRel_reflect_sub_swap p, QuotientAddGroup.eq_zero_iff]
  exact AddSubgroup.sub_mem _
    (AddSubgroup.subset_closure ⟨p.reflect, rfl⟩)
    (AddSubgroup.subset_closure ⟨p.swap, rfl⟩)

/-- Reflection sum $[a] + [1 - a]$ maps to $0$ on the nose under `dehnSuslin₂`. -/
theorem dehnSuslin₂_reflection_eq_zero (a : AdmissibleUnit R) :
    dehnSuslin₂ R (gen₂ a + gen₂ a.reflect) = 0 := by
  simp only [dehnSuslin₂, map_add, suslinSymbol_gen₂, AdmissibleUnit.reflect]
  exact wedgeZ_add_swap _ _

/-- Under `dehnSuslin₂`, $[a] + [a^{-1}]$ maps to $a \wedge_{\mathbb{Z}} (-1)$. -/
theorem dehnSuslin₂_inversion_eq_wedge_neg_one (a : AdmissibleUnit R) :
    dehnSuslin₂ R (gen₂ a + gen₂ a.invUnit) =
      wedgeZ (Additive.ofMul a.u) (Additive.ofMul (-1 : Rˣ)) := by
  have hneg : (-a.u⁻¹ : Rˣ) = (-1 : Rˣ) * a.u⁻¹ := by ext; simp
  have hneg1_inv : (-1 : Rˣ)⁻¹ = (-1 : Rˣ) := by ext; norm_num
  have hsign :
      -(wedgeZ (Additive.ofMul a.u)) (Additive.ofMul (-1 : Rˣ)) =
        (wedgeZ (Additive.ofMul a.u)) (Additive.ofMul (-1 : Rˣ)) := by
    rw [← map_neg, ← ofMul_inv, hneg1_inv]
  calc dehnSuslin₂ R (gen₂ a + gen₂ a.invUnit)
      = -(wedgeZ (Additive.ofMul a.u)) (Additive.ofMul (-1 : Rˣ)) := by
          simp only [dehnSuslin₂, map_add, suslinSymbol_gen₂, AdmissibleUnit.invUnit, hneg,
            ofMul_mul, ofMul_inv, map_neg, AddMonoidHom.neg_apply, wedgeZ_self, neg_zero]
          abel
    _ = (wedgeZ (Additive.ofMul a.u)) (Additive.ofMul (-1 : Rˣ)) := hsign

/-- **Inversion 2-torsion under `dehnSuslin₂`:** $2 \cdot \delta_2([a] + [a^{-1}]) = 0$ over
**every** `[CommRing R]`. -/
theorem two_smul_dehnSuslin₂_inversion_eq_zero (a : AdmissibleUnit R) :
    2 • dehnSuslin₂ R (gen₂ a + gen₂ a.invUnit) = 0 := by
  rw [dehnSuslin₂_inversion_eq_wedge_neg_one, ← map_nsmul]
  have h2 : 2 • Additive.ofMul (-1 : Rˣ) = 0 := by
    rw [← ofMul_pow]
    have hsq : (-1 : Rˣ) ^ 2 = 1 := by ext; norm_num
    rw [hsq, ofMul_one]
  rw [h2, map_zero]

/-- **Doubling-admissible unit** in `[CommRing R]`: a unit $u \in R^\times$ such that both
$1 - u \in R^\times$ and $1 + u \in R^\times$ (so $u, -u, u^{-1}, -u^{-1}, u^2, u^{-2}$ are all
admissible and $u - u^{-1} = -u^{-1}(1 - u)(1 + u) \in R^\times$). -/
structure DoublingAdmissible (R : Type*) [CommRing R] where
  /-- Primary unit $u \in R^\times$. -/
  u : Rˣ
  /-- Unit witness for $1 - u$. -/
  oneSubU : Rˣ
  /-- Unit witness for $1 + u$. -/
  oneAddU : Rˣ
  /-- Value identity $\mathrm{oneSubU} = 1 - u$. -/
  val_oneSubU : (oneSubU : R) = 1 - (u : R)
  /-- Value identity $\mathrm{oneAddU} = 1 + u$. -/
  val_oneAddU : (oneAddU : R) = 1 + (u : R)

/-- Primary `AdmissibleUnit R` $u$ from `DoublingAdmissible R`. -/
def DoublingAdmissible.posUnit (d : DoublingAdmissible R) : AdmissibleUnit R :=
  ⟨d.u, d.oneSubU, d.val_oneSubU⟩

/-- Negated `AdmissibleUnit R` $-u$ from `DoublingAdmissible R` ($1 - (-u) = 1 + u$). -/
def DoublingAdmissible.negUnit (d : DoublingAdmissible R) : AdmissibleUnit R where
  u := -d.u
  oneSub := d.oneAddU
  val_oneSub := by simp only [Units.val_neg, d.val_oneAddU]; ring

/-- Squared `AdmissibleUnit R` $u^2$ from `DoublingAdmissible R` ($1 - u^2 = (1 - u)(1 + u)$). -/
def DoublingAdmissible.sqUnit (d : DoublingAdmissible R) : AdmissibleUnit R where
  u := d.u ^ 2
  oneSub := d.oneSubU * d.oneAddU
  val_oneSub := by
    simp only [Units.val_mul, Units.val_pow_eq_pow_val, d.val_oneSubU, d.val_oneAddU]
    ring

/-- Rogers unit pair $(u, u^{-1})$ associated to `d : DoublingAdmissible R`, using
$u - u^{-1} = -u^{-1}(1 - u)(1 + u) \in R^\times$ (requiring **no** $2 \in R^\times$). -/
def DoublingAdmissible.rogersPairUInv (d : DoublingAdmissible R) : RogersUnitPair R where
  x := d.u
  y := d.u⁻¹
  oneSubX := d.oneSubU
  oneSubY := -d.u⁻¹ * d.oneSubU
  xSubY := -d.u⁻¹ * d.oneSubU * d.oneAddU
  val_oneSubX := d.val_oneSubU
  val_oneSubY := by
    simp only [Units.val_mul, Units.val_neg, d.val_oneSubU]
    linear_combination d.u.mul_inv
  val_xSubY := by
    simp only [Units.val_mul, Units.val_neg, d.val_oneSubU, d.val_oneAddU]
    linear_combination (d.u : R) * d.u.mul_inv

/-- Exact expansion of `fiveTermRel d.rogersPairUInv` (`(u, u⁻¹)`):
$[u] - [u^{-1}] + [u^{-2}] - [-u^{-1}] + [-u]$. -/
theorem fiveTermRel_rogersPairUInv (d : DoublingAdmissible R) :
    fiveTermRel d.rogersPairUInv =
      gen₂ d.posUnit - gen₂ d.posUnit.invUnit + gen₂ d.sqUnit.invUnit -
        gen₂ d.negUnit.invUnit + gen₂ d.negUnit := by
  have h1 : d.rogersPairUInv.entry₁ = d.posUnit := AdmissibleUnit.ext_u rfl
  have h2 : d.rogersPairUInv.entry₂ = d.posUnit.invUnit := AdmissibleUnit.ext_u rfl
  have h3 : d.rogersPairUInv.entry₃ = d.sqUnit.invUnit := by
    apply AdmissibleUnit.ext_u
    dsimp only [DoublingAdmissible.rogersPairUInv, RogersUnitPair.entry₃,
      DoublingAdmissible.sqUnit, AdmissibleUnit.invUnit]
    rw [sq, mul_inv]
  have h4 : d.rogersPairUInv.entry₄ = d.negUnit.invUnit := by
    apply AdmissibleUnit.ext_u
    dsimp only [DoublingAdmissible.rogersPairUInv, RogersUnitPair.entry₄,
      DoublingAdmissible.negUnit, AdmissibleUnit.invUnit]
    rw [units_inv_neg]
    have hden : d.u * (-d.u⁻¹ * d.oneSubU) = -d.oneSubU := by
      rw [neg_mul, mul_neg, ← mul_assoc, mul_inv_cancel, one_mul]
    rw [hden, units_inv_neg, mul_neg, mul_inv_cancel_right]
  have h5 : d.rogersPairUInv.entry₅ = d.negUnit := by
    apply AdmissibleUnit.ext_u
    dsimp only [DoublingAdmissible.rogersPairUInv, RogersUnitPair.entry₅,
      DoublingAdmissible.negUnit]
    rw [mul_inv, units_inv_neg, inv_inv, neg_mul, mul_neg, mul_comm d.u d.oneSubU⁻¹,
      mul_inv_cancel_left]
  rw [fiveTermRel, h1, h2, h3, h4, h5]

/-- Exact expansion of `fiveTermRel d.rogersPairUInv.swap` (`(u⁻¹, u)`):
$[u^{-1}] - [u] + [u^2] - [-u] + [-u^{-1}]$. -/
theorem fiveTermRel_rogersPairInvU (d : DoublingAdmissible R) :
    fiveTermRel d.rogersPairUInv.swap =
      gen₂ d.posUnit.invUnit - gen₂ d.posUnit + gen₂ d.sqUnit -
        gen₂ d.negUnit + gen₂ d.negUnit.invUnit := by
  have h1 : d.rogersPairUInv.swap.entry₁ = d.posUnit.invUnit := AdmissibleUnit.ext_u rfl
  have h2 : d.rogersPairUInv.swap.entry₂ = d.posUnit := AdmissibleUnit.ext_u rfl
  have h3 : d.rogersPairUInv.swap.entry₃ = d.sqUnit := by
    apply AdmissibleUnit.ext_u
    dsimp only [DoublingAdmissible.rogersPairUInv, RogersUnitPair.swap,
      RogersUnitPair.entry₃, DoublingAdmissible.sqUnit]
    rw [inv_inv, sq]
  have h4 : d.rogersPairUInv.swap.entry₄ = d.negUnit := by
    apply AdmissibleUnit.ext_u
    dsimp only [DoublingAdmissible.rogersPairUInv, RogersUnitPair.swap,
      RogersUnitPair.entry₄, DoublingAdmissible.negUnit]
    have hden : d.u * (-d.u⁻¹ * d.oneSubU) = -d.oneSubU := by
      rw [neg_mul, mul_neg, ← mul_assoc, mul_inv_cancel, one_mul]
    rw [mul_inv, inv_inv, hden, neg_mul, mul_comm d.u d.oneSubU⁻¹, mul_inv_cancel_left]
  have h5 : d.rogersPairUInv.swap.entry₅ = d.negUnit.invUnit := by
    apply AdmissibleUnit.ext_u
    dsimp only [DoublingAdmissible.rogersPairUInv, RogersUnitPair.swap,
      RogersUnitPair.entry₅, DoublingAdmissible.negUnit, AdmissibleUnit.invUnit]
    rw [units_inv_neg, mul_inv_cancel_right]
  rw [fiveTermRel, h1, h2, h3, h4, h5]

/-- **Exact Kummer Inversion on Squares in `PreBlochGroup₂ R`:**
for every `d : DoublingAdmissible R`, $\llbracket [u^2] \rrbracket + \llbracket [u^{-2}] \rrbracket = 0$
on the nose in $\mathcal{P}(R)$ (proved from `fiveTerm(u, u⁻¹) + fiveTerm(u⁻¹, u)`). -/
theorem preBloch_kummer_inversion_sq (d : DoublingAdmissible R) :
    preBlochClass d.sqUnit + preBlochClass d.sqUnit.invUnit = 0 := by
  change QuotientAddGroup.mk (gen₂ d.sqUnit + gen₂ d.sqUnit.invUnit) = (0 : PreBlochGroup₂ R)
  have hsum :
      gen₂ d.sqUnit + gen₂ d.sqUnit.invUnit =
        fiveTermRel d.rogersPairUInv + fiveTermRel d.rogersPairUInv.swap := by
    rw [fiveTermRel_rogersPairUInv, fiveTermRel_rogersPairInvU]
    abel
  rw [hsum, QuotientAddGroup.eq_zero_iff]
  exact AddSubgroup.add_mem _
    (AddSubgroup.subset_closure ⟨d.rogersPairUInv, rfl⟩)
    (AddSubgroup.subset_closure ⟨d.rogersPairUInv.swap, rfl⟩)

/-- **Exact Kummer Duplication–Inversion Identity in `PreBlochGroup₂ R`:**
$$\llbracket [u^2] \rrbracket - 2\bigl(\llbracket [u] \rrbracket + \llbracket [-u] \rrbracket\bigr) =
  -\bigl(\llbracket [u] \rrbracket + \llbracket [u^{-1}] \rrbracket\bigr) -
   \bigl(\llbracket [-u] \rrbracket + \llbracket [-u^{-1}] \rrbracket\bigr).$$ -/
theorem preBloch_duplication_inversion_defect (d : DoublingAdmissible R) :
    preBlochClass d.sqUnit - 2 • (preBlochClass d.posUnit + preBlochClass d.negUnit) =
      -(preBlochClass d.posUnit + preBlochClass d.posUnit.invUnit) -
        (preBlochClass d.negUnit + preBlochClass d.negUnit.invUnit) := by
  have hrel : QuotientAddGroup.mk (fiveTermRel d.rogersPairUInv.swap) = (0 : PreBlochGroup₂ R) := by
    rw [QuotientAddGroup.eq_zero_iff]
    exact AddSubgroup.subset_closure ⟨d.rogersPairUInv.swap, rfl⟩
  rw [fiveTermRel_rogersPairInvU] at hrel
  simp only [QuotientAddGroup.mk_add, QuotientAddGroup.mk_sub] at hrel
  rw [← sub_eq_zero, ← hrel]
  change (QuotientAddGroup.mk (gen₂ d.sqUnit) -
      2 • (QuotientAddGroup.mk (gen₂ d.posUnit) + QuotientAddGroup.mk (gen₂ d.negUnit))) -
    (-(QuotientAddGroup.mk (gen₂ d.posUnit) + QuotientAddGroup.mk (gen₂ d.posUnit.invUnit)) -
      (QuotientAddGroup.mk (gen₂ d.negUnit) + QuotientAddGroup.mk (gen₂ d.negUnit.invUnit))) =
    QuotientAddGroup.mk (gen₂ d.posUnit.invUnit) - QuotientAddGroup.mk (gen₂ d.posUnit) +
      QuotientAddGroup.mk (gen₂ d.sqUnit) - QuotientAddGroup.mk (gen₂ d.negUnit) +
      QuotientAddGroup.mk (gen₂ d.negUnit.invUnit)
  rw [two_nsmul]
  abel

/-- **Unconditional Kummer Duplication Annihilation under `dehnSuslin₂`:**
$\delta_2\bigl(2([u] + [-u]) - [u^2]\bigr) = 0$ in $R^\times \wedge_{\mathbb{Z}} R^\times$ over
**every** `[CommRing R]`. -/
theorem dehnSuslin₂_duplication_eq_zero (d : DoublingAdmissible R) :
    dehnSuslin₂ R (2 • (gen₂ d.posUnit + gen₂ d.negUnit) - gen₂ d.sqUnit) = 0 := by
  have hneg : (-d.u : Rˣ) = (-1 : Rˣ) * d.u := by ext; simp
  have h2neg : 2 • Additive.ofMul (-1 : Rˣ) = 0 := by
    rw [← ofMul_pow]
    have hsq : (-1 : Rˣ) ^ 2 = 1 := by ext; norm_num
    rw [hsq, ofMul_one]
  simp only [dehnSuslin₂, map_sub, map_nsmul, map_add, suslinSymbol_gen₂,
    DoublingAdmissible.posUnit, DoublingAdmissible.negUnit, DoublingAdmissible.sqUnit,
    hneg, sq, ofMul_mul, AddMonoidHom.add_apply]
  have hkill : 2 • wedgeZ (Additive.ofMul (-1 : Rˣ)) (Additive.ofMul d.oneAddU) = 0 := by
    rw [two_nsmul, ← AddMonoidHom.add_apply, ← map_add, ← two_nsmul, h2neg, map_zero,
      AddMonoidHom.zero_apply]
  rw [smul_add, smul_add, hkill, zero_add]
  abel

variable (R)

/-- **Goncharov's Weight-3 Coboundary (`goncharovDelta₃`):**
$$\delta_3 : \mathbb{Z}[\mathrm{AdmissibleUnit}\;R] \longrightarrow
  \mathcal{P}(R) \otimes_{\mathbb{Z}} R^\times_{\mathrm{add}}, \qquad
  [a] \longmapsto \llbracket [a] \rrbracket \otimes_{\mathbb{Z}} a.$$ -/
def goncharovDelta₃ :
    FreeAbelianGroup (AdmissibleUnit R) →+ (PreBlochGroup₂ R ⊗[ℤ] Additive Rˣ) :=
  FreeAbelianGroup.lift fun a => preBlochClass a ⊗ₜ[ℤ] Additive.ofMul a.u

/-- Kernel of `goncharovDelta₃ R` (weight-3 pre-Bloch / `B₃` cocycle subgroup). -/
def KernelGoncharovDelta₃ : AddSubgroup (FreeAbelianGroup (AdmissibleUnit R)) :=
  (goncharovDelta₃ R).ker

variable {R}

/-- Weight-3 Kummer inversion coboundary identity:
$\delta_3([a] - [a^{-1}]) = (\llbracket [a] \rrbracket + \llbracket [a^{-1}] \rrbracket) \otimes_{\mathbb{Z}} a$. -/
theorem goncharovDelta₃_kummer_inversion (a : AdmissibleUnit R) :
    goncharovDelta₃ R (gen₂ a - gen₂ a.invUnit) =
      (preBlochClass a + preBlochClass a.invUnit) ⊗ₜ[ℤ] Additive.ofMul a.u := by
  simp only [goncharovDelta₃, gen₂, map_sub, FreeAbelianGroup.lift_apply_of,
    AdmissibleUnit.invUnit, ofMul_inv, TensorProduct.tmul_neg, sub_neg_eq_add,
    TensorProduct.add_tmul]

/-- **Unconditional Weight-3 Square Inversion (`[u²] - [u⁻²] ∈ ker δ₃`):**
for every `d : DoublingAdmissible R`, $[u^2] - [u^{-2}] \in \ker(\mathrm{goncharovDelta}_3\;R)$. -/
theorem sq_sub_inv_sq_mem_ker_goncharovDelta₃ (d : DoublingAdmissible R) :
    gen₂ d.sqUnit - gen₂ d.sqUnit.invUnit ∈ KernelGoncharovDelta₃ R := by
  rw [KernelGoncharovDelta₃, AddMonoidHom.mem_ker, goncharovDelta₃_kummer_inversion,
    preBloch_kummer_inversion_sq d, TensorProduct.zero_tmul]

/-- **Weight-3 Goncharov Duplication Coboundary Formula:**
$$\delta_3\bigl([u^2] - 4([u] + [-u])\bigr) =
  2 \cdot \Bigl(\bigl(\llbracket [u^2] \rrbracket - 2(\llbracket [u] \rrbracket + \llbracket [-u] \rrbracket)\bigr)
  \otimes_{\mathbb{Z}} u\Bigr).$$ -/
theorem goncharovDelta₃_kummer_duplication (d : DoublingAdmissible R) :
    goncharovDelta₃ R (gen₂ d.sqUnit - 4 • (gen₂ d.posUnit + gen₂ d.negUnit)) =
      2 • ((preBlochClass d.sqUnit - 2 • (preBlochClass d.posUnit + preBlochClass d.negUnit)) ⊗ₜ[ℤ]
        Additive.ofMul d.u) := by
  have hneg : (-d.u : Rˣ) = (-1 : Rˣ) * d.u := by ext; simp
  have h2neg : Additive.ofMul (-1 : Rˣ) + Additive.ofMul (-1 : Rˣ) = 0 := by
    rw [← ofMul_mul]
    have hsq : (-1 : Rˣ) * (-1 : Rˣ) = 1 := by ext; norm_num
    rw [hsq, ofMul_one]
  have h2tmul :
      preBlochClass d.negUnit ⊗ₜ[ℤ] Additive.ofMul (-1 : Rˣ) +
        preBlochClass d.negUnit ⊗ₜ[ℤ] Additive.ofMul (-1 : Rˣ) = 0 := by
    rw [← TensorProduct.tmul_add, h2neg, TensorProduct.tmul_zero]
  have hkill : 4 • (preBlochClass d.negUnit ⊗ₜ[ℤ] Additive.ofMul (-1 : Rˣ)) = 0 := by
    rw [show (4 : ℕ) = 2 * 2 by rfl, mul_smul,
      two_nsmul (preBlochClass d.negUnit ⊗ₜ[ℤ] Additive.ofMul (-1 : Rˣ)), h2tmul, smul_zero]
  simp only [goncharovDelta₃, gen₂, map_sub, map_nsmul, map_add,
    FreeAbelianGroup.lift_apply_of]
  change preBlochClass d.sqUnit ⊗ₜ[ℤ] Additive.ofMul (d.u ^ 2) -
      4 • (preBlochClass d.posUnit ⊗ₜ[ℤ] Additive.ofMul d.u +
        preBlochClass d.negUnit ⊗ₜ[ℤ] Additive.ofMul (-d.u)) = _
  rw [sq, ofMul_mul, hneg, ofMul_mul, TensorProduct.tmul_add, TensorProduct.tmul_add,
    smul_add, smul_add, hkill, zero_add]
  rw [two_nsmul (preBlochClass d.posUnit + preBlochClass d.negUnit),
    TensorProduct.sub_tmul, TensorProduct.add_tmul, TensorProduct.add_tmul]
  simp only [show (4 : ℕ) = 2 + 2 from rfl, add_smul, two_nsmul]
  abel

/-- **Unconditional Fourth-Power Duplication in `PreBlochGroup₂ R` & `ker goncharovDelta₃`:**
given $i \in R^\times$ with $i^2 = -1$ and doubling-admissible witnesses for $w$, $i w$, and $w^2$,
both $\llbracket [w^4] \rrbracket = 2(\llbracket [w^2] \rrbracket + \llbracket [-w^2] \rrbracket)$ in
$\mathcal{P}(R)$ and $[w^4] - 4([w^2] + [-w^2]) \in \ker(\mathrm{goncharovDelta}_3\;R)$ hold unconditionally. -/
theorem pow_four_duplication_mem_ker_goncharovDelta₃
    (i : Rˣ) (hi : (i : R) ^ 2 = -1)
    (dw diw dw2 : DoublingAdmissible R)
    (hdiw : diw.u = i * dw.u) (hdw2 : dw2.u = dw.u ^ 2) :
    preBlochClass dw2.sqUnit = 2 • (preBlochClass dw2.posUnit + preBlochClass dw2.negUnit) ∧
      gen₂ dw2.sqUnit - 4 • (gen₂ dw2.posUnit + gen₂ dw2.negUnit) ∈
        KernelGoncharovDelta₃ R := by
  have hpos : dw2.posUnit = dw.sqUnit := AdmissibleUnit.ext_u hdw2
  have hneg : dw2.negUnit = diw.sqUnit := by
    apply AdmissibleUnit.ext_u
    ext
    simp only [DoublingAdmissible.negUnit, DoublingAdmissible.sqUnit, hdw2, hdiw,
      Units.val_neg, Units.val_pow_eq_pow_val, Units.val_mul]
    linear_combination -(dw.u : R) ^ 2 * hi
  have hdup :
      preBlochClass dw2.sqUnit - 2 • (preBlochClass dw2.posUnit + preBlochClass dw2.negUnit) = 0 := by
    rw [preBloch_duplication_inversion_defect dw2, hpos, hneg,
      preBloch_kummer_inversion_sq dw, preBloch_kummer_inversion_sq diw, neg_zero, sub_zero]
  refine ⟨sub_eq_zero.mp hdup, ?_⟩
  rw [KernelGoncharovDelta₃, AddMonoidHom.mem_ker, goncharovDelta₃_kummer_duplication dw2,
    hdup, TensorProduct.zero_tmul, smul_zero]

/-! ### Concrete Non-Vacuous Rational Witnesses (`AdmissibleUnit ℚ`, `RogersUnitPair ℚ`, `DoublingAdmissible ℚ`) -/

/-- Rational unit $1/2 \in \mathbb{Q}^\times$. -/
def ratHalfUnit : ℚˣ :=
  ⟨1 / 2, 2, by norm_num, by norm_num⟩

/-- Concrete `AdmissibleUnit ℚ` at $u = 1/2$ ($1 - 1/2 = 1/2$). -/
def ratHalfAdmissible : AdmissibleUnit ℚ where
  u := ratHalfUnit
  oneSub := ratHalfUnit
  val_oneSub := by simp [ratHalfUnit]; norm_num

/-- Concrete `RogersUnitPair ℚ` at $(x, y) = (2, 3)$ ($1 - x = -1$, $1 - y = -2$, $x - y = -1$). -/
def ratTwoThreeRogersUnitPair : RogersUnitPair ℚ where
  x := ⟨2, 1 / 2, by norm_num, by norm_num⟩
  y := ⟨3, 1 / 3, by norm_num, by norm_num⟩
  oneSubX := -1
  oneSubY := ⟨-2, -1 / 2, by norm_num, by norm_num⟩
  xSubY := -1
  val_oneSubX := by norm_num
  val_oneSubY := by norm_num
  val_xSubY := by norm_num

/-- Concrete `DoublingAdmissible ℚ` at $u = 1/2$ ($1 - u = 1/2$, $1 + u = 3/2$). -/
def ratHalfDoublingAdmissible : DoublingAdmissible ℚ where
  u := ratHalfUnit
  oneSubU := ratHalfUnit
  oneAddU := ⟨3 / 2, 2 / 3, by norm_num, by norm_num⟩
  val_oneSubU := by simp [ratHalfUnit]; norm_num
  val_oneAddU := by simp [ratHalfUnit]; norm_num

end KummerAndGoncharovB3

end

end BlochSuslinAndGoncharovB3
end MathlibExt
