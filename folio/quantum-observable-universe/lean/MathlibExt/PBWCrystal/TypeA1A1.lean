import MathlibExt.PBWCrystal.Sigma

/-!
# The two PBW bases of `U_q^-(sl₂ × sl₂)` at `q = 0`

Two orthogonal simple roots: `a₁₂ = a₂₁ = 0`. The Serre relation is `F₁F₂ = F₂F₁`.

**Theorem** (`isCrystalPair`; Salisbury–Schultze–Tingley Lemma 2.16(1)). The monomials `F₁^{(c₁)}F₂^{(c₂)}` and
`F₂^{(c₂)}F₁^{(c₁)}` are the PBW bases of the reduced words `(1,2)` and `(2,1)`. Each spans `L(∞)` and represents
every element of `B(∞)` once, and one element of `B(∞)` has the same exponent at each root for both words.

*Proof.* The two monomials with the same exponents are equal, since `F₁` and `F₂` commute. They form a basis,
because in coordinates `F₁` and `F₂` act on functions on `ℕ²` by `f ↦ [a] f(a−1,b)` and
`f ↦ [b] f(a,b−1)`, and these two operators commute. ∎

Read by position in the word, as in the paper, the label `(a, b)` of `(1,2)` goes to `(b, a)` for `(2,1)`.
-/

namespace QuantumWeight.PBWCrystal.A1A1

open UqMinus UqSl2Mod

/-- The Cartan matrix of type `A₁ × A₁`. -/
def cartan : SymmCartan (Fin 2) where
  A i j := if i = j then 2 else 0
  d := ![1, 1]
  d_pos i := by fin_cases i <;> simp
  diag i := by fin_cases i <;> simp
  offDiag i j h := by fin_cases i <;> fin_cases j <;> simp_all
  symm i j := by fin_cases i <;> fin_cases j <;> simp

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- `U_q^-(sl₂ × sl₂)`. -/
abbrev Uq : Type _ := UqMinus cartan q
/-- `F₁`. -/
noncomputable abbrev x1 : Uq q := F cartan q 0
/-- `F₂`. -/
noncomputable abbrev x2 : Uq q := F cartan q 1

/-- The Serre element of length one is the commutator. -/
theorem serreElt_eq {A : Type*} [Ring A] [Algebra K A] {i j : Fin 2} (h : i ≠ j) (x y : A) :
    serreElt cartan q i j x y = x * y - y * x := by
  have hl : cartan.serreLen i j = 1 := by revert h; revert i j; decide
  rw [serreElt, hl]
  simp [QuantumWeight.serre, Finset.sum_range_succ, qBinom, sub_eq_add_neg]

theorem x2_x1 : x2 q * x1 q = x1 q * x2 q := by
  have h := UqMinus.serre cartan q (i := 1) (j := 0) (by decide)
  rw [serreElt_eq q (by decide)] at h
  exact sub_eq_zero.1 h

/-- Exponents at the roots `α₁`, `α₂`. -/
abbrev Dat : Type := ℕ × ℕ

/-- `F₁^{(a)} F₂^{(b)}`, the PBW monomial of the word `(1,2)`. -/
noncomputable def B (c : Dat) : Uq q := dp q (x1 q) c.1 * dp q (x2 q) c.2
/-- `F₂^{(b)} F₁^{(a)}`, the PBW monomial of the word `(2,1)`. -/
noncomputable def B' (c : Dat) : Uq q := dp q (x2 q) c.2 * dp q (x1 q) c.1

theorem B'_eq (c : Dat) : B' q c = B q c := by
  have h1 : Commute (x2 q) (x1 q) := x2_x1 q
  exact ((((h1.pow_left c.2).pow_right c.1).smul_left _).smul_right _).eq

/-! ### Coordinates -/

/-- `F₁` in coordinates. -/
def T1 : Module.End K (Dat → K) where
  toFun f m := qInt q m.1 * f (m.1 - 1, m.2)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `F₂` in coordinates. -/
def T2 : Module.End K (Dat → K) where
  toFun f m := qInt q m.2 * f (m.1, m.2 - 1)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem T1_apply (f : Dat → K) (a b : ℕ) : T1 q f (a, b) = qInt q a * f (a - 1, b) := rfl
theorem T2_apply (f : Dat → K) (a b : ℕ) : T2 q f (a, b) = qInt q b * f (a, b - 1) := rfl

theorem T_comm : T1 q * T2 q = T2 q * T1 q := by
  refine LinearMap.ext fun f => funext fun ⟨a, b⟩ => ?_
  simp only [Module.End.mul_apply, T1_apply, T2_apply]; ring

/-- The representation in coordinates. -/
noncomputable def ρ : Uq q →ₐ[K] Module.End K (Dat → K) :=
  UqMinus.lift cartan q ![T1 q, T2 q] fun i j h => by
    rw [serreElt_eq q h, sub_eq_zero]
    fin_cases i <;> fin_cases j
    · exact absurd rfl h
    · exact T_comm q
    · exact (T_comm q).symm
    · exact absurd rfl h

@[simp] theorem ρ_x1 : ρ q (x1 q) = T1 q := by simp [ρ]
@[simp] theorem ρ_x2 : ρ q (x2 q) = T2 q := by simp [ρ]

/-- The coordinates of an element. -/
noncomputable def co : Uq q →ₗ[K] (Dat → K) :=
  LinearMap.applyₗ (Pi.single (0, 0) 1) ∘ₗ (ρ q).toLinearMap

theorem single_apply' (m d : Dat) : (Pi.single m 1 : Dat → K) d = if d = m then 1 else 0 :=
  Pi.single_apply m 1 d

section Basis

variable {q} (hu : ∀ n, IsUnit (qInt q (n + 1)))
include hu

/-- **The PBW basis**, with its coordinates. -/
theorem coords : Coords (B q) (co q) where
  co_B := by
    rintro ⟨a, b⟩
    change ρ q (B q (a, b)) (Pi.single (0, 0) 1) = _
    rw [B, map_mul, dp_map, dp_map, ρ_x1, ρ_x2, Module.End.mul_apply]
    rw [dp_tower hu (v := fun n => Pi.single (0, n) 1), dp_tower hu (v := fun n => Pi.single (n, b) 1)]
    · intro n; funext ⟨a', b'⟩
      simp only [T1_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
      cases a' with
      | zero => simp
      | succ a' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all
    · intro n; funext ⟨a', b'⟩
      simp only [T2_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
      cases b' with
      | zero => simp
      | succ b' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all
  spans := by
    refine top_of_stable cartan q _ (Submodule.subset_span ⟨(0, 0), by simp [B]⟩) ?_
    intro i x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨⟨a, b⟩, rfl⟩ := hx
      fin_cases i
      · change x1 q * _ ∈ _
        have : x1 q * B q (a, b) = qInt q (a + 1) • B q (a + 1, b) := by
          simp only [B, ← mul_assoc, ← qInt_smul_dp hu, smul_mul_assoc]
        rw [this]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
      · change x2 q * _ ∈ _
        have : x2 q * B q (a, b) = qInt q (b + 1) • B q (a, b + 1) := by
          rw [← B'_eq, ← B'_eq]
          simp only [B', ← mul_assoc, ← qInt_smul_dp hu, smul_mul_assoc]
        rw [this]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
    | zero => simp
    | add s t _ _ hs ht => rw [mul_add]; exact Submodule.add_mem _ hs ht
    | smul r s _ hs => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hs

end Basis

/-! ### Kashiwara's operators -/

theorem chi_self (i : Fin 2) : chi cartan q i i = ((q⁻¹ : Kˣ) : K) ^ 2 := by
  have : -((cartan.d i : ℤ) * cartan.A i i) = -(2 : ℕ) := by fin_cases i <;> simp [cartan]
  rw [chi, this, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

theorem chi_ne {i j : Fin 2} (h : i ≠ j) : chi cartan q i j = 1 := by
  have : -((cartan.d i : ℤ) * cartan.A i j) = 0 := by
    fin_cases i <;> fin_cases j <;> simp_all [cartan]
  rw [chi, this, zpow_zero, Units.val_one]

section Ops

variable {q}

theorem e_F_dp {i j : Fin 2} (h : i ≠ j) {e : Uq q →ₗ[K] Uq q} (h1 : e 1 = 0)
    (he : ∀ j x, e (F cartan q j * x) = (if i = j then x else 0) + chi cartan q i j • (F cartan q j * e x))
    (n : ℕ) : e (dp q (F cartan q j) n) = 0 := by
  have h2 : ∀ x, e (F cartan q j * x) = (1 : K) • (F cartan q j * e x) := by
    intro x; rw [he, if_neg h, zero_add, chi_ne q h]
  have := e_dp_mul (q := q) h2 n 1
  rwa [h1, mul_zero, smul_zero, mul_one] at this

theorem f0_B (k : KashiwaraOps cartan q 0) (a b : ℕ) : k.f (B q (a, b)) = B q (a + 1, b) := by
  have h1 := k.f_dp a _ (e_F_dp (j := 1) (by decide) k.e_one k.e_F_mul b)
  have hd : q ^ cartan.d 0 = q := pow_one q
  rwa [hd] at h1

theorem f1_B' (k : KashiwaraOps cartan q 1) (a b : ℕ) : k.f (B' q (a, b)) = B' q (a, b + 1) := by
  have h1 := k.f_dp b _ (e_F_dp (j := 0) (by decide) k.e_one k.e_F_mul a)
  have hd : q ^ cartan.d 1 = q := pow_one q
  rwa [hd] at h1

theorem serre_bos (i j k : Fin 2) (h : j ≠ k) :
    serreElt cartan q j k (bos (chi cartan q i j) (if i = j then 1 else 0) (F cartan q j))
      (bos (chi cartan q i k) (if i = k then 1 else 0) (F cartan q k)) = 0 := by
  have hc : F cartan q j * F cartan q k = F cartan q k * F cartan q j := by
    have := UqMinus.serre cartan q h
    rw [serreElt_eq q h] at this
    exact sub_eq_zero.1 this
  have h1 : ∀ {a b : Fin 2}, a ≠ b → (if i = a then (1 : K) else 0) * (1 - chi cartan q i b) = 0 := by
    intro a b hab
    split_ifs with hia
    · subst hia; rw [chi_ne q hab]; ring
    · ring
  have hj := h1 h
  have hk := h1 h.symm
  rw [serreElt_eq q h, sub_eq_zero]
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hu := congrArg (· * u) hc
    simp only [mul_assoc] at hu
    simp only [Module.End.mul_apply, bos_apply, mul_add, mul_smul_comm]
    linear_combination (norm := module) (chi cartan q i j * chi cartan q i k) • hu
      + hj • (F cartan q k * v) - hk • (F cartan q j * v)
  · have hv := congrArg (· * v) hc
    simpa only [Module.End.mul_apply, bos_apply, mul_assoc] using hv

/-- **Kashiwara's operators exist** on `U_q^-(sl₂ × sl₂)`, for both vertices. -/
theorem exists_kashiwaraOps (hu : ∀ n, IsUnit (qInt q (n + 1))) (i : Fin 2) :
    Nonempty (KashiwaraOps cartan q i) := by
  have he1 := ePart_one cartan q (i := i) (fun j k h => serre_bos i j k h)
  have heF := ePart_F_mul cartan q (i := i) (fun j k h => serre_bos i j k h)
  have hself := fun x => heF i x
  simp only [if_true, chi_self] at hself
  have hd : q ^ cartan.d i = q := by fin_cases i <;> exact pow_one q
  obtain ⟨f, hf⟩ : ∃ f : Uq q →ₗ[K] Uq q, ∀ n u,
      ePart cartan q (i := i) (fun j k h => serre_bos i j k h) u = 0 →
        f (dp q (F cartan q i) n * u) = dp q (F cartan q i) (n + 1) * u := by
    fin_cases i
    · exact exists_fPart hu hself (coords hu).basis (fun n m => by simp [B])
        (fun m => by simpa [B] using e_F_dp (i := 0) (j := 1) (by decide) he1 heF m)
    · exact exists_fPart hu hself ((coords hu).basis.reindex (Equiv.prodComm _ _))
        (fun n m => by simpa [B, B'] using (B'_eq q (m, n)).symm)
        (fun m => by simpa [B] using e_F_dp (i := 1) (j := 0) (by decide) he1 heF m)
  exact ⟨⟨_, f, he1, heF, by rw [hd]; exact hf⟩⟩

end Ops

/-- **Salisbury–Schultze–Tingley, Lemma 2.16(1)**, for `sl₂ × sl₂`. Let `K` be a commutative ring, `q` a unit of `K`, and
`S` a subring with `q ∈ S` and `1 + qS ⊆ Sˣ`. Let `f̃₁`, `f̃₂` be Kashiwara's operators on `U_q^-(sl₂ × sl₂)`. Then the PBW
basis of each of the two reduced words spans `L(∞)` over `S`; its classes modulo `q L(∞)` are the elements
of `B(∞)`, each once; and the two Lusztig data of one element of `B(∞)` agree at each root.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
the last sentence, on a braid move inside a longer reduced word) -/
theorem isCrystalPair [Nontrivial K] {S : Subring K} {q : Kˣ} (hS : AtZero S q)
    (k : ∀ i, KashiwaraOps cartan q i) :
    IsCrystalPair S q (fun i => (k i).f) 1 (B q) (B' q) id := by
  have hB0 : B q (0, 0) = 1 := by simp [B]
  rw [← hB0]
  refine crystal_of_compare hS (wt := id) (fun μ => (Set.finite_singleton μ))
    (coords (isUnit_qInt hS)).linearIndependent Function.bijective_id (fun _ => rfl)
    (fun c => ⟨B q c, Cong.refl _ _, ?_⟩)
    (s₀ := fun c => (c.1 + 1, c.2)) (s₁ := fun c => (c.1, c.2 + 1))
    (fun c => f0_B (k 0) _ _) (fun c => f1_B' (k 1) _ _) (fun c => rfl) (fun c => rfl) ?_
  · rw [← B'_eq]; exact Cong.refl _ _
  · rintro ⟨_ | a, _ | b⟩
    · exact Or.inl rfl
    · exact Or.inr (Or.inr ⟨(0, b), rfl⟩)
    · exact Or.inr (Or.inl ⟨(a, 0), rfl⟩)
    · exact Or.inr (Or.inl ⟨(a, b + 1), rfl⟩)

end QuantumWeight.PBWCrystal.A1A1
