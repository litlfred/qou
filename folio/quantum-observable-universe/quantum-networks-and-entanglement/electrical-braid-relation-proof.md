*Item 1.* Both sides are products of three factors of the form $1 + x\,g$, so it is enough to expand them and compare the coefficients of the five words $1, e, f, ef, fe$. Every longer word reduces to one of these, because $e^2 = f^2 = 0$ kill repeated letters and $efe = e$, $fef = f$ shorten the alternating words of length three.

On the left, the eight terms of $(1 + ae)(1 + bf)(1 + ce)$ are $1$, $ae$, $bf$, $ce$, $ab\,ef$, $ac\,e^2 = 0$, $bc\,fe$ and $abc\,efe = abc\,e$. So the left side is
$$
1 + (a + c + abc)\,e + b\,f + ab\,ef + bc\,fe = 1 + S\,e + b\,f + ab\,ef + bc\,fe .
$$

On the right, write $\beta = bc\,S^{-1}$ and $\gamma = ab\,S^{-1}$. The terms of $(1 + \beta f)(1 + Se)(1 + \gamma f)$ are $1$, $\beta f$, $Se$, $\gamma f$, $\beta S\,fe$, $\beta\gamma\,f^2 = 0$, $S\gamma\,ef$ and $\beta S\gamma\,fef = \beta S \gamma\,f$. The coefficients of $e$, $ef$ and $fe$ are $S$, $S\gamma = ab$ and $\beta S = bc$, as on the left. The coefficient of $f$ is
$$
\beta + \gamma + \beta S \gamma = S^{-1}\bigl(bc + ab + ab^2c\bigr) = b\,S^{-1}\,(a + c + abc) = b .
$$
This is the one place where the choice $S = a + c + abc$ matters: it is exactly the value that makes the three contributions to $f$ add up to $b$. The two expansions agree term by term, which proves item 1.

*Item 2.* The products of the two matrix units are $e^2 = f^2 = 0$, $ef = \left(\begin{smallmatrix} 1 & 0 \\ 0 & 0 \end{smallmatrix}\right)$ and $fe = \left(\begin{smallmatrix} 0 & 0 \\ 0 & 1 \end{smallmatrix}\right)$, so $efe = (ef)e = e$ and $fef = (fe)f = f$. Item 1 then applies in the $k$-algebra of $2 \times 2$ matrices.

*Item 3.* The expansion of item 1 goes through word for word, except that $efe = t\,e$ and $fef = t\,f$ now shorten the alternating words with a factor $t$. On the left the coefficient of $e$ becomes $a + c + t\,abc = S_t$; the coefficients of $f$, $ef$, $fe$ are still $b$, $ab$, $bc$. On the right, with $\beta = bc\,S_t^{-1}$ and $\gamma = ab\,S_t^{-1}$, the coefficients of $e$, $ef$, $fe$ are $S_t$, $S_t\gamma = ab$, $\beta S_t = bc$, and the coefficient of $f$ is $\beta + \gamma + t\,\beta S_t\gamma = b\,S_t^{-1}(c + a + t\,abc) = b$. Again $S_t$ is exactly the value that makes the three contributions to $f$ add up to $b$.
