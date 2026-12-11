# The permutation step in Tsygvintsev’s Proposition 4

**Proposition.** In the non-diagonalizable case at $\sigma=2/9$ considered in [Tsygvintsev, Proposition 4, p. 6](https://arxiv.org/pdf/math/0610951v1#page=6), the interchange of vectors asserted in (3.5) is incompatible with the Jordan form in (2.6). The centralizer in (3.1) does not distinguish the two eigenlines used to deduce that interchange.

## Proof

**1. The centralizer has the same eigenvalue on both lines.** Let $A=T_\infty^T$. In the notation of Proposition 4, $Aw=pw$ and $A\bar w=p^{-1}\bar w$, where $p\ne p^{-1}$. The vectors $w$ and $\bar w$ are therefore linearly independent. The dual centralizer is $C=A+A^{-1}-2I$. On both vectors it acts by the same scalar $\lambda=p+p^{-1}-2$. Thus, for any $a,b\in\mathbb C$,

$$C(aw+b\bar w)=\lambda(aw+b\bar w).$$

In particular, $w+\bar w$ spans a third eigenline of $C$. Commutation with $C$ preserves its $\lambda$-eigenspace; it does not, by that fact alone, force a generator to fix or interchange the two original lines.

**2. The stated interchange would give eigenvalue $-1$.** Set $S=T_1^T$. Equation (3.5) asserts $Sw=\bar w$ and $S\bar w=w$. Subtracting gives

$$S(w-\bar w)=-(w-\bar w).$$

The difference is nonzero, so $-1$ would be an eigenvalue of $S$. But (2.6) gives $T_1$ two unipotent Jordan blocks of size two. Transposition preserves the characteristic polynomial, so the only eigenvalue of $S$ is $1$. This contradicts (3.5). ∎

**Scope.** This is an objection to the proof step in the cited arXiv version. It does not by itself rule out a polynomial invariant or disprove the theorem for which Proposition 4 is used.

## Optional Lean check

[`Swap.lean`](Swap.lean) checks the algebraic implication in part 2: if $(S-I)^2=0$, then $S$ cannot swap two distinct vectors over $\mathbb C$. The lemma uses only preservation of subtraction and the fact that $2x=0$ implies $x=0$. It does not assume the vectors are equal. The Jordan form and the identification of (3.5) are inputs from the paper, not results proved by Lean.

With [Elan](https://lean-lang.org/install/) installed, run `lean Swap.lean` from this directory. The Lean version is pinned in `lean-toolchain`; Mathlib is not required.

## Reference

Alexei Tsygvintsev, “On some exceptional cases in the integrability of the three-body problem,” *Celestial Mechanics and Dynamical Astronomy* **99** (2007), 237–247. [arXiv:math/0610951v1](https://arxiv.org/abs/math/0610951v1). Equation numbers above refer to this version.

## Method

This is a narrowly scoped source-check, not a literature search or a sweeping claim. I used Gemini 4 Neon (Science version, with access to the paper collection) to locate the relevant statements in the arXiv text and then rewrote and checked the algebra above myself. The proof is intended to be read independently of the software.
