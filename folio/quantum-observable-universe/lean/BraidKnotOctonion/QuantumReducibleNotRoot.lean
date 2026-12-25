import BraidKnotOctonion.QuantumTensorRuleNotRoot
import MathlibExt.QuantumWeightDual

/-!
# Complete reducibility for `U_q(𝔰𝔩_{r+1})` at every `q` that is not a root of unity

Let `L` be a field of characteristic `0` and `q ∈ Lˣ` not a root of unity; `q` may be algebraic.

* `isSimple_notRoot`: every highest-weight module of `U_q(𝔰𝔩_{r+1})` over `L` is simple.
* `exists_isCompl_notRoot`: every stable submodule of a finite-dimensional weight module has a stable
  complement. So finite-dimensional weight modules are direct sums of the simple modules `L_q(λ)`.
* `prim_eq_notRoot`: two finite-dimensional weight modules, one at `q` and one of `𝔰𝔩_{r+1}`, that have
  the same weight multiplicities contain the simple modules with the same multiplicities.

*Proof.* Tensor products of simple modules are completely reducible, because they embed in tensor
powers of the vector module, on which the Hecke algebra is the commutant (`tensor_reducible_notRoot`).
By `isSimple_of_tensor` this is enough: the splitting of the other extensions follows from tensor
products, duals and a count of weights. ∎

`MathlibExt/QuantumGenericTypeA.lean` has this for a transcendental `q`, by specialisation to
`q = 1`. The usual proof for an arbitrary `q` uses the quantum Casimir element, which comes from the
R-matrix; it is not needed here.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

namespace QuantumWeight

namespace QWt

open QOU.SchurWeyl

variable {r : ℕ} {L k : Type} [Field L] [CharZero L] [Field k] [CharZero k] {q : Lˣ}

omit [CharZero L] in
lemma hgen_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) (_ : Fin r) (m : ℤ) (hm : m ≠ 0) :
    qIntZ (q ^ 1) m ≠ 0 := by
  rw [pow_one]; exact qIntZ_ne_zero_of_notRoot hq hm

omit [CharZero L] in
lemma tensor_reducible_irr (hq : GenericParameter.NotRootOfUnity (q : L)) {M N : Type}
    [AddCommGroup M] [Module L M] [AddCommGroup N] [Module L N]
    {ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L M)}
    {σ : QWt q (cartanA r) (fun _ => 1) (Module.End L N)} (hρ : ρ.Irr) (hσ : σ.Irr) :
    (ρ.tensor σ cartanA_symm cartanA_diag cartanA_off).Reducible := by
  obtain ⟨h1, _, v, hv0, hv⟩ := hρ
  obtain ⟨h2, _, w, hw0, hw⟩ := hσ
  exact tensor_reducible_notRoot hq hv hw hv0 hw0 h1 h2

omit [CharZero L] in
lemma exists_simple_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) (ν : Fin r → ℕ) :
    ∃ (N : Type) (_ : AddCommGroup N) (_ : Module L N)
      (σ : QWt q (cartanA r) (fun _ => 1) (Module.End L N)) (v : N), v ≠ 0 ∧
      σ.IsHighest (fun i => (ν i : ℤ)) v ∧ σ.IsSimple := by
  obtain ⟨N, i1, i2, -, σ, v, h⟩ := (classification_notRoot hq).1 ν
  exact ⟨N, i1, i2, σ, v, h⟩

/-- **Highest-weight modules are simple at every `q` that is not a root of unity.** -/
theorem isSimple_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) {V : Type} [AddCommGroup V]
    [Module L V] {ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)} {lam : Fin r → ℤ} {v : V}
    (hv : ρ.IsHighest lam v) : ρ.IsSimple :=
  isSimple_of_tensor cartanA_symm cartanA_diag cartanA_off htA_pos (hgen_notRoot hq)
    (tensor_reducible_irr hq) (exists_simple_notRoot hq) hv

/-- **Complete reducibility at every `q` that is not a root of unity**, for every finite-dimensional
weight module of `U_q(𝔰𝔩_{r+1})`. -/
theorem exists_isCompl_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) {V : Type}
    [AddCommGroup V] [Module L V] [FiniteDimensional L V]
    (ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)) {N : Submodule L V} (hN : ρ.Stable N) :
    ∃ C, ρ.Stable C ∧ IsCompl N C :=
  exists_isCompl htA_pos (fun _ _ _ _ _ _ h => isSimple_notRoot hq h) ρ hN

/-- The weight multiplicities of a module at `q` determine the multiplicities of its simple summands,
as for `𝔰𝔩_{r+1}`. -/
theorem prim_eq_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) {V W : Type}
    [AddCommGroup V] [Module L V] [FiniteDimensional L V] [AddCommGroup W] [Module k W]
    [FiniteDimensional k W] (ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V))
    (σ : QWt (1 : kˣ) (cartanA r) (fun _ => 1) (Module.End k W))
    (h : ∀ μ, Module.finrank L (LinearMap.range (ρ.P μ)) = Module.finrank k (LinearMap.range (σ.P μ)))
    (ν : Fin r → ℤ) : Module.finrank L (ρ.prim ν) = Module.finrank k (σ.prim ν) := by
  obtain ⟨f, hf⟩ := exists_char (d := fun _ => 1) (htA_pos (n := r)) q
  exact prim_eq_of_reducible htA_pos hf (exists_char_classical hq hf)
    (fun _ hN => exists_isCompl_notRoot hq ρ hN)
    (fun N hN => exists_isCompl htA_pos (fun _ _ _ _ _ _ h => isSimple_typeA h) _ hN) h ν

end QWt

end QuantumWeight
