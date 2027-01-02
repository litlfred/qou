import MathlibExt.QuantumCoordinate.SerreRelations

/-!
# The tensor product of integrable modules of a quantum group

* `IntMod.tens`: the tensor product of two integrable modules is integrable.

*Idea.* The operators `Δ(E_i)`, `Δ(F_i)`, `Δ(K_i)` on `V ⊗ W` satisfy the relations other than the Serre relations by direct computation. The Serre
relations then hold because the module is integrable for every quantum `sl₂` (`IntMod.of`).

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 3.1.4
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset TensorProduct
open QuantumWeight.PBWCrystal.Lusztig (Gens)

variable {K : Type*} [CommRing K]

namespace IntMod

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {q : Kˣ}
variable {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] (M : IntMod C q V) (M' : IntMod C q W)

theorem l_e (i j : I) : (((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V) * M.g.e j =
    pz (q ^ C.d i) (-C.A i j) • (M.g.e j * ((M.g.k i)⁻¹ : (Module.End K V)ˣ)) := by
  have := (M.rel.ke i j).inv'; rw [pz_pow, mul_neg]; exact this
theorem l_f (i j : I) : (((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V) * M.g.f j =
    pz (q ^ C.d i) (C.A i j) • (M.g.f j * ((M.g.k i)⁻¹ : (Module.End K V)ˣ)) := by
  have := (M.rel.kf i j).inv'; rw [neg_neg] at this; rw [pz_pow]; exact this

omit [DecidableEq I] in
theorem pz_symm (i j : I) (n : ℤ) : pz (q ^ C.d i) (n * C.A i j) = pz (q ^ C.d j) (n * C.A j i) := by
  rw [pz_pow, pz_pow]; congr 1; linear_combination n * C.symm i j

variable (G : Gen q)

/-- The generators on `V ⊗ W`. -/
noncomputable def tg : Gens I (Module.End K (V ⊗[K] W)) where
  e i := IntSl2.tE (M.sl G i) (M'.sl G i)
  f i := IntSl2.tF (M.sl G i) (M'.sl G i)
  k i := ⟨TensorProduct.map (M.sl G i).k (M'.sl G i).k, TensorProduct.map (M.sl G i).l (M'.sl G i).l,
    ((M.sl G i).tens (M'.sl G i)).kl, ((M.sl G i).tens (M'.sl G i)).lk⟩

theorem tg_e (i : I) : (M.tg M' G).e i = TensorProduct.map (M.g.e i) 1 + TensorProduct.map (M.g.k i : Module.End K V) (M'.g.e i) := rfl
theorem tg_f (i : I) : (M.tg M' G).f i = TensorProduct.map 1 (M'.g.f i) +
    TensorProduct.map (M.g.f i) (((M'.g.k i)⁻¹ : (Module.End K W)ˣ) : Module.End K W) := add_comm _ _
theorem tg_k (i : I) : ((M.tg M' G).k i : Module.End K (V ⊗[K] W)) =
    TensorProduct.map (M.g.k i : Module.End K V) (M'.g.k i : Module.End K W) := rfl

theorem ll (i j : I) : Commute ((((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V)) ((((M.g.k j)⁻¹ : (Module.End K V)ˣ) : Module.End K V)) :=
  Lusztig.ll M.rel i j

/-- **The tensor product of integrable modules.** -/
noncomputable def tens : IntMod C q (V ⊗[K] W) := IntMod.of G (M.tg M' G)
  (kk := fun i j => Units.ext (by
    change TensorProduct.map _ _ * TensorProduct.map _ _ = TensorProduct.map _ _ * TensorProduct.map _ _
    rw [← TensorProduct.map_mul, ← TensorProduct.map_mul]
    exact congrArg₂ _ (M.k_comm i j) (M'.k_comm i j)))
  (ke := fun i j => by
    change _ = pz q _ • _
    rw [← pz_pow, tg_k, tg_e, mul_add, add_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul,
      ← TensorProduct.map_mul, M.k_e, M'.k_e, M.k_comm, TensorProduct.map_smul_left, TensorProduct.map_smul_right, smul_add, one_mul, mul_one])
  (kf := fun i j => by
    change _ = pz q _ • _
    have h : (M'.g.k i : Module.End K W) * ((M'.g.k j)⁻¹ : (Module.End K W)ˣ) = ((M'.g.k j)⁻¹ : (Module.End K W)ˣ) * M'.g.k i :=
      Lusztig.kl M'.rel i j
    rw [← mul_neg, ← pz_pow, tg_k, tg_f, mul_add, add_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul, ← TensorProduct.map_mul,
      ← TensorProduct.map_mul, M.k_f, M'.k_f, h, TensorProduct.map_smul_left, TensorProduct.map_smul_right, smul_add, one_mul, mul_one])
  (ef := fun i j => by
    have h1 := M.rel.ef i j
    have h2 := M'.rel.ef i j
    have h3 := M.k_f i j
    have h4 := M'.l_e j i
    have h5 : pz (q ^ C.d i) (-C.A i j) = pz (q ^ C.d j) (-C.A j i) := by simpa using pz_symm (C := C) (q := q) i j (-1)
    have e : (M.tg M' G).e i * (M.tg M' G).f j - (M.tg M' G).f j * (M.tg M' G).e i =
        TensorProduct.map (M.g.e i * M.g.f j - M.g.f j * M.g.e i) (((M'.g.k j)⁻¹ : (Module.End K W)ˣ) : Module.End K W) +
        TensorProduct.map (M.g.k i : Module.End K V) (M'.g.e i * M'.g.f j - M'.g.f j * M'.g.e i) := by
      rw [tg_e, tg_f]
      simp only [mul_add, add_mul, ← TensorProduct.map_mul, one_mul, mul_one, h3, h4, h5, TensorProduct.map_smul_left,
        TensorProduct.map_smul_right, sub_eq_add_neg, TensorProduct.map_add_left, TensorProduct.map_add_right]
      rw [← neg_one_smul K (M.g.f j * M.g.e i), ← neg_one_smul K (M'.g.f j * M'.g.e i), TensorProduct.map_smul_left,
        TensorProduct.map_smul_right]
      module
    rw [e, h1, h2]
    by_cases hij : i = j
    · subst hij
      rw [if_pos rfl, if_pos rfl, if_pos rfl, TensorProduct.map_smul_left, TensorProduct.map_smul_right, ← smul_add]
      congr 1
      change _ = TensorProduct.map (M.g.k i : Module.End K V) (M'.g.k i : Module.End K W) -
        TensorProduct.map (((M.g.k i)⁻¹ : (Module.End K V)ˣ) : Module.End K V) (((M'.g.k i)⁻¹ : (Module.End K W)ˣ) : Module.End K W)
      refine TensorProduct.ext' fun v w => ?_
      simp only [LinearMap.add_apply, LinearMap.sub_apply, map_tmul, sub_tmul, tmul_sub]; abel
    · rw [if_neg hij, if_neg hij, if_neg hij]; simp)
  (S := fun i => (M.sl G i).tens (M'.sl G i)) (hE := fun _ => rfl) (hF := fun _ => rfl) (hk := fun _ => rfl)

theorem tens_sl (i : I) : (M.tens M' G).sl G i = (M.sl G i).tens (M'.sl G i) := rfl

theorem tens_T (i : I) (z : V ⊗[K] W) :
    (M.tens M' G).T G i z = IntSl2.Th (M.sl G i) (M'.sl G i) (TensorProduct.map (M.T G i) (M'.T G i) z) :=
  IntSl2.T_tens (M.sl G i) (M'.sl G i) (G.i i) z

end IntMod

end MathlibExt.QuantumCoordinate
