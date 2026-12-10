# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s recurrence and Barker’s generating function for three-row arrays (OEIS A233258)

## Original statement

    For each integer $n\ge 1$, let $a(n)$ count the $3\times n$ arrays defined below. Determine whether both empirical formulas recorded in OEIS A233258 hold.
    
    1. Hardin’s recurrence holds for every integer $n>5$.
    
    $$
    a(n)=48a(n-1)-448a(n-2)+1024a(n-3).
    $$
    
    2. Barker’s ordinary generating function $F(x)=\sum_{n\ge 1}a(n)x^n$ satisfies the following identity.
    
    $$
    F(x)=\frac{x(11-392x+3072x^2-8192x^3+16384x^4)}{(1-8x)(1-40x+128x^2)}.
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233258 (entry dated 6 December 2013). Colin Barker contributed the generating function on 11 October 2018. FORMULA, the empirical recurrence and empirical ordinary generating function. NAME and OFFSET specify the array count and its indexing.

## Definitions and assumptions

    Rows and columns are numbered from zero, and each entry is in $\{0,1,2,3,4,5\}$. The top-left entry is $0$. For any horizontally adjacent pair $(r,j),(r,j+1)$ or antidiagonally adjacent pair $(r,j+1),(r+1,j)$, the two entries are distinct and their sum is different from $5$.
    
    Read rows from top to bottom and each row from left to right. Every occurrence of $2$, $3$ or $4$ has an earlier $1$, and every occurrence of $3$ has an earlier $2$. Colours may be absent. Count each array satisfying the stated rules once.
    
    The recurrence uses integer arithmetic. The generating function is a formal power series over $\mathbb Z$, with $a(0)=0$. The denominator has coefficient $1$ at degree zero, so the Lean target uses the equivalent identity obtained by multiplying through by it.
