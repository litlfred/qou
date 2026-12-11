import Mathlib.Tactic

set_option autoImplicit false

/-!
# Which matter strand pairs are forced into the `−q⁻¹` channel (N36)

Held reduction (d) of the 2026-12-07 n-table card: move N36 ("a matter strand pair lies in the
`−q⁻¹` channel") to a cited premise (Pauli; spin–statistics), recording the parts that are forced.
Audit: `docs/audits/2026-12-07-n-table-held-reductions.md` §(d).

Setting: a module `M` over a commutative ring `R`, two crossings `g₀, g₁ ∈ End_R(M)` with the braid
relation, and the Hecke relation `g² = (q − qi) g + 1`, `q * qi = 1`. Field-type steps are named
hypotheses (a torsion-freeness of `[2] = q + qi` on the vector in question).

* `common_eigen`: if `x` is an eigenvector of both crossings, `g₀ x = a x`, `g₁ x = b x`, then
  `a b (a − b) • x = 0`.
* `eigen_val_cases`: a Hecke eigenvalue on `x` satisfies `(b − q)(b + qi) • x = 0`.
* `mixed_channel_torsion`: one pair in `−q⁻¹` and the adjacent pair in `q` force `[2] • x = 0`.
  So on a three-strand state that both crossings preserve (a one-dimensional channel, such as the
  colour singlet `Λ³W ≅ 1`), the two adjacent pairs share one channel.
* `outer_pair`: the non-adjacent pair `(0, 2)`, crossing `g₁ g₀ g₁⁻¹`, then has the same eigenvalue.
* `baryon_pairs_forced`: **W–W pairs in a baryon are forced.** If the singlet `x` is in the
  `−q⁻¹` channel of one pair (N34's volume form is the antisymmetriser, the cable symmetriser at
  `−q⁻¹`) and is preserved by the other crossing, then, unless `[2]` kills `x`, every pair of its
  three strands is in `−q⁻¹`.
* `mixed_block_dim`: the colour–weak block of a strand pair has dimension `rank W · rank V = 6`
  in both `Λ²(W ⊕ V)` and `Sym²(W ⊕ V)` (`3 + 6 + 1 = 10`, `6 + 6 + 3 = 15`). A mixed pair carries
  no channel datum visible in the content; the choice for it is Klein's convention.

What is not forced: that **every** pair of identical strands, bound or free, is in `−q⁻¹`. That is
the exclusion principle (Pauli 1940), and the super-type Hecke symmetries of type `GL(m|n)`
(Gurevich 1991) are an algebraic alternative. Bonded V–V pairs are forced separately by
`BondWordFermiChannel` (the cup–cap is `[2]` times the `−q⁻¹` projector).
-/

namespace QOU.StandardModel.MatterPairChannelClasses

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- **A common eigenvector of two braided crossings.** -/
theorem common_eigen (g₀ g₁ : Module.End R M) (hb : g₀ * g₁ * g₀ = g₁ * g₀ * g₁) (a b : R)
    (x : M) (h₀ : g₀ x = a • x) (h₁ : g₁ x = b • x) : (a * b * (a - b)) • x = 0 := by
  have h := congrArg (fun f : Module.End R M => f x) hb
  simp only [Module.End.mul_apply, h₀, h₁, map_smul, smul_smul] at h
  rw [show a * b * (a - b) = a * (b * a) - b * (a * b) by ring, sub_smul, h, sub_self]

/-- **Hecke eigenvalues.** -/
theorem eigen_val_cases (q qi : R) (hqq : q * qi = 1) (g : Module.End R M)
    (hg : g * g = (q - qi) • g + 1) (b : R) (x : M) (hx : g x = b • x) :
    ((b - q) * (b + qi)) • x = 0 := by
  have h := congrArg (fun f : Module.End R M => f x) hg
  simp only [Module.End.mul_apply, hx, map_smul, smul_smul, LinearMap.add_apply,
    LinearMap.smul_apply, Module.End.one_apply] at h
  have e : (b - q) * (b + qi) = b * b - (q - qi) * b - q * qi := by ring
  rw [e, hqq, sub_smul, sub_smul, h, one_smul]
  abel

/-- **Adjacent pairs share a channel.** One pair in `−qi`, the next in `q`: `[2] • x = 0`. -/
theorem mixed_channel_torsion (q qi : R) (hqq : q * qi = 1) (g₀ g₁ : Module.End R M)
    (hb : g₀ * g₁ * g₀ = g₁ * g₀ * g₁) (x : M) (h₀ : g₀ x = (-qi) • x) (h₁ : g₁ x = q • x) :
    (q + qi) • x = 0 := by
  have h := common_eigen g₀ g₁ hb (-qi) q x h₀ h₁
  rwa [show -qi * q * (-qi - q) = (q + qi) * (q * qi) by ring, hqq, mul_one] at h

/-- **The outer pair.** If `g₀ x = a x`, `g₁ x = a x`, `a` a unit and `g₁'` a left inverse of `g₁`,
then the crossing of strands `0, 2`, `g₁ g₀ g₁'`, also acts by `a`. -/
theorem outer_pair (g₀ g₁ g₁' : Module.End R M) (hinv : g₁' * g₁ = 1) (a ai : R) (ha : a * ai = 1)
    (x : M) (h₀ : g₀ x = a • x) (h₁ : g₁ x = a • x) : (g₁ * g₀ * g₁') x = a • x := by
  have hx : g₁' x = ai • x := by
    have h := congrArg (fun f : Module.End R M => f x) hinv
    simp only [Module.End.mul_apply, h₁, map_smul, Module.End.one_apply] at h
    calc g₁' x = (ai * a) • g₁' x := by rw [mul_comm, ha, one_smul]
      _ = ai • x := by rw [mul_smul, h]
  simp only [Module.End.mul_apply, hx, map_smul, h₀, h₁, smul_smul]
  rw [show ai * (a * a) = (a * ai) * a by ring, ha, one_mul]

/-- **W–W pairs of a baryon are forced.** Let `x` be a three-strand state in the `−qi` channel of
the pair `(0,1)` (N34: the volume form is the antisymmetriser) and an eigenvector of `g₁`
(the singlet is one-dimensional). If `x` has no `R`-torsion (the field-type step, named `htf`),
then `g₁` also acts by `−qi`, and so does the outer crossing `g₁ g₀ g₁'`. -/
theorem baryon_pairs_forced (q qi : R) (hqq : q * qi = 1) (g₀ g₁ g₁' : Module.End R M)
    (hb : g₀ * g₁ * g₀ = g₁ * g₀ * g₁) (hg₁ : g₁ * g₁ = (q - qi) • g₁ + 1) (hinv : g₁' * g₁ = 1)
    (x : M) (h₀ : g₀ x = (-qi) • x) (b : R) (h₁ : g₁ x = b • x)
    (htf : ∀ r : R, r • x = 0 → r = 0) :
    g₁ x = (-qi) • x ∧ (g₁ * g₀ * g₁') x = (-qi) • x := by
  have e1 := htf _ (common_eigen g₀ g₁ hb (-qi) b x h₀ h₁)
  have e2 := htf _ (eigen_val_cases q qi hqq g₁ hg₁ b x h₁)
  -- `b (b − (q − qi)) = 1`, so `b` is a unit; with `qi b (qi + b) = 0` this gives `b = −qi`.
  have hu : b * (b - (q - qi)) = 1 := by linear_combination e2 + hqq
  have hb' : b = -qi := by
    linear_combination q * (b - (q - qi)) * e1 - (b + qi) * hqq - (b + qi) * q * qi * hu
  subst hb'
  exact ⟨h₁, outer_pair g₀ g₁ g₁' hinv (-qi) (-q) (by linear_combination hqq) x h₀ h₁⟩

theorem mixed_block_dim :
    Nat.choose 3 2 + 3 * 2 + Nat.choose 2 2 = Nat.choose 5 2 ∧
      Nat.choose 4 2 + 3 * 2 + Nat.choose 3 2 = Nat.choose 6 2 := by decide

end QOU.StandardModel.MatterPairChannelClasses
