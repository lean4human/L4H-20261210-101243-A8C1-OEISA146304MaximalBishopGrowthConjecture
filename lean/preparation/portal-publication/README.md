# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A146304 maximal bishop placement growth conjecture

## Original statement

    For each natural number $n\ge 1$, use the fixed coordinate board $\{0,\ldots,n-1\}^2$. Bishops on two distinct squares $(i,j)$ and $(i',j')$ attack each other exactly when $i-j=i'-j'$ or $i+j=i'+j'$. Let $a(n)$ count the subsets of squares in which the bishops are pairwise nonattacking and every unoccupied square is attacked by a bishop in the subset.
    
    OEIS A146304 conjectures that $a(n)=O(n^{n-1})$. Is the following assertion true?
    
    $$
    \exists C\in\mathbb{R}_{>0}\ \exists N\in\mathbb{N}_{\ge 1}\ 
    \forall n\in\mathbb{N},\qquad n\ge N\ \Longrightarrow\ a(n)\le Cn^{n-1}.
    $$

## Source or original work

    Paolo Bonzini, The On-Line Encyclopedia of Integer Sequences, A146304, entry dated 29 October 2008. The conjecture appears in the first line of FORMULA. [OEIS A146304, FORMULA](https://oeis.org/A146304#:~:text=Conjectured%20to%20be%20a%28n%29%20%3D%20O%28n%5E%28n%2D1%29%29.)

## Definitions and assumptions

    The sequence starts at $n=1$, with $a(1)=1$. For $n\ge 2$, any nonattacking placement has at most $2n-2$ bishops, so this cap is automatic.
