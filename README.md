# A question about Proposition 4 in Tsygvintsev’s three-body paper

I was playing around with the linear algebra in Alexei Tsygvintsev’s *On some exceptional cases in the integrability of the three-body problem*, with help from AI, and got stuck on one step. I’d be curious whether I’ve found a gap or overlooked a hypothesis.

**Where to look:** [arXiv:math/0610951v1, Proposition 4 and equation (3.5), p. 6](https://arxiv.org/pdf/math/0610951v1#page=6). The question concerns the non-diagonalizable case at $\sigma=2/9$. I’m referring to the arXiv text; equation (2.6) gives the Jordan form of the generators.

### Which lines does the centralizer distinguish?

Write $A=T_\infty^T$. In the case considered, $Aw=pw$ and $A\bar w=p^{-1}\bar w$, where $p\ne p^{-1}$, so $w$ and $\bar w$ are independent. The dual centralizer is $C=A+A^{-1}-2I$. Substitution gives

$$Cw=(p+p^{-1}-2)w,\qquad C\bar w=(p+p^{-1}-2)\bar w.$$

In particular, $w+\bar w$ is an eigenvector of $C$ too. Every line in their span is an eigenline of $C$. Commuting with $C$ preserves its eigenspace, but that alone doesn’t explain why the generators must fix or interchange these *two particular lines*. Is there a second property of the generators that forces this?

### Can a unipotent generator perform the stated swap?

Equation (3.5) states, in particular, that $T_1^T w=\bar w$ and $T_1^T\bar w=w$. Subtracting gives

$$T_1^T(w-\bar w)=-(w-\bar w).$$

Since $w-\bar w\ne0$, this would give $T_1^T$ an eigenvalue of $-1$. Yet (2.6) makes $T_1$ unipotent, and transposition preserves its eigenvalues. How should these two statements be reconciled?

I’m asking about this step, not claiming that a gap here disproves the theorem: the invariant might exist for a different reason. A reference to a correction, a different reading of the notation, or a missing argument would all be welcome.
