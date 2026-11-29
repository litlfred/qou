---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-015-45-inductive-generation-of-transseries-fields-an
section_title: "Inductive generation of transseries fields and associated ranks"
section_number: 4.5
pages: 19-20
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
4.5. Inductive generation of transseries ﬁelds and associated ranks. For
the purposes of Section 5, it is useful to inductively construct R⟪ω⟫and other
subﬁelds of R⟪L⟫with a limited use of the log function, and to introduce a rank
function reﬂecting the stages of the inductive construction. We need the following
deﬁnition.
Deﬁnition 4.22. Let ∆⊆L be a subclass with log(∆) ⊆∆and let R⟪∆⟫be the
smallest subﬁeld of No containing R ∪∆and closed under P, exp and log.
As we shall see Corollary 4.30, R⟪∆⟫coincides with the smallest subclass of No
containing R ∪∆and closed under P and exp (or even just exp↾J); the closure
under log can be automatically deduced. Taking ∆= L, we obtain the ﬁeld R⟪L⟫
seen in Subsection 4.4. On the other hand, when ∆= {logn(ω) : n ∈N}, we
obtain R⟪ω⟫(Deﬁnition 4.7).
Notation 4.23. Given a subclass A ⊆M, we denote by R((A))small (or just R((A))
if A is a set) the class of all surreal numbers with support contained in A. Notice
that if A is a group, R((A))small is a ﬁeld, but we occasionally use the notation
without assuming that A is a group.
Deﬁnition 4.24. Let log(∆) ⊆∆⊆L. We deﬁne by induction on the ordinal α ∈
On a subclass ∆α ⊆No as follows: ∆0 = ∅, ∆1 = ∆∪{0}; ∆α+1 = R((e∆α∩J))small
for α ≥1; ∆λ = S
α<λ ∆α for λ a limit ordinal. Given x ∈S
α∈On ∆α, we deﬁne
the (exponential) rank ER∆(x) as the least ordinal β such that x ∈∆β+1.
Remark 4.25. Note that ∆1 is not an additive group. For α ≥2, ∆α is an R-linear
subspace of No (and it is closed under P); for α ≥3, ∆α is a ﬁeld, and a Hahn
ﬁeld when α is a successor ordinal. Moreover, all the classes ∆α are truncation
closed.
Proposition 4.26. For all α < β we have ∆α ⊆∆β.
Proof. It suﬃces to prove that ∆α ⊆∆α+1 for all α ∈On. This is clear for α = 0.
Since log(∆) ⊆∆, we have ∆⊆e∆⊆R((e∆))small, thus ∆1 ⊆∆2, proving the
case α = 1. We then proceed by induction. If α = β + 1, then ∆β ⊆∆β+1 holds
by inductive hypothesis, so ∆α = R((e∆β∩J))small ⊆R((e∆β+1∩J))small = ∆α+1. If
α is a limit ordinal, take some x ∈∆α. By deﬁnition of ∆α, there is some β < α
such that x ∈∆β, so by inductive hypothesis, x ∈∆β+1 = R((e∆β∩J))small ⊆
R((e∆α∩J))small = ∆α+1. Since x is arbitrary, we obtain ∆α ⊆∆α+1, as desired.
□
The following corollary provides an equivalent deﬁnition of the rank. Its proof
is easy and left to the reader.
Corollary 4.27. For x ∈S
α∈On ∆α we have
(1) if x ∈∆∪{0}, then ER∆(x) = 0;
(2) otherwise, ER∆(x) = sup{ER∆(γ) + 1 : eγ ∈Supp(x)}.
Moreover, x ∈∆β if and only if ER∆(x) < β.
Proposition 4.28. We have:
(1) for all α ≥1, P ∆α+1 ⊆∆α+1 (in particular, P ∆α ⊆∆α+2 for all α);
(2) for all α ≥3, log(∆>0
α ) ⊆∆α;
(3) for all α ∈On, e∆α ⊆∆α+1 (in particular, e∆α ⊆∆α for all limit α).
20
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
In particular, ∆α is a transserial subﬁeld of No for all α ≥3, and S
α∈On ∆α is
closed under exp, log and inﬁnite sums.
Proof. (1) Trivial, since by deﬁnition ∆α+1 = R((e∆α∩J))small for α ≥1.
(2) Without loss of generality, we may assume that α is of the form β + 1 with
β ≥2, so that ∆α is a Hahn ﬁeld (see Remark 4.25). Take any x ∈∆>0
α . We can
write uniquely x = reγ(1 + ε), where r ∈R>0, γ ∈∆β ∩J and ε ∈∆α ∩o(1).
Then log(x) = γ + log(r) + P∞
n=1(−1)n εn
n ∈∆β + ∆α = ∆α by Proposition 4.26.
It follows that log(∆>0
α ) ⊆∆α, as desired.
(3) Note that the conclusion is trivially true for α = 0, 1, so we may assume
that α ≥2. Take any x ∈∆α. Since ∆α is closed under truncation (see again
Remark 4.25), we can write uniquely x = γ + r + ε, with γ ∈∆α ∩J, r ∈R and
ε ∈∆α ∩o(1).
Since ∆α+1 is a Hahn ﬁeld, we have ex = eγ · er · P∞
n=0
εn
n! ∈
R((e∆α∩J))small = ∆α+1, as desired.
□
Corollary 4.29. R⟪∆⟫= S
α∈On ∆α.
Proof. By Proposition 4.28, S
α∈On ∆α contains R and ∆(as both are contained
in ∆2) and it is closed under exp, log and inﬁnite sums. It follows that R⟪∆⟫⊆
S
α∈On ∆α. On the other hand, one can easily verify by induction that ∆α ⊆R⟪∆⟫
for all α ∈On, and the conclusion follows.
□
Corollary 4.30. S
α∈On = R⟪∆⟫is the smallest class containing ∆∪{0} and
such that whenever the exponents γi ∈J of x = P
i<α rieγi are in the class, then
also x is in the class. The ordinal ER∆(x) measures the number of steps needed to
obtain x with this inductive construction.
Corollary 4.31. R⟪∆⟫is truncation closed, so it is a ﬁeld of transseries in the
sense of Deﬁnition 4.1.
Proof. Immediate from the equality R⟪∆⟫= S
α∈On ∆α.
□
Corollary 4.32. R⟪∆⟫is a proper class. In particular, R⟪ω⟫is a proper class.
Proof. Let Γ = M ∩R⟪∆⟫be the class of monomials of R⟪∆⟫. Since R⟪∆⟫is
closed under P and truncations, we have R⟪∆⟫= R((Γ))small. If for a contradic-
tion R⟪∆⟫were a set, then R⟪∆⟫= R((Γ)). Since on the other hand R⟪∆⟫is
an exponential subﬁeld of No, R((Γ)) would then carry a compatible exponential
function, contradicting [KKS97].
□
The following remark is implicit in our previous observations, but it is worth to
record it:
Remark 4.33. Let ∆= {logn(ω) : n ∈N}. Then R((ω))EL = S
n∈N ∆n = ∆ω.
