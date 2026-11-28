# Unusual operations

[Collection index](README.md) · [Study workflow](study-workflow.md)

**Status:** Analysis of the stated rules, with an explicit completion where the original operation is undefined.

## Understanding the first operation
### Read the definition literally
For positive m and n, the operation ⊞ is defined by positive-positive addition, a negative sum for mixed signs, and n + m − 1 for two negative inputs −n and −m. The displayed zero rules explicitly cover positive inputs and (0,0).

There is a small domain gap: the sheet does not explicitly define (−n) ⊞ 0 or 0 ⊞ (−n). To obtain a binary operation on all integers, use the natural completion x ⊞ 0 = 0 ⊞ x = x for every integer x. The algebraic conclusions below use this stated completion. Without it, some expressions are undefined.

### Knowledge and how to master it
A binary operation on a set must assign exactly one output in that set to every ordered pair of inputs. Practice checking closure and missing cases before testing algebraic laws.

A bijection can rename objects without losing information. If an unfamiliar rule becomes an ordinary operation after renaming, its properties become easier to prove. Practice constructing inverse maps explicitly.

Associativity, commutativity, identity, and inverses are separate properties. A few successful examples do not prove a universal algebraic law.

Mastery check: list the images of −3, −2, −1, 0, 1, 2, 3 under the map below, then recover each input from its image.

### The conceptual model
Define f from the integers to the nonnegative integers by
$$
f(x)=\begin{cases}2x,&x\ge0,\\-2x-1,&x<0.\end{cases}
$$
Its inverse sends an even number 2a to a and an odd number 2a + 1 to −a − 1. Thus f labels nonnegative integers with the order
$$
0,\ -1,\ 1,\ -2,\ 2,\ -3,\ 3,\ldots.
$$
The key identity is
$$
x\boxplus y=f^{-1}\bigl(f(x)+f(y)\bigr).
$$
In words: relabel each integer by a nonnegative integer, add the labels, then decode the result. The unusual correction of −1 in the negative-negative rule comes from adding two odd labels.

## Proving the model and exploring modifications
### Verify every sign case
If x = n > 0 and y = m > 0, the sum of the labels is 2n + 2m = 2(n + m), which decodes to n + m.

If x = −n < 0 and y = m > 0, the sum is (2n − 1) + 2m = 2(n + m) − 1. Its decoded value is −(n + m), as required. The other mixed-sign case follows by symmetry.

If x = −n and y = −m, the sum is 2n − 1 + 2m − 1 = 2(n + m − 1), which decodes to n + m − 1.

When one input is zero, its label is zero and the other input is unchanged. This also verifies the explicit completion of the missing zero cases.

### Algebraic consequences for part a
The operation is commutative and associative because addition of labels has both properties. For example,
$$
f((x\boxplus y)\boxplus z)=f(x)+f(y)+f(z)=f(x\boxplus(y\boxplus z)).
$$
Injectivity of f gives equality of the original expressions. Zero is the identity. Cancellation holds: if x ⊞ z = y ⊞ z, subtract f(z) from the equality of labels to obtain f(x) = f(y), hence x = y.

Only 0 has an inverse under ⊞. Indeed, x ⊞ y = 0 would require the nonnegative numbers f(x) and f(y) to sum to zero. Thus this is a commutative cancellative monoid, isomorphic to the nonnegative integers under addition, but it is not a group.

The element −1 generates the whole monoid: adding −1 to itself k times under ⊞ gives f⁻¹(k). For example, (−1) ⊞ (−1) = 1 and 1 ⊞ (−1) = −2. Being negative in the usual order does not mean being an additive inverse for this new operation.

### Two justified modifications for part b
First, define x ★ y = f⁻¹(f(x)f(y)). This transports multiplication of nonnegative labels. It is associative and commutative, has identity f⁻¹(1) = −1, and absorbing element 0. Together, ★ and ⊞ satisfy the distributive laws because multiplication and addition of labels do.

Second, replace the negative-negative answer n + m − 1 by n + m. On nonzero inputs, the resulting rule has output magnitude |x| + |y| and sign equal to the product of the input signs. With 0 as identity, associativity follows by adding all nonzero magnitudes and multiplying all nonzero signs. This illustrates that the original correction term is structurally meaningful, but not the only way to obtain associativity.

## The second operation and its relationship to the first
### Understanding the domain
The operation △ takes two nonnegative integers and returns an integer. It is not closed on the nonnegative integers: 1 △ 3 = −2. Consequently an expression such as (1 △ 3) △ 2 is not defined under the given domain rule. Do not claim or test global associativity as if △ were already a binary operation from N × N into N.

### A conceptual reading for part c
The rule uses two pieces of information: the parity of the inputs and their order. For even-even inputs it adds. For odd-odd inputs it takes the directed difference, retaining its sign. For opposite parities it takes the positive distance, and subtracts one precisely when the first input is larger.

Equivalently, with D = |m − n|, the opposite-parity rule is
$$
m\triangle n=D-\mathbf{1}_{m>n}.
$$
Here the indicator is 1 when m > n and 0 otherwise. Since D is odd in this case, the output is even when the first input is larger and odd when the second is larger. Negative outputs occur exactly when both inputs are odd and m < n.

Examples: 2 △ 4 = 6; 3 △ 1 = 2; 1 △ 3 = −2; 4 △ 1 = 2; 1 △ 4 = 3. Thus the operation is not commutative. Zero is a left identity, since 0 △ n = n. On the right, n △ 0 = n for even n but n − 1 for odd n, so it has no two-sided identity. Any two-sided identity e would satisfy 0 △ e = 0, forcing e = 0, which fails on odd right inputs.

This is a precise conceptual interpretation of the printed rule. No stronger hidden algebraic equivalence is needed to answer an exploratory question.

### A coherent modification for part d
Using the same bijection f, define an operation on nonnegative integers by
$$
m\diamond n=f\bigl(f^{-1}(m)+f^{-1}(n)\bigr).
$$
This operation is closed, associative, and commutative, and every element has an inverse. It is the ordinary additive group of integers written with nonnegative labels. Its identity is 0; the inverse of an even label 2a > 0 is 2a − 1, and the inverse of an odd label 2a + 1 is 2a + 2.

For example, 2 ◇ 1 = f(1 − 1) = 0, whereas 2 △ 1 = 0 happens to agree in this case. But 1 ◇ 1 = f(−2) = 3, while 1 △ 1 = 0. Similar-looking case rules need not define the same structure.

## Comparing structures and checking understanding
### Answer to part e
Both printed operations use a sign or parity distinction to choose a case. The bijection f connects these distinctions: nonnegative integers have even labels, and negative integers have odd labels. For the completed first operation, f converts ⊞ exactly into ordinary addition on N.

The printed △ is not simply ⊞ under a change of labels. Any bijective relabelling of a commutative operation remains commutative, whereas 4 △ 1 = 2 and 1 △ 4 = 3 differ. It also has a closure problem on N that the completed ⊞ does not have on Z.

There is nevertheless a constructive relationship: the same encoding creates two clean algebraic structures, f⁻¹(f(x) + f(y)) on Z and f(f⁻¹(m) + f⁻¹(n)) on N. The first is the completed ⊞; the second is the proposed modification ◇. They use the same coordinate change in opposite directions.

### How to acquire the required skills
Start by writing a sign table and a parity table. Calculate three examples in every branch, including one input equal to zero. Next, check whether the outputs remain in the input set. Only then test identity, commutativity, and associativity.

For the coordinate-change method, work in this order: define the encoding, prove it is bijective, give its inverse, verify the rule in every branch, and transfer the desired algebraic laws. Skipping the inverse or a zero case leaves a genuine gap.

### Practice questions with short answers
What is the ⊞-sum of five copies of −1? Its label is 5, so the answer is −3.

Does x ⊞ (−x) usually equal 0? No. For positive x, the answer is −2x, because the opposite in ordinary addition is not an inverse under ⊞.

Can △ be made associative merely by declaring negative outputs legal inputs? Not automatically. One must specify all additional cases and then prove associativity for the resulting operation. Enlarging the codomain alone does not define those cases.

Why is the missing-zero issue worth mentioning? A binary operation must be a function on the entire stated Cartesian product. Mathematical understanding includes noticing when a definition leaves cases open.

### Writing standard for this problem
Offer the completed first operation as a clearly stated interpretation, not as a silent alteration of the sheet. Give a proof of its model. For △, separate properties of the printed rule from properties of your proposed modification. An exploratory answer can be complete without pretending that every artificial operation hides a familiar group.
