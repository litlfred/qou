# Joined, then bound: one strand Z restricted after a choice of the vacuum

Owner, verbatim, relayed by swarm manager #2 (2027-01-02):
- *"keep pushing, try V and W bound together as one strand"*
- *"keep pushing, try joined first then bound after vacuum choice"*

Roles: swarm manager #2 coordinates; this note and its Lean prove the algebra (items a to d) and state the meaning (items e to g); session_01EucfRqUgHj8WssG2gQj3in tests joined against bound on the chain of curves; the checker reads.

Pages: `joined-strands-su5`, `bound-to-a-line`, `coherent-strands`, `volume-form-root-of-q`, `independent-strands-meet`.

## 1. Setting and rules, fixed before the proofs

- **J1. The crossing.** One strand Z has letters e_i, with i in a linearly ordered set split into a V part and a W part, and a scale s. The crossing is the standard one of `volume-form-root-of-q` and `joined-strands-su5`:
  - c(e_i ⊗ e_i) = s·q·e_i ⊗ e_i;
  - c(e_i ⊗ e_j) = s·e_j ⊗ e_i for i < j;
  - c(e_i ⊗ e_j) = s·(e_j ⊗ e_i + h·κ·e_i ⊗ e_j) for i > j, with h = q − q⁻¹.

  Here κ = 1 for two letters of the same part and κ = x for a V letter with a W letter. x = 1 is the joined strand; x = 0 removes the exchange between the parts.
- **J2.** Lean over a commutative ring. Order and integral domains are used only where a statement needs them, and that is said.
- **J3.** The meaning (items e to g) is stated without a recommendation, and no choice is made because of a number. The conflict of lengths is written in formulas only.
- **J4.** No page text. Nothing is compared with a measured value.

## 2. What is proved (items a to d)

Lean: `QOU/StandardModel/JoinedThenBound.lean`, over a commutative ring. The parts are any set of labels: two, or three, or more. Check script: `docs/audits/scripts/joined_then_bound_check.py` (exact, 22/22, every arrangement of up to four letters).

**(a) No halfway.** The braid relation of the crossing J1 needs q² = q·h + 1, that is h = q − q⁻¹. With that:
- x = 1 (joined): the braid relation holds for every split into parts (`braid_joined`).
- x = 0: the braid relation holds for every split into any number of parts (`braid_bound`).
- *Any x:* if the braid relation holds and two letters lie in different parts, then s³·q·h²·x(x − 1) = 0 (`braid_forces`). The proof evaluates the relation on e_a ⊗ e_b ⊗ e_b, with a > b in different parts.
  - With s and q units this gives h²·x(1 − x) = 0. Over an integral domain with q² ≠ 1 only x = 0 and x = 1 remain. So there is no halfway; at q = 3/2 this agrees with the manager's test of x = 1/2 and x = 1/10.
  - The script shows more: every entry of the braid defect is s³·h²·x(x − 1) times a polynomial in s and x with coefficients in ℤ[q, q⁻¹], for every arrangement of up to four letters.
  - Scope of the script: a braid relation sees at most three letters at once, so arrangements with two parts settle two parts of any size. The script does not test three parts for general x; for x = 0 with any number of parts, `braid_bound` covers it.
  - "No halfway" holds in a larger family too (checker, and the script on three letters): let the two swaps between the parts be free numbers a and b and the extra term between the parts a free number k. If k ≠ 0, the braid relation forces k = s·h and a·b = s². So the only nonzero exchange is the joined one.
- *Not in Lean:* the converse over a general ring, that h²·x(1 − x) = 0 alone suffices when x is neither 0 nor 1. It holds in the script for up to four letters.

**(b) At x = 0 the two conditions of `def:bound-to-a-line` hold, and the strands are coherent.**
- Inside each part, for every x, the crossing obeys c² = s·h·c + s² (`hecke_in_part`). That is the Hecke rule with the same q and the same scale s, with factors s·q and −s·q⁻¹. So the parts are coherent (`def:coherent-strands`, one crossing ratio q²) and cross themselves with one scale s: condition 1.
- Between the parts at x = 0, a full turn of a V letter and a W letter is the number s² (`full_turn_unlike`): condition 2.
- No line is needed: the one scale comes from Z.

**(c) The volume of Z and the charges.**
- A volume form of Z, of degree d + e, gives s^{d+e}·q = 1 (`volume-form-root-of-q`, item 1, with r = s). This is the relation that `strength_of_bound_line` derives for bound strands when d + e is odd. Here it follows from one strand.
- It holds on both sides of the step, at x = 1 and at x = 0. At x = 0 the product det V · det W is passed by a V letter with the factor (s^d·q)(s^e) and by a W letter with (s^d)(s^e·q), by hand and not in Lean. So the volume of Z survives the step, and that is why the bound strands keep the scale of Z.
- If V and W, at the common scale s, also had volumes of their own (s^d·q = 1 and s^e·q = 1), then q = 1 (`common_scale_forces`; compare item 3 of the same page). So after the restriction the parts are bound with one scale, but their determinants are not trivial on their own.
- That is the place of the charges: with charge x on the W letters and y on the V letters, the determinant of Z carries e·x + d·y. It is trivial exactly when e·x + d·y = 0, that is 3x + 2y = 0, the relation of S1 (the Standard Model page; `joined-strands-su5` says the same). This step is additive bookkeeping and is not written in Lean.

**(d) Three parts.**
- At x = 0 with three parts, all three are bound with one scale and the braid relation holds (`braid_bound`, any number of parts). The volume of Z gives s^{d₁+d₂+d₃}·q = 1. The charges satisfy one equation, Σ dᵢyᵢ = 0.
- `at_most_two_bound` says that three elementary strands with trivial volumes of their own are never bound to one line of infinite order when q² ≠ 1. There is no formal conflict, because the hypotheses differ. Here the parts do not have trivial volumes of their own (`common_scale_forces`), and no line enters the binding.
- The conflict appears when the charges are to be given by lines. One equation Σ dᵢyᵢ = 0 in three unknowns leaves a lattice of rank two, so the charges of three parts need two independent lines. One line is not enough. This follows from `at_most_two_bound` if each part is a strand with a volume of its own times a power of one line of infinite order; so it is more than a reading, under that hypothesis.

## 3. What it would mean (items e to g), stated without a recommendation

**(e) The step x = 1 → x = 0 and the vacuum's choice.**
- The step removes the exchange between V letters and W letters. It does not keep everything else: loop values and turns change too. The loop of Z is [5]; the loops of the two parts give [2] + [3] in the usual choice; these differ for q ≠ 1. What is kept is tensor products and sums, not crossings, loops or turns. This is the kind of functor that #22996 (§5a) describes for the vacuum's choice.
- But the choice described there picks a letter of V: the Higgs of the book breaks V, not Z. Separating V from W inside Z is a second choice.
- I found no object in the book that makes this second choice. `joined-strands-su5` names the twelve carriers X, Y that join a colour letter with a weak letter. A choice that removes them would be the analogue of the Higgs for Z, and it is not on a page. So the sequence "joined, then bound after the vacuum's choice" needs one new object.

**(f) What it gains, what it costs.**
- *Gain:* coherence, the two conditions of binding, the relation s^{d+e}·q = 1 and the charge relation ex + dy = 0 of S1 all become consequences of one strand Z. Today S0 and S1 state them.
- *Cost:*
  - S0 changes: V and W are no longer independent strands, against `independent-strands-meet`.
  - The twelve carriers X, Y exist, and Λ²W and Λ²V lie in one Λ²Z, so protons can decay (`joined-strands-su5`).
  - The second choice of (e) is needed.

**(g) Lengths: the conflict, in formulas, without a choice.**
- The chain of curves gives 1/(q·[9][10]) where V and W are joined, that is at the shortest length. It gives 1/90 where they are bound. This is the manager's computation, tested by session_01EucfRqUgHj8WssG2gQj3in, and not rebuilt here. See also `docs/audits/2027-01-02-chain-response.md` for the choices in that formula. Two conditions hold on these numbers:
  - 1/90 holds only if the curves are crossings of a V letter with a W letter. Two like letters, V with V or W with W, still have crossing ratio q² when V and W are bound, and nothing changes at that step.
  - 1/(q·[9][10]) holds for the crossing scaled to −1 on antisymmetric states. With the scale of Z itself, s⁵ = q⁻¹, the value is q^{1/5}/([9][10]). The scale is a choice.
  - The conflict of lengths below does not depend on either condition.
- `fine-structure-data` compares q·[9][10] (with a correction) with α⁻¹ at the longest length, the Thomson limit.
- Screening by charged pairs makes 1/α larger with distance. To one loop, 1/α(ℓ₂) = 1/α(ℓ₁) + b·ln(ℓ₂/ℓ₁) with b > 0: b = 11/(6π) above the weak scale and 16/(3π) below it, textbook (`2027-01-02-strength-at-a-length.md`).
- So if q·[9][10] is the value at the shortest length ℓ₁, as the joined reading says, then at the Thomson length 1/α = q·[9][10] + b·ln(ℓ_T/ℓ₁) + …, which is larger than q·[9][10]. The page instead sets q·[9][10] plus a small correction equal to the value at the Thomson length.
- Both cannot hold unless b·ln(ℓ_T/ℓ₁) is as small as that correction. The page itself says that the running takes α⁻¹ from 137 to 128, far more than its correction.
- This is stated, not resolved. No reading is preferred because of a number.

## 4. Files

- `folio/quantum-observable-universe/lean/QOU/StandardModel/JoinedThenBound.lean`: 6 theorems (`braid_joined`, `braid_bound`, `braid_forces`, `hecke_in_part`, `full_turn_unlike`, `common_scale_forces`). lean-direct exits 0 with no warnings; standard axioms only, no `sorry`.
- `docs/audits/scripts/joined_then_bound_check.py`: exact, 22/22.
