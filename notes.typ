#import "@preview/great-theorems:0.1.2": *
#import "@preview/rich-counters:0.2.2": *

#show: great-theorems-init

#let heading-numbering = "1.1"
#set heading(numbering: (..numbers) => numbering(
  heading-numbering,
  ..(counter(heading).get()),
))

= Modal Logic introduction
https://anggtwu.net/tmp/chellas__modal_logic_an_introduction.pdf

== Brief introduction with S5
- A proposition is necessary if it holds at all possible worlds
- A proposition is possible if it holds at some worlds
- The study of modal logic is in tGhe context of language of neccessity and possibility. The sentences are in the following forms:
  - $PP_0, PP_1, PP_2$: atomic propositions
  - $top$: constant for truth
  - $bot$: constant for falsehood
  - $not, or, and, ->, <->$ are the usual logical connectives
  - $square$ is the necessity operator, $square A$ read as _necessarily A_
  - $diamond$ is the possibility sign, $diamond A$ read as _possibly A_
- We consider an infinite sequencce of sets of possible worlds
  $
    P_0, P_1, P_2, ...
  $
  where $P_i$ is the set of possible worlds in which $PP_i$ is true. Hence, $PP_n$ is true at a possible world $alpha$ if and only if $alpha in P_n$.
#let model(..args) = {
  $chevron #args.pos().map(label => [#label]).join($,$) chevron.r$
}
- A model can be defined as a pair
  $
    model(W, P)
  $
  - $W$ is a set of possible worlds
  - $P$ abbreviates an inifinite sequence of $P_0, P_1, P_2,...$ which are subsets of $W$.
  - Note that $W$ might contains worlds that are not in any $P_i$, and any or all of the $P_i$ might be empty.
#show math.models: math.class.with("normal")
- The truth conditions for sentences are written as:
  $
    models_alpha^cal(M) A
  $
  - $A$ is a sentence
  - $alpha$ is a possible world in a model $cal(M) = model(W, P)$
  - This is short for $A$ is true at $alpha$ in $cal(M)$
- Truth conditions example:
  1. $op(models)_alpha^cal(M) PP_n "iff" alpha in P_n quad "for" n = 0,1,2,...$\
    If $alpha$ is in $P_n$, then $PP_n$ is true at $alpha$ in $cal(M)$, and vice versa.\
    This stem from the definition of $P_n$: A set of all possible worlds in which $PP_n$ is true.
  2. $op(models)_alpha^cal(M) top$: The truth constant is always true.
  3. $"Not" op(models)_alpha^cal(M) bot$: The falsehood constant is always false.
  4. $op(models)_alpha^cal(M) not A "iff" "not" op(models)_alpha^cal(M) A$: Commutation of negative operator with truth conditions.
  5. $op(models)_alpha^cal(M) A and B "iff" op(models)_alpha^cal(M) A "and" op(models)_alpha^cal(M) B$
  6. $op(models)_alpha^cal(M) A or B "iff" op(models)_alpha^cal(M) A "or" op(models)_alpha^cal(M) B$\
    Both 5 and 6 are composition of truth conditions for $and$ and $or$ operators.
  7. $op(models)_alpha^cal(M) A -> B "iff" op(models)_alpha^cal(M) A -> op(models)_alpha^cal(M) B$\
  8. $op(models)_alpha^cal(M) A <-> B "iff" op(models)_alpha^cal(M) A <-> op(models)_alpha^cal(M) B$\
  9. $op(models)_alpha^cal(M) square A "iff" "for all" beta in W, op(models)_beta^cal(M) A$\
    The necessity operator is true at a possible world $alpha$ if and only if $A$ is true at all possible worlds in the model.
  10. $op(models)_alpha^cal(M) diamond A "iff" "exists" beta in W, op(models)_beta^cal(M) A$\
    The possibility operator is true at a possible world $alpha$ if and only if $A$ is true at some possible world in the model.
- A sentence true at every possible world in every model is said to be valid. We denote it as:
  $
    op(models) A "iff" forall cal(M), forall alpha in M, op(models)_alpha^cal(M) A
  $
  - Some valid sentences:
    - $T. quad square A -> A$ (not widely accepted, might be false in some models)
    - $5. quad diamond A -> square diamond A$ (not widely accepted, might be false in some models)
    - $K. quad square(A->B) -> (square A -> square B)$: Given that $A$ implies $B$ is necessary, then if $A$ is necessary, then $B$ is also necessary.
    - $"If" models A, "then" models square A$
    - $"Df" diamond. quad diamond A arrow.l.r not square not A$\
      Possibility is defined as the negation of necessity of negation. If $A$ is possible, then it is not necessary that $A$ is false.
- Propositional logic recap:
  - Propositional Variables (Atomic Propositions): $PP_0, PP_1, PP_2,...$
  - Logical Connectives: $not, and, or, ->, <->$
  - Parentheses: $(), [], {}$ for grouping and precedence
  - Tautology: A formula that is true in every possible interpretation (e.g., $A or not A$)
  - Contradiction: A formula that is false in every possible interpretation (e.g.,
  - Contingency: A formula that is neither a tautology nor a contradiction (e.g., $A and B$)
  - Logical Equivalence: Two formulas are logically equivalent if they have the same truth value in every possible interpretation (e.g., $A and B$ is equivalent to $B and A$)
- Modal logic extends propositional logic
  - Every tautology in propositional logic is valid in modal logic
- Basic theorems (adopted as axioms) and rules of inferences in S5
  $
               T. & quad square A -> A \
               5. & quad diamond A -> square diamond A \
               K. & quad square(A->B) -> (square A -> square B) \
    "Df" diamond. & quad diamond A arrow.l.r not square not A \
            "PL". & quad A, "where" A "is a tautology in propositional logic" \
            "RN". & quad A / (square A) \
            "MP." & quad (A, A -> B) / B \
  $
#show math.tack.short: math.class.with("normal")
- When $A$ is a sentence, we also write $tack.short A$ to mean that A is a theorem
- MP and PL can be replaced by RPL, which is a rule of inference that allows us to derive a theorem from a tautology in propositional logic.
  $
    "RPL". quad (A_1, ..., A_n) / A\ "where the inference from " A_1, ..., A_n "to" A "is a tautology in propositional logic"
  $
- Two further rules of inference can be derived from the basic theorems and rules of inference in S5:
  $
    "RM". quad (A -> B) / (square A -> square B) \
    "RE". quad (A <-> B) / (square A <-> square B) \
  $

== Syntax
- Sentences: The language is founded on a denumerable set of atomic sentences
  $
    PP_0, PP_1, PP_2, ...
  $
  These a simplest sentences
- The non-atomic molecular sentences are formed by means of nine syntactic operations, or operators
  $
    top, bot, not, and, or, ->, <->, square, diamond
  $
  Sentences are formed using the following rules:
  1. $PP_n$ is a sentence for each $n = 0, 1, 2, ...$
  2. $top$ is a sentence
  3. $bot$ is a sentence
  4. $not A$ is a sentence iff $A$ is a sentence
  5. $A and B$ is a sentence iff $A$ and $B$
  6. $A or B$ is a sentence iff $A$ and $B$ are sentences
  7. $A -> B$ is a sentence iff $A$ and $B$ are sentences
  8. $A <-> B$ is a sentence iff $A$ and $B$ are sentences
  9. $square A$ is a sentence iff $A$ is a sentence
  10. $diamond A$ is a sentence iff $A$ is a sentence
- We use $A, B, C,...$, sometimes with superscripts or subscripts for setences, and $Gamma, Delta, E, ...$ with appurtenant (set membership) for a set of sentences.
=== Vocabularies
- $top$: the truth constant, _verum_
- $bot$: the falsehood constant, _falsum_ or _falsity constant_
- $not A$: the _negation_ of $A$, $A$ is the _negate_
- $A and B$: the _conjunction_ of $A$ and $B$, $A$ and $B$ are the _left conjunct_ and _right conjunct_ respectively
- $A or B$: the _disjunction_ of $A$ and $B$, where $A$ and $B$ are the _left disjunct_ and _right disjunct_ respectively
- $A <-> B$ is the biconditional of $A$ and $B$, where $A$ and $B$ is the _left_ and _right members_
- $A -> B$ is the conditional of $A$ and $B$, where $A$ and $B$ is the _antecedent_ and _consequent_ respectively
- $square A$: the _necessitation_ of $A$, $A$ is the _necessitate_
- $diamond A$: the _possibilitation_ of $A$, $A$ is the _possibilitate_
- In $square A$ and $diamond A$, A is also called the _matrix_, and $square$ and $diamond$ are called the _prefixes_.
=== Subsentences
- A part of a sentence is called a _subsentence_, the set of all subsentences of a sentence $A$ is denoted by $"Sn"(A)$.
- A set of sentences is _closed under subsentences_ if it contains all subsentences of its members.

=== Modalities

#let null(body) = $attach(#body, tl: dot)$
#let null = null("")

- _modality_ is any finite sequence of $square$, $diamond$, and $not$ operators, including the empty sequence. The empty sequence is called the _trivial modality_, and signified by $null$
- A modality is classified as _affirmative_ when $not$ occurs in it even number of times, and _negative_ otherwise.
- The _dual of a modality_ $phi.alt$ is the modality $phi.alt^*$  - The _dual of a modality_ mmphi.altt results from interchanging $square$ and $diamond$. Note that the affirmative or negative quality of a modality is preserved by duality, and the dual of a dual is the original modality.
- We write
  $
    phi.alt^n A
  $
  to indicate application of the modality $phi.alt$ to the sentence $A$ n times. This can be formally defined by induction.
- A set of sentences is _modally closed_ just in case $phi A$ is in the set whenever $A$ is, for every modality $phi$. The _modal closure_ of a set sentences means the result of adding to the set every moralization of $phi.alt A$ of any sentence $A$ in the set.

=== Replacement
- Give sentences $A, B, B'$, we wish to consider a sentence that results from replacing some occurrences of $B$ in $A$ with $B'$. This is denoted as:
  $
    A[B\/B']
  $

=== Duality
- Without $->$ and $<->$, the _dual of a sentence_ $A$, written as $A^*$, is the result of replacing atomic sentence by its negation, $not$ by $not$, $and$ by $or$, $square$ by $diamond$, and vice versa.
- We need a more complex definition with $->$ and $<->$:
  1. $PP_n^* = not PP_N, "for" n = 0,1,2,...$
  2. $top^* = bot$
  3. $bot^* = top$
  4. $(not A)^* = not (A^*)$
  5. $(A and B)^* = A^* or B^*$
  6. $(A or B)^* = A^* and B^*$
  7. $(A->B)^* = not (A^*) and B^*$
  8. $(A <-> B)^* = A^* <-> not (B^*)$
  9. $(square A)^* = diamond (A^*)$
  10. $(diamond A)^* = square (A^*)$

=== Schemas
- A schema we mean a set of sentence of particular form. For example
  $
    5. quad diamond A -> square diamond A
  $
- An _instance_ of a schema is a member of the set of sentences that the schema represents. For example, $diamond PP_0 -> square diamond PP_0$ is an instance of the schema $5$.

=== Decidability
- A set of sentences $Gamma$ is _decidable_ just in case there is a decision procedure for determining whether or not it is in $Gamma$.
- A weaker notion is _effectively enumerable_, which means there is a effective method for telling any sentence in $Gamma$ that it is in $Gamma$, but not necessarily for telling any sentence not in $Gamma$ that it is not in $Gamma$. We say there is a _positive test_ for membership in $Gamma$. Similarly, _negative test_ is defined.
- A set of sentences is _decidable_ if both it and its complement are effectively enumerable.

== Models, truth and validity
- The set $W$ of possible worlds and the assignment $P$ of truth values, so we may describe a model in the sense as a structure
  $
    cal(M) = model(W, ..., P)
  $
  where #enum(numbering: "(i)")[
    $W$ is a set
  ][
    $P$ is a function on the set ${0,1,2,...}$ such that for each number $n$, $PP_n subset.eq W$
  ]
- A model is _finite_ if its set of worlds has finitely many elements; otherwise it is _infinite_.
- The notation is still $models_alpha^cal(M) A$ to indicate that $A$ is true at the possible world $alpha$ in the model $cal(M)$. The rule are as follows: Let $alpha$ be a world in a model $cal(M) = model(W, ..., P)$
  1. $models_alpha^cal(M) PP_n$ iff $alpha in P_n, "for" n = 0,1,2,...$
  2. $models_alpha^cal(M) top$
  3. $not models_alpha^cal(M) bot$
  4. $models_alpha^cal(M) not A$ iff not $models_alpha$
  5. $models_alpha^cal(M) A and B$ iff $models_alpha^cal(M) A$ and $models_alpha^cal(M) B$
  6. $models_alpha^cal(M) A or B$ iff $models_alpha^cal(M) A$ or $models_alpha^cal(M) B$
  7. $models_alpha^cal(M) A -> B$ iff $models_alpha^cal(M) A$ implies $models_alpha^cal(M) B$
  8. $models_alpha^cal(M) A <-> B$ iff $models_alpha^cal(M) A$ implies $models_alpha^cal(M) B$ and $models_alpha^cal(M) B$ implies $models_alpha^cal(M) A$
- Recall of two distinguished degree of validity:
  - Truth at a possible world in a model (the definition above)
  - Truth at every possible world in every model (validity)
- Another intermediate degree of validity:
  - A sentence is _true in a model_ iff it is true at every possible world in that model:
    $
      models^cal(M) A "iff" forall alpha in W, models_alpha^cal(M) A
    $
    or we also says $cal(M)$ is a _model of $A$_.
  - A sentence is _valid in a class of models_ if it is true in every model in that class:
    $
      models_sans(C) A "iff" forall cal(M) in sans(C), models^cal(M) A
    $
- False means non-truth, so A is false at $alpha$ in $cal(M)$ means $not models_alpha^cal(M) A$, so to say $A$ is false in $cal(M)$ means $"not" models^cal(M) A$, or $A$ is false in some world in $cal(M)$. $cal(M)$ is then called a _countermodel_ of $A$. $cal(M)$ can be a countermodel of a set of sentences $Gamma$ if it is a countermodel of some sentence in $Gamma$.
- A sentence $A$ $cal(M)$-implies $B$ iff $B$ is true at every world in $cal(M)$ at which $A$ is true. This is denoted as:
  $
    models^cal(M) A -> B
  $
- $A$ and $B$ are $cal(M)$-equivalent iff $A$ $cal(M)$-implies $B$ and $B$ $cal(M)$-implies $A$, or $A$ and $B$ are true at exactly the same worlds in $cal(M)$. This is denoted as:
  $
    models^cal(M) A <-> B
  $
- A set of sentences $Gamma$ is _logically finite relative to model $cal(M)$_ means that every sentence in the set is $cal(M)$-equivalent to one or another of a finite number of sentences in $Gamma$.
- Two possible worlds agree on a sentence when they both verify or falsify it. Two models agree on a sentence when they are both models or both countermodels of it. Two models are said to be _pointwise equivalent_ iff their world sets can be put in one-to-one correspondence such that corresponding worlds agree on every sentence. Two models are _equivalent_ just in case they agree on all sentences. As such, pointwise equivalence implies equivalence, but not conversely.
- The truth set $||A||^cal(M)$ of the sentence $A$ in the model $cal(M)$ is the set of worlds in $cal(M)$ at which $A$ is true.
  $
    ||A||^cal(M) = {alpha in cal(M) : models_alpha^cal(M) A}
  $
  It is intuitive how to derive this for any sentence $A$.

== Filtrations
- Let $Gamma$ be a set of sentences closed under subsentences. For any model $cal(M) = model(W, ..., P)$ we define $equiv$ on $cal(M)$ by:
  $
    alpha equiv beta "iff" forall A in Gamma, models_alpha^cal(M) A "iff" models_beta^cal(M) A
  $
- The relation divides the set of worlds in $cal(M)$ into mutually exclusive, non-empty equivalence classes $[alpha]$, for each $alpha$ in $cal(M)$:
  $
    [alpha] = {beta in cal(M) : alpha = beta}
  $
- Then we can define $equiv$-equivalence classes of sets of worlds in $cal(M)$ by saying:
  $
    [X] = {[alpha] : alpha in X}
  $
- Note the definition depends essentially on $Gamma$, so we can explicitly write $equiv_Gamma$, $[alpha]_Gamma$, and $[X]_Gamma$ to indicate the dependence on $Gamma$. However, it is almost always harmless to omit the subscript $Gamma$.
- A _filtration of the model $cal(M) = model(W, ..., P)$ through $Gamma$_ is a model $cal(M') = model(W*, ..., P*)$ such that:
  1. $W* = [W]$
  2. $P_n^* = [P_n]$, for each $n$ such that $PP_n in Gamma$
  We call $cal(M)^*$ a $Gamma$-filtration of $cal(M)$. A model is _filtration_, simply, iff it is a filtration through some set of sentence (closed under subsentences).
- The important property of filtration is that world $alpha$ in $cal(M)$ and its equivalence class $[alpha]$ in $cal(M)^*$ agree on every sentence in $Gamma$
  $
    forall A in Gamma, models_alpha^cal(M) A "iff" models_[alpha]^cal(M)^* A
  $
  which implies
  $
    models_alpha^cal(M) A forall alpha in cal(M) "iff" models_[alpha]^cal(M)^* A forall [alpha] in cal(M)^*
  $
  which is equivalent to
  $
    models^cal(M) A "iff" models^cal(M)^* A
  $
- Generally, a sentence in $Gamma$ is valid in a class of models iff it is valid in the class of $Gamma$-filtrations of those models. That is:
  $
    forall A in Gamma, models_sans(C) A "iff" models_Gamma(sans(C)) A
  $
  where $sans(C)$ is anay class of models, and $models_Gamma(sans(C))$ is the class of $Gamma$-filtrations of those models.
- A property of filtration is that if $Gamma$ is finite, then the $Gamma$-filtration of any model is finite. More generally, if $Gamma$ is logically finite relative to a model $cal(M)$, then every $Gamma$-filtration of $cal(M)$ is finite. For where $n$ is the smallest number of finitely many sentences in $Gamma$ to which all others in $Gamma$ are $cal(M)$-equivalent, $2^n$ is finite and is the maximum number of ways that worlds in $cal(M)$ can agree on the sentences in $Gamma$.

== Systems of modal logic
- In general, a rule of inference has the form:
  $
    (A_1, ..., A_n) / A
  $
  where $n >= 0$. The sentences $A_1, ..., A_n$ are _hypotheses_ and $A$ is the _conclusion_. A set of sentences is _closed under_, or just _have_ a rule of inference if it contains the conclusion whenever it contains all the hypotheses.
- A set of sentences is a _system of modal logic_ iff it is closed under RPL:
  $
    "RPL". quad (A_1, ..., A_n) / A\ "where A is tautological consequence of" A_1, ..., A_n
  $
  The sets are often called _logics_ or systems of modal logic, denoted as $Sigma$. The _theorems_ of a system are setences in it:
  $
    tack.short_Sigma A "iff" A in Sigma
  $
- The relative strength of the systems are measured in terms of inclusion: a system is at least as strong as $Sigma$, called a $Sigma$-system, just in case it contains every theorem of $Sigma$.
- Three theorems regarding PL (Propositional Logic) that relates to modal logic:
  1. PL is a system of modal logic
  2. Every system of modal logic is a PL-system
  3. PL is the smallest system of modal logic
- A sentence $A$ is _deducible_ from a set of sentences $Gamma$ in a system $Sigma$, denoted as $Gamma tack.short_Sigma A$, iff it $Gamma$ contains a theorem of the form:
  $
    (A_1 and ... and A_n) -> A
  $
  where the conjuncts $A_1, ..., A_n$ are sentences in $Gamma$.
- A set of sentences $Gamma$ is consistent in $Sigma$, denoted as $"Con"_Sigma Gamma$, just in the case sentence $bot$ is not $Sigma$-deducible from $Gamma$.
- Theorem about deducibility and consistency:
  1. $tack.short_Sigma A "iff" emptyset tack.short_sigma A$
  2. $tack.short_Sigma A "iff" forall Gamma, Gamma tack.short_Sigma A$
  3. If $Gamma tack.short_"PL" A$, then $Gamma tack.short_Sigma A$
  4. If $A in Gamma$, then $Gamma tack.short_Sigma A$
  5. If $Gamma tack.short_Sigma B$ and ${B} tack.short_Sigma A$, then $Gamma tack.short_Sigma A$.
  ... And more can be deduced from the definition.


== Axiomatizability
- A rule of inference is _reasonable_ if there is an effective way of telling when sentences are related by it as hypotheses and conclusion.
- Every system of modal logic $Sigma$ can be regarded as the set of sentences generated from some subset $Gamma$ of its theorems by a set of rules of inferences. When $Gamma$ is a decidable set of sentences and rules of inference are reasonable and finite in number, then $Sigma$ is _axiomatizable_. For example, the system S5 is axiomatizable, with the axioms and rules of inference as described above.

== Maximality and Lindenbaum's lemma
- A set of sentences is _maxima_ in a system $Sigma$ when it is $Sigma$-consistent and has only $Sigma$-inconsistent proper extensions. Intuitively, a set is maximal if it is consistent and contains as many sentences as it can without becoming inconsistent. We write $"Max"_Sigma Gamma$ to mean that $Gamma$ is $Sigma$-maximal.
- $"Max"_Sigma Gamma "iff"$
  1. $ "Con"_Sigma Gamma $
  2. $
      forall A, "Con"_Sigma Gamma union {A} -> A in Gamma
    $
- Theorem: $"Con"_Sigma Gamma -> exists Delta : Gamma subset.eq lambda and "Max"_Sigma Delta$
- A _proof set_ of a setence is the $Sigma$-maximal sets of sentences containing $A$, denoted as:
  $
    |A|_Sigma = {"Max"_Sigma Gamma : A in Gamma}
  $
  In other words, where $Gamma$ is $Sigma$-maximal:
  $
    Gamma in |A|_Sigma "iff" A in Gamma
  $

== Soundness, completeness, and canonical models
- A system of modal logic $Sigma$ is _sound_ with respect to a class of models $sans(C)$ just in case every theorem of $Sigma$ is valid in $sans(C)$:
  $
    forall A, tack.short_Sigma A -> models_sans(C) A
  $
- $Sigma$ is complete with respect to $sans(C)$ iff every sentence valid in $sans(C)$ is a theorem of $Sigma$:
  $
    forall A, models_sans(C) A -> tack.short_Sigma A
  $
- $Sigma$ is _determined_ by $sans(C)$ iff it is both sound and complete with respect to $sans(C)$:
  $
    forall A, tack.short_Sigma A <-> models_sans(C) A
  $
  Note that a system of modal logic can be determined by more than one class of models
- A _canonical model_ for a system $Sigma$ is a model $cal(M) = model(W, ..., P)$ such that:
  1. $W$ is the set of $Sigma$-maximal sets of sentences
  2. $P_n$ is the proof set of the atomic sentence $PP_n$, or $P_n = |PP_n|_Sigma "for" n = 0,1,2...$
- One feature of canonical models is that, given $cal(M)$ is a canonical model for $Sigma$:
  $
    models_alpha^cal(M) A <-> A in alpha
  $
  meaning sentences that are true at a world are contained by it. This can also be written as:
  $
    ||A||^cal(M) = |A|_Sigma
  $
  meaning the set of worlds in which a sentence is true (the truth set) is the same as the set of $Sigma$-maximal sets of sentences containing it (the proof set). Note that we are in the scope of a single model logic $Sigma$.

== The rest doesn't seem to be relevant to our final goal

= Reconstruction of Modal Logic
https://www.cs.cmu.edu/~fp/papers/mscs00.pdf
== Judgements and Propositions:
- Examples of judgements are:
  - $A$ is a proposition
  - $A$ is true
- To know that $A$ is a proposition is to know what counts as a verification of A
- To know that $A$ is true means to know how to verify A
- For example, we know that $A and B$ is a proposition if both $A$ and $B$ are propositions. This is written as:
  $
    (A "prop" quad B "prop")/(A and B "prop") and F
  $
- Similarly, we know that $A and B$ is true if both $A$ and $B$ are true. This is written as:
  $
    (A "true" quad B "true")/(A and B "true") and I
  $
- The elimination rule for $and$ is:
  $
    (A and B "true")/(A "true" ) and E_L quad (A and B "true")/(B "true" ) and E_R
  $
#set stack(spacing: 0.5em)
- Soundness of the elimination rule for $and$ is shown by:
  $
    (#stack($cal(D)$, $A "true"$) quad #stack($cal(D)$, $B "true"$) #v(3em))/display(#v(3em) (A and B "true")/(A "true") and E_L) and I ==>_R #stack($cal(D)$, $A "true"$)
  $
  soundness is to show that the elimination rule is not too strong, that is, it does not allow us to derive more than what we can verify.
- Completeness of the elimination rule for $and$ is shown by:
  $
    #stack($cal(D)$, $A "true"$) ==>_E
    display((#v(3em) #stack($cal(D)$, $A and B "true"$) ) / (#v(2em) A "true") and E_L quad (#v(3em) #stack($cal(D)$, $A and B "true"$))/(#v(2em) B "true") and E_R)
    / (A and B "true") and I
  $
  completeness is to show that the elimination rule is not too weak, that is, we can apply the elimination rules to recover enough knowledge to permit reconstruction of ordinal judgement.

== Hypothetical Judgements and Implications
- The form of hypothetical judgement is:
  $
    A_1 "true", ..., A_n "true" tack B "true"
  $
- Substitution Principle for Truth:
  $
    Gamma tack A "and" Gamma, A "true" tack J "then" Gamma tack J
  $

- The general rule for the use of hypotheses is:
  $
    ""/(#v(2em) Gamma, A "true", Gamma' tack A "true") "hyp"
  $
- The formation rule for hypothetical judgement is:
  $
    (A "prop" quad B "prop")/(A supset B "prop") supset F
  $
- The introduction rule for hypothetical judgement is:
  $
    (Gamma, A "true" tack B "true ")/(Gamma tack A supset B "true") supset I
  $
- Soundness and Completeness can be proven the same, but we don't need to show them here.

== Categorical Judgements and Validity
-
- Definition of validity ("#sym.dot.c" indicates an empty collection of hypotheses):
  1. If $dot.c tack A "true"$ then $A "valid"$
  2. If $A "valid"$ then $Gamma tack A "true"$
- Evidence for the validity of $A$ is simply unconditional evidence for $A$
- Truth and validity hypotheses can be written as:
  $
    B_1 "valid", ..., B_n "valid"; A_1 "true", ..., A_m "true" tack A "true"
  $
- We use $Delta$ for a collection of validity assumptions.
- The substitution principle for validity:
  $
    "If" Delta; dot.c tack B "true" "and" Delta, B "valid"; Gamma tack J "then" Delta; Gamma tack J
  $
- Hypothesis rule for validity:
  $
    ""/(#v(2em) Delta, B "valid", Delta'; Gamma tack B "true") "hyp"
  $
- Proposition $A$ is valid is denoted as $square A$:
  $
    (A "prop" #v(2em))/(square A "prop" #v(2em)) square F
  $
  note that $square A$ binds more tightly than $A supset B$, so $square A supset B$ stands for $(square A) supset B$.
- The introduction rule for validity is:
  $
    (Delta; dot.c tack A "true")/(Delta; Gamma tack square A "true") square I
  $
- The elimination rule for validity is:
  $
    (Delta; Gamma tack square A "true" quad Delta, A "valid" Gamma tack C "true")/(Delta; Gamma tack C "true") square E
  $

== Possibility
- Hypotheses $A_i "true"$ can be view as describing knowledge of a given world, while $B_i "valid"$ can be interpreted as describing knowledge of all possible worlds.
- The dual concept is _possible truth_, which means there is a world in which $A$ is true.
- Definition of _possibility_:
  1. If $Gamma tack A "true"$ then $Gamma tack A "poss"$
  2. If $gamma tack A "poss"$ and $A "true" tack C "poss"$ then $Gamma tack C "poss"$
- If possibility refers to the same worlds as necessity, then we can define possibility as:
  1. If $Delta; Gamma tack A "true"$ then $Delta; Gamma tack A "poss"$
  2. If $Delta; Gamma tack A "poss"$ and $Delta; A "true" tack C "poss"$ then $Delta, Gamma tack C "poss"$
- Propositional operator:
  $
    (A "prop" #v(2em))/(diamond A "prop" #v(2em)) diamond F
  $

- Introduction and elimination rules for possibility:
  $
    (Delta; Gamma tack A "poss")/(Delta; Gamma tack diamond A "true") diamond I
  $
  $
    (Delta; Gamma tack diamond A "true" quad Delta, A "true" Gamma tack C "poss")/(Delta; Gamma tack C "true") diamond E
  $
- New elimination rule for necessity:
  $
    (Delta; Gamma tack A "true" quad Delta, A "valid" Gamma tack C "poss")/(Delta; Gamma tack C "poss") square E_p
  $

== Analytic and Synthetic Judgements
- A judgement is _analytic_ if it's evidence is contained in the judgement itself, and _synthetic_ otherwise. For example, $A "prop"$ is _analytic_ because the evidence for it is contained in the judgement itself, while $A "true"$ is _synthetic_ because we need to look outside the judgement to find evidence for it.
- We write "_$M$ is a proof term for $A$_" as $M : A$. This indicates that $M$ contain enough information to reconstruct the evidence for $A "true"$.
- Then, we can explicitly specify the evidence for judgements:
  $
    (M : A quad N : B)/ (model(M, N) : A and B) and I\
    (M : A and B)/ ("fst" model(M) : A) and E_L quad (M : A and B)/ ("snd" model(M) : B) and E_R\
  $
- Local reduction and expansion is then considered judgements on proof terms:
  $
    "fst" model(M, N) ==>_R M\
    "snd" model(M, N) ==>_R N\
    M : A and B ==>_E model("fst" M, "snd" M)
  $
- Hypothetical judgements can the be written as $x : A$, read as "_x is a proof term for $A$_".
- We use $Gamma$ for collection of hypotheses, and call it _context_.
- We suppose all variables $x$ declared in a context are distinct, and we can employ renaming to guarantee this invariant. We write $[N\/x]M$ for the result of substituting $N$ for $x$ in $M$, renaming bound variables as necessary in order to avoid variable capture.
  $
    ""/(Gamma, x:A, Gamma' tack x : A) "hyp" quad quad
    #stack($& "If" Gamma tack N : A "and" Gamma, x : A, Gamma' tack M : C]\
    & "then" Gamma, Gamma' tack [N\/x]M:C ]$)
  $
- The rules for implication are written as follow:
  $
    (Gamma, x:A tack M : B)/(Gamma tack lambda x:A. space M : A supset B) supset I quad quad
    (Gamma tack M : A supset B quad Gamma tack N : A)/(Gamma tack M space N : B) supset E
  $
- The local reduction and expansion are written as follows:
  $
    (lambda x:A. M) N ==>_R [N\/x]M \
    M : A supset B ==>_E lambda x:A. M space x quad "where" x "not free in" M
  $
- Finally, the rules for validity are written as $u::A$. We continue to use $Delta$ for a context of validity assumptions.
  #align(center)[
    #stack(dir: ltr, spacing: 3em)[
      $
        ""/(Delta, u::A, Delta'; Gamma tack u : A)
      $
    ][
      #align(left)[
        If $Delta; dot.c tack N : A$ and $Delta, u::A, Delta'; Gamma tack M : C$\
        then $Delta, Delta'; Gamma tack [[N\/u]]M : C$
      ]
    ]
  ]
  the notion $[[N\/u]]M$ is the result of substituting $N$ for $u$ in $M$, renaming bound variables as necessary in order to avoid variable capture. We use different notion as this is substituting a proof term for a validity assumption, rather than a proof term for a hypothetical judgement.
- The form of introduction and elimination rules is shown below with associated conversion:
  $
    (Delta; dot.c tack M : A)/(Delta; Gamma tack "box" M : square A) square I quad quad
    (Delta; Gamma tack M : square A quad Delta; Gamma, u::A tack N : C)/(Delta; Gamma tack "let box" u = M "in" N : C) square E\
    "let box" u = "box" M "in" N ==>_R [[M\/u]]N\
    M : square A ==>_E "let box" u = M "in box" u
  $
- To represent possibility, we add a new syntactic class $E$ of _proof expressions_ and judgement $E div A$ to express that $E$ is a proof of $A "poss"$. We write the defining inclusion and substitution properties as:
  #align(center)[
    #stack(dir: ltr, spacing: 3em)[
      If $Delta; Gamma tack M : A$\
      then $Delta, Gamma tack M div A$
    ][
      #align(left)[
        If $Delta; Gamma tack E div A$ and $Delta; x:A tack F div C$\
        then $Delta; Gamma tack model(model(E\/x))F div C$
      ]
    ]
  ]
== The rest is too confusing to spend time on for now.

= Intuitionistic Logic
https://plato.stanford.edu/entries/logic-intuitionistic/

- Intuitionistic logic is a subsystem of classical logic that rejects the law of the excluded middle.
- Intuitionistic propositional logic is a subsystem of classical propositional.
- Intuitionistic predicate logic is a subsystem of classical predicate logic.
*Reject of _Tertium Non Datur_*
- Intuitionistic logic can be described as classical logic without the law of excluded middle:
  $
    ("LEM") quad A or not A
  $
  or its equivalence, such as classical law of double negation elimination:
  $
    ("DNE") quad not not A -> A
  $
- However, intuitionistic logic still includes the law of contradiction:
  $
    (A -> B) -> ((A-> not B) -> not A)
  $
  and _ex falso sequitur quodlibet_:
  $
    (not A) -> (A -> B)
  $
- LEM can sometimes be true in intuitionistic logic, as long as we can constructively prove it. For example, we can prove that $A(x) or not A(x)$ is true when $A$ is a decidable proposition, such as as $A(x) = "isprime"(x)$.
- Consequences of rejecting LEM:
  - _Reductio ad absurdum_ only proves negative statements. For example, we can prove $not A$ by assuming $A$, then show contradiction since $not A$ is defined as $A -> bot$. On the other hand, we cannot prove $A$ by assuming $not A$, since $not A -> bot$ is $not not A$, which does not hold in intuitionistic logic ($not not A -> A$ is equivalent to LEM)
  - There is no finite truth-table intepretation for intuitionistic logic, since truth tables are based on LEM where each proposition is either true or false.
  - There are infinitely many distinct axiomatic systems between intuitionistic and classical logic. If we add LEM to intuitionistic logic, we get classical logic. If we add Weak LEM, we get a system that is strictly between intuitionistic and classical logic.
  - Not every propositional formula has an intuitionistically equivalent disjunctive or conjunctive normal form, built from prime formualas and their negations using only $and$ and $or$.
    - Disjunctive normal form - or of ands:
      $
        (L_(1,1) and L_(1,2) and ...) or ... or (L_(n,1) and L_(n,2) and ...)
      $
    - Conjunctive normal form - and of ors:
      $
        (L_(1,1) or L_(1,2) or ...) and ... and (L_(n,1) or L_(n,2) or ...)
      $
    - This is true in classical logic thanks to De Morgan's laws, but that is equivalent to LEM, which is not true in intuitionistic logic.
  - And more...

= A Modal Analysis of Staged Computation
https://www.cs.cmu.edu/~fp/papers/jacm00.pdf
== Modal $lambda$-calculus

=== Natural deduction for validity
- Type constructor $square$, where $square A$ represents _code of type_ A. When this code is evaluated, it will produce a value of type A.
- Corresponding to the type constructor $square$ is the term constructor $"box"$, where $"box" E$ : $square A$ if $E : A$ in the _empty context_, which is equivalent to the modal rule of necessitation.
- Another means of constructing code is _substitution_: we can substitute code for a free variable in code to obtain new code. Substitution must be "hygienic", meaning that it must rename bound variables to avoid capture.
- The restriction of substitution is that we can only substitute code (not arbitrary expressions) into code, and this is reflected by the rule: We can infer that $"box" E : square A$ from $E : A$ if all hypotheses $x$ in $A$ (free variable in $E$) are of the form $x : square B$.
- The elimination rule allows us to infer $A$ from $square A$, which is interpreted as _suggest evaluation_: We execute the code of type $A$ to obtain a _value_ of type $A$.
#show math.tack: math.class.with("fence")
- The rules requiring hypotheses in the form of $square B$ give rise to the separation of judgements on propositions: "_A is valid_" and "_A is true_". We express these propositions as:
  $
    (A_1,..., A_m); (B_1,..., B_n) tack^e A "true"
  $
  to express:\
  _Under the hypothesis that $A_1,..., A_m$ are valid and $B_1, ..., B_m$ are true, $C$ is true._\
  We can annotate the judgement with proof terms:
  $
    (u_1: A_1, ..., u_m: A_m); (x_1: B_1, ..., x_n: B_n) tack^e E : C
  $
- In the functional view, we think $u_1, ..., u_m$ as variables ranging over code (_code variables_), written as $Delta$ and $x_1, ..., x_n$ as variables ranging over values (_value variables_) which may occur free in the expression $E$, written as $Gamma$.
- With the definition, $C$ is valid under hypothesis $A_1, ..., A_m$ if:
  $
    (A_1, ..., A_m); dot.c tack^e C "true"
  $
  or with proof terms:
  $
    (u_1: A_1, ..., u_m: A_m); dot.c tack^e E : C
  $
- This means $E$ contains only free code variables, but no free value variables.
- The inference rules can be written as:
  $
    (x : A in Gamma) / (Delta; Gamma tack^e x : A) "ovar" quad quad
    (u : A in Delta) / (Delta; Gamma tack^e u : A) "mvar"
  $
- Substitution rules:
  - *Ordinary Substitution Principle*:
    $
      & "If" Delta; Gamma tack^e E_1 : A "and" Delta; (Gamma, x : A, Gamma') tack^e E_2 : B\
      & "then" Delta; (Gamma, Gamma') tack^e [E_1\/x]E_2 : B.
    $
  - *Modal Substitution Principle*:
    $
      & "If" Delta; dot.c E_1 : A "and" (Delta, u : A, Delta'); Gamma tack^e E_2 : B \
      & "then" (Delta, Delta'); Gamma tack^e [E_1\/u]E_2 : B.
    $
- Implication rule to express that $A -> B$ is true if $B$ is true under hypothesis that $A$ is true:
#let fun(x, y, z) = $lambda #x class("normal", colon) #y space #z$
$
  (Delta; (Gamma, x : A) tack^e E : B) / (Delta; Gamma tack^e fun(x, A, E) : A -> B) -> I
$
- The elimination rule for implication is:
  $
    (Delta; Gamma tack^e E_2 : A -> B quad quad Delta; Gamma tack^e E_1 : A) / (Delta; Gamma tack^e E_2 E_1 : B) -> E
  $
  On proof terms, this applies the function $E_2$ which maps proofs of $A$ to proofs of $B$, given, we have the proof $E_1$ of $A$.
- Local soundness: Ensure we cannot gain information by introducing a connective then immediately eliminating it. This guarantees that the elimination rule is not too strong.
- Local completeness: Ensures that we can recover all information present in a connective by applying the elimination rule. This guarantees that the elimination rule is not too weak.
- The inference rules for modal operator:
  $
    (Delta; dot.c tack^e E : A) / (Delta; Gamma tack^e "box" E : square A) square I
  $
- The elimination rule for modal operator:
  $
    (Delta; Gamma tack^e E_1 : square A quad quad (Delta, u : A); Gamma tack^e E_2 : B)/(Delta; Gamma tack^e "let box" u = E_1 "in" E_2 : B) square E
  $
- The elimination for $square$ allows us to bind a variable $u$ in $Delta$ to code of type $A$, written as $"let box" u = E_1 "in" E_2$. Evaluation of code is then defined as:
  $
    "eval" = (fun(x, square A, "let box" u = x "in" u)) : square A -> A
  $
  note that $square$ binds more tightly than $->$, so $square A -> B$ is equivalent to $(square A) -> B$.

=== Syntax
- The system of natural deduction for $S_4$ and its properties:
  $
                "Types" quad & A ::= a | A_1 -> A_2 | square A \
                "Terms" quad & E ::= x | fun(x, A, E) | E_1 E_2 | u | \
                        quad & "box" E | "let box" u = E_1 "in" E_2 \
    "Ordinary Contexts" quad & Gamma ::= dot.c | Gamma, x : A \
       "Modal Contexts" quad & Delta ::= dot.c | Delta, u : A
  $
- We write $[E'\/x]E$ for the result of substituting $E'$ for $x$ in $E$, renaming bound variables as necessary in order to avoid variable capture.

=== Typing Rules
$
  Delta; Gamma tack^e E : A quad E "has type" A "in modal context" Delta "and ordinary context" Gamma
$
- The system has the property that a valid term has a unique type and typing derivation, except for possibly unused hypotheses.
*$lambda$-calculus Fragment*
$
  (x : A in Gamma) / (Delta; Gamma tack^e x : A) "ovar"\
  (Delta; (Gamma, x : A) tack^e E : B) / (Delta; Gamma tack^e fun(x, A, E) : A -> B) -> I\
  (Delta; Gamma tack^e E_2 : A -> B quad quad Delta; Gamma tack^e E_1 : A) / (Delta; Gamma tack^e E_2 E_1 : B) -> E
$
*Modal Fragment*
$
  (u : A in Delta) / (Delta; Gamma tack^e u : A) "mvar"\
  (Delta; dot.c tack^e E : A) / (Delta; Gamma tack^e "box" E : square A) square I\
  (Delta; Gamma tack^e E_1 : square A quad quad (Delta, u : A); Gamma tack^e E_2 : B)/(Delta; Gamma tack^e "let box" u = E_1 "in" E_2 : B) square E
$

=== Reduction and Expansion
- The preservation of types under $beta$-reduction is the functional analog of local soundness.
- The preservation of types under $eta$-expansion is the functional analog of local completeness.
#let ncolon = $class("normal", colon)$
#let tacke = $tack^e$
- First, some properties of hypothetical judgements:
  1. $"If" (Delta_1, u ncolon A, v ncolon B, Delta_2); Gamma tack^e E : C "then" (Delta_1, v ncolon B, u ncolon A, Delta_2); Gamma tacke E : C$
  2. $"If" Delta; (Gamma_1, x ncolon A, y ncolon B, Gamma_2) tacke E : C "then" Delta; (Gamma_1, y ncolon B, x ncolon A, Gamma_2) tacke E : C$
  3. $"If" Delta; Gamma tacke E : C "then" (Delta, u : A) ; Gamma tacke E : C$
  4. $"If" Delta; Gamma tacke E : C "then" Delta; (Gamma, x ncolon A) tacke E : C$
  5. $"If" (Delta, u ncolon A, v ncolon A); Gamma tacke E : C "then" (Delta, w:A); Gamma tacke [w\/u][w\/v] E : C$
  6. $"If" Delta; (Gamma, x ncolon A, y ncolon A) tacke E : C "then" Delta; (Gamma, z:A) tacke [z\/x][z\/y] E : C$
  This can be proven by induction over typing derivation of $E$.
- Substitution properties:
  1. $
      &"If" Delta; Gamma tacke E_1 A "and" Delta; (Gamma, x ncolon A, Gamma') tacke E_2 : B\
      & "then" Delta; (Gamma, Gamma') tacke [E_1\/x]E_2 : B
    $
  2. $
      &"If" Delta; dot.c tacke E_1 : A "and" (Delta, u ncolon A, Delta'); Gamma tacke E_2 : B\
      & "then" (Delta, Delta'); Gamma tacke [E_1\/u]E_2 : B
    $
  This can be proven by induction over typing derivation of $E_2$.
- The $beta$-reduction and $eta$-expansions on proof terms used to verify local soundness and completeness are summarized as:
  $
    (fun(x, A, E_2)) E_1 |->^beta [E_1\/x]E_2\
    "let box" u = "box" E_1 "in" E_2 |->^beta [E_1\/u]E_2\
    E : A -> B |->^eta fun(x, A, E x)\
    E : square A |->^eta "let box" u = E "in" "box" u
  $
- The preservation of types under $beta$-reduction and $eta$-expansion are expressed as:
  1. $
      "If" Delta; Gamma tacke E "and" E |->^beta E' "then" Delta; Gamma tacke E' : A
    $
  2. $
      "If" Delta; Gamma tacke E : A "and" E : A |->^eta E' "then" Delta; Gamma tacke E' : A
    $
  In the case of a reduction, we apply inversion (consider the possible final inferences in the derivation) and then use the substitution properties to obtain the result. In the case of an expansion, we directly construct the typing derivation for the expanded term.

=== Staged Computation
- As terms enclosed by a *box* constructor should be considered "uninterpreted code", when we construct a computational interpretation of $lambda_e^(-> square)$, we omit the congruence rule for *box*, meaning that we do not allow reduction under a *box* constructor.
- First, the judgement which corresponds to the notion of reduction is defined as:
  $
    E arrow.bar.long E' quad E "reduces to" E'
  $
  Then we define the following rules of the judgement:
  $
    ""/ ((fun(x, A, E_2)) E_1 arrow.long.bar [E_1\/x]E_2) -> beta\
    ""/ ("let box" u = "box" E_1 "in" E_2 arrow.long.bar [E_1\/u]E_2) square beta\
    (E arrow.long.bar E') / (fun(x, A, E) arrow.long.bar fun(x, A, E)') "cong_lam"\
    (E_1 arrow.long.bar E_1') / (E_1 E_2 arrow.long.bar E_1' E_2) -> E_L "cong_app1"\
    (E_2 arrow.long.bar E_2') / (E_1 E_2 arrow.long.bar E_1 E_2') -> E_R "cong_app2"\
    (E_1 arrow.long.bar E_1') / ("let box" u = E_1 "in" E_2 arrow.long.bar "let box" u = E_1' "in" E_2) "cong_letbox1"\
    (E_2 arrow.long.bar E_2') / ("let box" u = E_1 "in" E_2 arrow.long.bar "let box" u = E_1 "in" E_2') "cong_letbox2"
  $
  note that we don't have the congruence rule for *box*:
  #text(red, weight: "bold")[
    $
      (E arrow.long.bar E') / ("box" E arrow.long.bar "box" E') "cong_box"
    $
  ]
#show math.arrow.long.bar: math.class.with("fence")
- We can then write $arrow.long.bar^*$ for the reflexive and transitive closure of $arrow.long.bar$. Then, we have:
  $
    "If" Delta; Gamma tacke E : A "and" E arrow.long.bar^* E' "then" Delta; Gamma tacke E' : A
  $
  This can be proof by induction on the derivation of $E arrow.long.bar^* E'$, using subject reduction for the base cases.
- Binding time correctness criteria:
  1. _Consistency_: Wrong forms, such as $("box" E_1^') E_2^'$ should not exists
  2. When a stage is complete, no sub term occurrences that are marked as eliminable remain. In this case, the sub term occurrences in the scope of a *box* constructor are not _persistent_, and the rest are _eliminable_. Completing a stage means reducing a term until it can not be further reduced by the rule of judgement, and such terms are called _irreducible_.
- Another thing to consider is that a reducible subterms can be reduced to persistent subterms. However, this is ruled out by using arguments about "images under reduction".
  $
    "Terms" E ::= ... | E^l
  $
  this is called labelling, and it has no impact on typing and can be reduced away
  $
    (Delta; Gamma tacke E : A) / (Delta; Gamma tacke E^l : A) "LB"\
    ""/(E^l arrow.long.bar E) "unlabel"
  $
  The theorem of persistence says that we can never construct code from terms which were not originally code. This is proven by induction on the derivation of $E arrow.long.bar E'$.

== The rest doesn't seem necessary for now

= Semantical Analysis of Intutionisitic Modal Logics between CK and IK
https://arxiv.org/pdf/2408.00262
- Constructive K (CK) and Intuitionistic K (IK) are two intuitionistic modal logics that adds modal operators to intutionistic propositional logic. CK is the weaker of the two.
- To construct the foundation for intuitionistic modal logics, we first consider necessity $square$ and ignore possibility $diamond$. This is done by adding:
  1. _Necessitation_: If $A$ is a theorem, then $square A$ is a theorem.
  2. $(K_square) quad square (phi -> psi) -> (square phi -> square psi)$
  #let CK = $sans(upright(C K))$
  #let sansu(body) = $sans(upright(body))$
  We call this logic $CK_square$.
- To extend $CK_square$ with $diamond$, there has been various ways:
  $
    sans(upright(K))_diamond & quad square (phi -> psi) -> (diamond phi -> diamond psi)\
    sans(upright(N))_diamond & quad diamond bot -> bot\
    sans(upright(C))_diamond & quad diamond (phi or psi) -> diamond phi or diamond psi\
    sans(upright(I))_(diamond square) & quad (diamond phi -> square psi) -> square (phi -> psi)
  $
  - Constructive $sansu(K space (C K))$ extends $sansu(C K)_square$ with $sansu(K)_diamond$. This can be attained by restricting sequent calculus for classical $sansu(K)$ to single conclusions.
  - Wijesekera's $sansu(K space (W K))$ extends $sansu(C K)_square$ further with $sansu(N)_diamond$. This can be attained by restricting sequent calculus for classical $sansu(K)$ to zero or one conclusion.
  - Intutionistic logic has all of these axioms above, denoted as $sansu(I K)$.
- While it was previously assumed that only $diamond$ is controversial, it turns out that $diamond$-free formula ($(not square bot -> square not) -> square not$) holds in $sansu(I K)$ but not $sans(C K)_square$.
- A logic $L_1$ is conservative over $L_2$ if for every formula $phi$ in the language of $L_2$, $phi$ is a theorem of $L_1$ iff it is a theorem of $L_2$. It was proven that while $sansu(I K)$ is not conservative over $sansu(C K)_square$, the logic $sansu(C K) plus.o sansu(N)_diamond plus.o sansu(C)_diamond$ and its sub-logics such as $sansu(CK)$ and $sansu(W K)$ are.

== Intutinistic logic with boxes
=== Some examples
*Modalities for context* The operator $square$ can be used to express the idea of a _context_ in the field of _knowledge representation_. For example, if $square$ denote the context of Sherlock Holmes, then it is true that Sherlock Holmes lives in Baker Street. We can use multiple modalities, denoted as $square_k$ or $"ist"(k,phi)$ (for _is true_), to model several contexts $k$.

*Modalities for knowledge*  An epistemic interpretation of $square phi$ is that an agent (ideal reasoner) _knows or believes_ $phi$ to be true. This motivate the reflection principle $square phi -> phi$. $square phi$ can also represent "belief and knowledge as the product of verification". This motivates the co-reflection principle $phi -> square phi$.

*Curry-Howard correspondence* Attempts have been made to give a Curry-Howard correspondence for $sansu(C K)_square$ and its extensions. This can be seen in the example of staged-computation.

*Satisfiability in context* $diamond_(k) phi$ in knowledge representation can be interpreted as $phi$ being satisfiable in context $k$. Under that, the diamond-containing axiom $K_diamond$of $sansu(C K)$ can be adopted.

*Parallel computation* The logic $sansu(W K)$ is obtained by adding $N_diamond$ to $sansu(C K)$. It can be viewed as constructivised version of concurrent dynamic logic. In this logic, $diamond_alpha phi$ means that an execution of program $alpha$ reaches a state where $phi$ holds, and $diamond (alpha inter beta)$ is read as "$alpha$ and $beta$ can be executed in parallel so that upon termination $phi$ holds", which is equivalent to $diamond_alpha phi and diamond_beta phi$. As such, $sansu(C)_diamond$ is prevented, because truth of $diamond_(alpha inter beta) (phi or psi)$ may be witnessed by $diamond_alpha phi$ and $diamond_beta psi$.

*And more*

== The formal system
- This section fix the syntax and axiomatic calculus for $sansu(C K)$ and its extensions.
- First, we take a countably infinite set of propositional variables $"Prop" = {p, q, r, ...}$, we define the language *$L$* via the following grammar:
  $
    phi ::= p in "Prop" | bot | phi and phi | phi or phi| phi -> phi| square phi | diamond phi
  $
- We then abbreviate $not phi := phi -> bot$ and $top := not bot$.

== Maybe leave the rest for now?

= Dual Context Calculi
- The Curry-Howard-Lambek correspondence is a generalization of the Curry-Howard correspondence, which relates type systems (proofs) to logic and category theory (semantic).
- The paper goals:
  1. Explain how a particular pattern of natural deduction for modal logics - _dual contexts_ - is related to the necessity of _normal modal logics_.
  2. Extend the Curry-Howard-Lambek correspondence to _normal modal logics_.

== The Logic
Three fragment we are concerned with are ($and -> square$) fragment of the five most commonly encountered _normal modal logics_. Those includes $sansu(K space (C K))$, $sansu(K 4 space (C K 4))$, $sansu(T space (C T))$, $sansu(G L space (C G L))$, and $sansu(S 4 space (C S 4))$.

=== Constructive modal logics
- All the above logics belong to a group of _constructive modal logics_. These are a family of intuitionistic modal logics which have been cherry-picked to have a well-behaved, Gentzen-style proof theory, and thereby an associated computational interpretation.
  - Gentzen-style proof theory is a formal system that uses sequents to represent logical deduction. Its formalism based on either sequent calculus or natural deduction:
    - Sequent calculus: Using sequents to represent logical deduction (left, right rules, etc)
    - Natural deduction: Using inference rules to represent logical deduction (introduction, elimination rules, etc)
    - Hilbert-style proof theory: Using axioms and inference rules to represent logical deduction (axioms, modus ponens, etc)
  - Well-behaved, Gentzen-style proof theory:
    - The logics have structural inference rules to form proofs
    - The system admits cut elimination (in sequent calculus) or strong/weak normalization (in natural deduction)
      - an introduction immediately followed by an elimination can be reduced to a simpler proof
      - any provable formula has a direct, cut-free/normal form proof
      - strong normalization: every proof can be reduced to a single normal form proof no matter how we choose to reduce it
      - weak normalization: there exists a normal form proof for every provable formula
    - The proofs satisfy analytic properties, such as the subformula property (or bounded version of it for modalities), which ensures:
      - Subformula property: Every formula in a cut-free proof is a subformula of the original formula being proved
      - Consistency: No contradictions can be derived in the system
      - Decidability or structured proof search
      - Constructive witnesses
- When taken possibility modality ($diamond$) into account, some of the special features of those logics are more noticeable:
  - The de Morgan duality between $square$ and $diamond$ is broken, rendering them logically independent.
  - The principles $diamond (A or B) -> diamond A or diamond B$ and $not diamond bot$ are not provable. These are tautologies if we employ traditional Kripke semantics.
  - Kripke semantics:
    - Core components: $W$ (set of worlds), $R subset.eq W times W$ (accessibility relation), $V$ (valuation function) to assign truth values to propositional variables at each world.
    - The semantics of $square$ and $diamond$ are defined as:
      - $square phi$ is true at world $w$ if for all worlds $v$ accessible from $w$, $phi$ is true at $v$.
      - $diamond phi$ is true at world $w$ if there exists a world $v$ accessible from $w$ such that $phi$ is true at $v$.
  - Although $diamond$ can be used to tell the difference between logics, its computational interpretation is not as clear as $square$. Hence, the paper restrict to the better-behaved, more applicable box modality.

=== Preliminaries
- Inductively defined sets of formulae - the _theorems_ of the logic, are used to define the modal logics.
  $
    A, B ::= p_i | top | A or B | A -> B | square A
  $
  where $p_i$ is drawn from a countable set of propositions, which is generated by _axioms_ and closed under some _inference rules_.
- The set will always contain:
  #enum(
    numbering: "a)",
  )[
    all the instances the axioms of intutionistic propositional logic, but over modal formulae
  ][
    all instances of the _normality axiom_, also known as axiom $sansu(K)$ (after Kripke)
  ]
- The set of inference rules will contains rules for using aximos and assumptions, modus ponens, and the modal rule of _necessitation_, namely
  $
    (A in cal(L))/(square A in cal(L))
  $
  So the only thing that vary will be the set of axioms.

=== Axioms
- We write $(A_1) plus.o ... plus.o (A_n)$ to mean the mentioned generated set of theorems from the corresponding set of axioms.
- We write $(sansu(I P L)_square)$ to mean the set of all instances of the axiom schemata of intutionistic propositional logic, but over modal formulae.
  - Axiom schemata are axioms with variables that can be replaced by any formula. For example, $A -> (B -> A)$ is an axiom schema, and $p -> (q -> p)$ is an instance of it.
  - The axioms schemata we use are:
    $
      (sansu(K)) & quad square (A -> B) -> (square A -> square B) quad quad &(sansu(4)) quad square A -> square square A\
      (sansu(T)) & quad square A -> A quad quad &(sansu(G L)) quad square (square A -> A) -> square A
    $
- Then, $sansu(C K)$ is defined to be the minimal _normal_ modal logic that contains the axiom schemata $(sansu(I P L)_square) plus.o (sansu(K))$. Then, $sansu(C K 4)$ adds axiom $sansu(4)$, $sansu(C T)$ adds axiom $sansu(T)$, and $sansu(S 4)$ results from mixing all these axioms together. Finally, we obtain constructive $sansu(G L)$ from $sansu(C K)$ by adding the Godel-Lob axiom $sansu(G L)$. In summary:
  $
    sansu(C K) & quad (sansu(I P L)_square) plus.o (sansu(K)) \
    sansu(C K 4) & quad (sansu(I P L)_square) plus.o (sansu(K)) plus.o (sansu(4)) \
    sansu(C T) & quad (sansu(I P L)_square) plus.o (sansu(K)) plus.o (sansu(T)) \
    sansu(C G L) & quad (sansu(I P L)_square) plus.o (sansu(K)) plus.o (sansu(G L)) \
    sansu(C S 4) & quad (sansu(I P L)_square) plus.o (sansu(K)) plus.o (sansu(4)) plus.o (sansu(T))
  $

=== Hilbert systems
- A judgement is of the form
  $
    Gamma tack A
  $
  where $Gamma$ is a _context_, which is a list of formulae defined by the grammar $Gamma ::= dot.c | Gamma, A$ where $A$ is a single formula, and comma denotes concatenation.
- The main rule concerning the modality of _neccessitation_. We should able to infer $square A$ (under any assumption) only if we can infer $A$ without any assumptions at all
  $
    (tack A)/(Gamma tack square A)
  $
- To indicate that we are using the Hilbert system for e.g. $sansu(C K)$, we annotate the turnstile and write it as $Gamma tack_sansu(C K) A$.

=== Metatheory of Hilbert systems
#let mathblockstyle = (
  stroke: gray, // subtle border
  fill: white, // ensure background stays clean in print
  radius: 3pt, // gentle corner rounding
  inset: 8pt, // enough padding for readability
  spacing: 12pt, // vertical spacing inside block
  breakable: false,
)

// a block for mathematical theorems
#let theorem = mathblock(
  blocktitle: "Theorem",
  counter: rich-counter(
    identifier: "dual-context-theorem",
    inherited_levels: 2,
  ),
  ..mathblockstyle,
)

#let lemma = mathblock(
  blocktitle: "Lemma",
  counter: rich-counter(
    identifier: "dual-context-theorem",
    inherited_levels: 2,
  ),
  ..mathblockstyle,
)

#let corollary = mathblock(
  blocktitle: "Corollary",
  counter: rich-counter(
    identifier: "dual-context-theorem",
    inherited_levels: 2,
  ),
  ..mathblockstyle,
)

First, we can establish basic facts about Hibert systems by a straightforward induction on the derivation of each premise.
#theorem[
  (Structural & Cut). The following rules are admissible
  1. Weakening $ (Gamma tack C) / (Gamma, A tack C) $
  2. Exchange $ (Gamma, A, B Delta tack C) / (Gamma, B, A, Delta tack C) $
  3. Contraction $ (Gamma, A, A tack C) / (Gamma, A tack C) $
  4. Cut $ (Gamma tack A quad Gamma, A tack C) / (Gamma tack C) $
]
And then the deduction theorem is admissible:
#theorem[
  (Deduction Theorem) The following rule is admissible
  $
    (Gamma, A tack B) / (Gamma tack A -> B)
  $
]
Then there are some admissible modal rules. The first one is the Scott's rule, which ensure that if we 'box' all our assumptions then we can 'box' the conclusion:
#theorem[
  (Admissibility of Scott's rule). The following rule is admissible:
  $
    (Gamma tack A) / (square Gamma tack square A)
  $
  which can be proven by deduction.
]
The next rule is only derivable if the system contains the axiom $sansu(T)$. The interpretation of the rule is that $square A$ is stronger than $A$.
#theorem[
  (Admissibility of Veridicality). If $cal(L) in {sansu("CT, CS4")}$ then the following rule is admissible:
  $
    (Gamma tack_cal(L) A) / (square Gamma tack_cal(L) A)
  $
  This can be proven by induction on the derivation of $Gamma tack_cal(L) A$
]
The final rule we present is the Four Rule, which pertains to logics that include all instances of $sansu(4)$. This also includes $sansu("CGL")$ where $sansu(4)$ is a theorem instead of axiom.
#lemma[
  $tack_sansu("CGL") square A -> square square A$\
]
#theorem[
  (Admissibility of Four Rule). If $cal(L)$ is a logic than includes $sansu(4)$ either as axiom or as theorem, i.e. $cal(L in {sansu("CK4, CGL, CS4")})$, then the following rule is admissible:
  $
    (square Gamma, Gamma tack_cal(L) A)/(square Gamma tack_cal(L) square A)
  $
  This can be proven by induction on the derivation of $square Gamma, Gamma tack_cal(L) A$.
]
#corollary[
  If $cal(L) in {sansu("CK4, CGL, CS4")}$, then the following rule is admissible:
  $
    (square Gamma tack_cal(L) A)/(square Gamma tack_cal(L) square A)
  $
  which follows from weakening the premise of four rule. If veridicality is admissible, then the Four rule can be derived from the corollary.
]
Finally, the Lob's rule is admissible in $sansu("CGL")$.
#theorem[
  (Lob's Rule). The following rule is admissible in $sansu("CGL")$
  $
    (square Gamma, Gamma, square A tack A)/(square Gamma tack square A)
  $
  which can be proven by the Four Rule and $sansu("CGL")$.
]
Similar to the Four Rule, the corollary can be derived by weakening
#corollary[
  The following rule is admissible in $sansu("CGL")$
  $
    (square Gamma, square A tack A)/(square Gamma tack square A)
  $
]
== From sequent calculi to dual contexts
=== The current issues
Most work on the subject focus on two kinds of calculi:
- _Delayed substitution_, which originated from Bierman and de Paiva
- _Dual contexts_, which originated from Pfenning and Davies
*Explicit substitutions.* _If cut is not admissable, then we build it into the introduction rule_. In the case of $sansu("CS4")$, the introduction rule for $square$ is:
$
  (Gamma tack M_1 : square A_1 quad ... quad Gamma tack M_n : square A_n quad quad x_1: square A_1, ..., x_n square A_n tack N : B)/ (Gamma tack "box" N "with" M_1, ..., M_n "for" x_1, ..., x_n : square B)
$
Here, $x_1, ... x_n$ are all the free variables that may occur in $N$. They must be 'modal', meaning there type has to start with box, meaning _all data that is used to make something of type $square B$ must be boxed_.

The elimination rule can then be defined that incorporates axiom $sansu(T)$:
$
  (Gamma tack M : square A)/(Gamma tack "unbox" M : A)
$
And in order to ensure the admissibility of cut, the $beta$-rule associated with these rules has the effect of unrolling the delayed substitution:
$
  "unbox" ("box" N "with" M_1, ..., M_n "for" x_1, ..., x_n) --> N[M_1\/x_1, ..., M_n\/x_n]
$
Calculi of this sort are notorious for suffering from two kinds of problems: the need for _commuting conversions_, and the lack of 'good' _symmetries_.

*Dual Contexts.* The idea of dual contexts is to separate the modal and non-modal assumptions into two different contexts. However, the existing systems do not immediately seem adaptable to other logics. The purpose of next section is to show that it can be adapted to capture the necessity fragments of all the logics introduced in chapter 1.

=== Deriving dual-context calculi
==== The Introduction Rules
- Consider the (intuitionsitic) right rule for the logic *$sansu("S4")$*:
  $
    (square Gamma tack A) / (square Gamma tack square A)
  $
  For the dual context judgements, it can be written as:
  $
    (Delta; dot.c tack A) / (Delta; dot.c tack square A)
  $
  As natural deduction don't have a weakening rule, we can build it into the rule as:
  $
    (Delta; dot.c tack A) / (Delta; Gamma tack square A)
  $
- *$sansu(K)$.* For the case of $sansu(K)$, the sequent has a single rule for the modality, which is the _Scott's rule_:
  $
    (Gamma tack A) / (square Gamma tack square A)
  $
  According to the translation, the rule becomes:
  $
    (dot.c; Delta tack A) / (Delta; Gamma tack square A)
  $
  with the built-in weakening already included.
- *$sansu("K4")$.* For the case of $sansu("K4")$, it is noticed that the key property induced by axiom $sansu(4)$ is that anything derivable from $square square A$ is derivable from $square A$. The property encapsulates this insight:
  $
    (square Gamma, Gamma tack A) / (square Gamma tack square A)
  $
  A direct translation for this is:
  $
    (Delta, Delta tack A)/(Delta; Gamma tack square A)
  $
- *$sansu("GL")$.* The Leivant-Valentini sequent calculus rule for $sansu("GL")$ is:
  $
    (square Gamma, Gamma, square A tack A)/(square Gamma tack square A)
  $
  And the translation is:
  $
    (Delta; Delta, square A tack A)/(Delta; Gamma tack square A)
  $
==== The Elimination Rules
For dual context calculi, we consider one context to be the _primary zone_, and the other to be the _secondary zone_. Assumptions in the primary zone are discharged by $lambda$-abstraction. On the other hand, substituting for assumptions in the secondary zone is the capacity of _elimination rule_. Unlike primary assumptions, substitutions for secondary assumptions is essentially a cut rule, which takes the form of a _delayed substitution_.
$
  (Delta, Gamma tack square A quad quad Delta, A; Gamma tack C)/(Delta; Gamma tack C) (square cal(E))
$
This is the most common and best presently known solution that recovers the patterns of introduction and elimination in the presence of modality.

==== A second variable rule
We have certain rules left, one is the left rule for $square$ in $sansu("S4")$, and one is the rule for $sansu(T)$.

The left rule for $square$ in $sansu("S4")$ is:
$
  (Gamma, A tack B)/(Gamma, square A tack B) (square cal(L))
$
One way of emulating this rule would be to make an assumption jump from the secondary zone to the primary zone. However, the right way to do this to make it usable is to allows one to use a _modal_ assumption as if it were merely intutionsitic:
$
  ""/(Delta, A, Delta'; Gamma tack A)
$
which translates back to $square Delta, square A, square Delta', Gamma tack A$ which follows by ($square cal(L)$).

== Types, Terms and Metatheory
We will annotate assumption $A$ with a variable, which we write as $x : A$. Then, we annotate each judgement $Delta; Gamma tack A$ with a term $M$ representing the entire deduction that with that judgement as its conclusion.

The list of grammars defining types, terms and contexts, as well as the typing rules for all system:
$
  #text(weight: "bold")[Types] & quad A,B ::= p_i | A times B | A -> B | square A\
  #text(weight: "bold")[Typing Contexts] & quad Gamma, Delta ::= dot.c | Gamma, x : A\
  #text(weight: "bold")[Terms] & quad M, N ::= x | lambda x : A. M | M N | model(M, N) | pi_i (M) |\
  & quad quad "box" M | "let box" u <= M "in" N
$
#let fun(x, A, M) = $lambda x colon A. space M$
$
  quad ""/(Delta; Gamma, x : A, Gamma' tack x : A) ("var") quad quad quad ""/(Delta; u : A, Delta'; Gamma tack u : A) (square "var")\
  (Gamma; Delta tack M : A quad Delta; Gamma tack N : B) / (Delta; Gamma tack model(M, N) : A times B) (times cal(I)) quad quad (Delta; Gamma tack M : A_1 times A_2)/(Delta; Gamma tack pi_i (M) : A_i) (times cal(E)_i)\
  (Delta; Gamma, x : A tack M : B)/(Delta; Gamma tack fun(x, A, M) : A -> B) (-> I) quad quad (Delta; Gamma tack M : A -> B quad Delta; Gamma tack N : A) / (Delta; Gamma tack M N : B) (-> cal(E))\
  (dot.c; Delta)
$
















