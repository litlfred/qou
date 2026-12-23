import MathlibExt.PBWCrystal.LusztigBraid

/-!
# Lusztig's automorphisms of the quantum group, and braid moves in types A to F

`UqG C q r` is the quantum group of a symmetrizable Cartan matrix `C` over a commutative ring: generators `E_i, F_i, K_i^{±1}`
(`K_i` stands for `K_{α_i}`, that is `q^{d_i h_i}`), the weight relations, `[E_i, F_j] = δ_{ij} r_i (K_i − K_i⁻¹)` and the quantum
Serre relations. The scalar `r_i` is the inverse of `q_i − q_i⁻¹`, `q_i = q^{d_i}`.

**Theorem** (`T`, `braidData`). Let the bonds of `C` be simple or double, without triangles, and with only simple other bonds at the
short end of a double bond (`Laced`), and let the scalars be as in `Good`. Then

  `T_i(E_i) = −F_iK_i`, `T_i(F_i) = −K_i⁻¹E_i`, `T_i(K_j) = K_jK_i^{−a_{ij}}`,
  `T_i(E_j) = E_iE_j − q_i⁻¹E_jE_i`, `T_i(F_j) = F_jF_i − q_iF_iF_j` for `a_{ij} = −1`,
  `T_i(E_j) = E_i^{(2)}E_j − q_i⁻¹E_iE_jE_i + q_i⁻²E_jE_i^{(2)}`, and `T_i(F_j) = F_jF_i^{(2)} − q_iF_iF_jF_i + q_i²F_i^{(2)}F_j`
  for `a_{ij} = −2`,

and `T_i` fixes `E_j`, `F_j` for `a_{ij} = 0`. This defines algebra maps that satisfy the braid relations.

*Proof.* `IsUq.twist` says that the new generators satisfy the relations, and `tw_two`, `tw_three`, `tw_four` are the braid
relations on generators. ∎

So `BraidData` has an instance, and the move theorems of `BraidMove` hold in these quantum groups: `move_two`, `move_three` (the last
sentence of Lemma 2.16) and `move_four` (the last sentence of Lemma 2.17). The types `A, B, C, D, E, F` satisfy the hypothesis:
`laced_typeA`, …, `laced_typeF`. Type `G₂` has rank two and is not covered.

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1.3 (`T''_{i,1}`), 39.4.3
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open UqMinus MulOpposite

variable {I : Type*} [DecidableEq I] (C : SymmCartan I) {K : Type*} [CommRing K] (q : Kˣ) (r : I → K)

/-! ### The algebra -/

section Algebra

/-- The generators. -/
inductive Gen (I : Type*)
  | E (i : I)
  | F (i : I)
  | K (i : I)
  | L (i : I)

local notation "ιE" i => FreeAlgebra.ι K (Gen.E i)
local notation "ιF" i => FreeAlgebra.ι K (Gen.F i)
local notation "ιK" i => FreeAlgebra.ι K (Gen.K i)
local notation "ιL" i => FreeAlgebra.ι K (Gen.L i)

/-- The relations. -/
inductive URel : FreeAlgebra K (Gen I) → FreeAlgebra K (Gen I) → Prop
  | kl (i : I) : URel ((ιK i) * ιL i) 1
  | lk (i : I) : URel ((ιL i) * ιK i) 1
  | kk (i j : I) : URel ((ιK i) * ιK j) ((ιK j) * ιK i)
  | ke (i j : I) : URel ((ιK i) * ιE j) (((q ^ ((C.d i : ℤ) * C.A i j) : Kˣ) : K) • ((ιE j) * ιK i))
  | kf (i j : I) : URel ((ιK i) * ιF j) (((q ^ (-((C.d i : ℤ) * C.A i j)) : Kˣ) : K) • ((ιF j) * ιK i))
  | ef (i j : I) : URel ((ιE i) * (ιF j) - (ιF j) * ιE i) (if i = j then r i • ((ιK i) - ιL i) else 0)
  | se (i j : I) (h : i ≠ j) : URel (serreElt C q i j (ιE i) (ιE j)) 0
  | sf (i j : I) (h : i ≠ j) : URel (serreElt C q i j (ιF i) (ιF j)) 0

/-- **The quantum group** of the Cartan matrix `C`. -/
abbrev UqG : Type _ := RingQuot (URel C q r)

namespace UqG

/-- The quotient map. -/
noncomputable def mk : FreeAlgebra K (Gen I) →ₐ[K] UqG C q r := RingQuot.mkAlgHom K (URel C q r)

/-- `E_i`. -/
noncomputable def E (i : I) : UqG C q r := mk C q r (ιE i)
/-- `F_i`. -/
noncomputable def F (i : I) : UqG C q r := mk C q r (ιF i)
/-- `K_i`, a unit. -/
noncomputable def k (i : I) : (UqG C q r)ˣ where
  val := mk C q r (ιK i)
  inv := mk C q r (ιL i)
  val_inv := by rw [← map_mul, mk, RingQuot.mkAlgHom_rel K (URel.kl i), map_one]
  inv_val := by rw [← map_mul, mk, RingQuot.mkAlgHom_rel K (URel.lk i), map_one]

theorem mk_serreElt (i j : I) (x y : FreeAlgebra K (Gen I)) :
    mk C q r (serreElt C q i j x y) = serreElt C q i j (mk C q r x) (mk C q r y) := by
  simp only [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow]

/-- The generators as a family. -/
noncomputable def gen : Gens I (UqG C q r) := ⟨E C q r, F C q r, k C q r⟩

theorem isUq : IsUq C q r (gen C q r) where
  kk i j := by
    apply Units.ext
    change mk C q r _ * mk C q r _ = mk C q r _ * mk C q r _
    rw [← map_mul, ← map_mul, mk, RingQuot.mkAlgHom_rel K (URel.kk i j)]
  ke i j := by
    change mk C q r _ * mk C q r _ = _ • (mk C q r _ * mk C q r _)
    rw [← map_mul, ← map_mul, ← map_smul, mk, RingQuot.mkAlgHom_rel K (URel.ke i j)]
  kf i j := by
    change mk C q r _ * mk C q r _ = _ • (mk C q r _ * mk C q r _)
    rw [← map_mul, ← map_mul, ← map_smul, mk, RingQuot.mkAlgHom_rel K (URel.kf i j)]
  ef i j := by
    change mk C q r _ * mk C q r _ - mk C q r _ * mk C q r _ = if i = j then r i • (mk C q r _ - mk C q r _) else 0
    rw [← map_mul, ← map_mul, ← map_sub, ← map_sub, ← map_smul]
    have := RingQuot.mkAlgHom_rel K (URel.ef (C := C) (q := q) (r := r) i j)
    rw [mk, this]; split_ifs <;> simp
  se i j h := by
    change serreElt C q i j (mk C q r _) (mk C q r _) = 0
    rw [← mk_serreElt, mk, RingQuot.mkAlgHom_rel K (URel.se i j h), map_zero]
  sf i j h := by
    change serreElt C q i j (mk C q r _) (mk C q r _) = 0
    rw [← mk_serreElt, mk, RingQuot.mkAlgHom_rel K (URel.sf i j h), map_zero]

variable {C q r} {A : Type*} [Ring A] [Algebra K A]

/-- An algebra map out of the quantum group from elements that satisfy the relations. -/
noncomputable def lift {g : Gens I A} (H : IsUq C q r g) : UqG C q r →ₐ[K] A :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K fun
    | Gen.E i => g.e i
    | Gen.F i => g.f i
    | Gen.K i => (g.k i : A)
    | Gen.L i => ((g.k i)⁻¹ : Aˣ), by
    intro x y h
    cases h with
    | kl i => simp
    | lk i => simp
    | kk i j => simpa using congrArg Units.val (H.kk i j).eq
    | ke i j => simpa [Wt] using H.ke i j
    | kf i j => simpa [Wt] using H.kf i j
    | ef i j => have := H.ef i j; split_ifs at this ⊢ <;> simpa using this
    | se i j h => simpa [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow] using H.se i j h
    | sf i j h => simpa [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow] using H.sf i j h⟩

theorem map_lift {g : Gens I A} (H : IsUq C q r g) : (gen C q r).map (lift H) = g := by
  obtain ⟨e, f, u⟩ := g
  unfold gen Gens.map
  congr 1
  · funext i; simp [lift, E, mk]
  · funext i; simp [lift, F, mk]
  · funext i; exact Units.ext (by simp [lift, k, mk])

/-- Algebra maps out of the quantum group are determined on the generators. -/
theorem hom_ext {φ ψ : UqG C q r →ₐ[K] A} (h : (gen C q r).map φ = (gen C q r).map ψ) : φ = ψ := by
  have hk : ∀ i, Units.map (φ : UqG C q r →* A) (k C q r i) = Units.map (ψ : UqG C q r →* A) (k C q r i) := fun i =>
    congrFun (congrArg Gens.k h) i
  apply RingQuot.ringQuot_ext' K
  apply FreeAlgebra.hom_ext
  funext x
  cases x with
  | E i => exact congrFun (congrArg Gens.e h) i
  | F i => exact congrFun (congrArg Gens.f h) i
  | K i => exact congrArg Units.val (hk i)
  | L i => exact congrArg (fun u : Aˣ => ((u⁻¹ : Aˣ) : A)) (hk i)

end UqG

end Algebra

/-! ### The automorphisms -/

section Action

variable {C q r} (hC : Laced C) (G : Good C q r)

/-- **Lusztig's `T_i`.** -/
noncomputable def T (i : I) : UqG C q r →ₐ[K] UqG C q r := UqG.lift ((UqG.isUq C q r).twist hC G i)

local notation "𝐠" => UqG.gen C q r

theorem map_T (i : I) : Gens.map (T hC G i) 𝐠 = tw C q i 𝐠 := UqG.map_lift _
theorem map_comp {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B] (φ : A →ₐ[K] B) (ψ : UqG C q r →ₐ[K] A) :
    Gens.map (φ.comp ψ) 𝐠 = Gens.map φ (Gens.map ψ 𝐠) := by
  unfold Gens.map; congr 1
/-- `T_i(T_j(F_m))`, and the same for longer words. -/
theorem T_F (i j : I) : T hC G i ((𝐠).f j) = tF C q 𝐠 i j := congrFun (congrArg Gens.f (map_T hC G i)) j
theorem T_tF (g : Gens I (UqG C q r)) (i j m : I) : T hC G i (tF C q g j m) = tF C q (g.map (T hC G i)) j m :=
  (tF_map _ j m).symm

theorem T_comp (i j : I) : Gens.map ((T hC G i).comp (T hC G j)) 𝐠 = tw C q j (tw C q i 𝐠) := by
  rw [map_comp, map_T, ← tw_map, map_T]

theorem braid_two {i j : I} (hij : i ≠ j) (h : C.A i j = 0) :
    (T hC G i).comp (T hC G j) = (T hC G j).comp (T hC G i) := by
  refine UqG.hom_ext ?_
  rw [T_comp, T_comp, tw_two hC (UqG.isUq C q r) hij h]

theorem braid_three {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) :
    (T hC G i).comp ((T hC G j).comp (T hC G i)) = (T hC G j).comp ((T hC G i).comp (T hC G j)) := by
  refine UqG.hom_ext ?_
  simp only [map_comp, map_T, ← tw_map]
  exact tw_three hC (UqG.isUq C q r) G h h'

theorem braid_four {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) :
    (T hC G i).comp ((T hC G j).comp ((T hC G i).comp (T hC G j)))
      = (T hC G j).comp ((T hC G i).comp ((T hC G j).comp (T hC G i))) := by
  have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
  refine UqG.hom_ext ?_
  simp only [map_comp, map_T, ← tw_map]
  exact (tw_four hC (UqG.isUq C q r) G h h' hd).symm

omit [DecidableEq I] in
theorem dp_two (i : I) {A : Type*} [Ring A] [Algebra K A] (x : A) : dp (q ^ C.d i) x 2 = half C q i • (x * x) := by
  rw [dp, half, pow_two]
  congr 2
  simp [qFac, UqSl2Mod.qInt_succ]

/-- **The quantum group with Lusztig's automorphisms is an instance** of the setting of `BraidMove`. -/
noncomputable def braidData : BraidData C q (UqG C q r) where
  F := (𝐠).f
  T := T hC G
  serre := (UqG.isUq C q r).sf
  braid_two i j h := by
    by_cases hij : i = j
    · rw [hij]
    · exact braid_two hC G hij h
  T_F_zero i j h := by rw [T_F, tF_zero h]
  braid_three _ _ h h' := braid_three hC G h h'
  T_F_one i j h := by rw [T_F, tF_one h]
  TT_F i j h h' := by rw [T_F, T_tF, map_T, TT_f hC (UqG.isUq C q r) G h h']
  braid_four _ _ h h' := braid_four hC G h h'
  T_F_two i j h h' := by
    rw [T_F, tF_two h', dp_two]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
    have hh := half_mul G j
    linear_combination (norm := module) -hh • ((𝐠).f j * ((𝐠).f i * (𝐠).f j))
  TT_F_long i j h h' := by
    have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
    have H := UqG.isUq C q r
    rw [T_F, T_tF, map_T, tF, flip_tw, long_e hC (H.flip hC) G.flip h h' hd, half_inv, dp_two]
    change half C q j • ((𝐠).f j * tF C q 𝐠 i j - tF C q 𝐠 i j * (𝐠).f j) = _
    have h2 : ((q ^ C.d i : Kˣ) : K) = ((q ^ C.d j : Kˣ) : K) ^ 2 := by rw [hd, pow_mul, Units.val_pow_eq_pow_val]
    rw [tF_one h, h2]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
    have hh := half_mul G j
    linear_combination (norm := module) -hh • ((𝐠).f j * ((𝐠).f i * (𝐠).f j))
  TT_F_short i j h h' := by
    have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
    have h2 : ((q ^ C.d i : Kˣ) : K) = ((q ^ C.d j : Kˣ) : K) ^ 2 := by rw [hd, pow_mul, Units.val_pow_eq_pow_val]
    rw [T_F, T_tF, map_T, tF, flip_tw, short_e ((UqG.isUq C q r).flip hC) G.flip h h' hd, pp_inv, ← h2]
    rfl
  TTT_F_long i j h h' := by
    have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
    rw [T_F, T_tF, T_tF, map_T, ← tw_map, map_T, tF, flip_tw, flip_tw,
      long_back hC ((UqG.isUq C q r).flip hC) G.flip h h' hd]
    rfl
  TTT_F_short i j h h' := by
    have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
    rw [T_F, T_tF, T_tF, map_T, ← tw_map, map_T, tF, flip_tw, flip_tw,
      short_back hC ((UqG.isUq C q r).flip hC) G.flip h h' hd]
    rfl

end Action

/-! ### Braid moves -/

section Moves

variable {C q}

omit [DecidableEq I] in
/-- At `q = 0` all scalars exist. -/
theorem exists_good {S : Subring K} (hS : AtZero S q) : ∃ r : I → K, Good C q r := by
  have hp := fun i => hS.pow (C.d_pos i)
  have unit : ∀ i, ∀ y ∈ S, IsUnit (1 + ((q ^ C.d i : Kˣ) : K) * y) := fun i y hy => by
    obtain ⟨b, -, hb⟩ := (hp i).inv y hy
    exact isUnit_of_mul_eq_one _ b hb
  have h : ∀ i, ∃ x : K, x * (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) = 1 := by
    intro i
    obtain ⟨b, -, hb⟩ := (hp i).inv (-((q ^ C.d i : Kˣ) : K)) (S.neg_mem (hp i).mem)
    have h1 := qp (q ^ C.d i)
    exact ⟨-(((q ^ C.d i : Kˣ) : K) * b), by linear_combination hb + b * h1⟩
  choose r hr using h
  refine ⟨r, hr, fun i => ?_, fun i => ?_, fun i => ?_⟩
  · have := unit i _ (hp i).mem
    rwa [← pow_two] at this
  · have := unit i _ (S.add_mem (hp i).mem (S.pow_mem (hp i).mem 3))
    rwa [show 1 + ((q ^ C.d i : Kˣ) : K) * (((q ^ C.d i : Kˣ) : K) + ((q ^ C.d i : Kˣ) : K) ^ 3)
      = 1 + ((q ^ C.d i : Kˣ) : K) ^ 2 + ((q ^ C.d i : Kˣ) : K) ^ 4 by ring] at this
  · have := unit i _ (S.pow_mem (hp i).mem 3)
    rwa [show 1 + ((q ^ C.d i : Kˣ) : K) * ((q ^ C.d i : Kˣ) : K) ^ 3 = 1 + ((q ^ C.d i : Kˣ) : K) ^ 4 by ring] at this

variable {r} {S : Subring K} (hS : AtZero S q) (hC : Laced C) (G : Good C q r)

/-- **Lemma 2.16, last sentence, 2-term move**, in types `A` to `F`: in any word, the data of two adjacent commuting letters
are exchanged with the letters, and the other data do not change.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
that the classes of the PBW monomials are the elements of `B(∞)`, in types `B`, `C`, `F` above rank two; for `A`, `D`, `E` see `Saito`) -/
theorem move_two {i j : I} (hij : i ≠ j) (h : C.A i j = 0) (a b : List (I × ℕ)) (c₁ c₂ : ℕ) :
    Cong q ((braidData hC G).lat S ((a ++ [(i, c₁), (j, c₂)] ++ b).map Prod.fst))
      ((braidData hC G).mon (a ++ [(j, c₂), (i, c₁)] ++ b)) ((braidData hC G).mon (a ++ [(i, c₁), (j, c₂)] ++ b)) := by
  have := ((braidData hC G).move_A1 (S := S) hij h (zero_symm h) (a.map Prod.fst) (b.map Prod.fst)).2 a b rfl rfl c₁ c₂
  simpa using this

include hS

/-- **Lemma 2.16, last sentence, 3-term move**, in types `A` to `F`, with the formulas of the paper: if `(c₁, c₁₂, c₂)`
are the data at three letters `i, j, i` of a word, those at `j, i, j` are `(c₂', c₁₂', c₁')`, and the other data do not
change.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
that the classes of the PBW monomials are the elements of `B(∞)`, in types `B`, `C`, `F` above rank two; for `A`, `D`, `E` see `Saito`) -/
theorem move_three [Nontrivial K] {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) (a b : List (I × ℕ))
    {c₁ c₁₂ c₂ c₁' c₁₂' c₂' : ℕ} (h₁ : (c₁' : ℤ) = max (c₁₂ : ℤ) (c₁ + c₁₂ - c₂)) (h₁₂ : (c₁₂' : ℤ) = min (c₁ : ℤ) c₂)
    (h₂ : (c₂' : ℤ) = max (c₁₂ : ℤ) (c₂ + c₁₂ - c₁)) :
    Cong q ((braidData hC G).lat S ((a ++ [(i, c₁), (j, c₁₂), (i, c₂)] ++ b).map Prod.fst))
      ((braidData hC G).mon (a ++ [(j, c₂'), (i, c₁₂'), (j, c₁')] ++ b))
      ((braidData hC G).mon (a ++ [(i, c₁), (j, c₁₂), (i, c₂)] ++ b)) := by
  have key := ((braidData hC G).move_A2 hS h h' (a.map Prod.fst) (b.map Prod.fst)).2 a b rfl rfl (c₁, c₁₂, c₂)
  obtain ⟨m₁, m₁₂, m₂⟩ := A2.M_eq c₁ c₁₂ c₂
  have e₁ : (A2.M (c₁, c₁₂, c₂)).1 = c₁' := by omega
  have e₁₂ : (A2.M (c₁, c₁₂, c₂)).2.1 = c₁₂' := by omega
  have e₂ : (A2.M (c₁, c₁₂, c₂)).2.2 = c₂' := by omega
  rw [e₁, e₁₂, e₂] at key
  simpa using key

/-- **Lemma 2.17, last sentence, 4-term move**, in types `B`, `C`, `F`, with the formulas of the paper: let `i` be the long
end of a double bond and `j` the short one. If `(c₁, c₁₂, c₁₂₂, c₂)` are the data at four letters `i, j, i, j` of a word, those at
`j, i, j, i` are `(c₂', c₁₂₂', c₁₂', c₁')`, and the other data do not change.
Cited result: arxiv-1606.01978v2#lemma:2.17 (part; missing:
that the classes of the PBW monomials are the elements of `B(∞)`, in types `B`, `C`, `F` above rank two; for `A`, `D`, `E` see `Saito`) -/
theorem move_four [Nontrivial K] {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (a b : List (I × ℕ))
    {c₁ c₁₂ c₁₂₂ c₂ c₁' c₁₂' c₁₂₂' c₂' : ℕ} {p₁ p₂ : ℤ}
    (hp₁ : p₁ = min (min ((c₁ : ℤ) + c₁₂) (c₁ + c₂)) (c₁₂₂ + c₂))
    (hp₂ : p₂ = min (min (2 * (c₁ : ℤ) + c₁₂) (2 * c₁ + c₂)) (2 * c₁₂₂ + c₂))
    (h₁ : (c₁' : ℤ) = c₁ + c₁₂ + c₁₂₂ - p₁) (h₁₂ : (c₁₂' : ℤ) = 2 * p₁ - p₂) (h₁₂₂ : (c₁₂₂' : ℤ) = p₂ - p₁)
    (h₂ : (c₂' : ℤ) = c₁₂ + 2 * c₁₂₂ + c₂ - p₂) :
    Cong q ((braidData hC G).lat S ((a ++ [(i, c₁), (j, c₁₂), (i, c₁₂₂), (j, c₂)] ++ b).map Prod.fst))
      ((braidData hC G).mon (a ++ [(j, c₂'), (i, c₁₂₂'), (j, c₁₂'), (i, c₁')] ++ b))
      ((braidData hC G).mon (a ++ [(i, c₁), (j, c₁₂), (i, c₁₂₂), (j, c₂)] ++ b)) := by
  have key := ((braidData hC G).move_B2 hS h h' (a.map Prod.fst) (b.map Prod.fst)).2 a b rfl rfl (c₁, c₁₂, c₁₂₂, c₂)
  obtain ⟨m₁, m₁₂, m₁₂₂, m₂⟩ := B2.M_eq c₁ c₁₂ c₁₂₂ c₂
  rw [← hp₁] at m₁ m₁₂ m₁₂₂
  rw [← hp₂] at m₁₂ m₁₂₂ m₂
  have e₁ : (B2.M (c₁, c₁₂, c₁₂₂, c₂)).1 = c₁' := by omega
  have e₁₂ : (B2.M (c₁, c₁₂, c₁₂₂, c₂)).2.1 = c₁₂' := by omega
  have e₁₂₂ : (B2.M (c₁, c₁₂, c₁₂₂, c₂)).2.2.1 = c₁₂₂' := by omega
  have e₂ : (B2.M (c₁, c₁₂, c₁₂₂, c₂)).2.2.2 = c₂' := by omega
  rw [e₁, e₁₂, e₁₂₂, e₂] at key
  simpa using key

/-- The `S`-span of the PBW monomials does not change under a braid move. -/
theorem lat_move [Nontrivial K] {i j : I} (hij : i ≠ j) (u v : List I) :
    (C.A i j = 0 → (braidData hC G).lat S (u ++ [j, i] ++ v) = (braidData hC G).lat S (u ++ [i, j] ++ v)) ∧
    (C.A i j = -1 → C.A j i = -1 →
      (braidData hC G).lat S (u ++ [j, i, j] ++ v) = (braidData hC G).lat S (u ++ [i, j, i] ++ v)) ∧
    (C.A i j = -1 → C.A j i = -2 →
      (braidData hC G).lat S (u ++ [j, i, j, i] ++ v) = (braidData hC G).lat S (u ++ [i, j, i, j] ++ v)) :=
  ⟨fun h => ((braidData hC G).move_A1 (S := S) hij h (zero_symm h) u v).1,
    fun h h' => ((braidData hC G).move_A2 hS h h' u v).1, fun h h' => ((braidData hC G).move_B2 hS h h' u v).1⟩

omit hS in
/-- The quantum group is not zero: `E_i, F_i ↦ 0`, `K_i ↦ 1` is an algebra map to `K`. -/
theorem uqG_nontrivial [Nontrivial K] : Nontrivial (UqG C q r) := by
  have hs : ∀ i j : I, i ≠ j → serreElt C q i j (0 : K) 0 = 0 := by
    intro i j _; simp [serreElt, QuantumWeight.serre]
  have H : IsUq C q r (⟨fun _ => (0 : K), fun _ => 0, fun _ => 1⟩ : Gens I K) :=
    ⟨fun _ _ => Commute.refl _, fun _ _ => by simp [Wt], fun _ _ => by simp [Wt], fun _ _ => by simp, hs, hs⟩
  exact (UqG.lift H).toRingHom.domain_nontrivial

end Moves

/-! ### The types A to F -/

section Types

/-- The Cartan matrix of a graph with vertices of length `1` (short) or `2` (long). -/
def ofGraph {n : ℕ} (adj : Fin n → Fin n → Prop) [DecidableRel adj] (long : Fin n → Prop) [DecidablePred long]
    (hadj : ∀ i j, adj i j → adj j i) : SymmCartan (Fin n) where
  A i j := if i = j then 2 else if adj i j then (if long j ∧ ¬long i then -2 else -1) else 0
  d i := if long i then 2 else 1
  d_pos i := by split_ifs <;> norm_num
  diag i := if_pos rfl
  offDiag i j h := by rw [if_neg h]; split_ifs <;> norm_num
  symm i j := by
    by_cases hij : i = j
    · subst hij; rfl
    have : adj i j ↔ adj j i := ⟨hadj i j, hadj j i⟩
    simp only [hij, Ne.symm hij, this, if_false]
    split_ifs <;> simp_all

/-- Conditions on the graph that give `Laced`. -/
theorem laced_ofGraph {n : ℕ} {adj : Fin n → Fin n → Prop} [DecidableRel adj] {long : Fin n → Prop} [DecidablePred long]
    {hadj : ∀ i j, adj i j → adj j i} (tree : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → adj i j → adj i k → ¬adj j k)
    (short : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → adj i j → adj i k → ¬long i → long j → ¬long k) :
    Laced (ofGraph adj long hadj) where
  entry i j h := by
    have : adj i j ↔ adj j i := ⟨hadj i j, hadj j i⟩
    simp only [ofGraph, h, Ne.symm h, this, if_false]
    split_ifs <;> simp_all
  tree i j k h1 h2 h3 hj hk := by
    simp only [ofGraph, h1, h2, h3, if_false] at hj hk ⊢
    rw [if_neg]
    exact tree i j k h1 h2 h3 (by by_contra h; simp [h] at hj) (by by_contra h; simp [h] at hk)
  short i j k hj h1 h2 hk := by
    have h3 : i ≠ j := by rintro rfl; simp [ofGraph] at hj
    simp only [ofGraph, h3, h1.symm, h1, if_false] at hj hk ⊢
    have a1 : adj i j := by by_contra h; simp [h] at hj
    have a2 : adj i k := by by_contra h; simp [h] at hk
    have a3 : long j ∧ ¬long i := by by_contra h; simp [a1, h] at hj
    have a4 := short i j k h3 h1.symm h2.symm a1 a2 a3.2 a3.1
    simp [a2, hadj i k a2, a3.2, a4]

/-- A chain `0 − 1 − ⋯ − (n−1)`. -/
def chain (n : ℕ) (i j : Fin n) : Prop := (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i
instance (n : ℕ) : DecidableRel (chain n) := fun _ _ => inferInstanceAs (Decidable (_ ∨ _))
/-- A chain of `n − 1` vertices, with the last vertex joined to the vertex `b`. -/
def branch (n b : ℕ) (i j : Fin n) : Prop :=
  ((i : ℕ) + 1 = j ∧ (j : ℕ) + 1 < n) ∨ ((j : ℕ) + 1 = i ∧ (i : ℕ) + 1 < n) ∨ ((i : ℕ) = b ∧ (j : ℕ) + 1 = n ∧ (i : ℕ) ≠ j) ∨
    ((j : ℕ) = b ∧ (i : ℕ) + 1 = n ∧ (i : ℕ) ≠ j)
instance (n b : ℕ) : DecidableRel (branch n b) := fun _ _ => inferInstanceAs (Decidable (_ ∨ _))

/-- Type `A_n`. -/
def typeA (n : ℕ) : SymmCartan (Fin n) := ofGraph (chain n) (fun _ => False) (by unfold chain; omega)
/-- Type `B_n`: only the last vertex is short. -/
def typeB (n : ℕ) : SymmCartan (Fin n) := ofGraph (chain n) (fun i => (i : ℕ) + 1 < n) (by unfold chain; omega)
/-- Type `C_n`: only the last vertex is long. -/
def typeC (n : ℕ) : SymmCartan (Fin n) := ofGraph (chain n) (fun i => (i : ℕ) + 1 = n) (by unfold chain; omega)
/-- Type `D_n`: the vertex `n − 1` is joined to `n − 3`. -/
def typeD (n : ℕ) : SymmCartan (Fin n) := ofGraph (branch n (n - 3)) (fun _ => False) (by unfold branch; omega)
/-- Type `E_n`: the vertex `n − 1` is joined to `2`. -/
def typeE (n : ℕ) : SymmCartan (Fin n) := ofGraph (branch n 2) (fun _ => False) (by unfold branch; omega)
/-- Type `F₄`: the first two vertices are long. -/
def typeF : SymmCartan (Fin 4) := ofGraph (chain 4) (fun i => (i : ℕ) < 2) (by unfold chain; omega)

local macro "chain_omega" : tactic => `(tactic| (intros; simp only [chain, branch, ne_eq, Fin.ext_iff] at * <;> omega))

theorem laced_typeA (n : ℕ) : Laced (typeA n) := laced_ofGraph (by chain_omega) (by chain_omega)
theorem laced_typeB (n : ℕ) : Laced (typeB n) := laced_ofGraph (by chain_omega) (by chain_omega)
theorem laced_typeC (n : ℕ) : Laced (typeC n) := laced_ofGraph (by chain_omega) (by chain_omega)
theorem laced_typeD (n : ℕ) (hn : 4 ≤ n) : Laced (typeD n) :=
  laced_ofGraph (by chain_omega) (by chain_omega)
theorem laced_typeE (n : ℕ) (hn : 6 ≤ n) : Laced (typeE n) :=
  laced_ofGraph (by chain_omega) (by chain_omega)
theorem laced_typeF : Laced typeF := laced_ofGraph (by chain_omega) (by chain_omega)

end Types

end QuantumWeight.PBWCrystal.Lusztig
