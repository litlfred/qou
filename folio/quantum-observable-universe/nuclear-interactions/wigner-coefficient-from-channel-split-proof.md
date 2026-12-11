The point of the proof is that the contact restriction, which looks as if it should change every pair sum, leaves the isospin-dependent part untouched.

*Item 1.* Expand: $(1 - st)(s - t) = s - t - sts + stt$. Because $s$ and $t$ commute and square to $1$, $sts = tss = t$ and $stt = s$. The right side is therefore $s - t - t + s = 2(s - t)$. Read as a statement about pairs, $(1 - st)/2$ projects onto the even sector, where $st = -1$. The identity says that $s - t$ already lives there, so restricting a sum of $s - t$ to the even pairs changes nothing.

*Item 2.* On an even pair, $st = -1$, so four times the force is $2\Sigma + \Delta(s - t)$. Summed over the even pairs, the first term gives $2\Sigma N_{\mathrm{even}}$. By item 1, the second gives $\Delta$ times the all-pair sum of $s - t$. By the two exchange identities, four times that sum is $4S(S+1) - 4T(T+1)$: the $A(A-4)$ terms cancel. Contact counting says the energy is the even-pair total scaled by contacts per even pair, $N_{\mathrm{even}}E = (zA/2)\cdot\tfrac14(\text{even-pair sum of four times the force})$. Multiplying by $32$ and inserting the two sums gives item 2. Each step is a linear identity, so the whole computation is division-free.

*Item 3.* Twelve times $2\kappa_W = z\Delta$ is $24\kappa_W = 12z\Delta$. By the channel split, $12z\Delta = z\cdot 16(w_{pn} - w_{\mathrm{like}})$.

*The leading term.* By the even-pair count, $N_{\mathrm{even}}$ is $A^2/4$ up to terms of order $A$. So the $T$-dependent part of item 2, $-zA\Delta\cdot4T(T+1)/(32N_{\mathrm{even}})$, is $-(z\Delta/2)\,T(T+1)/A$ to leading order. The $\Sigma$ term does not depend on $T$ at all. The only way $\lambda$ enters is through $N_{\mathrm{even}}$, a correction of relative order $1/A$.
