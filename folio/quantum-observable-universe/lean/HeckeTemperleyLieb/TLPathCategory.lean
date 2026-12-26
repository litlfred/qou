import HeckeTemperleyLieb.TLPathCommutative
import MathlibExt.CategoryTheory.Monoidal.LinPresheafLocal

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The category of paths on a bipartite graph

The functions on the paths from `u` to `v` are the morphisms of a category with one object for each
vertex, over the Temperley–Lieb category. The composition is the product of functions times a unit:
moving a cap past the second factor costs the quotient of the eigenvector at its two ends, and the
power that corrects this is half of the length of the first path, which makes sense when the graph
is bipartite.

* `half`: half of the length of a path, corrected by the colours of its ends;
* `pathCat`: the category of paths;
* `monObj_repCat`: its endomorphism algebra at `v` is the algebra of closed functions.

-- Ref: [ostrik2003] https://arxiv.org/abs/math/0111139, §3
-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §6
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w)
  (hε : δ * ε = 1) {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))
  {s : V → ℕ} (hs : ∀ a x, A a x → (s a + s x) % 2 = 1) (hs1 : ∀ a, s a ≤ 1)

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
include hs in
/-- The length of a path on a bipartite graph has the parity of its ends. -/
theorem parity (p : IPath A) (n : ℕ) : (s (p.1 0) + s (p.1 n) + n) % 2 = 0 := by
  induction n with
  | zero => omega
  | succ n ih => have := hs _ _ (p.2 n); omega

/-- Half of the length of a path from `u` to `x`, corrected by the colours of the ends. -/
def half (s : V → ℕ) (u x : V) (n : ℕ) : ℕ := (n + s u - s x) / 2

/-- The factor that makes the product natural. -/
def fac (μ : V → Kˣ) (s : V → ℕ) (u x v : V) (n : ℕ) : Kˣ := (μ v * (μ x)⁻¹) ^ half s u x n

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem fac_closed (u v : V) (n : ℕ) : fac μ s u v v n = 1 := by
  rw [fac, mul_inv_cancel, one_pow]

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
/-- A non-zero function on the paths from `u` to `x` of length `n` forces the parity of `n`. -/
theorem Seg.parity {u x : V} {n : ℕ} {l : IPath A → K} (hs : ∀ a x, A a x → (s a + s x) % 2 = 1)
    (hl : Seg u x n l) (h : l ≠ 0) : (s u + s x + n) % 2 = 0 := by
  obtain ⟨p, hp⟩ := Function.ne_iff.1 h
  obtain ⟨h1, h2⟩ := hl.2 p hp
  rw [← h1, ← h2]
  exact TLPathPresheaf.parity hs p n

/-- **The product of a function on the paths from `u` to `x` with one on the paths from `x` to
`v`.** -/
noncomputable def segMul {u x v : V} {X Y : TLMonObj T hε} :
    segs H hε u x X →ₗ[K] segs H hε x v Y →ₗ[K] segs H hε u v (X ⊗ Y) := by
  refine LinearMap.mk₂ K (fun l m => ⟨((fac μ s u x v (X.X.a + 1) : Kˣ) : K) •
    prod (X.X.a + 1) l.1 m.1, ?_⟩) ?_ ?_ ?_ ?_
  · refine Submodule.smul_mem _ _ ⟨?_, ?_⟩
    · have := closed_prod l.2.1 m.2.1
      rwa [show X.X.a + 1 + (Y.X.a + 1) = (X ⊗ Y).X.a + 1 from ?_] at this
      show _ = X.X.a + Y.X.a + 1 + 1
      omega
    · refine (gMap_tensHom_seg H hε hμ X.p Y.p l.2.1 m.2.1).trans ?_
      rw [l.2.2, m.2.2, mul_inv_cancel, Units.val_one, one_smul]
  · exact fun l l' m => Subtype.ext (funext fun p => by
      show (_ : K) * ((l.1 p + l'.1 p) * m.1 (shift _ p)) =
        _ * (l.1 p * m.1 (shift _ p)) + _ * (l'.1 p * m.1 (shift _ p))
      rw [add_mul, mul_add])
  · exact fun c l m => Subtype.ext ((congrArg _ (prod_smul_left c _ _ _)).trans (smul_comm _ _ _))
  · exact fun l m m' => Subtype.ext (funext fun p => by
      show (_ : K) * (l.1 p * (m.1 (shift _ p) + m'.1 (shift _ p))) =
        _ * (l.1 p * m.1 (shift _ p)) + _ * (l.1 p * m'.1 (shift _ p))
      rw [mul_add, mul_add])
  · exact fun c l m => Subtype.ext ((congrArg _ (prod_smul_right c _ _ _)).trans (smul_comm _ _ _))

include hs hs1 in
theorem segMul_natural {u x v : V} {X X' Y Y' : TLMonObj T hε} (f : X ⟶ X') (g : Y ⟶ Y')
    (l : segs H hε u x X') (m : segs H hε x v Y') :
    (segLin H hε u v).res (f ⊗ₘ g) (segMul H hε hμ (s := s) l m) =
      segMul H hε hμ (s := s) ((segLin H hε u x).res f l) ((segLin H hε x v).res g m) := by
  refine Subtype.ext ?_
  show gMap H hε (tensHom f.f g.f) ((_ : K) • prod (X'.X.a + 1) l.1 m.1) =
    (_ : K) • prod (X.X.a + 1) (gMap H hε f.f l.1) (gMap H hε g.f m.1)
  rw [map_smul, gMap_tensHom_seg H hε hμ f.f g.f l.2.1 m.2.1]
  by_cases h1 : gMap H hε f.f l.1 = 0
  · have h2 : prod (X.X.a + 1) (0 : IPath A → K) (gMap H hε g.f m.1) = 0 :=
      funext fun _ => zero_mul _
    rw [h1, h2, smul_zero, smul_zero, smul_zero]
  have h2 : l.1 ≠ 0 := fun h => h1 (by rw [h, map_zero])
  have p1 := Seg.parity hs (closed_gMap H hε x f.f l.2.1) h1
  have p2 := Seg.parity hs l.2.1 h2
  rw [smul_smul, ← Units.val_mul]
  congr 2
  have hu := hs1 u
  have hx := hs1 x
  rw [fac, fac, half, half]
  generalize μ x = a, μ v = b
  have e : (a * b⁻¹ : Kˣ) = (b * a⁻¹)⁻¹ := by rw [mul_inv_rev, inv_inv]
  rw [e]
  generalize (b * a⁻¹ : Kˣ) = c
  -- both corrections of the half lengths agree
  obtain ⟨d, hd, hd'⟩ : ∃ d : ℤ, (((X'.X.a + 1 + s u - s x) / 2 : ℕ) : ℤ) = (X'.X.a / 2 : ℕ) + d ∧
      (((X.X.a + 1 + s u - s x) / 2 : ℕ) : ℤ) = (X.X.a / 2 : ℕ) + d :=
    ⟨(((X'.X.a + 1 + s u - s x) / 2 : ℕ) : ℤ) - (X'.X.a / 2 : ℕ), by omega, by omega⟩
  rw [← zpow_natCast c ((X'.X.a + 1 + s u - s x) / 2),
    ← zpow_natCast c ((X.X.a + 1 + s u - s x) / 2),
    hd, hd', inv_pow, inv_pow, inv_inv, zpow_add, zpow_add, zpow_natCast, zpow_natCast]
  rw [mul_comm (c ^ (X'.X.a / 2)), mul_assoc, mul_inv_cancel_left, mul_comm]

include hs hs1 in
theorem segMul_assoc {u x y v : V} {X Y Z : TLMonObj T hε} (l : segs H hε u x X)
    (m : segs H hε x y Y) (n : segs H hε y v Z) :
    (segLin H hε u v).res (α_ X Y Z).hom
      (segMul H hε hμ (s := s) l (segMul H hε hμ (s := s) m n)) =
      segMul H hε hμ (s := s) (segMul H hε hμ (s := s) l m) n := by
  have hz : ((fac μ s u x v (X.X.a + 1) : Kˣ) : K) • prod (X.X.a + 1) l.1
      (((fac μ s x y v (Y.X.a + 1) : Kˣ) : K) • prod (Y.X.a + 1) m.1 n.1) =
      (segMul H hε hμ (s := s) (segMul H hε hμ (s := s) l m) n).1 := by
    show _ = ((fac μ s u y v (X.X.a + Y.X.a + 1 + 1) : Kˣ) : K) •
      prod (X.X.a + Y.X.a + 1 + 1) (((fac μ s u x y (X.X.a + 1) : Kˣ) : K) •
        prod (X.X.a + 1) l.1 m.1) n.1
    rw [prod_smul_left, prod_smul_right,
      show X.X.a + Y.X.a + 1 + 1 = X.X.a + 1 + (Y.X.a + 1) by omega, ← prod_assoc]
    have z1 : ∀ i (z : IPath A → K), prod i 0 z = 0 := fun _ z => funext fun _ => zero_mul _
    have z2 : ∀ i (z : IPath A → K), prod i z 0 = 0 := fun _ z => funext fun _ => mul_zero _
    by_cases h1 : l.1 = 0
    · simp only [h1, z1, smul_zero]
    by_cases h2 : m.1 = 0
    · simp only [h2, z1, z2, smul_zero]
    have p1 := Seg.parity hs l.2.1 h1
    have p2 := Seg.parity hs m.2.1 h2
    rw [smul_smul, smul_smul, ← Units.val_mul, ← Units.val_mul]
    congr 2
    have hu := hs1 u
    have hx := hs1 x
    have hy := hs1 y
    have h5 : half s u y (X.X.a + 1 + (Y.X.a + 1)) =
        half s u x (X.X.a + 1) + half s x y (Y.X.a + 1) := by unfold half; omega
    have h6 : (μ v * (μ x)⁻¹ : Kˣ) = (μ v * (μ y)⁻¹) * (μ y * (μ x)⁻¹) := by
      rw [mul_assoc, inv_mul_cancel_left]
    rw [fac, fac, fac, fac, h5, h6, mul_pow, pow_add, mul_right_comm]
  refine Subtype.ext ?_
  show gMap H hε (α_ X Y Z).hom.f _ = _
  refine (congrArg _ hz).trans ?_
  rw [tlAssoc_hom_f, gMap_comp, gMap_eqToHom]
  exact (segMul H hε hμ (s := s) (segMul H hε hμ (s := s) l m) n).2.2

include hs hs1 in
/-- **The category of paths on a bipartite graph.** -/
noncomputable def pathCat : LinPresheafCat K (TLMonObj T hε) V where
  hom := segLin H hε
  mul := segMul H hε hμ (s := s)
  one v := ⟨eta K A v, closed_eta v, gMap_vacIdem H hε v⟩
  res_mul := segMul_natural H hε hμ hs hs1
  assoc := segMul_assoc H hε hμ hs hs1
  one_mul {u v X} x := Subtype.ext (by
    show gMap H hε (λ_ X).hom.f x.1 = ((fac μ s u u v 2 : Kˣ) : K) • prod 2 (eta K A u) x.1
    rw [tlLeftUnitor_hom_f, gMap_comp, x.2.2, gMap_uL_seg H hε hμ _ x.2.1, fac, half,
      show (2 + s u - s u) / 2 = 1 by omega, pow_one])
  mul_one {u v X} x := Subtype.ext (by
    show gMap H hε (ρ_ X).hom.f x.1 =
      ((fac μ s u v v (X.X.a + 1) : Kˣ) : K) • prod (X.X.a + 1) x.1 (eta K A v)
    rw [tlRightUnitor_hom_f, gMap_comp, x.2.2, gMap_uR H hε _ x.2.1, fac_closed, Units.val_one,
      one_smul])

variable {v : V} {B : TLMonObj T hε} (R : (pathAlg H hε v hμ).Rep B)

/-- An object that represents the closed functions represents the endomorphisms of `v`. -/
def repCat : ((pathCat H hε hμ hs hs1).alg v).toAlg.Rep B := ⟨R.u, R.bij⟩

/-- Both descriptions of `B` give the same algebra. -/
theorem monObj_repCat : (repCat H hε hμ hs hs1 R).monObj = R.monObj := by
  refine MonObj.ext _ _ ?_
  refine R.hom_ext ?_
  refine ((repCat H hε hμ hs hs1 R).res_mul_u).trans (Eq.trans ?_ R.res_mul_u.symm)
  refine Subtype.ext ?_
  show ((fac μ s v v v (B.X.a + 1) : Kˣ) : K) • prod (B.X.a + 1) R.u.1 R.u.1 = _
  rw [fac_closed, Units.val_one, one_smul]
  rfl

end QOU.HeckeTemperleyLieb.TLPathPresheaf
